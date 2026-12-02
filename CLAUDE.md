# PowerBI-HTML

Galería pública y gratuita de visuales HTML Content para Power BI sobre el maestro Contoso-Retail.
La web csalcedodatabi.com enlaza sus carpetas y sus zips. **Repo público:** todo lo que entra se publica.

- **Norte:** [`FICHA.md`](FICHA.md). Cómo se publica un visual: [`CONTRIBUTING.md`](CONTRIBUTING.md).
- **Quién fusiona:** el experto (`.claude/agents/experto.md`), por PR, con el check `gallery check`
  en verde. Todo cambio entra por PR; el ruleset `main protegida` solo deja saltárselo al
  administrador, y eso no se usa para fusionar.
- **Antes de abrir la PR:** `pwsh -NoProfile -File tools/check-gallery.ps1 -Base origin/main` e
  `Import-Module Pester -MinimumVersion 5.0 -MaximumVersion 5.99; Invoke-Pester tests`.
- **Nunca:** secretos, IDs de un servicio real de Power BI, rutas locales, nombres o datos de un
  cliente, ni el nombre de la librería interna (patrón en `tools/check-gallery.ps1`; la función
  heredada del modelo maestro espera al #17).
- **Otros repos no se tocan desde aquí:** la web tiene su propia PR; un fallo de la herramienta que
  construye los visuales va a la skill de feedback de esa herramienta.
