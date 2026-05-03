<script setup>
const props = defineProps({
  name: { type: String, required: true },
  description: { type: String, default: '' },
  filename: { type: String, default: 'component.vue' },
  code: { type: String, default: '' },
  badge: { type: String, default: '' },
  previewBg: { type: String, default: '' },
})

const activeTab = ref('preview')
const copied = ref(false)

function highlight(raw) {
  let s = raw
    .replace(/&/g, '&amp;')
    .replace(/</g, '&lt;')
    .replace(/>/g, '&gt;')
  s = s.replace(/(&lt;!--[\s\S]*?--&gt;)/g, '<span class="t-comment">$1</span>')
  s = s.replace(/(&lt;\/?)([\w-]+)/g, (_, lt, tag) => `${lt}<span class="t-tag">${tag}</span>`)
  s = s.replace(/(?<=\s)([\w:@.-]+)(?==)/g, '<span class="t-attr">$1</span>')
  s = s.replace(/"([^"]*)"/g, '<span class="t-str">"$1"</span>')
  s = s.replace(/\b(v-for|v-if|v-else|v-show|v-model|:class|:style|:key|@click|@submit)\b/g, '<span class="t-dir">$1</span>')
  s = s.replace(/\b(const|ref|computed|defineProps|onMounted|import|from|export|default)\b/g, '<span class="t-kw">$1</span>')
  return s
}

async function copyCode() {
  try {
    await navigator.clipboard.writeText(props.code)
    copied.value = true
    setTimeout(() => { copied.value = false }, 2000)
  } catch {}
}
</script>

<template>
  <div class="showcase">
    <div class="showcase__header">
      <div class="showcase__meta">
        <span v-if="badge" class="showcase__badge">{{ badge }}</span>
        <h3 class="showcase__name">{{ name }}</h3>
        <p v-if="description" class="showcase__desc">{{ description }}</p>
      </div>
      <div class="showcase__tabs" role="tablist">
        <button
          role="tab"
          :aria-selected="activeTab === 'preview'"
          :class="{ active: activeTab === 'preview' }"
          @click="activeTab = 'preview'"
        >
          Önizleme
        </button>
        <button
          role="tab"
          :aria-selected="activeTab === 'code'"
          :class="{ active: activeTab === 'code' }"
          @click="activeTab = 'code'"
        >
          Kaynak Kod
        </button>
      </div>
    </div>

    <div class="showcase__body">
      <div
        v-show="activeTab === 'preview'"
        class="showcase__preview"
        :style="previewBg ? { background: previewBg } : {}"
      >
        <slot />
      </div>

      <div v-show="activeTab === 'code'" class="showcase__code-wrap">
        <div class="showcase__code-topbar">
          <div class="showcase__dots">
            <span class="dot dot--red" />
            <span class="dot dot--yellow" />
            <span class="dot dot--green" />
          </div>
          <span class="showcase__filename">{{ filename }}</span>
          <button class="showcase__copy-btn" @click="copyCode">
            {{ copied ? 'Kopyalandı ✓' : 'Kopyala' }}
          </button>
        </div>
        <!-- eslint-disable-next-line vue/no-v-html -->
        <pre class="showcase__code"><code v-html="highlight(code)" /></pre>
      </div>
    </div>
  </div>
</template>

<style scoped>
.showcase {
  border: 1px solid var(--border-subtle);
  border-radius: var(--radius-cards);
  background: var(--color-white-surface);
  box-shadow: var(--shadow-subtle-2);
  overflow: hidden;
}

.showcase__header {
  display: flex;
  align-items: flex-start;
  justify-content: space-between;
  gap: var(--spacing-16);
  padding: var(--spacing-20) var(--spacing-24);
  border-bottom: 1px solid var(--border-subtle);
}

.showcase__badge {
  display: inline-block;
  margin-bottom: var(--spacing-6);
  padding: 2px 8px;
  border-radius: var(--radius-default);
  background: rgba(157, 145, 214, 0.12);
  color: var(--color-primary);
  font-family: var(--font-zed-mono);
  font-size: 10px;
  letter-spacing: 0.05em;
  line-height: 1.5;
  text-transform: uppercase;
}

.showcase__name {
  margin: 0;
  color: var(--color-off-black-text);
  font-family: var(--font-plex-serif);
  font-size: 20px;
  font-weight: var(--font-weight-regular);
  letter-spacing: -0.3px;
}

.showcase__desc {
  margin: 6px 0 0;
  color: var(--color-carbon-gray);
  font-size: 13px;
  line-height: 1.5;
}

.showcase__tabs {
  display: flex;
  flex-shrink: 0;
  border: 1px solid var(--color-light-gray-border);
  border-radius: var(--radius-default);
  overflow: hidden;
}

.showcase__tabs button {
  padding: 6px 14px;
  border: none;
  background: transparent;
  color: var(--color-carbon-gray);
  cursor: pointer;
  font-size: 12px;
  letter-spacing: -0.01em;
  transition: background 0.12s, color 0.12s;
}

.showcase__tabs button.active {
  background: var(--color-primary);
  color: #0A0B16;
}

.showcase__tabs button:not(.active):hover {
  background: var(--color-pale-arctic);
  color: var(--color-off-black-text);
}

.showcase__preview {
  display: flex;
  flex-wrap: wrap;
  align-items: center;
  gap: var(--spacing-12);
  padding: var(--spacing-32) var(--spacing-24);
  min-height: 120px;
  background: var(--color-page-background);
  background-image: radial-gradient(circle, rgba(100, 90, 170, 0.06) 1px, transparent 1px);
  background-size: 20px 20px;
}

.showcase__code-wrap {
  background: var(--color-dark-editor-surface);
}

.showcase__code-topbar {
  display: flex;
  align-items: center;
  gap: var(--spacing-12);
  padding: var(--spacing-10) var(--spacing-16);
  border-bottom: 1px solid rgba(80, 75, 130, 0.5);
  color: var(--color-medium-gray);
  font-size: 11px;
}

.showcase__dots {
  display: flex;
  gap: var(--spacing-6);
}

.dot {
  width: 8px;
  height: 8px;
  border-radius: 999px;
}

.dot--red    { background: var(--color-rosewood-red); }
.dot--yellow { background: var(--color-golden-ochre); }
.dot--green  { background: var(--color-mint); }

.showcase__filename {
  flex: 1;
  color: var(--color-medium-gray);
  font-family: var(--font-zed-mono);
  font-size: 11px;
}

.showcase__copy-btn {
  padding: 3px 10px;
  border: 1px solid rgba(80, 75, 130, 0.6);
  border-radius: 2px;
  background: rgba(30, 28, 55, 0.8);
  color: rgba(200, 198, 230, 0.8);
  cursor: pointer;
  font-family: var(--font-zed-mono);
  font-size: 10px;
  transition: background 0.12s;
}

.showcase__copy-btn:hover {
  background: rgba(50, 46, 85, 0.9);
}

.showcase__code {
  margin: 0;
  overflow-x: auto;
  padding: var(--spacing-20) var(--spacing-24);
  color: rgba(210, 215, 240, 0.88);
  font-family: var(--font-zed-mono);
  font-size: 12px;
  letter-spacing: 0.04em;
  line-height: 1.75;
  tab-size: 2;
}

:deep(.t-tag)     { color: #7EC8B8; }
:deep(.t-attr)    { color: #9D91D6; }
:deep(.t-str)     { color: #C9A86A; }
:deep(.t-comment) { color: #454B68; font-style: italic; }
:deep(.t-dir)     { color: #B3A9E2; }
:deep(.t-kw)      { color: #D4837A; }

@media (max-width: 640px) {
  .showcase__header {
    flex-direction: column;
  }
}
</style>
