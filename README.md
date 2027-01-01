# MerUI

A native desktop UI kit for **Blood, Rust, C, C++ and C#**. The first preview brings MerUI's lavender, mint and deep navy palette to macOS with AppKit.

[Get started](desktop/) · [Blood example](desktop/examples/blood/main.blood) · [C API](desktop/include/merui.h) · [Language examples](desktop/examples/) · [Web components](#web-components)

<img src="desktop/checklist.png" width="460" alt="MerUI native release checklist on macOS">

## Run the Blood example

On Apple Silicon with macOS 15+, Xcode Command Line Tools and Blood 0.0.30 installed, run the following from this checkout.

```sh
make -C desktop blood
./desktop/build/blood-demo
```

The desktop runtime is independent of the existing web application. See the [desktop guide](desktop/README.md) for compiler requirements, control lifetimes and supported platforms.

## Web components

Vue 3 ve Nuxt 3 için tasarlanmış, token tabanlı modern UI bileşen kütüphanesi.

## Özellikler

- **Token Tabanlı Tasarım**: Tüm renkler, yazı tipleri ve boşluklar CSS değişkeni olarak merkezi yönetilir
- **Nuxt 3 Uyumlu**: Otomatik bileşen yükleme ve SSR desteği
- **Modern UI Bileşenleri**: BaseButton, FeatureCard, AppHeader, CodeEditorPreview ve daha fazlası
- **Kapsamlı Dokümantasyon**: Canlı önizleme, props tabloları ve kaynak kod ile interaktif docs sayfası
- **Responsive Tasarım**: Mobil öncelikli ve tüm ekran boyutlarında tutarlı

## Kurulum

```bash
# Projeyi klonla
git clone https://github.com/hacimertgokhan/merui
cd merui

# Bağımlılıkları yükle
pnpm install

# Geliştirme sunucusu
pnpm dev
```

## Kullanım

### Bileşenler

```vue
<BaseButton variant="primary">Başla</BaseButton>
<FeatureCard title="Başlık" description="Açıklama" />
<AppHeader />
```

### Token Sistemi

Tüm değerler `design/variables.css` dosyasında tanımlı:

```css
--color-primary: #9D91D6;
--color-mint: #7EC8B8;
--font-plex-serif: 'Poppins', sans-serif;
```

## Proje Yapısı

```
├── components/     # Vue bileşenleri
├── pages/          # Sayfalar (index, components)
├── design/         # CSS token ve değişkenler
├── assets/         # Stil dosyaları
└── public/         # Statik dosyalar (logo vb.)
```

## Geliştirme

```bash
# Geliştirme sunucusu
pnpm dev

# Production build
pnpm build

# Önizleme
pnpm preview
```

## Teknolojiler

- **Vue 3** - Composition API
- **Nuxt 3** - SSR ve otomatik yükleme
- **CSS Variables** - Token sistemi

## Lisans

MIT License - © 2025 Hacı Mert Gökhan