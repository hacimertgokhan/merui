#include <QtWidgets>
#include "controls.h"

int main() {
    controls();
    VERIFY(mer_open("Event loop"));
    VERIFY(mer_card("Inputs","",2));
    const int field = mer_search("Find");
    const int save = mer_button("Save");
    VERIFY(mer_end_card());
    QTimer::singleShot(50,[=]{
        auto *win = QApplication::topLevelWidgets().first();
        auto *input = win->findChild<QLineEdit*>(QString::number(field));
        VERIFY(input);
        QKeyEvent enter(QEvent::KeyPress, Qt::Key_Return, Qt::NoModifier);
        QApplication::sendEvent(input,&enter);
    });
    VERIFY(mer_next()==field);
    QTimer::singleShot(50,[=]{
        auto *win = QApplication::topLevelWidgets().first();
        auto *btn = win->findChild<QPushButton*>(QString::number(save));
        VERIFY(btn);
        btn->click();
    });
    VERIFY(mer_next()==save);
    QTimer::singleShot(50,[]{ QApplication::closeAllWindows(); });
    VERIFY(mer_next()==0);
    mer_close();
}
