# Módulo 5. Registros

Lecciones del módulo, cada una con sus ficheros y sus órdenes:

| Lección | Carpeta |
|---|---|
| Publicar imágenes en Docker Hub | [`01-hub`](01-hub/) |
| Etiquetas, versiones y digests de imágenes | [`02-tags-versionado`](02-tags-versionado/) |
| Tokens, organizaciones y límites en Docker Hub | [`03-hub-tokens-organizaciones`](03-hub-tokens-organizaciones/) |
| Registry privado de contenedores | [`04-registry`](04-registry/) |
| Exportar y transferir imágenes | [`05-export-import`](05-export-import/) |
| SBOM y attestations de tus imágenes | [`06-sbom-attestations`](06-sbom-attestations/) |

Antes de ejecutar nada, desde la carpeta del repositorio:

```bash
uv sync
uv run python datos/descargar.py
```

Cada `README.md` de lección dice qué ficheros trae y cómo se ejecuta; la explicación del tema está en la lección del curso.
