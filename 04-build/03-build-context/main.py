productos = {101: "Botas", 104: "Mochila", 107: "Bastones"}


def listar_productos():
    for codigo, nombre in productos.items():
        print(f"{codigo}: {nombre}")


if __name__ == "__main__":
    print("Hola desde miapp")
    listar_productos()
