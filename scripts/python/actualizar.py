import sys
import json

archivo = sys.argv[1]
nombre = sys.argv[2]
descripcion = sys.argv[3]
precio = sys.argv[4]
stock = sys.argv[5]
material = sys.argv[6]
color = sys.argv[7]
talla = sys.argv[8]

datos = {
    "nombre": nombre,
    "descripcion": descripcion,
    "precio": precio,
    "stock": stock,
    "material": material,
    "color": color,
    "talla": talla
}

with open(archivo, "w") as f:
    json.dump(datos, f, indent=4)
