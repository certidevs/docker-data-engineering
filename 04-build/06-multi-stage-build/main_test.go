package main

import (
	"strings"
	"testing"
)

func TestMensaje(t *testing.T) {
	if !strings.HasPrefix(mensaje(), "Hola") {
		t.Errorf("saludo inesperado: %q", mensaje())
	}
}
