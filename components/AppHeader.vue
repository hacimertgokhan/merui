<template>
  <header class="app-header">
    <nav class="page-shell app-header__inner" aria-label="Ana gezinti">

      <!-- Sol: Logo + Linkler -->
      <div class="app-header__left">
        <NuxtLink to="/" class="app-header__brand">
          <img src="/Logo.png" alt="Mer UI" class="app-header__logo" />
        </NuxtLink>

        <div class="app-header__links">
          <NuxtLink to="/components" class="app-header__link">Bileşenler</NuxtLink>
          <a href="/#ozellikler" class="app-header__link">Özellikler</a>
          <a href="/#baslangic" class="app-header__link">Başlangıç</a>
        </div>
      </div>

      <!-- Sağ: GitHub + Başla -->
      <div class="app-header__right">
        <a
          href="https://github.com/hacimertgokhan/merui"
          target="_blank"
          rel="noopener noreferrer"
          class="app-header__link app-header__github"
          aria-label="GitHub'da aç"
        >
          <svg width="16" height="16" viewBox="0 0 24 24" fill="currentColor" aria-hidden="true">
            <path d="M12 2C6.477 2 2 6.484 2 12.017c0 4.425 2.865 8.18 6.839 9.504.5.092.682-.217.682-.483 0-.237-.008-.868-.013-1.703-2.782.605-3.369-1.343-3.369-1.343-.454-1.158-1.11-1.466-1.11-1.466-.908-.62.069-.608.069-.608 1.003.07 1.531 1.032 1.531 1.032.892 1.53 2.341 1.088 2.91.832.092-.647.35-1.088.636-1.338-2.22-.253-4.555-1.113-4.555-4.951 0-1.093.39-1.988 1.029-2.688-.103-.253-.446-1.272.098-2.65 0 0 .84-.27 2.75 1.026A9.564 9.564 0 0112 6.844c.85.004 1.705.115 2.504.337 1.909-1.296 2.747-1.027 2.747-1.027.546 1.379.202 2.398.1 2.651.64.7 1.028 1.595 1.028 2.688 0 3.848-2.339 4.695-4.566 4.943.359.309.678.92.678 1.855 0 1.338-.012 2.419-.012 2.747 0 .268.18.58.688.482A10.019 10.019 0 0022 12.017C22 6.484 17.522 2 12 2z"/>
          </svg>
          <span>GitHub</span>
        </a>

        <div class="app-header__divider" />

        <NuxtLink to="/components" class="app-header__cta">
          Başla
          <svg width="11" height="11" viewBox="0 0 12 12" fill="none" aria-hidden="true">
            <path d="M2.5 6h7M7 3l3 3-3 3" stroke="currentColor" stroke-width="1.5"
                  stroke-linecap="round" stroke-linejoin="round"/>
          </svg>
        </NuxtLink>
      </div>

    </nav>
  </header>
</template>

<style scoped>
.app-header {
  position: sticky;
  top: 0;
  z-index: 50;
  border-bottom: 1px solid rgba(100, 90, 170, 0.2);
  background: rgba(10, 11, 22, 0.82);
  backdrop-filter: blur(24px);
  -webkit-backdrop-filter: blur(24px);
}

.app-header__inner {
  display: flex;
  align-items: center;
  justify-content: space-between;
  gap: var(--spacing-16);
  min-height: 58px;
}

/* ── Sol blok ────────────────────────────────────────────── */
.app-header__left {
  display: flex;
  align-items: center;
  gap: var(--spacing-16);
  flex: 1;
}

.app-header__brand {
  display: inline-flex;
  align-items: center;
  flex-shrink: 0;
  text-decoration: none;
}

.app-header__logo {
  height: 86px;
  width: auto;
  object-fit: contain;
  filter: brightness(0) invert(1) opacity(0.9);
}

/* ── Nav linkleri ───────────────────────────────────────── */
.app-header__links {
  display: flex;
  align-items: center;
  gap: 2px;
}

.app-header__link {
  padding: 5px 10px;
  border-radius: var(--radius-default);
  color: var(--color-carbon-gray);
  font-size: 13px;
  font-weight: 400;
  transition: color 0.14s;
  white-space: nowrap;
}

.app-header__link:hover,
.app-header__link.router-link-active {
  color: var(--color-off-black-text);
}

/* ── Sağ blok ────────────────────────────────────────────── */
.app-header__right {
  display: flex;
  align-items: center;
  gap: var(--spacing-4);
  flex-shrink: 0;
}

.app-header__github {
  display: inline-flex;
  align-items: center;
  gap: 6px;
  padding: 5px 10px;
}

.app-header__divider {
  width: 1px;
  height: 16px;
  background: rgba(120, 110, 195, 0.2);
  margin: 0 4px;
}

.app-header__cta {
  display: inline-flex;
  align-items: center;
  gap: 5px;
  padding: 5px 10px;
  color: var(--color-primary);
  font-size: 13px;
  font-weight: 500;
  transition: color 0.14s;
  white-space: nowrap;
}

.app-header__cta:hover {
  color: var(--color-primary-hover);
}

@media (max-width: 720px) {
  .app-header__links {
    display: none;
  }
}

@media (max-width: 480px) {
  .app-header__github span {
    display: none;
  }
}
</style>
