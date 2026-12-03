# Ficha — PowerBI-HTML

> Ficha de este repo. Su experto (`.claude/agents/experto.md`) la lee en cada PR.
> Se mantiene con las reglas internas del mantenedor.
> La aprueba el padre, por delegación, en la línea `Aprobada:`. Cambiar la ficha pide una aprobación nueva.

## Qué es

- **Qué construye y para quién:** una galería pública y gratuita de visuales **HTML Content** para
  Power BI. Cada visual es una carpeta con su medida DAX suelta, un PBIP sobre el modelo maestro
  Contoso-Retail, su README, su foto, su tarjeta y un zip. La leen quienes usan Power BI, y la web
  csalcedodatabi.com la consume: sus fichas de la galería HTML enlazan estas carpetas y estos zips.
- **Rol** (`repo-roles`): salida publicada. No es una herramienta: los visuales se construyen fuera
  y aquí llega el resultado terminado.
- **Gemelo público/privado:** tiene un taller privado donde se construyen los visuales; no se nombra
  aquí. Hermano público de PowerBI-Deneb.

## Norte

- **Plan actual:** los issues abiertos de este repo; cada PR responde a uno (el que creó esta ficha es el #16).
- **Lo que este repo NO es:**
  - el taller donde se construyen los visuales, ni la herramienta que los genera;
  - la web: las fichas y la página de la galería viven en el repo de la web y no se tocan desde aquí;
  - un sitio para datos reales: solo el maestro Contoso-Retail, nunca datos ni nombres de un cliente;
  - un escaparate de lo de pago: un visual gratuito responde una pregunta con una técnica (TOP T33).

## Zonas protegidas

Lo que no se toca sin un paso del plan que lo nombre:

- Los nombres de carpeta (`Nombre_Con_Guiones_Bajos/`) y de sus archivos publicados
  (`<Carpeta>.zip`, `preview.png`, `card.png`, `demo.gif`, `pbip/<Carpeta>.pbip`, `<slug>.dax`) — la
  web y el README los enlazan por ruta; renombrar uno rompe una descarga publicada.
- La rejilla de la galería del `README.md` raíz — cada visual tiene su celda con `<Carpeta>/card.png`;
  `tools/check-package.ps1` la exige.
- `publicCustomVisuals` de cada `definition/report.json` — quitar un id deja el visual en blanco
  («add it to this report first»); un paquete solo **añade** ids.
- El modelo maestro Contoso-Retail de cada `pbip/*.SemanticModel/` — lee los datos públicos de
  SampleDataSets; cambiar su origen o sus tablas en un paquete lo separa de los demás. Su función
  de tipado se llama `ChangeTypeFxNoErrors` (#17); un paquete nuevo parte de un maestro que ya la
  lleve con ese nombre.
- `tools/check-package.ps1`, `tools/check-gallery.ps1` y `.github/workflows/check.yml` — son la puerta de entrada; relajarlos pide
  un issue que lo diga.
- `LICENSE` (MIT) y `CONTRIBUTING.md` — el contrato con quien descarga y con quien contribuye.

## Capa y feedback

- **Capa de nodo** (ADR 0023): ninguna; es salida publicada.
- **Skill de feedback:** ninguna propia. Lo que falle de la herramienta que construye los visuales
  va a la skill de feedback de esa herramienta, nunca se parchea aquí a mano.

## Check y experto

- **Check de CI requerido:** `gallery check` (workflow `check`), exigido por el ruleset
  `main protegida` de `main` (0 aprobaciones). Mira solo lo que añade cada PR: sin secretos, sin
  IDs de tenant ni de área de trabajo, sin rutas locales, sin correos, sin el nombre de la librería
  interna, JSON válido, el texto de los zips cambiados y
  `tools/check-package.ps1` en cada carpeta de visual tocada.
- **Suite de tests:** `pwsh -NoProfile -File tools/check-gallery.ps1 -Base origin/main` e
  `Import-Module Pester -MinimumVersion 5.0 -MaximumVersion 5.99; Invoke-Pester tests`.
- **Runner:** GitHub (`windows-latest`, repo público).
- **Formato de tag:** ninguno; la galería no saca versiones (la web enlaza `main`). Sin release-please.
- **Experto:** `.claude/agents/experto.md`
- **¿Plugin del directorio?:** no.
- **Partes visibles que aprueba Cristóbal:** cada visual nuevo o cambiado, abierto en Power BI
  Desktop o en su foto. Con su OK citado en la PR, el experto solo revisa lo que él no ve.

## Aprobación

Aprobada: 2026-12-02 (padre, por delegación: Cristóbal, 2026-12-02, «si ya esta entonce ok para Sigue pendiente tu OK a la CSalcedoDataBI/PowerBI-HTML#19 (quitar […] de los paquetes) y que apruebes su ficha»; ficha cambiada en la #19, issue #17. Antes: Cristóbal, 2026-12-02, «Ok, por favor, sí, dale un experto propio», en la #18)
