# METADATA
# title: Las imágenes no se ejecutan como root
# custom:
#   name: sin-root
#   not_compliant_title: La imagen se ejecuta como root
package docker.scout

import rego.v1

default pass := false

pass if count(violation) == 0

violation contains v if {
    usuario := object.get(input.source.image.config.config, "User", "")
    split(usuario, ":")[0] in {"", "0", "root"}
    v := {"message": "La imagen se ejecuta como root", "detail": {"usuario": usuario}}
}
