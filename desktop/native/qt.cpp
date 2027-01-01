// Windows and Linux backend. All calls run on the creating GUI thread.
#include "merui.h"
#include <QtWidgets>
#include <cstring>
#include <memory>

namespace {
enum class Kind { Text, Button, Check, Toggle, Field, Progress, Slider, Select, Segments, List, Media, Status, Combo, Tags, Grid, Crumb, Paging, File, Loading, Color, Time, Stepper, Radio, Tree, Split, Date, Calendar, Command, Accordion, Modal, Tabs, Table, Sidebar, Rule };
struct Control { QWidget *widget; Kind kind; };
struct Session final : QObject {
    bool eventFilter(QObject *object, QEvent *event) override {
        if (object == &window && event->type() == QEvent::Hide) loop.quit();
        return false;
    }
    QWidget window;
    QPointer<QLabel> toast;
    QVBoxLayout *stack = nullptr;
    QVBoxLayout *card = nullptr;
    QHash<int, Control> controls;
    QQueue<int> events;
    QEventLoop loop;
    bool shown = false;
};

std::unique_ptr<QApplication> owned;
std::unique_ptr<Session> ui;
int serial = 0;

struct Switch final : QCheckBox {
    QSize sizeHint() const override { return {40, 24}; }
    bool hitButton(const QPoint &pos) const override { return rect().contains(pos); }
    void paintEvent(QPaintEvent *) override {
        QPainter p(this);
        p.setRenderHint(QPainter::Antialiasing);
        if (!isEnabled()) p.setOpacity(0.45);
        p.setPen(Qt::NoPen);
        p.setBrush(isChecked() ? QColor("#087cf0") : QColor("#93949d"));
        p.drawRoundedRect(QRectF(2,2,36,20),10,10);
        p.setBrush(Qt::white);
        p.drawEllipse(QRectF(isChecked()?20:4,4,16,16));
        if (hasFocus()) {
            p.setBrush(Qt::NoBrush);
            p.setPen(QPen(QColor("#69abff"),1));
            p.drawRoundedRect(QRectF(0.5,0.5,39,23),11,11);
        }
    }
};

void post(int id) {
    if (!ui || !ui->shown) return;
    ui->events.enqueue(id);
    ui->loop.quit();
}

class TagEditor final : public QFrame {
    QLineEdit *entry = new QLineEdit;
    QHBoxLayout *strip = new QHBoxLayout;
    void refresh() {
        while (auto *part = strip->takeAt(0)) {
            part->widget()->hide();
            part->widget()->deleteLater();
            delete part;
        }
        for (int i=0;i<tags.size();i++) {
            auto *chip = new QToolButton;
            chip->setText(QString(tags[i]).replace("&","&&")+"  "+QChar(0x00d7));
            chip->setAccessibleName("Remove "+tags[i]);
            chip->setStyleSheet("background:rgba(62,136,252,40);border-radius:7px;padding:5px;");
            strip->addWidget(chip);
            connect(chip,&QToolButton::clicked,this,[this,i]{
                tags.removeAt(i);
                refresh();
                post(handle);
            });
        }
    }
    void commit() {
        auto text = entry->text().trimmed();
        if (text.isEmpty()) return;
        for (const auto &part:text.split('|',Qt::SkipEmptyParts)) tags.append(part);
        entry->clear();
        refresh();
        post(handle);
    }
public:
    QStringList tags;
    int handle = 0;
    explicit TagEditor(const QString &placeholder) {
        auto *line = new QHBoxLayout(this);
        line->setContentsMargins(0,0,0,0);
        auto *scroll = new QScrollArea;
        scroll->setFrameShape(QFrame::NoFrame);
        scroll->setWidgetResizable(true);
        scroll->setVerticalScrollBarPolicy(Qt::ScrollBarAlwaysOff);
        auto *chips = new QWidget;
        strip->setContentsMargins(0,0,0,0);
        strip->setSizeConstraint(QLayout::SetMinAndMaxSize);
        strip->setAlignment(Qt::AlignLeft);
        chips->setLayout(strip);
        scroll->setWidget(chips);
        scroll->setFixedHeight(54);
        line->addWidget(scroll,1);
        entry->setPlaceholderText(placeholder);
        entry->installEventFilter(this);
        line->addWidget(entry,1);
        connect(entry,&QLineEdit::returnPressed,this,[this]{commit();});
    }
    bool setTags(const QString &value) {
        auto list = value.isEmpty() ? QStringList{} : value.split('|');
        if (list.contains(QString())) return false;
        tags = list;
        entry->clear();
        refresh();
        return true;
    }
    bool eventFilter(QObject *obj,QEvent *event) override {
        if (obj==entry && event->type()==QEvent::KeyPress) {
            auto *key = static_cast<QKeyEvent*>(event);
            if (key->key()==Qt::Key_Comma || key->text()=="|") { commit(); return true; }
            if (key->key()==Qt::Key_Backspace && entry->text().isEmpty() && !tags.isEmpty()) {
                tags.removeLast();
                refresh();
                post(handle);
                return true;
            }
        }
        return false;
    }
};

int add(QWidget *w, Kind kind, const char *caption = nullptr) {
    if (!ui || serial == INT32_MAX) { delete w; return 0; }
    const int id = ++serial;
    w->setObjectName(QString::number(id));
    ui->controls.insert(id, {w,kind});
    auto *target = ui->card ? ui->card : ui->stack;
    if (caption) {
        auto *row = new QFrame;
        row->setProperty("row", true);
        auto *layout = new QHBoxLayout(row);
        layout->setContentsMargins(14,9,14,9);
        auto *label = new QLabel(QString::fromUtf8(caption));
        label->setTextFormat(Qt::PlainText);
        label->setBuddy(w);
        layout->addWidget(label,1);
        w->setAccessibleName(label->text());
        layout->addWidget(w);
        target->addWidget(row);
    } else target->addWidget(w);
    return id;
}
Control get(int id) {
    return ui ? ui->controls.value(id) : Control{};
}
int label(const char *text, const char *role) {
    if (!ui || !text) return 0;
    auto *w = new QLabel(QString::fromUtf8(text));
    w->setTextFormat(Qt::PlainText);
    w->setWordWrap(true);
    w->setProperty("role",role);
    return add(w,Kind::Text);
}
int button(const char *text, bool primary) {
    if (!ui || !text) return 0;
    auto *w = new QPushButton(QString::fromUtf8(text).replace("&","&&"));
    if (primary) w->setProperty("role","primary");
    int id = add(w,Kind::Button);
    if (id) QObject::connect(w,&QPushButton::clicked,[id]{post(id);});
    return id;
}
int field(const char *placeholder, bool secure, bool search) {
    if (!ui || !placeholder) return 0;
    auto *w = new QLineEdit;
    w->setPlaceholderText(QString::fromUtf8(placeholder));
    w->setAccessibleName(w->placeholderText());
    w->setClearButtonEnabled(search);
    if (secure) w->setEchoMode(QLineEdit::Password);
    if (search) w->setProperty("role","search");
    int id = add(w,Kind::Field);
    if (id) QObject::connect(w,&QLineEdit::returnPressed,[id]{post(id);});
    return id;
}
int check(const char *title, int state, bool toggle) {
    if (!ui || !title) return 0;
    QCheckBox *w = toggle ? new Switch : new QCheckBox(QString::fromUtf8(title).replace("&","&&"));
    w->setChecked(state != 0);
    int id = add(w,toggle ? Kind::Toggle : Kind::Check,toggle ? title : nullptr);
    if (id) QObject::connect(w,&QCheckBox::clicked,[id]{post(id);});
    return id;
}
QStringList choices(const char *items) {
    if (!items) return {};
    auto list = QString::fromUtf8(items).split('|');
    return list.contains(QString()) ? QStringList{} : list;
}
}

uint32_t mer_version() { return 1; }

int32_t mer_open(const char *title) {
    if (ui || !title) return 0;
    static int argc = 1;
    static char name[] = "MerUI";
    static char *argv[] = {name,nullptr};
    // A host that already owns an application retains its lifetime.
    if (!QCoreApplication::instance()) owned = std::make_unique<QApplication>(argc,argv);
    if (!qobject_cast<QApplication *>(QCoreApplication::instance())) return 0;
    ui = std::make_unique<Session>();
    auto &win = ui->window;
    win.installEventFilter(ui.get());
    win.setWindowTitle(QString::fromUtf8(title));
    win.setAttribute(Qt::WA_QuitOnClose,false);
    win.setObjectName("merui");
    auto *outer = new QVBoxLayout(&win);
    outer->setContentsMargins(0,0,0,0);
    auto *scroll = new QScrollArea;
    scroll->setFrameShape(QFrame::NoFrame);
    scroll->setWidgetResizable(true);
    auto *body = new QWidget;
    body->setObjectName("body");
    ui->stack = new QVBoxLayout(body);
    ui->stack->setContentsMargins(26,24,26,24);
    ui->stack->setSpacing(10);
    ui->stack->setAlignment(Qt::AlignTop);
    ui->stack->setSizeConstraint(QLayout::SetMinAndMaxSize);
    scroll->setWidget(body);
    outer->addWidget(scroll);
    win.setMinimumWidth(380);
    mer_theme(0);
    return 1;
}

int32_t mer_theme(int32_t mode) {
    if (!ui || mode < 0 || mode > 2) return 0;
    bool dark = mode == 2 || (mode == 0 && qApp->palette().color(QPalette::Window).lightness() < 128);
    const QString css = QString(R"(
        QWidget { color:%1; font-size:14px; }
        QWidget#merui, QWidget#body, QScrollArea { background:%2; }
        QFrame[row=true], QLineEdit, QComboBox, QPushButton { background:%3; border:1px solid %4; border-radius:9px; }
        QLabel { background:transparent; border:none; }
        QFrame[panel=true] { background:%3; border:1px solid %4; border-radius:14px; }
        QFrame[variant=tinted] { background:rgba(66,132,247,28); border:1px solid rgba(66,132,247,75); }
        QFrame[variant=outline] { background:transparent; border:1px solid %4; }
        QLabel[role=title] { font-size:16px; font-weight:600; }
        QLabel[role=amount] { font-size:28px; font-weight:600; }
        QLabel[role=avatar] { color:white; background:qlineargradient(x1:0,y1:0,x2:1,y2:1,stop:0 #8881eb,stop:1 #3954bf); border-radius:21px; font-weight:600; }
        QLabel[role=heading] { font-size:25px; font-weight:600; }
        QLabel[role=caption] { color:%5; }
        QLabel[role=section] { font-weight:600; padding-top:10px; }
        QPushButton, QLineEdit, QComboBox { padding:7px 12px; min-height:19px; }
        QComboBox { min-width:128px; }
        QComboBox QAbstractItemView { background:%3; selection-background-color:#087cf0; selection-color:white; }
        QLineEdit[role=search] { border-radius:16px; }
        QPushButton[crumb=true] { color:#438def; background:transparent; border:none; padding:4px; }
        QPushButton[crumb=true]:checked { color:%1; font-weight:600; }
        QPushButton:hover { border-color:#438def; }
        QPushButton[role=primary] { background:#066ad6; border-color:#066ad6; color:white; font-weight:600; }
        QPushButton[role=primary]:hover { background:#005ec2; }
        QPushButton:disabled { background:%4; color:%5; border-color:%4; }
        QPushButton:focus, QLineEdit:focus, QComboBox:focus { border-color:#438def; }
        QProgressBar { background:%4; border:0; border-radius:3px; max-height:6px; }
        QProgressBar::chunk { background:#087cf0; border-radius:3px; }
        QSlider::groove:horizontal { height:4px; border-radius:2px; background:%4; }
        QSlider::sub-page:horizontal { background:#087cf0; }
        QSlider::handle:horizontal { background:white; border:1px solid #aaaaaf; width:16px; margin:-7px 0; border-radius:8px; }
        QTableWidget, QListWidget, QTabWidget::pane { background:%3; alternate-background-color:%2; border:1px solid %4; border-radius:9px; }
        QHeaderView::section { background:%2; color:%5; padding:5px; border:none; }
        QListWidget::item { padding:6px; border-radius:6px; }
        QListWidget::item:selected, QTableWidget::item:selected { color:white; background:#066ad6; }
        QToolBar, QMenu, QCalendarWidget { background:%3; border:1px solid %4; border-radius:9px; padding:4px; }
        QToolBar QToolButton, QMenu::item { padding:6px 12px; border-radius:6px; }
        QToolBar QToolButton:hover, QMenu::item:selected { background:#066ad6; color:white; }
        QTabBar::tab { background:%4; padding:6px 12px; border-radius:7px; }
        QTabBar::tab:selected { background:%3; border:1px solid %4; }
    )").arg(dark?"#f1f1f4":"#1c1c20",dark?"#232326":"#f3f3f7",dark?"#343438":"#ffffff",
            dark?"#4b4b50":"#dedee5",dark?"#bdbdc7":"#62626b");
    ui->window.setStyleSheet(css);
    return 1;
}
int32_t mer_heading(const char *s) { return label(s,"heading"); }
int32_t mer_label(const char *s) { return label(s,"caption"); }
int32_t mer_section(const char *s) { return label(s,"section"); }
int32_t mer_input(const char *s) { return field(s,false,false); }
int32_t mer_password(const char *s) { return field(s,true,false); }
int32_t mer_search(const char *s) { return field(s,false,true); }
int32_t mer_button(const char *s) { return button(s,true); }
int32_t mer_secondary(const char *s) { return button(s,false); }
int32_t mer_toggle(const char *s,int32_t on) { return check(s,on,true); }
int32_t mer_check(const char *s,int32_t on) { return check(s,on,false); }
int32_t mer_slider(const char *title,int32_t percent) {
    if (!ui || !title || percent<0 || percent>100) return 0;
    auto *w = new QSlider(Qt::Horizontal);
    w->setMinimumWidth(164);
    w->setRange(0,100);
    w->setValue(percent);
    w->setTracking(false);
    int id = add(w,Kind::Slider,title);
    if (id) QObject::connect(w,&QSlider::valueChanged,[id]{post(id);});
    return id;
}
int32_t mer_progress(int32_t percent) {
    if (!ui || percent<0 || percent>100) return 0;
    auto *w = new QProgressBar;
    w->setTextVisible(false);
    w->setValue(percent);
    return add(w,Kind::Progress);
}
int32_t mer_divider() {
    if (!ui) return 0;
    auto *w = new QFrame;
    w->setFrameShape(QFrame::HLine);
    return add(w,Kind::Rule);
}
int32_t mer_select(const char *title,const char *items,int32_t index) {
    auto list = choices(items);
    if (!ui || !title || index<0 || index>=list.size()) return 0;
    auto *w = new QComboBox;
    w->addItems(list);
    w->setCurrentIndex(index);
    int id = add(w,Kind::Select,title);
    if (id) QObject::connect(w,&QComboBox::activated,[id]{post(id);});
    return id;
}
int32_t mer_segments(const char *items,int32_t index) {
    auto list = choices(items);
    if (!ui || index<0 || index>=list.size()) return 0;
    auto *w = new QTabBar;
    w->setDrawBase(false);
    w->setExpanding(true);
    for (auto item : list) w->addTab(item.replace("&","&&"));
    w->setCurrentIndex(index);
    int id = add(w,Kind::Segments);
    if (id) QObject::connect(w,&QTabBar::currentChanged,[id]{post(id);});
    return id;
}
static void setSwatch(QWidget *button,int rgb) {
    QString hex = QColor::fromRgb(rgb).name().toUpper();
    button->setProperty("rgb",rgb);
    button->setAccessibleDescription(hex);
    button->setStyleSheet("background:"+hex+";border-radius:8px;min-width:46px;");
}
static void updateNav(QWidget *widget,Kind kind,int value) {
    widget->setProperty("answer",value);
    if (kind==Kind::Paging) {
        int count = widget->property("count").toInt();
        widget->findChild<QPushButton*>("previous")->setEnabled(value>1);
        widget->findChild<QPushButton*>("next")->setEnabled(value<count);
        widget->findChild<QLabel*>()->setText(QString("%1 of %2").arg(value).arg(count));
    } else {
        for (auto *button:widget->findChildren<QPushButton*>())
            button->setChecked(button->property("index").toInt()==value);
    }
}
class MediaView final : public QWidget {
    QScrollArea *area = new QScrollArea;
    QLabel *picture = new QLabel;
    QLabel *caption = new QLabel;
    QPushButton *back = new QPushButton;
    QPushButton *next = new QPushButton;
    QList<QPixmap> images;
    bool zoomable;
    void render() {
        const auto &image = images.at(zoomable ? 0 : current);
        const auto bounds = area->viewport()->size();
        if (bounds.isEmpty()) return;
        auto size = image.size().scaled(bounds,Qt::KeepAspectRatio);
        if (zoomable) size *= current/100.0;
        picture->resize(size);
        picture->setPixmap(image.scaled(size,Qt::KeepAspectRatio,Qt::SmoothTransformation));
        for (auto *bar:{area->horizontalScrollBar(),area->verticalScrollBar()})
            bar->setValue(bar->maximum()/2);
    }
    void resizeEvent(QResizeEvent *event) override {
        QWidget::resizeEvent(event);
        render();
    }
    void showEvent(QShowEvent *event) override {
        QWidget::showEvent(event);
        render();
    }
public:
    int current = 0;
    int handle = 0;
    MediaView(const QList<QPixmap> &pictures,bool viewer):images(pictures),zoomable(viewer) {
        auto *layout = new QVBoxLayout(this);
        layout->setContentsMargins(0,0,0,0);
        area->setFixedHeight(240);
        area->setFrameShape(QFrame::NoFrame);
        area->setAlignment(Qt::AlignCenter);
        area->setWidget(picture);
        layout->addWidget(area);
        auto *bar = new QHBoxLayout;
        bar->addStretch();
        back->setText(viewer ? "Zoom out" : "Previous");
        next->setText(viewer ? "Zoom in" : "Next");
        bar->addWidget(back);
        bar->addWidget(caption);
        bar->addWidget(next);
        bar->addStretch();
        layout->addLayout(bar);
        for (auto *button:{back,next}) {
            connect(button,&QPushButton::clicked,this,[this,button]{
                const int step = button==back ? -1 : 1;
                const int count = int(images.size());
                int value = zoomable ? qBound(100,current+step*25,300) : (current+step+count)%count;
                if (value==current || !display(value)) return;
                if (style()->styleHint(QStyle::SH_Widget_Animate)) {
                    auto *effect = new QGraphicsOpacityEffect(picture);
                    picture->setGraphicsEffect(effect);
                    auto *fade = new QPropertyAnimation(effect,"opacity",effect);
                    fade->setStartValue(0.5);
                    fade->setEndValue(1.0);
                    fade->setDuration(180);
                    fade->start(QAbstractAnimation::DeleteWhenStopped);
                }
                post(handle);
            });
        }
    }
    bool display(int value) {
        if (zoomable ? (value<100 || value>300) : (value<0 || value>=images.size())) return false;
        current = value;
        caption->setText(zoomable ? QString::number(value)+"%" :
                         QString("%1 of %2").arg(value+1).arg(int(images.size())));
        back->setEnabled(!zoomable || value>100);
        next->setEnabled(!zoomable || value<300);
        render();
        return true;
    }
};
int32_t mer_value(int32_t id) {
    auto [w,k] = get(id);
    if (!w) return -1;
    switch(k) {
        case Kind::Media: return static_cast<MediaView*>(w)->current;
        case Kind::List: return static_cast<QListWidget*>(w)->currentRow();
        case Kind::Color: return w->property("rgb").toInt();
        case Kind::Time: return static_cast<QTimeEdit*>(w)->time().msecsSinceStartOfDay()/60000;
        case Kind::Stepper: return static_cast<QSpinBox*>(w)->value();
        case Kind::Radio: return w->findChild<QButtonGroup*>()->checkedId();
        case Kind::Tree: {
            auto *item = static_cast<QTreeWidget*>(w)->currentItem();
            return item ? item->data(0,Qt::UserRole).toInt() : -1;
        }
        case Kind::Split: return w->property("percent").toInt();
        case Kind::Toggle: case Kind::Check: return static_cast<QCheckBox*>(w)->isChecked();
        case Kind::Slider: return static_cast<QSlider*>(w)->value();
        case Kind::Progress: return static_cast<QProgressBar*>(w)->value();
        case Kind::Combo: {
            auto *combo = static_cast<QComboBox*>(w);
            return combo->findText(combo->currentText());
        }
        case Kind::Grid: {
            auto *grid = static_cast<QTableWidget*>(w);
            return grid->currentItem() ? grid->currentItem()->data(Qt::UserRole).toInt() : -1;
        }
        case Kind::Select: return static_cast<QComboBox*>(w)->currentIndex();
        case Kind::Date: case Kind::Calendar: {
            QDate date = k==Kind::Date ? static_cast<QDateEdit*>(w)->date()
                                       : static_cast<QCalendarWidget*>(w)->selectedDate();
            return date.year()*10000+date.month()*100+date.day();
        }
        case Kind::Accordion: return w->findChild<QToolButton*>()->isChecked();
        case Kind::Loading: return !w->isHidden();
        case Kind::Crumb: case Kind::Paging:
        case Kind::Command:
        case Kind::Modal: return w->property("answer").toInt();
        case Kind::Tabs: return static_cast<QTabWidget*>(w)->currentIndex();
        case Kind::Table: return static_cast<QTableWidget*>(w)->currentRow();
        case Kind::Sidebar: return w->findChild<QListWidget*>()->currentRow();
        case Kind::Segments: return static_cast<QTabBar*>(w)->currentIndex();
        default: return -1;
    }
}
static void refreshTimeline(QListWidget *list) {
    int current = list->currentRow();
    for (int i=0;i<list->count();i++) {
        auto *item = list->item(i);
        QChar mark(i<current ? 0x2713 : (i==current ? 0x25cf : 0x25cb));
        item->setText(QString(mark)+"   "+item->data(Qt::UserRole).toString());
    }
}
int32_t mer_set_value(int32_t id,int32_t value) {
    auto [w,k] = get(id);
    if (!w || value<0) return 0;
    QSignalBlocker guard(w);
    switch(k) {
        case Kind::Media: return static_cast<MediaView*>(w)->display(value);
        case Kind::List: {
            auto *list = static_cast<QListWidget*>(w);
            if (value>=list->count()) return 0;
            list->setCurrentRow(value);
            if (list->property("timeline").toBool()) refreshTimeline(list);
            break;
        }
        case Kind::Crumb: case Kind::Paging: {
            int count = w->property("count").toInt();
            if (k==Kind::Paging ? (value<1 || value>count) : value>=count) return 0;
            updateNav(w,k,value); break;
        }
        case Kind::Loading:
            if (value>1) return 0;
            w->setVisible(value!=0); break;
        case Kind::Color:
            if (value>0xffffff) return 0;
            setSwatch(w,value); break;
        case Kind::Time:
            if (value>=1440) return 0;
            static_cast<QTimeEdit*>(w)->setTime(QTime(value/60,value%60)); break;
        case Kind::Stepper: {
            auto *step = static_cast<QSpinBox*>(w);
            if (value<step->minimum() || value>step->maximum()) return 0;
            step->setValue(value); break;
        }
        case Kind::Radio: {
            auto *button = w->findChild<QButtonGroup*>()->button(value);
            if (!button) return 0;
            button->setChecked(true); break;
        }
        case Kind::Tree: {
            auto *tree = static_cast<QTreeWidget*>(w);
            for (QTreeWidgetItemIterator it(tree); *it; ++it) {
                if ((*it)->data(0,Qt::UserRole).toInt()!=value) continue;
                for (auto *parent=(*it)->parent();parent;parent=parent->parent()) parent->setExpanded(true);
                tree->setCurrentItem(*it);
                tree->scrollToItem(*it);
                return 1;
            }
            return 0;
        }
        case Kind::Split:
            if (value<15 || value>85) return 0;
            w->setProperty("percent",value);
            static_cast<QSplitter*>(w)->setSizes({value*100,(100-value)*100}); break;
        case Kind::Toggle: case Kind::Check:
            if (value>1) return 0;
            static_cast<QCheckBox*>(w)->setChecked(value); break;
        case Kind::Slider:
            if (value>100) return 0;
            static_cast<QSlider*>(w)->setValue(value); break;
        case Kind::Progress:
            if (value>100) return 0;
            static_cast<QProgressBar*>(w)->setValue(value); break;
        case Kind::Grid: {
            auto *grid = static_cast<QTableWidget*>(w);
            for (int row=0;row<grid->rowCount();row++) {
                if (grid->item(row,0)->data(Qt::UserRole).toInt()!=value) continue;
                grid->setCurrentCell(row,0);
                return 1;
            }
            return 0;
        }
        case Kind::Combo:
        case Kind::Select:
            if (value>=static_cast<QComboBox*>(w)->count()) return 0;
            static_cast<QComboBox*>(w)->setCurrentIndex(value); break;
        case Kind::Date: case Kind::Calendar: {
            QDate date(value/10000,value/100%100,value%100);
            if (!date.isValid() || value<19000101 || value>99991231) return 0;
            if (k==Kind::Date) static_cast<QDateEdit*>(w)->setDate(date);
            else static_cast<QCalendarWidget*>(w)->setSelectedDate(date);
            break;
        }
        case Kind::Accordion:
            if (value>1) return 0;
            w->findChild<QToolButton*>()->setChecked(value!=0); break;
        case Kind::Tabs:
            if (value>=static_cast<QTabWidget*>(w)->count()) return 0;
            static_cast<QTabWidget*>(w)->setCurrentIndex(value); break;
        case Kind::Table:
            if (value>=static_cast<QTableWidget*>(w)->rowCount()) return 0;
            static_cast<QTableWidget*>(w)->setCurrentCell(value,0); break;
        case Kind::Sidebar:
            if (value>=w->findChild<QListWidget*>()->count()) return 0;
            w->findChild<QListWidget*>()->setCurrentRow(value); break;
        case Kind::Segments:
            if (value>=static_cast<QTabBar*>(w)->count()) return 0;
            static_cast<QTabBar*>(w)->setCurrentIndex(value); break;
        default: return 0;
    }
    return 1;
}
int32_t mer_checked(int32_t id) {
    auto k = get(id).kind;
    return (k==Kind::Toggle || k==Kind::Check) && mer_value(id)==1;
}
int32_t mer_set_progress(int32_t id,int32_t percent) {
    return get(id).kind==Kind::Progress && mer_set_value(id,percent);
}
int32_t mer_set_text(int32_t id,const char *text) {
    auto [w,k] = get(id);
    if (!w || !text) return 0;
    auto s = QString::fromUtf8(text);
    if (k==Kind::Status) { w->findChild<QLabel*>("message")->setText(s); return 1; }
    if (k==Kind::Tags) return static_cast<TagEditor*>(w)->setTags(s);
    if (k==Kind::Combo) static_cast<QComboBox*>(w)->setEditText(s);
    else if (k==Kind::Text) static_cast<QLabel*>(w)->setText(s);
    else if (k==Kind::Field) static_cast<QLineEdit*>(w)->setText(s);
    else if (k==Kind::Button || k==Kind::Check) static_cast<QAbstractButton*>(w)->setText(s.replace("&","&&"));
    else return 0;
    return 1;
}
int32_t mer_read(int32_t id,char *out,size_t cap) {
    auto [w,k] = get(id);
    if (!w) return -1;
    QByteArray data;
    if (k==Kind::File) data = w->property("path").toString().toUtf8();
    else if (k==Kind::Tags) data = static_cast<TagEditor*>(w)->tags.join('|').toUtf8();
    else if (k==Kind::Combo) data = static_cast<QComboBox*>(w)->currentText().toUtf8();
    else if (k==Kind::Field) data = static_cast<QLineEdit*>(w)->text().toUtf8();
    else return -1;
    if (out && cap>size_t(data.size())) std::memcpy(out,data.constData(),data.size()+1);
    return int32_t(data.size());
}
int32_t mer_enable(int32_t id,int32_t enabled) {
    auto [w,k] = get(id);
    if (!w || k==Kind::Status || k==Kind::Text || k==Kind::Loading || k==Kind::Progress || k==Kind::Rule) return 0;
    w->setEnabled(enabled!=0);
    return 1;
}
int32_t mer_next() {
    if (!ui) return 0;
    if (!ui->shown) {
        ui->shown = true;
        ui->window.ensurePolished();
        ui->window.resize(496,qMin(ui->stack->sizeHint().height()+8,
            ui->window.screen()->availableGeometry().height()-96));
        ui->window.show();
    }
    while (ui->window.isVisible() && ui->events.isEmpty()) {
        ui->loop.exec();
    }
    return ui->window.isVisible() ? ui->events.dequeue() : 0;
}
void mer_close() {
    // Qt platform plugins must be released while the GUI thread and its TLS are alive.
    ui.reset();
    owned.reset();
}

namespace {
QLabel *copyLabel(const char *text, const char *role) {
    auto *result = new QLabel(QString::fromUtf8(text));
    result->setTextFormat(Qt::PlainText);
    result->setProperty("role",role);
    result->setWordWrap(true);
    return result;
}

QFrame *panel() {
    auto *frame = new QFrame;
    frame->setProperty("panel",true);
    return frame;
}

QVBoxLayout *column() {
    auto *box = new QVBoxLayout;
    box->setContentsMargins(16,14,16,14);
    box->setSpacing(6);
    return box;
}

void toneStyle(QWidget *w, int tone, bool pill) {
    const char *colors[] = {"38,125,244","22,170,105","229,143,17","230,66,67"};
    const QString style = QString("background:rgba(%1,32);border:1px solid rgba(%1,86);").arg(colors[tone]);
    w->setStyleSheet(pill ? "QLabel{"+style+"border-radius:12px;padding:3px 10px;font-size:12px;font-weight:600;}"
                           : "QFrame[panel=true]{"+style+"border-radius:12px;}");
}
}

int32_t mer_card(const char *title, const char *subtitle, int32_t style) {
    if (!ui || ui->card || !title || !subtitle || style<0 || style>2) return 0;
    auto *w = panel();
    w->setProperty("variant",style==1?"tinted":style==2?"outline":"surface");
    auto *box = column();
    w->setLayout(box);
    box->addWidget(copyLabel(title,"title"));
    if (*subtitle) box->addWidget(copyLabel(subtitle,"caption"));
    box->addSpacing(4);
    int id = add(w,Kind::Rule);
    if (id) ui->card = box;
    return id;
}
int32_t mer_end_card() {
    if (!ui || !ui->card) return 0;
    ui->card = nullptr;
    return 1;
}
int32_t mer_badge(const char *text,int32_t tone) {
    if (!ui || !text || tone<0 || tone>3) return 0;
    auto *row = new QWidget;
    auto *line = new QHBoxLayout(row);
    line->setContentsMargins(0,0,0,0);
    auto *badge = copyLabel(text,"badge");
    badge->setWordWrap(false);
    toneStyle(badge,tone,true);
    line->addWidget(badge);
    line->addStretch();
    return add(row,Kind::Rule);
}
int32_t mer_banner(const char *title,const char *message,int32_t tone) {
    if (!ui || !title || !message || tone<0 || tone>3) return 0;
    auto *w = panel();
    toneStyle(w,tone,false);
    auto *box = column();
    w->setLayout(box);
    box->addWidget(copyLabel(title,"title"));
    box->addWidget(copyLabel(message,"caption"));
    return add(w,Kind::Rule);
}
int32_t mer_stat(const char *title,const char *amount,const char *detail) {
    if (!ui || !title || !amount || !detail) return 0;
    auto *w = panel();
    auto *box = column();
    w->setLayout(box);
    box->addWidget(copyLabel(title,"caption"));
    box->addWidget(copyLabel(amount,"amount"));
    box->addWidget(copyLabel(detail,"caption"));
    return add(w,Kind::Rule);
}
int32_t mer_profile(const char *initials,const char *name,const char *detail) {
    if (!ui || !initials || !name || !detail) return 0;
    auto *row = new QWidget;
    auto *line = new QHBoxLayout(row);
    line->setContentsMargins(0,0,0,0);
    line->setSpacing(12);
    auto *avatar = copyLabel(initials,"avatar");
    avatar->setFixedSize(42,42);
    avatar->setAlignment(Qt::AlignCenter);
    line->addWidget(avatar);
    auto *box = new QVBoxLayout;
    box->setSpacing(2);
    box->addWidget(copyLabel(name,"title"));
    box->addWidget(copyLabel(detail,"caption"));
    line->addLayout(box,1);
    return add(row,Kind::Rule);
}
int32_t mer_detail(const char *title,const char *content) {
    if (!ui || !title || !content) return 0;
    auto *row = new QWidget;
    auto *line = new QHBoxLayout(row);
    line->setContentsMargins(0,4,0,4);
    line->addWidget(copyLabel(title,"caption"),1);
    auto *value = copyLabel(content,"value");
    value->setAlignment(Qt::AlignRight|Qt::AlignVCenter);
    line->addWidget(value,2);
    return add(row,Kind::Rule);
}

int32_t mer_modal(const char *trigger,const char *title,const char *message,const char *confirm) {
    if (!ui || !trigger || !title || !message || !confirm) return 0;
    auto *w = new QPushButton(QString::fromUtf8(trigger).replace("&","&&"));
    w->setProperty("role","primary");
    w->setProperty("answer",-1);
    int id = add(w,Kind::Modal);
    if (!id) return 0;
    QObject::connect(w,&QPushButton::clicked,w,[w,id,heading=QString::fromUtf8(title),
            body=QString::fromUtf8(message),ok=QString::fromUtf8(confirm).replace("&","&&")] {
        QMessageBox box(&ui->window);
        box.setTextFormat(Qt::PlainText);
        box.setWindowTitle(heading);
        box.setText(body);
        auto *accept = box.addButton(ok,QMessageBox::AcceptRole);
        box.addButton(QMessageBox::Cancel);
        box.setDefaultButton(accept);
        box.exec();
        w->setProperty("answer",box.clickedButton()==accept ? 1 : 0);
        post(id);
    });
    return id;
}
int32_t mer_toast(const char *trigger,const char *message) {
    if (!message) return 0;
    int id = button(trigger,true);
    if (!id) return 0;
    auto *w = static_cast<QPushButton*>(get(id).widget);
    QObject::connect(w,&QPushButton::clicked,w,[body=QString::fromUtf8(message)] {
        if (ui->toast) delete ui->toast.data();
        auto *note = new QLabel(body,&ui->window);
        ui->toast = note;
        note->setTextFormat(Qt::PlainText);
        note->setStyleSheet("background:#28282d;color:white;border-radius:15px;padding:8px 16px;");
        note->setMaximumWidth(ui->window.width()-24);
        note->adjustSize();
        note->move((ui->window.width()-note->width())/2,ui->window.height()-note->height()-14);
        note->show();
        QTimer::singleShot(2000,note,&QObject::deleteLater);
    });
    return id;
}
int32_t mer_tooltip(int32_t handle,const char *message) {
    auto *w = get(handle).widget;
    if (!w || !message) return 0;
    w->setToolTip(Qt::convertFromPlainText(QString::fromUtf8(message)));
    return 1;
}
int32_t mer_tabs(const char *items,const char *pages,int32_t index) {
    auto labels = choices(items), bodies = choices(pages);
    if (!ui || index<0 || index>=labels.size() || bodies.size()!=labels.size()) return 0;
    auto *tabs = new QTabWidget;
    for (int i=0;i<labels.size();i++) {
        auto *body = new QLabel(bodies[i]);
        body->setTextFormat(Qt::PlainText);
        body->setAlignment(Qt::AlignCenter);
        body->setWordWrap(true);
        body->setMinimumHeight(70);
        tabs->addTab(body,labels[i].replace("&","&&"));
    }
    tabs->setCurrentIndex(index);
    int id = add(tabs,Kind::Tabs);
    if (id) QObject::connect(tabs,&QTabWidget::currentChanged,[id]{post(id);});
    return id;
}
int32_t mer_sidebar(const char *items,const char *pages,int32_t index) {
    auto labels = choices(items), bodies = choices(pages);
    if (!ui || index<0 || index>=labels.size() || bodies.size()!=labels.size()) return 0;
    auto *panel = new QFrame;
    panel->setProperty("panel",true);
    auto *layout = new QHBoxLayout(panel);
    auto *list = new QListWidget;
    list->addItems(labels);
    list->setFixedWidth(145);
    list->setFixedHeight(qMin(230,int(labels.size())*34+12));
    list->setCurrentRow(index);
    auto *page = new QLabel(bodies[index]);
    page->setTextFormat(Qt::PlainText);
    page->setWordWrap(true);
    layout->addWidget(list);
    layout->addWidget(page,1);
    int id = add(panel,Kind::Sidebar);
    if (id) QObject::connect(list,&QListWidget::currentRowChanged,panel,[=](int row){
        if (row<0) return;
        page->setText(bodies[row]);
        if (!panel->signalsBlocked()) post(id);
    });
    return id;
}
class GridItem final : public QTableWidgetItem {
public:
    using QTableWidgetItem::QTableWidgetItem;
    bool operator<(const QTableWidgetItem &other) const override {
        QCollator collator;
        collator.setNumericMode(true);
        collator.setCaseSensitivity(Qt::CaseInsensitive);
        return collator.compare(text(),other.text())<0;
    }
};
static int buildTable(const char *headers,const char *rows,int32_t index,bool sortable) {
    auto titles = choices(headers);
    if (!ui || !rows || titles.isEmpty()) return 0;
    auto data = QString::fromUtf8(rows).split('\n');
    if (index<0 || index>=data.size()) return 0;
    for (const auto &line:data)
        if (line.isEmpty() || line.count('|')+1!=titles.size()) return 0;
    auto *table = new QTableWidget(int(data.size()),int(titles.size()));
    table->setHorizontalHeaderLabels(titles);
    table->horizontalHeader()->setSectionResizeMode(QHeaderView::Stretch);
    table->verticalHeader()->hide();
    table->setShowGrid(sortable);
    table->setAlternatingRowColors(true);
    table->setSelectionMode(QAbstractItemView::SingleSelection);
    table->setSelectionBehavior(QAbstractItemView::SelectRows);
    table->setEditTriggers(QAbstractItemView::NoEditTriggers);
    table->setFixedHeight(qMin(230,38+table->verticalHeader()->length()));
    for (int r=0;r<data.size();r++) {
        const auto cells = data[r].split('|');
        for (int c=0;c<cells.size();c++) {
            auto *cell = new GridItem(cells[c]);
            cell->setData(Qt::UserRole,r);
            table->setItem(r,c,cell);
        }
    }
    table->setCurrentCell(index,0);
    if (sortable) {
        table->horizontalHeader()->setSortIndicator(-1,Qt::AscendingOrder);
        table->setSortingEnabled(true);
    }
    int id = add(table,sortable ? Kind::Grid : Kind::Table);
    if (id) QObject::connect(table,&QTableWidget::currentCellChanged,[id](int row,int,int previous,int){
        if (row>=0 && row!=previous) post(id);
    });
    return id;
}

static int dateControl(const char *title,int value) {
    QDate date(value/10000,value/100%100,value%100);
    if (!ui || !date.isValid() || value<19000101 || value>99991231) return 0;
    if (title) {
        auto *edit = new QDateEdit(date);
        edit->setDateRange(QDate(1900,1,1),QDate(9999,12,31));
        edit->setCalendarPopup(true);
        edit->setKeyboardTracking(false);
        int id = add(edit,Kind::Date,title);
        if (id) QObject::connect(edit,&QDateEdit::dateChanged,[id]{post(id);});
        return id;
    }
    auto *calendar = new QCalendarWidget;
    calendar->setDateRange(QDate(1900,1,1),QDate(9999,12,31));
    calendar->setVerticalHeaderFormat(QCalendarWidget::NoVerticalHeader);
    calendar->setSelectedDate(date);
    int id = add(calendar,Kind::Calendar);
    if (id) QObject::connect(calendar,&QCalendarWidget::selectionChanged,[id]{post(id);});
    return id;
}
int32_t mer_date_picker(const char *title,int32_t date) { return title ? dateControl(title,date) : 0; }
int32_t mer_calendar(int32_t date) { return dateControl(nullptr,date); }

static int commands(const char *trigger,const char *items) {
    auto labels = choices(items);
    if (!ui || labels.isEmpty()) return 0;
    auto *button = trigger ? new QPushButton(QString::fromUtf8(trigger).replace("&","&&")) : nullptr;
    auto *bar = trigger ? nullptr : new QToolBar;
    QWidget *widget = button ? static_cast<QWidget*>(button) : bar;
    widget->setProperty("answer",-1);
    int id = add(widget,Kind::Command);
    if (!id) return 0;
    QMenu *menu = nullptr;
    if (button) {
        menu = new QMenu(button);
        button->setMenu(menu);
        button->setContextMenuPolicy(Qt::CustomContextMenu);
        QObject::connect(button,&QWidget::customContextMenuRequested,menu,[=](QPoint point){
            menu->popup(button->mapToGlobal(point));
        });
    }
    for (int i=0;i<labels.size();i++) {
        auto *action = new QAction(labels[i].replace("&","&&"),widget);
        if (menu) menu->addAction(action);
        else bar->addAction(action);
        QObject::connect(action,&QAction::triggered,widget,[=]{
            widget->setProperty("answer",i);
            post(id);
        });
    }
    return id;
}
int32_t mer_context_menu(const char *trigger,const char *items) { return trigger ? commands(trigger,items) : 0; }
int32_t mer_toolbar(const char *items) { return commands(nullptr,items); }

int32_t mer_popover(const char *trigger,const char *title,const char *message) {
    if (!ui || !title || !message) return 0;
    int id = button(trigger,false);
    if (!id) return 0;
    auto *w = static_cast<QPushButton*>(get(id).widget);
    auto *pop = new QFrame(w,Qt::Popup);
    pop->setProperty("panel",true);
    auto *layout = new QVBoxLayout(pop);
    auto *heading = new QLabel(QString::fromUtf8(title));
    heading->setTextFormat(Qt::PlainText);
    heading->setProperty("role","title");
    auto *body = new QLabel(QString::fromUtf8(message));
    body->setTextFormat(Qt::PlainText);
    body->setWordWrap(true);
    layout->addWidget(heading);
    layout->addWidget(body);
    pop->setFixedWidth(264);
    QObject::connect(w,&QPushButton::clicked,pop,[=]{
        pop->adjustSize();
        QPoint pos = w->mapToGlobal(QPoint((w->width()-pop->width())/2,w->height()));
        if (pos.y()+pop->height()>w->screen()->availableGeometry().bottom())
            pos.ry() -= w->height()+pop->height();
        pop->move(pos);
        pop->show();
    });
    return id;
}
int32_t mer_accordion(const char *title,const char *message,int32_t expanded) {
    if (!ui || !title || !message || expanded<0 || expanded>1) return 0;
    auto *panel = new QFrame;
    panel->setProperty("panel",true);
    auto *layout = new QVBoxLayout(panel);
    auto *header = new QToolButton;
    header->setToolButtonStyle(Qt::ToolButtonTextBesideIcon);
    header->setText(QString::fromUtf8(title).replace("&","&&"));
    header->setCheckable(true);
    header->setAutoRaise(true);
    auto *body = new QLabel(QString::fromUtf8(message));
    body->setTextFormat(Qt::PlainText);
    body->setWordWrap(true);
    layout->addWidget(header);
    layout->addWidget(body);
    int id = add(panel,Kind::Accordion);
    if (!id) return 0;
    auto update = [=](bool open){
        header->setArrowType(open ? Qt::DownArrow : Qt::RightArrow);
        body->setVisible(open);
    };
    header->setChecked(expanded!=0);
    update(expanded!=0);
    QObject::connect(header,&QToolButton::toggled,panel,update);
    QObject::connect(header,&QToolButton::clicked,[id]{post(id);});
    return id;
}

int32_t mer_color_picker(const char *title,int32_t rgb) {
    if (!ui || !title || rgb<0 || rgb>0xffffff) return 0;
    auto *well = new QPushButton;
    setSwatch(well,rgb);
    int id = add(well,Kind::Color,title);
    if (id) QObject::connect(well,&QPushButton::clicked,well,[=]{
        QColor color = QColorDialog::getColor(QColor::fromRgb(mer_value(id)),well,well->accessibleName());
        if (!color.isValid()) return;
        setSwatch(well,int(color.rgb()&0xffffff));
        post(id);
    });
    return id;
}
int32_t mer_time_picker(const char *title,int32_t minutes) {
    if (!ui || !title || minutes<0 || minutes>=1440) return 0;
    auto *edit = new QTimeEdit(QTime(minutes/60,minutes%60));
    edit->setDisplayFormat("HH:mm");
    int id = add(edit,Kind::Time,title);
    if (id) QObject::connect(edit,&QTimeEdit::timeChanged,[id]{post(id);});
    return id;
}
int32_t mer_stepper(const char *title,int32_t minimum,int32_t maximum,int32_t value) {
    if (!ui || !title || minimum<0 || value<minimum || value>maximum) return 0;
    auto *step = new QSpinBox;
    step->setRange(minimum,maximum);
    step->setValue(value);
    int id = add(step,Kind::Stepper,title);
    if (id) QObject::connect(step,&QSpinBox::valueChanged,[id]{post(id);});
    return id;
}
int32_t mer_radio_group(const char *items,int32_t index) {
    auto labels = choices(items);
    if (!ui || index<0 || index>=labels.size()) return 0;
    auto *panel = new QFrame;
    panel->setProperty("panel",true);
    auto *group = new QButtonGroup(panel);
    auto *layout = new QVBoxLayout(panel);
    for (int i=0;i<labels.size();i++) {
        auto *radio = new QRadioButton(labels[i].replace("&","&&"));
        group->addButton(radio,i);
        layout->addWidget(radio);
    }
    group->button(index)->setChecked(true);
    int id = add(panel,Kind::Radio);
    if (id) QObject::connect(group,&QButtonGroup::idClicked,[id]{post(id);});
    return id;
}
int32_t mer_tree_view(const char *paths,int32_t index) {
    auto list = choices(paths);
    if (!ui || index<0 || index>=list.size()) return 0;
    auto tree = std::make_unique<QTreeWidget>();
    tree->setHeaderHidden(true);
    tree->setAnimated(QApplication::isEffectEnabled(Qt::UI_AnimateCombo));
    QHash<QString,QTreeWidgetItem*> nodes;
    nodes.insert(QString(),tree->invisibleRootItem());
    for (int i=0;i<list.size();i++) {
        const auto &path = list[i];
        auto slash = path.lastIndexOf('/');
        auto *parent = nodes.value(slash<0 ? QString() : path.left(slash));
        if (!parent || nodes.contains(path) || path.startsWith('/') || path.endsWith('/')) return 0;
        auto *node = new QTreeWidgetItem(parent);
        node->setText(0,path.mid(slash+1));
        node->setData(0,Qt::UserRole,i);
        nodes.insert(path,node);
    }
    auto *widget = tree.release();
    int id = add(widget,Kind::Tree);
    if (id) {
        mer_set_value(id,index);
        QObject::connect(widget,&QTreeWidget::currentItemChanged,[id]{post(id);});
    }
    return id;
}

class MerSplitter final : public QSplitter {
public:
    void resizeEvent(QResizeEvent *event) override {
        const int minimum = qMax(0,qRound((event->size().width()-handleWidth())*.15));
        for (int i=0;i<count();i++) widget(i)->setMinimumWidth(minimum);
        QSplitter::resizeEvent(event);
    }
};
int32_t mer_split_view(const char *left,const char *right,int32_t percent) {
    if (!ui || !left || !right || percent<15 || percent>85) return 0;
    auto *split = new MerSplitter;
    split->setChildrenCollapsible(false);
    split->setHandleWidth(7);
    split->setFixedHeight(116);
    for (auto text:{left,right}) {
        auto *pane = new QLabel(QString::fromUtf8(text));
        pane->setTextFormat(Qt::PlainText);
        pane->setWordWrap(true);
        pane->setAlignment(Qt::AlignLeft|Qt::AlignTop);
        pane->setMargin(12);
        pane->setSizePolicy(QSizePolicy::Ignored,QSizePolicy::Preferred);
        split->addWidget(pane);
    }
    int id = add(split,Kind::Split);
    if (id) {
        mer_set_value(id,percent);
        QObject::connect(split,&QSplitter::splitterMoved,split,[=]{
            auto sizes = split->sizes();
            int total = sizes[0]+sizes[1];
            if (!total) return;
            int value = qBound(15,qRound(100.0*sizes[0]/total),85);
            if (value==mer_value(id)) return;
            split->setProperty("percent",value);
            post(id);
        });
    }
    return id;
}

class PaletteSearch final : public QLineEdit {
public:
    QListWidget *results = nullptr;
    void keyPressEvent(QKeyEvent *event) override {
        if (event->key()==Qt::Key_Down || event->key()==Qt::Key_Up) {
            int count = results->count();
            int delta = event->key()==Qt::Key_Down ? 1 : -1;
            if (count) results->setCurrentRow((results->currentRow()+count+delta)%count);
            return;
        }
        QLineEdit::keyPressEvent(event);
    }
};
int32_t mer_command_palette(const char *trigger,const char *items) {
    auto labels = choices(items);
    if (!ui || !trigger || labels.isEmpty()) return 0;
    auto *button = new QPushButton(QString::fromUtf8(trigger).replace("&","&&"));
    button->setProperty("answer",-1);
    button->setShortcut(QKeySequence("Ctrl+K"));
    int id = add(button,Kind::Command);
    if (!id) return 0;
    QObject::connect(button,&QPushButton::clicked,button,[=]{
        QDialog dialog(&ui->window);
        dialog.setWindowTitle("Command Palette");
        dialog.resize(390,270);
        auto *layout = new QVBoxLayout(&dialog);
        auto *search = new PaletteSearch;
        search->setPlaceholderText("Search commands");
        auto *results = new QListWidget;
        search->results = results;
        layout->addWidget(search);
        layout->addWidget(results);
        auto filter = [=](const QString &query){
            results->clear();
            for (int i=0;i<labels.size();i++) {
                if (!labels[i].contains(query,Qt::CaseInsensitive)) continue;
                auto *row = new QListWidgetItem(labels[i],results);
                row->setData(Qt::UserRole,i);
            }
            if (results->count()) results->setCurrentRow(0);
        };
        filter(QString());
        QObject::connect(search,&QLineEdit::textChanged,&dialog,filter);
        QObject::connect(search,&QLineEdit::returnPressed,&dialog,[&]{
            if (results->currentItem()) dialog.accept();
        });
        QObject::connect(results,&QListWidget::itemClicked,&dialog,&QDialog::accept);
        QObject::connect(results,&QListWidget::itemActivated,&dialog,&QDialog::accept);
        if (dialog.exec()!=QDialog::Accepted || !results->currentItem()) return;
        button->setProperty("answer",results->currentItem()->data(Qt::UserRole));
        post(id);
    });
    return id;
}
int32_t mer_file_picker(const char *trigger) {
    if (!ui || !trigger) return 0;
    auto *button = new QPushButton(QString::fromUtf8(trigger).replace("&","&&"));
    int id = add(button,Kind::File);
    if (id) QObject::connect(button,&QPushButton::clicked,button,[=]{
        auto path = QFileDialog::getOpenFileName(&ui->window,"Choose a file");
        if (path.isEmpty()) return;
        button->setProperty("path",path);
        button->setText(button->fontMetrics().elidedText(QFileInfo(path).fileName(),Qt::ElideMiddle,310).replace("&","&&"));
        post(id);
    });
    return id;
}
int32_t mer_breadcrumb(const char *items,int32_t index) {
    auto labels = choices(items);
    if (!ui || index<0 || index>=labels.size()) return 0;
    auto *panel = new QWidget;
    auto *layout = new QHBoxLayout(panel);
    panel->setProperty("count",int(labels.size()));
    int id = add(panel,Kind::Crumb);
    if (!id) return 0;
    for (int i=0;i<labels.size();i++) {
        if (i) layout->addWidget(new QLabel(QString(QChar(0x203a))));
        auto *button = new QPushButton(labels[i].replace("&","&&"));
        button->setProperty("index",i);
        button->setProperty("crumb",true);
        button->setCheckable(true);
        layout->addWidget(button);
        QObject::connect(button,&QPushButton::clicked,panel,[=]{
            bool changed = mer_value(id)!=i;
            updateNav(panel,Kind::Crumb,i);
            if (changed) post(id);
        });
    }
    layout->addStretch();
    updateNav(panel,Kind::Crumb,index);
    return id;
}
int32_t mer_pagination(int32_t pages,int32_t page) {
    if (!ui || page<1 || page>pages) return 0;
    auto *panel = new QWidget;
    auto *layout = new QHBoxLayout(panel);
    panel->setProperty("count",pages);
    int id = add(panel,Kind::Paging);
    if (!id) return 0;
    for (int delta:{-1,1}) {
        if (delta==1) {
            auto *label = new QLabel;
            label->setAlignment(Qt::AlignCenter);
            layout->addWidget(label,1);
        }
        auto *button = new QPushButton(delta<0 ? "Previous" : "Next");
        button->setObjectName(delta<0 ? "previous" : "next");
        layout->addWidget(button);
        QObject::connect(button,&QPushButton::clicked,panel,[=]{
            if (mer_set_value(id,mer_value(id)+delta)) post(id);
        });
    }
    updateNav(panel,Kind::Paging,page);
    return id;
}
class LoadingView final : public QWidget {
    int lines;
    QString title;
    QTimer timer;
    int frame = 0;
public:
    LoadingView(int count,QString text):lines(count),title(text) {
        setFixedHeight(lines ? lines*21 : 28);
        setAccessibleName(lines ? QStringLiteral("Loading") : title);
        QObject::connect(&timer,&QTimer::timeout,this,[this]{frame=(frame+1)%36;update();});
    }
    void showEvent(QShowEvent *) override {
        if (style()->styleHint(QStyle::SH_Widget_Animate)) timer.start(40);
    }
    void hideEvent(QHideEvent *) override { timer.stop(); }
    void paintEvent(QPaintEvent *) override {
        QPainter painter(this);
        painter.setRenderHint(QPainter::Antialiasing);
        auto color = palette().color(QPalette::WindowText);
        if (!lines) {
            painter.setPen(QPen(color,2.5,Qt::SolidLine,Qt::RoundCap));
            painter.drawArc(3,4,19,19,-frame*160,16*270);
            painter.setPen(color);
            painter.drawText(rect().adjusted(32,0,0,0),Qt::AlignVCenter|Qt::AlignLeft,title);
            return;
        }
        color.setAlpha(25+qAbs(18-frame)*2);
        painter.setBrush(color);
        painter.setPen(Qt::NoPen);
        for (int i=0;i<lines;i++)
            painter.drawRoundedRect(QRectF(0,21*i+4,width()*(i==0 ? .62 : (i%2 ? 1 : .81)),12),6,6);
    }
};
static int loading(int lines,QString text,int active) {
    if (!ui || active<0 || active>1) return 0;
    auto *view = new LoadingView(lines,text);
    int id = add(view,Kind::Loading);
    if (id) view->setVisible(active!=0);
    return id;
}
int32_t mer_skeleton(int32_t lines,int32_t active) {
    return lines>=1 && lines<=12 ? loading(lines,QString(),active) : 0;
}
int32_t mer_spinner(const char *title,int32_t active) {
    return title ? loading(0,QString::fromUtf8(title),active) : 0;
}

int32_t mer_table(const char *headers,const char *rows,int32_t index) {
    return buildTable(headers,rows,index,false);
}
int32_t mer_data_grid(const char *headers,const char *rows,int32_t index) {
    return buildTable(headers,rows,index,true);
}
int32_t mer_avatar(const char *initials,int32_t tone) {
    if (!ui || !initials || !*initials || tone<0 || tone>3) return 0;
    const char *colors[] = {"#2462ce","#10735c","#a35508","#bf364c"};
    auto *row = new QWidget;
    auto *line = new QHBoxLayout(row);
    line->setContentsMargins(0,0,0,0);
    auto *avatar = copyLabel(initials,"avatar");
    avatar->setFixedSize(52,52);
    avatar->setAlignment(Qt::AlignCenter);
    avatar->setStyleSheet(QString("background:%1;border-radius:26px;color:white;font-size:17px;").arg(colors[tone]));
    line->addWidget(avatar);
    line->addStretch();
    return add(row,Kind::Rule);
}
int32_t mer_tag_input(const char *placeholder,const char *tags) {
    if (!ui || !placeholder || !tags) return 0;
    auto *editor = new TagEditor(QString::fromUtf8(placeholder));
    if (!editor->setTags(QString::fromUtf8(tags))) { delete editor; return 0; }
    int id = add(editor,Kind::Tags);
    if (id) editor->handle = id;
    return id;
}
int32_t mer_combobox(const char *title,const char *items,int32_t index) {
    auto labels = choices(items);
    if (!ui || !title || index<0 || index>=labels.size()) return 0;
    auto *box = new QComboBox;
    box->setEditable(true);
    box->setInsertPolicy(QComboBox::NoInsert);
    box->addItems(labels);
    box->setCurrentIndex(index);
    box->completer()->setFilterMode(Qt::MatchContains);
    box->completer()->setCompletionMode(QCompleter::PopupCompletion);
    int id = add(box,Kind::Combo,title);
    if (id) {
        QObject::connect(box,&QComboBox::activated,[id]{post(id);});
        QObject::connect(box->lineEdit(),&QLineEdit::returnPressed,box,[id,box]{
            if (box->findText(box->currentText())<0) post(id);
        });
    }
    return id;
}
static int overlay(const char *trigger,const char *title,const char *items,bool notifications) {
    auto labels = choices(items);
    if (!ui || !trigger || !title || labels.isEmpty()) return 0;
    auto *button = new QPushButton(QString::fromUtf8(trigger).replace("&","&&"));
    button->setProperty("answer",-1);
    int id = add(button,Kind::Command);
    if (!id) return 0;
    ui->window.setMinimumHeight(310);
    QObject::connect(button,&QPushButton::clicked,button,
        [=,heading=QString::fromUtf8(title),read=QSet<int>{}]() mutable {
        QDialog panel(&ui->window,Qt::Popup|Qt::FramelessWindowHint);
        panel.setAccessibleName(heading);
        auto *layout = new QVBoxLayout(&panel);
        auto *header = new QHBoxLayout;
        auto *caption = new QLabel(heading);
        caption->setTextFormat(Qt::PlainText);
        caption->setProperty("role","title");
        header->addWidget(caption,1);
        auto *close = new QPushButton("Close");
        close->setAutoDefault(false);
        header->addWidget(close);
        QObject::connect(close,&QPushButton::clicked,&panel,&QDialog::reject);
        layout->addLayout(header);
        auto *list = new QListWidget;
        for (int i=0;i<labels.size();i++) {
            QString prefix = notifications && !read.contains(i) ? QString(QChar(0x25cf))+"  " : QString();
            list->addItem(prefix+labels[i]);
        }
        layout->addWidget(list);
        list->setCurrentRow(0);
        list->setFocus();
        QObject::connect(list,&QListWidget::itemClicked,&panel,&QDialog::accept);
        QObject::connect(list,&QListWidget::itemActivated,&panel,&QDialog::accept);
        panel.resize(310,ui->window.height());
        QPoint end = ui->window.mapToGlobal(QPoint(ui->window.width()-panel.width(),0));
        panel.move(end);
        QPropertyAnimation motion(&panel,"pos");
        if (panel.style()->styleHint(QStyle::SH_Widget_Animate)) {
            motion.setStartValue(end+QPoint(64,0));
            motion.setEndValue(end);
            motion.setDuration(180);
            motion.setEasingCurve(QEasingCurve::OutCubic);
            motion.start();
        }
        if (panel.exec()!=QDialog::Accepted || list->currentRow()<0) return;
        int row = list->currentRow();
        if (notifications) read.insert(row);
        button->setProperty("answer",row);
        post(id);
    });
    return id;
}
int32_t mer_notification_center(const char *trigger,const char *items) {
    return overlay(trigger,"Notifications",items,true);
}
int32_t mer_drawer(const char *trigger,const char *title,const char *items) {
    return overlay(trigger,title,items,false);
}

int32_t mer_menu_bar(const char *menus) {
    if (!ui || !menus) return 0;
    auto bar = std::make_unique<QMenuBar>();
    bar->setNativeMenuBar(false);
    bar->setProperty("answer",-1);
    int index = 0;
    for (const auto &line:QString::fromUtf8(menus).split('\n')) {
        auto parts = line.split('|');
        if (parts.size()<2 || parts.contains(QString())) return 0;
        auto *menu = bar->addMenu(parts.takeFirst().replace("&","&&"));
        for (auto command:parts) menu->addAction(command.replace("&","&&"))->setData(index++);
    }
    auto *widget = bar.release();
    int id = add(widget,Kind::Command);
    if (id) QObject::connect(widget,&QMenuBar::triggered,widget,[=](QAction *action){
        if (!action->data().isValid()) return;
        widget->setProperty("answer",action->data());
        post(id);
    });
    return id;
}
int32_t mer_status_bar(const char *message,const char *detail) {
    if (!ui || !message || !detail) return 0;
    auto *bar = new QStatusBar;
    bar->setSizeGripEnabled(false);
    auto *left = copyLabel(message,"caption");
    left->setObjectName("message");
    bar->addWidget(left,1);
    bar->addPermanentWidget(copyLabel(detail,"caption"));
    return add(bar,Kind::Status);
}
static int listControl(const char *items,int index,bool timeline) {
    auto labels = choices(items);
    if (!ui || index<0 || index>=labels.size()) return 0;
    auto *list = new QListWidget;
    list->setProperty("timeline",timeline);
    list->setFixedHeight(qMin(230,int(labels.size())*34+14));
    list->addItems(labels);
    list->setCurrentRow(index);
    if (timeline) {
        for (int i=0;i<list->count();i++) list->item(i)->setData(Qt::UserRole,labels[i]);
        refreshTimeline(list);
    }
    int id = add(list,Kind::List);
    if (id) QObject::connect(list,&QListWidget::currentRowChanged,list,[=](int row){
        if (row<0) return;
        if (timeline) refreshTimeline(list);
        post(id);
    });
    return id;
}
int32_t mer_list_view(const char *items,int32_t index) { return listControl(items,index,false); }
int32_t mer_timeline(const char *items,int32_t index) { return listControl(items,index,true); }

static int mediaView(const QStringList &paths,int value,bool zoomable) {
    if (!ui || paths.isEmpty() || (zoomable ? (value<100 || value>300) : (value<0 || value>=paths.size()))) return 0;
    QList<QPixmap> images;
    for (const auto &path:paths) {
        QPixmap image(path);
        if (image.isNull()) return 0;
        images.append(image);
    }
    auto *media = new MediaView(images,zoomable);
    int id = add(media,Kind::Media);
    if (id) {
        media->handle = id;
        media->display(value);
    }
    return id;
}
int32_t mer_carousel(const char *paths,int32_t index) {
    return mediaView(choices(paths),index,false);
}
int32_t mer_image_viewer(const char *path,int32_t zoom) {
    return path ? mediaView({QString::fromUtf8(path)},zoom,true) : 0;
}
