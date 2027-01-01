<script setup>
useSeoMeta({
  title: 'Bileşenler ve Dokümantasyon — Mer UI',
  description: 'Mer UI bileşen kataloğu ve dokümantasyon.',
})

const search = ref('')
const activeCategory = ref('tümü')

const categories = [
  { id: 'tümü', label: 'Tümü' },
  { id: 'eylem', label: 'Eylem' },
  { id: 'kart', label: 'Kart' },
  { id: 'gezinti', label: 'Gezinti' },
  { id: 'form', label: 'Form' },
  { id: 'editör', label: 'Editör' },
]

const components = [
  { id: 'base-button', name: 'BaseButton', category: 'eylem', description: 'Çok amaçlı buton bileşeni. Dört varyant destekler.', filename: 'components/BaseButton.vue', props: [{ name: 'variant', type: 'String', default: 'primary', options: ['primary', 'secondary', 'ghost', 'dark'] }, { name: 'href', type: 'String', default: '' }], slots: ['default'], code: '<BaseButton variant="primary">Başla</BaseButton>' },
  { id: 'feature-card', name: 'FeatureCard', category: 'kart', description: 'Özellik kartı bileşeni.', filename: 'components/FeatureCard.vue', props: [{ name: 'meta', type: 'String', default: '' }, { name: 'title', type: 'String', default: '' }], slots: ['default'], code: '<FeatureCard title="Başlık" description="Açıklama" />' },
  { id: 'app-header', name: 'AppHeader', category: 'gezinti', description: 'Gezinti çubuğu bileşeni.', filename: 'components/AppHeader.vue', props: [], slots: [], code: '<AppHeader />' },
  { id: 'code-editor-preview', name: 'CodeEditorPreview', category: 'editör', description: 'Kod önizleme bileşeni.', filename: 'components/CodeEditorPreview.vue', props: [], slots: [], code: '<CodeEditorPreview />' },
  { id: 'magnetic-line', name: 'MagneticLine', category: 'form', description: 'Manyetik çizgi animasyonu.', filename: 'components/MagneticLine.vue', props: [{ name: 'color', type: 'String', default: '#9D91D6' }], slots: [], code: '<MagneticLine>Hover</MagneticLine>' },
  { id: 'flicker-grid', name: 'FlickerGrid', category: 'form', description: 'Titreşimli grid animasyonu.', filename: 'components/FlickerGrid.vue', props: [{ name: 'opacity', type: 'Number', default: 0.4 }], slots: [], code: '<FlickerGrid :opacity="0.4" />' },
]

const filteredComponents = computed(() => {
  const q = search.value.toLowerCase().trim()
  return components.filter(c => (activeCategory.value === 'tümü' || c.category === activeCategory.value) && (!q || c.name.toLowerCase().includes(q)))
})

const activeComponent = ref(components[0])
const activeTab = ref('preview')

function selectComponent(comp) { activeComponent.value = comp; activeTab.value = 'preview' }

const copied = ref(false)
async function copyCode() {
  try { await navigator.clipboard.writeText(activeComponent.value.code); copied.value = true; setTimeout(() => copied.value = false, 2000) } catch {}
}
</script>

<template>
  <div class="docs-page">
    <AppHeader />
    <div class="page-shell docs-wrapper">
      <aside class="docs-sidebar">
        <div class="sidebar-section">
          <div class="search-wrap">
            <svg class="search-icon" width="14" height="14" viewBox="0 0 14 14" fill="none"><circle cx="6" cy="6" r="4" stroke="currentColor" stroke-width="1.5"/><path d="M9.5 9.5L13 13" stroke="currentColor" stroke-width="1.5" stroke-linecap="round"/></svg>
            <input v-model="search" type="search" placeholder="Bileşen ara..." class="search-input" />
          </div>
        </div>
        <div class="sidebar-section">
          <span class="sidebar-label">Kategoriler</span>
          <div class="category-tabs">
            <button v-for="cat in categories" :key="cat.id" class="cat-btn" :class="{ active: activeCategory === cat.id }" @click="activeCategory = cat.id">{{ cat.label }}</button>
          </div>
        </div>
        <div class="sidebar-section">
          <span class="sidebar-label">Bileşenler</span>
          <ul class="component-list">
            <li v-for="comp in filteredComponents" :key="comp.id" class="component-item" :class="{ active: activeComponent?.id === comp.id }" @click="selectComponent(comp)">
              <span class="comp-icon" :class="`icon-${comp.category}`">
                <svg v-if="comp.category === 'eylem'" width="12" height="12" viewBox="0 0 12 12" fill="none"><rect x="2" y="5" width="8" height="2" rx="1" fill="currentColor"/></svg>
                <svg v-else-if="comp.category === 'kart'" width="12" height="12" viewBox="0 0 12 12" fill="none"><rect x="2" y="2" width="8" height="8" rx="1" stroke="currentColor" stroke-width="1.2" fill="none"/></svg>
                <svg v-else-if="comp.category === 'gezinti'" width="12" height="12" viewBox="0 0 12 12" fill="none"><path d="M2 3h8M2 6h8M2 9h8" stroke="currentColor" stroke-width="1.2" stroke-linecap="round"/></svg>
                <svg v-else-if="comp.category === 'form'" width="12" height="12" viewBox="0 0 12 12" fill="none"><circle cx="6" cy="6" r="4" stroke="currentColor" stroke-width="1.2" fill="none"/></svg>
                <svg v-else width="12" height="12" viewBox="0 0 12 12" fill="none"><path d="M2 2l8 8M6 2v6h6" stroke="currentColor" stroke-width="1.2" stroke-linecap="round" stroke-linejoin="round" fill="none"/></svg>
              </span>
              <div class="comp-info"><span class="comp-name">{{ comp.name }}</span><span class="comp-badge">{{ comp.category }}</span></div>
            </li>
          </ul>
        </div>
      </aside>
      <main class="docs-main">
        <div class="section-header">
          <span class="component-category">{{ activeComponent.category }}</span>
          <h1 class="component-title">{{ activeComponent.name }}</h1>
          <p class="component-desc">{{ activeComponent.description }}</p>
        </div>
        <div class="preview-box">
          <div class="preview-tabs">
            <button class="tab-btn" :class="{ active: activeTab === 'preview' }" @click="activeTab = 'preview'">Önizleme</button>
            <button class="tab-btn" :class="{ active: activeTab === 'code' }" @click="activeTab = 'code'">Kod</button>
          </div>
          <div class="preview-content" v-show="activeTab === 'preview'">
            <template v-if="activeComponent.id === 'base-button'">
              <div class="preview-buttons"><BaseButton variant="primary">Başla</BaseButton><BaseButton variant="secondary">Belgeler</BaseButton><BaseButton variant="ghost">İptal</BaseButton><BaseButton variant="dark">Kopyala</BaseButton></div>
            </template>
            <template v-else-if="activeComponent.id === 'feature-card'">
              <div class="preview-cards"><FeatureCard title="Token Tabanlı" description="CSS değişkeni olarak tutulur." /><FeatureCard title="Başlık" description="Açıklama" /></div>
            </template>
            <template v-else-if="activeComponent.id === 'app-header'">
              <div class="demo-header"><div class="demo-brand"><span class="demo-mark">M</span><span>Mer UI</span></div><div class="demo-links"><span>Bileşenler</span></div><span class="demo-cta">Başla</span></div>
            </template>
            <template v-else><CodeEditorPreview /></template>
          </div>
          <div class="code-content" v-show="activeTab === 'code'">
            <div class="code-header"><span>{{ activeComponent.filename }}</span><button @click="copyCode">{{ copied ? 'Kopyalandı' : 'Kopyala' }}</button></div>
            <pre><code>{{ activeComponent.code }}</code></pre>
          </div>
        </div>
        <div class="props-box">
          <h3 class="props-title">Props</h3>
          <table class="props-table">
            <thead><tr><th>Prop</th><th>Tip</th><th>Varsayılan</th></tr></thead>
            <tbody><tr v-for="prop in activeComponent.props" :key="prop.name"><td>{{ prop.name }}</td><td>{{ prop.type }}</td><td>{{ prop.default }}</td></tr></tbody>
          </table>
        </div>
      </main>
    </div>
    <footer class="footer">
      <div class="page-shell footer__top">
        <div class="footer__col"><img src="/Logo.png" alt="Mer UI" class="footer__logo" /><p>Nuxt 3 için token tabanlı Vue bileşen kütüphanesi.</p></div>
        <div class="footer__col"><p class="footer__col-title">Sayfalar</p><nav><NuxtLink to="/">Ana Sayfa</NuxtLink><NuxtLink to="/components">Bileşenler</NuxtLink></nav></div>
        <div class="footer__col"><p class="footer__col-title">Kaynaklar</p><nav><a href="#">Dokümantasyon</a></nav></div>
      </div>
      <div class="page-shell footer__bottom"><p>© 2025 Mer UI. MIT Lisansı.</p><p>Nuxt 3 + Vue 3</p></div>
    </footer>
  </div>
</template>

<style scoped>
.docs-page { min-height: 100vh; background: var(--color-page-background); display: flex; flex-direction: column; -webkit-font-smoothing: antialiased; -moz-osx-font-smoothing: grayscale; }
.docs-wrapper { display: flex; gap: 0; padding-top: 24px; padding-bottom: 48px; flex: 1; }
.docs-sidebar { width: 200px; flex-shrink: 0; padding-right: 32px; display: flex; flex-direction: column; gap: 24px; }
.sidebar-section { display: flex; flex-direction: column; gap: 10px; }
.sidebar-label { font-size: 10px; font-weight: 600; text-transform: uppercase; letter-spacing: 0.08em; color: var(--color-medium-gray); padding-left: 2px; }
.search-wrap { position: relative; }
.search-icon { position: absolute; left: 10px; top: 50%; transform: translateY(-50%); color: var(--color-medium-gray); }
.search-input { width: 100%; padding: 8px 10px 8px 32px; border: 1px solid rgba(100, 90, 170, 0.2); border-radius: 8px; background: var(--surface-card); color: var(--color-off-black-text); font-size: 12px; transition: border-color 0.2s; }
.search-input:focus { outline: none; border-color: var(--color-primary); }
.search-input::placeholder { color: var(--color-medium-gray); }
.category-tabs { display: flex; flex-wrap: wrap; gap: 6px; }
.cat-btn { padding: 6px 10px; border: 1px solid rgba(100, 90, 170, 0.15); border-radius: 6px; background: transparent; color: var(--color-carbon-gray); font-size: 11px; cursor: pointer; transition: all 0.2s; }
.cat-btn:hover { border-color: rgba(157, 145, 214, 0.3); color: var(--color-off-black-text); }
.cat-btn.active { background: rgba(157, 145, 214, 0.12); border-color: var(--color-primary); color: var(--color-primary); font-weight: 500; }
.component-list { list-style: none; padding: 0; margin: 0; display: flex; flex-direction: column; gap: 4px; }
.component-item { padding: 8px 10px; border-radius: 8px; cursor: pointer; display: flex; gap: 10px; align-items: center; transition: all 0.2s; border: 1px solid transparent; }
.component-item:hover { background: rgba(157, 145, 214, 0.06); border-color: rgba(157, 145, 214, 0.15); }
.component-item.active { background: rgba(157, 145, 214, 0.1); border-color: rgba(157, 145, 214, 0.25); }
.comp-icon { width: 24px; height: 24px; display: flex; align-items: center; justify-content: center; border-radius: 6px; background: rgba(157, 145, 214, 0.1); color: var(--color-primary); flex-shrink: 0; }
.component-item.active .comp-icon { background: var(--color-primary); color: #0A0B16; }
.comp-info { display: flex; flex-direction: column; gap: 2px; min-width: 0; }
.comp-name { font-size: 12px; color: var(--color-off-black-text); font-weight: 500; white-space: nowrap; overflow: hidden; text-overflow: ellipsis; }
.component-item.active .comp-name { color: var(--color-primary); }
.comp-badge { font-size: 9px; text-transform: uppercase; color: var(--color-medium-gray); letter-spacing: 0.03em; }
.docs-main { flex: 1; min-width: 0; -webkit-font-smoothing: antialiased; -moz-osx-font-smoothing: grayscale; }
.section-header { margin-bottom: 24px; }
.component-category { font-size: 11px; text-transform: uppercase; color: var(--color-primary); letter-spacing: 0.05em; }
.component-title { font-size: 30px; font-weight: 300; color: var(--color-off-black-text); margin: 6px 0; letter-spacing: -0.3px; line-height: 1.2; }
.component-desc { color: var(--color-carbon-gray); font-size: 14px; line-height: 1.5; }
.preview-box { border: 1px solid var(--border-subtle); border-radius: var(--radius-cards); margin-bottom: 24px; overflow: hidden; }
.preview-tabs { display: flex; border-bottom: 1px solid var(--border-subtle); background: var(--surface-card); }
.tab-btn { padding: 12px 20px; border: none; background: transparent; color: var(--color-carbon-gray); font-size: 12px; font-weight: 500; cursor: pointer; position: relative; transition: color 0.2s; }
.tab-btn:hover { color: var(--color-off-black-text); }
.tab-btn.active { color: var(--color-primary); }
.tab-btn.active::after { content: ''; position: absolute; bottom: -1px; left: 0; right: 0; height: 2px; background: var(--color-primary); }
.preview-content { padding: 24px; background: var(--color-page-background); }
.code-content { background: var(--color-dark-editor-surface); }
.code-content .code-header { display: flex; justify-content: space-between; align-items: center; padding: 10px 16px; border-bottom: 1px solid rgba(80, 75, 130, 0.3); background: rgba(30, 28, 55, 0.8); }
.code-content .code-header span { font-size: 11px; color: var(--color-medium-gray); font-family: var(--font-zed-mono); }
.code-content .code-header button { padding: 4px 10px; border: 1px solid rgba(80, 75, 130, 0.5); border-radius: 4px; background: rgba(30, 28, 55, 0.8); color: var(--color-carbon-gray); cursor: pointer; font-size: 10px; }
.code-content pre { padding: 16px; margin: 0; font-family: var(--font-zed-mono); font-size: 12px; line-height: 1.6; color: rgba(210, 215, 240, 0.9); overflow-x: auto; }
.preview-buttons { display: flex; gap: 12px; flex-wrap: wrap; justify-content: center; }
.preview-cards { display: grid; grid-template-columns: repeat(2, 1fr); gap: 12px; }
.demo-header { display: flex; align-items: center; justify-content: space-between; padding: 12px 16px; border: 1px solid rgba(100, 90, 170, 0.25); border-radius: var(--radius-default); background: rgba(10, 11, 22, 0.85); }
.demo-brand { display: flex; align-items: center; gap: 8px; color: var(--color-off-black-text); }
.demo-mark { width: 20px; height: 20px; display: flex; align-items: center; justify-content: center; background: var(--color-primary); color: #0A0B16; border-radius: 4px; font-size: 10px; font-weight: 600; }
.demo-links { color: var(--color-carbon-gray); font-size: 13px; }
.demo-cta { padding: 4px 10px; border: 1px solid rgba(157, 145, 214, 0.35); border-radius: var(--radius-buttons); color: var(--color-primary); font-size: 12px; }
.props-box { border: 1px solid var(--border-subtle); border-radius: var(--radius-cards); margin-bottom: 24px; }
.props-title { padding: 12px 16px; border-bottom: 1px solid var(--border-subtle); background: var(--surface-card); font-size: 12px; font-weight: 600; color: var(--color-off-black-text); margin: 0; }
.props-table { width: 100%; border-collapse: collapse; }
.props-table th, .props-table td { padding: 10px 16px; text-align: left; border-bottom: 1px solid var(--border-subtle); font-size: 12px; }
.props-table th { background: var(--surface-card); color: var(--color-medium-gray); text-transform: uppercase; font-size: 10px; }
.footer { border-top: 1px solid var(--border-dim); background: rgba(8, 9, 18, 0.8); }
.footer__top { display: grid; grid-template-columns: 2fr 1fr 1fr; gap: 40px; padding: 48px 0 40px; }
.footer__col-title { font-size: 11px; text-transform: uppercase; color: var(--color-medium-gray); margin: 0 0 12px; }
.footer__logo { height: 28px; margin-bottom: 12px; }
.footer__col p { color: var(--color-carbon-gray); font-size: 13px; margin: 0 0 8px; }
.footer__col nav { display: flex; flex-direction: column; gap: 8px; }
.footer__col a { color: var(--color-carbon-gray); font-size: 13px; }
.footer__bottom { display: flex; justify-content: space-between; padding: 16px 0; border-top: 1px solid var(--border-dim); }
.footer__bottom p { color: var(--color-medium-gray); font-size: 12px; margin: 0; }
@media (max-width: 900px) { .docs-wrapper { flex-direction: column; } .docs-sidebar { width: 100%; padding-right: 0; margin-bottom: 24px; } .footer__top { grid-template-columns: 1fr 1fr; } .footer__col:first-child { grid-column: 1 / -1; } }
@media (max-width: 560px) { .footer__top { grid-template-columns: 1fr; } .preview-cards { grid-template-columns: 1fr; } }
</style>