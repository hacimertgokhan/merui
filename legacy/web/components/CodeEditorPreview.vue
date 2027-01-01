<template>
  <section class="editor-preview" aria-label="Kod editörü önizleme">
    <div class="editor-preview__topbar">
      <div class="editor-preview__dots">
        <span class="dot dot--red" />
        <span class="dot dot--yellow" />
        <span class="dot dot--green" />
      </div>
      <span class="editor-preview__filename">components/BaseButton.vue</span>
      <BaseButton variant="dark">Kopyala</BaseButton>
    </div>

    <pre class="editor-preview__code"><code><span class="t-tag">&lt;template&gt;</span>
  <span class="t-tag">&lt;BaseButton</span> <span class="t-attr">variant</span>=<span class="t-str">"primary"</span><span class="t-tag">&gt;</span>
    Mer UI ile başla
  <span class="t-tag">&lt;/BaseButton&gt;</span>

  <span class="t-tag">&lt;BaseButton</span> <span class="t-attr">variant</span>=<span class="t-str">"secondary"</span> <span class="t-attr">href</span>=<span class="t-str">"/belgeler"</span><span class="t-tag">&gt;</span>
    Belgeleri oku
  <span class="t-tag">&lt;/BaseButton&gt;</span>
<span class="t-tag">&lt;/template&gt;</span></code></pre>
  </section>
</template>

<style scoped>
.editor-preview {
  overflow: hidden;
  border: 1px solid rgba(100, 90, 170, 0.2);
  border-radius: var(--radius-cards);
  background: var(--color-dark-editor-surface);
  box-shadow: var(--shadow-md);
  font-family: var(--font-zed-mono);
}

.editor-preview__topbar {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--spacing-12);
  padding: 10px 16px;
  border-bottom: 1px solid rgba(100, 90, 170, 0.15);
  color: rgba(180, 175, 220, 0.45);
  font-size: 11px;
}

.editor-preview__dots {
  display: flex;
  gap: 6px;
}

.dot {
  width: 8px;
  height: 8px;
  border-radius: 999px;
}
.dot--red    { background: var(--color-rosewood-red); }
.dot--yellow { background: var(--color-golden-ochre); }
.dot--green  { background: var(--color-mint); }

.editor-preview__filename {
  flex: 1;
  color: rgba(180, 175, 220, 0.4);
}

.editor-preview__code {
  margin: 0;
  overflow-x: auto;
  padding: 24px;
  color: rgba(210, 215, 240, 0.85);
  font-size: 12.5px;
  letter-spacing: 0.04em;
  line-height: 1.8;
}

.t-tag  { color: #7EC8B8; }
.t-attr { color: #9D91D6; }
.t-str  { color: #C9A86A; }
</style>
