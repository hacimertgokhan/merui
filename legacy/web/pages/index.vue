<script setup>
useSeoMeta({
  title: 'Mer UI — Vue 3 Bileşen Kütüphanesi',
  description: 'Mer UI, Nuxt 3 için hazırlanmış token tabanlı Vue bileşen kütüphanesi. CSS token sistemi ile hızlı ve tutarlı arayüz geliştirme.',
  ogTitle: 'Mer UI — Vue 3 Bileşen Kütüphanesi',
  ogDescription: 'Nuxt 3 için hazırlanmış, token tabanlı Vue bileşen kütüphanesi. CSS token sistemi ile hızlı arayüz geliştirme.',
  ogImage: '/OnlyLogo.png',
  twitterCard: 'summary_large_image',
})
</script>

<template>
  <div>
    <AppHeader />

    <main>

      <!-- ─── HERO ─────────────────────────────────────────── -->
      <section class="hero">
        <div class="hero__inner">

          <!-- Sol: Metin -->
          <div class="hero__text">
            <p class="hero__eyebrow hero__eyebrow--anim">Vue · Nuxt 3</p>

            <h1 class="hero__heading hero__heading--anim">
              Güçlü arayüzler<br />oluşturun.
            </h1>

            <p class="hero__sub hero__sub--anim">
              Mer UI, hız için tasarlanmış bir Vue bileşen kütüphanesidir.
              CSS token sistemi ve Nuxt 3 desteğiyle yeni arayüzleri
              güvenle ve hızla hayata geçirin.
            </p>

            <div class="hero__actions hero__actions--anim">
              <NuxtLink to="/components" class="btn-primary">
                Bileşenleri Keşfet
              </NuxtLink>
              <a href="#ozellikler" class="btn-ghost">
                Daha Fazla Bilgi
              </a>
            </div>
          </div>

          <!-- Sağ: Kod önizleme -->
          <div class="hero__visual hero__visual--anim">
            <CodeEditorPreview />

          </div>

        </div>
      </section>

      <!-- ─── ÖZELLİKLER ───────────────────────────────────── -->
      <section style="transform: translateY(-150px)" id="ozellikler" class="page-shell section">
        <h2 v-reveal="{ delay: 80 }" class="section-title">Sade, tutarlı, genişletilebilir.</h2>
        <p v-reveal="{ delay: 160 }" class="section-copy">
          Her bileşen, merkezi bir CSS token sistemine bağlıdır.
          Renk, yazı tipi ve boşlukları tek bir dosyadan yönetin;
          değişiklik anında tüm arayüze yansısın.
        </p>

        <div class="features">
          <div v-reveal class="feature-item">
            <div class="feature-item__icon">
              <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                <rect x="2" y="2" width="6" height="6" rx="1" fill="currentColor" opacity="0.9"/>
                <rect x="10" y="2" width="6" height="6" rx="1" fill="currentColor" opacity="0.5"/>
                <rect x="2" y="10" width="6" height="6" rx="1" fill="currentColor" opacity="0.5"/>
                <rect x="10" y="10" width="6" height="6" rx="1" fill="currentColor" opacity="0.2"/>
              </svg>
            </div>
            <h3>Token Tabanlı Tasarım</h3>
            <p>Renk, yazı tipi boyutu, boşluk ve köşe yarıçapı değerleri CSS değişkeni olarak tanımlıdır. Tek bir değişiklik tüm arayüzü günceller.</p>
          </div>

          <div v-reveal="{ delay: 80 }" class="feature-item">
            <div class="feature-item__icon">
              <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                <path d="M9 2L15 5.5V12.5L9 16L3 12.5V5.5L9 2Z" stroke="currentColor" stroke-width="1.5" fill="none"/>
                <circle cx="9" cy="9" r="2.5" fill="currentColor" opacity="0.7"/>
              </svg>
            </div>
            <h3>Nuxt 3 ile Hazır</h3>
            <p>Bileşenleri ayrıca import etmeniz gerekmiyor. Nuxt'un otomatik bileşen sistemi sayesinde her şey doğrudan kullanıma hazır.</p>
          </div>

          <div v-reveal="{ delay: 160 }" class="feature-item">
            <div class="feature-item__icon">
              <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                <polyline points="3,12 7,6 11,9 15,3" stroke="currentColor" stroke-width="1.5" stroke-linejoin="round" fill="none"/>
                <circle cx="3" cy="12" r="1.5" fill="currentColor"/>
                <circle cx="15" cy="3" r="1.5" fill="currentColor"/>
              </svg>
            </div>
            <h3>Kolayca Büyür</h3>
            <p>Form alanı, rozet, modal ve gezinme gibi yeni bileşenleri aynı temel üzerine ekleyebilirsiniz. Yapı hiçbir zaman önünüze geçmez.</p>
          </div>

          <div v-reveal="{ delay: 240 }" class="feature-item">
            <div class="feature-item__icon">
              <svg width="18" height="18" viewBox="0 0 18 18" fill="none">
                <rect x="2" y="5" width="14" height="10" rx="1.5" stroke="currentColor" stroke-width="1.5" fill="none"/>
                <polyline points="2,8 9,12 16,8" stroke="currentColor" stroke-width="1.2" fill="none"/>
              </svg>
            </div>
            <h3>Tek Dosya Bileşenler</h3>
            <p>Her bileşen, Vue'nun tek dosya bileşen (SFC) biçiminde yazılmıştır. Kapsam stileri, prop tanımları ve erişilebilirlik desteği dahildir.</p>
          </div>
        </div>
      </section>

      <!-- ─── KOD ÖNİZLEME ─────────────────────────────────── -->
      <section class="preview-section">
        <div class="page-shell preview-section__inner">
          <div v-reveal class="preview-section__text">
            <h2 class="section-title">Karanlık tema,<br />okunaklı kod.</h2>
            <p class="section-copy" style="margin-left:0; max-width:400px">
              CodeEditorPreview bileşeni, kod parçalarını tanıdık bir terminal
              görünümünde sunar. Sabit genişlikli yazı tipi, pencere çubuğu
              ve sözdizimi renklendirmesiyle geliştiricilerin alıştığı deneyimi sağlar.
            </p>
            <NuxtLink to="/components#editor" class="btn-primary" style="margin-top:24px; display:inline-flex">
              Tüm Bileşenler
            </NuxtLink>
          </div>
          <div v-reveal="{ delay: 120 }">
            <CodeEditorPreview />
          </div>
        </div>
      </section>

      <!-- ─── BAŞLANGIÇ ─────────────────────────────────────── -->
      <section id="baslangic" class="page-shell section">
        <div v-reveal class="start-panel">
          <p class="eyebrow">Hızlı Başlangıç</p>
          <h2 class="start-panel__heading">
            Birkaç komutla kullanmaya başlayın.
          </h2>
          <p class="start-panel__desc">
            Projeyi klonlayın, bağımlılıkları yükleyin ve geliştirmeye başlayın.
            Bileşenler ve token sistemi sizi bekliyor.
          </p>

          <div class="terminal">
            <div class="terminal__bar">
              <span class="t-dot t-dot--r" />
              <span class="t-dot t-dot--y" />
              <span class="t-dot t-dot--g" />
              <span class="terminal__title">terminal</span>
            </div>
            <pre class="terminal__body"><code><span class="tc-comment"># Projeyi klonla</span>
git clone https://github.com/hacimertgokhan/merui
<span class="tc-comment"># Bağımlılıkları yükle</span>
pnpm install
<span class="tc-comment"># Geliştirme sunucusunu başlat</span>
pnpm dev</code></pre>
          </div>

          <div class="start-panel__actions">
            <NuxtLink to="/components" class="btn-primary">
              Bileşenleri Keşfet
            </NuxtLink>
            <a href="#ozellikler" class="btn-secondary">
              Özellikleri Gör
            </a>
          </div>
        </div>
      </section>

    </main>

    <!-- ─── FOOTER ────────────────────────────────────────── -->
    <footer class="footer">
      <div class="page-shell footer__top">
        <div class="footer__col footer__col--brand">
          <div class="footer__brand">
            <img src="/Logo.png" alt="Mer UI" class="footer__logo" />
          </div>
          <p class="footer__tagline">
            Nuxt 3 için hazırlanmış,<br />token tabanlı Vue bileşen kütüphanesi.
          </p>
          <div class="footer__badges">
            <span class="footer__badge">Vue 3</span>
            <span class="footer__badge">Nuxt 3</span>
            <span class="footer__badge">MIT</span>
          </div>
        </div>

        <div class="footer__col">
          <p class="footer__col-title">Sayfalar</p>
          <nav class="footer__nav">
            <NuxtLink to="/">Ana Sayfa</NuxtLink>
            <NuxtLink to="/components">Bileşenler</NuxtLink>
          </nav>
        </div>

        <div class="footer__col">
          <p class="footer__col-title">Bölümler</p>
          <nav class="footer__nav">
            <a href="#ozellikler">Özellikler</a>
            <a href="#baslangic">Hızlı Başlangıç</a>
          </nav>
        </div>

        <div class="footer__col">
          <p class="footer__col-title">Kaynaklar</p>
          <nav class="footer__nav">
            <a href="/components#tokens">Design Tokenları</a>
            <a href="/components#typography">Tipografi</a>
          </nav>
        </div>
      </div>

      <div class="page-shell footer__bottom">
        <p class="footer__copy">© 2025 Mer UI. MIT Lisansı ile dağıtılmaktadır.</p>
        <p class="footer__built">Nuxt 3 + Vue 3 ile oluşturuldu.</p>
      </div>
    </footer>
  </div>
</template>

<style scoped>
/* ─── HERO ANİMASYONLARI ─────────────────────────────────────── */
@keyframes fade-up {
  from { opacity: 0; transform: translateY(20px); }
  to   { opacity: 1; transform: translateY(0); }
}

.hero__heading--anim { animation: fade-up 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) 0.15s both; }
.hero__sub--anim     { animation: fade-up 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) 0.28s both; }
.hero__actions--anim { animation: fade-up 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) 0.40s both; }
.hero__stats--anim   { animation: fade-up 0.6s cubic-bezier(0.25, 0.46, 0.45, 0.94) 0.52s both; }

.hero__inner {
  display: grid;
  grid-template-columns: 1fr 1fr;
  align-items: center;
  width: 100%;
  max-width: 1200px;
  margin: 120px auto;
}

.hero__text {
  display: flex;
  flex-direction: column;
}

.hero__visual {
  display: flex;
  flex-direction: column;
  align-items: center;
}

.hero__cards {
  display: flex;
  flex-wrap: wrap;
  gap: var(--spacing-16);
  justify-content: center;
  margin-top: var(--spacing-24);
}

.hero__mini-card {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 8px;
  padding: var(--spacing-12);
  border-radius: var(--radius-default);
  background: var(--surface-card);
  border: 1px solid var(--border-subtle);
}

.hero__mini-card-label {
  font-size: 10px;
  text-transform: uppercase;
  letter-spacing: 0.08em;
  color: var(--color-medium-gray);
}

/* ─── HERO ──────────────────────────────────────────────────── */
.hero {
  min-height: 100vh;
  padding: 108px var(--spacing-24) var(--section-gap);
}

.hero__heading {
  max-width: 820px;
  margin: 0;
  text-align: left;
  color: var(--color-off-black-text);
  font-family: var(--font-plex-serif);
  font-size: clamp(38px, 7vw, 58px);
  font-weight: 300;
  letter-spacing: -1.2px;
  line-height: 1.08;
}

.hero__sub {
  max-width: 560px;
  margin: 20px 0 0;
  text-align: left;
  color: var(--color-carbon-gray);
  font-size: 15px;
  line-height: 1.7;
}

.hero__actions {
  display: flex;
  flex-wrap: wrap;
  justify-content: flex-start;
  gap: var(--spacing-10);
  margin-top: var(--spacing-32);
}

.hero__stats {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  justify-content: flex-start;
  gap: var(--spacing-20);
  margin-top: 52px;
  padding: var(--spacing-20) var(--spacing-32);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-cards);
  background: var(--surface-card);
  box-shadow: var(--shadow-subtle-2);
}

.stat {
  display: flex;
  flex-direction: column;
  align-items: center;
  gap: 4px;
}

.stat__value {
  color: var(--color-off-black-text);
  font-family: var(--font-zed-mono);
  font-size: 15px;
  font-weight: 600;
  letter-spacing: 0.02em;
}

.stat__label {
  color: var(--color-medium-gray);
  font-size: 11px;
  letter-spacing: 0.02em;
}

.stat-divider {
  width: 1px;
  height: 28px;
  background: var(--border-subtle);
}

/* ─── SHARED BUTTONS ────────────────────────────────────────── */
.btn-primary {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 38px;
  padding: 0 20px;
  border-radius: var(--radius-buttons);
  background: var(--color-primary);
  box-shadow: var(--shadow-subtle-3);
  color: #0A0B16;
  font-size: 13px;
  font-weight: 500;
  letter-spacing: -0.01em;
  transition: background 0.15s, box-shadow 0.15s;
}

.btn-primary:hover {
  background: var(--color-primary-hover);
}

.btn-ghost {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 38px;
  padding: 0 18px;
  border-radius: var(--radius-buttons);
  color: var(--color-carbon-gray);
  font-size: 13px;
  transition: color 0.15s, background 0.15s;
}

.btn-ghost:hover {
  background: rgba(100, 90, 170, 0.15);
  color: var(--color-off-black-text);
}

.btn-secondary {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  height: 38px;
  padding: 0 18px;
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-buttons);
  background: var(--surface-card);
  color: var(--color-off-black-text);
  font-size: 13px;
  transition: border-color 0.15s, background 0.15s;
}

.btn-secondary:hover {
  border-color: rgba(157, 145, 214, 0.5);
  background: var(--surface-raised);
}

/* ─── FEATURES ──────────────────────────────────────────────── */
.features {
  display: grid;
  grid-template-columns: repeat(2, minmax(0, 1fr));
  gap: var(--spacing-12);
  margin-top: var(--spacing-48);
}

.feature-item {
  padding: var(--spacing-24);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-cards);
  background: var(--surface-card);
  box-shadow: var(--shadow-subtle-2);
  transition: box-shadow 0.15s, border-color 0.15s;
}

.feature-item:hover {
  border-color: rgba(157, 145, 214, 0.45);
  box-shadow: var(--shadow-subtle-4);
}

.feature-item__icon {
  display: inline-flex;
  align-items: center;
  justify-content: center;
  width: 36px;
  height: 36px;
  margin-bottom: var(--spacing-14);
  border-radius: var(--radius-default);
  background: rgba(157, 145, 214, 0.12);
  color: var(--color-primary);
}

.feature-item h3 {
  margin: 0 0 var(--spacing-8);
  color: var(--color-off-black-text);
  font-family: var(--font-plex-serif);
  font-size: 17px;
  font-weight: var(--font-weight-regular);
  letter-spacing: -0.25px;
}

.feature-item p {
  margin: 0;
  color: var(--color-carbon-gray);
  font-size: 13px;
  line-height: 1.6;
}

/* ─── PREVIEW SECTION ───────────────────────────────────────── */
.preview-section {
  min-height: 70vh;
  padding: var(--section-gap) 0;
}

.preview-section__inner {
  display: grid;
  grid-template-columns: minmax(0, 0.85fr) minmax(0, 1.15fr);
  align-items: center;
  gap: var(--spacing-48);
}

/* ─── BAŞLANGIÇ PANEL ───────────────────────────────────────── */
.start-panel {
  display: grid;
  justify-items: center;
  padding: var(--spacing-48);
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-cards);
  background: var(--surface-card);
  box-shadow: var(--shadow-subtle-2);
  text-align: center;
}

.start-panel__heading {
  max-width: 480px;
  margin: 10px 0 0;
  color: var(--color-off-black-text);
  font-family: var(--font-plex-serif);
  font-size: clamp(24px, 4vw, 34px);
  font-weight: var(--font-weight-regular);
  letter-spacing: -0.5px;
  line-height: 1.2;
}

.start-panel__desc {
  max-width: 440px;
  margin: 12px 0 0;
  color: var(--color-carbon-gray);
  font-size: 14px;
  line-height: 1.65;
}

.terminal {
  width: 100%;
  max-width: 480px;
  margin-top: var(--spacing-24);
  border: 1px solid rgba(80, 75, 130, 0.4);
  border-radius: var(--radius-default);
  background: var(--color-dark-editor-surface);
  box-shadow: var(--shadow-md);
  text-align: left;
  overflow: hidden;
}

.terminal__bar {
  display: flex;
  align-items: center;
  gap: var(--spacing-6);
  padding: 10px 14px;
  border-bottom: 1px solid rgba(80, 75, 130, 0.4);
}

.t-dot {
  width: 8px;
  height: 8px;
  border-radius: 999px;
}

.t-dot--r { background: var(--color-rosewood-red); }
.t-dot--y { background: var(--color-golden-ochre); }
.t-dot--g { background: var(--color-mint); }

.terminal__title {
  margin-left: 4px;
  color: var(--color-medium-gray);
  font-family: var(--font-zed-mono);
  font-size: 11px;
}

.terminal__body {
  margin: 0;
  padding: var(--spacing-20) var(--spacing-20);
  color: rgba(210, 215, 240, 0.88);
  font-family: var(--font-zed-mono);
  font-size: 12px;
  letter-spacing: 0.03em;
  line-height: 1.85;
}

.tc-comment {
  color: rgba(130, 125, 180, 0.6);
  font-style: italic;
}

.start-panel__actions {
  display: flex;
  flex-wrap: wrap;
  justify-content: center;
  gap: var(--spacing-10);
  margin-top: var(--spacing-24);
}

/* ─── FOOTER ─────────────────────────────────────────────────── */
.footer {
  margin-top: var(--spacing-48);
  border-top: 1px solid var(--border-dim);
  background: rgba(8, 9, 18, 0.8);
}

.footer__top {
  display: grid;
  grid-template-columns: 1.8fr 1fr 1fr 1fr;
  gap: var(--spacing-40);
  padding: var(--spacing-48) 0 var(--spacing-40);
}

.footer__col-title {
  margin: 0 0 14px;
  color: var(--color-off-black-text);
  font-size: 11px;
  font-weight: 600;
  letter-spacing: 0.06em;
  text-transform: uppercase;
  opacity: 0.6;
}

.footer__brand {
  margin-bottom: 14px;
}

.footer__logo {
  height: 100px;
  width: auto;
  object-fit: contain;
  opacity: 0.85;
}

.footer__tagline {
  margin: 0 0 16px;
  color: var(--color-carbon-gray);
  font-size: 13px;
  line-height: 1.7;
}

.footer__badges {
  display: flex;
  flex-wrap: wrap;
  gap: 6px;
}

.footer__badge {
  padding: 3px 9px;
  border: 1px solid var(--border-subtle);
  border-radius: 999px;
  background: rgba(157, 145, 214, 0.08);
  color: var(--color-carbon-gray);
  font-size: 11px;
  font-weight: 500;
  letter-spacing: 0.02em;
}

.footer__nav {
  display: flex;
  flex-direction: column;
  gap: 10px;
}

.footer__nav a {
  color: var(--color-carbon-gray);
  font-size: 13px;
  transition: color 0.14s;
}

.footer__nav a:hover {
  color: var(--color-off-black-text);
}

.footer__bottom {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--spacing-16);
  padding: var(--spacing-16) 0;
  border-top: 1px solid var(--border-dim);
}

.footer__copy,
.footer__built {
  margin: 0;
  color: var(--color-medium-gray);
  font-size: 11.5px;
}

@media (max-width: 900px) {
  .hero {
    padding-top: 72px;
  }

  .hero__inner {
    grid-template-columns: 1fr;
    text-align: center;
  }

  .hero__heading,
  .hero__sub {
    text-align: center;
    margin-left: auto;
    margin-right: auto;
  }

  .hero__actions {
    justify-content: center;
  }

  .hero__stats {
    justify-content: center;
  }

  .hero__visual {
    margin-top: var(--spacing-32);
  }
}

/* ─── RESPONSIVE ─────────────────────────────────────────────── */
@media (max-width: 860px) {
  .features {
    grid-template-columns: 1fr;
  }

  .preview-section__inner {
    grid-template-columns: 1fr;
  }

  .hero {
    min-height: auto;
    padding-top: 72px;
  }

  .footer__top {
    grid-template-columns: 1fr 1fr;
    gap: var(--spacing-32);
  }

  .footer__col--brand {
    grid-column: 1 / -1;
  }
}

@media (max-width: 560px) {
  .hero__stats {
    gap: var(--spacing-12);
    padding: var(--spacing-16) var(--spacing-20);
  }

  .stat-divider {
    display: none;
  }

  .start-panel {
    padding: var(--spacing-32) var(--spacing-20);
  }

  .footer__top {
    grid-template-columns: 1fr;
  }

  .footer__bottom {
    flex-direction: column;
    align-items: flex-start;
    gap: 6px;
  }
}
</style>
