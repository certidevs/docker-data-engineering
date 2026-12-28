variable "TAG" {
  default = "dev"
}

group "default" {
  targets = ["portada", "api"]
}

target "_comun" {
  labels = {
    "org.opencontainers.image.version" = TAG
  }
}

target "portada" {
  inherits = ["_comun"]
  context  = "./portada"
  tags     = ["brujula-portada:${TAG}"]
}

target "api" {
  inherits = ["_comun"]
  context  = "./api"
  tags     = ["brujula-api:${TAG}"]
}

target "test" {
  context = "./api"
  target  = "test"
  output  = ["type=cacheonly"]
}

target "idiomas" {
  name     = "portada-${idioma}"
  inherits = ["portada"]
  matrix = {
    idioma = ["es", "en", "fr"]
  }
  args = {
    IDIOMA = idioma
  }
  tags = ["brujula-portada:${TAG}-${idioma}"]
}
