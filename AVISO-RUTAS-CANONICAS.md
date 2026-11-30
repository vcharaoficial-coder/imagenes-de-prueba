# Aviso para agentes / chats de Cursor (2026-11-30)

El trabajo activo **ya no** debe usarse desde el NTFS del Toshiba:

- ❌ `/run/media/vchara/1/CODEX MESA DE TRABAJO/...`

Rutas canónicas (ext4 en `/mnt/trabajo-aislado`):

| Qué | Ruta |
|-----|------|
| Código / mods | `/mnt/trabajo-aislado/CARPETA DE TRABAJO/TRABAJO/` |
| Entregas (YA LISTO) | `/mnt/trabajo-aislado/CARPETA DE TRABAJO/YA LISTO/` |
| Classroom | `/mnt/trabajo-aislado/CLASSROOM/` |
| Página web | `/mnt/trabajo-aislado/PAGINA WEB/` |
| Skills / FPE | `/mnt/trabajo-aislado/SKILLS/` |
| LogiHUD | `/mnt/trabajo-aislado/LOGIHUD/` |
| Roblox | `/mnt/trabajo-aislado/ROBLXO GAME/` |
| SillyTavern mirror | `/mnt/trabajo-aislado/SILLYTAVERN/` |
| vPrime debug | `/mnt/trabajo-aislado/vPrime debug/` |

**Acción por chat:** al reabrir, actualiza cwd, `move_agent_to_root`, symlinks, scripts, fstab-less paths y builds a estas rutas; no escribas entregas al NTFS.
