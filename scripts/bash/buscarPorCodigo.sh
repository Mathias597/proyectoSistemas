#!/bin/bash

while true; do
	clear
	echo -e "BUSCAR POR COD PRODUCTO\n"
	read -p "Indica el codigo: " codigo
	echo ""
	ruta=$(find /tiendas/mYm -name "$codigo.json")
	
	if [[ $ruta == "" ]]; then
		echo -e "No se ha encontrado ninguna coincidencia\n "
		read -n1 -p "Pulsa una tecla para volver o intentarlo de nuevo "

	else
		read -n1 -p "El producto con codigo $codigo se encuentra en  $ruta"
		echo ""
		break
	fi
done

nombre=$(jq -r '.nombre' $ruta)
descripcion=$(jq -r '.descripcion' $ruta)
precio=$(jq -r '.precio' $ruta)
stock=$(jq -r '.stock' $ruta)
material=$(jq -r '.material' $ruta)
color=$(jq -r '.color' $ruta)
talla=$(jq -r '.talla' $ruta)

echo "nombre: $nombre"
echo "descripcion: $descripcion"
echo "precio: $precio"
echo "stock: $stock"
echo "material: $material"
echo "color: $color"
echo "talla: $talla"
echo ""

while true; do
	read -p "Que desea hacer? Editar(e), Borrar(b), Volver(v) " decision

	if [[ "$decision" == "E" || "$decision" == "e" ]]; then

		while true; do
			clear
			error=false
			salir=true
			if [[ "$error" == true ]]; then
				echo -e "Error, alguno de los datos introducidos estan mal\n"
				read -p "Pulse una tecla para continuar o s para salir " confirmacion
				echo ""
				if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
					exit
				fi
				clear
			fi

			echo "Nombre actual: $nombre"
			read -e -p "Nuevo nombre (enter para mantener) " -i "$nombre" nombre
			echo ""
			if [[ "$nombre" == "" ]]; then
				echo -e "Error, no se ha introducido ningun nombre\n"
				salir=false
				error=true
			fi

			echo "Descripcion actual: $descripcion"
			read -e -p "Nueva descripcion (enter para mantener) " -i "$descripcion" descripcion
			echo ""
			if [[ "$descripcion" == "" ]]; then
				echo -e "Error, no se ha introducido ninguna descripcion\n"
				salir=false
				error=true
			fi

			echo "Precio actual: $precio"
			read -e -p "Nuevo precio (enter para mantener) " -i "$precio" precio
			echo ""
			if [[ ! "$precio" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
				echo -e "El precio solo puede contener numeros y decimales\n"
				salir=false
				error=true
			fi

			echo "Stock actual: $stock"
			read -e -p "Nuevo stock (enter para mantener) " -i "$stock" stock
			echo ""
			if [[ ! "$stock" =~ [0-9]+$ ]]; then
				echo -e "El stock solo puede ser un numero entero positivo\n"
				salir=false
				error=true
			fi

			echo "Material actual: $material"
			read -e -p "Nuevo material (enter para mantener) " -i "$material" material
			echo ""
			if [[ "$material" == "" ]]; then
				echo -e "Error, no se ha introducido ningun material\n"
				salir=false
				error=true
			fi

			echo "Color actual: $color"
			read -e -p "Nuevo color (enter para mantener) " -i "$color" color
			echo ""
			if [[ ! "$color" =~ [A-Za-z] ]]; then
				echo -e "El color solo puede contener letras\n"
				salir=false
				error=true
			fi

			echo "Talla actual: $talla"
			read -e -p "Nueva talla (enter para mantener) " -i "$talla" talla
			echo ""
			if [[ ! "$talla" =~ [0-9]+$ ]]; then
				echo -e "La talla solo puede ser un numero entero positivo\n"
				salir=false
				error=true
			fi

			if [[ "$salir" == true ]]; then
				python3 scripts/python/actualizar.py "$ruta" "$nombre" "$descripcion" "$precio" "$stock" "$material" "$color" "$talla"
				clear
				echo -e "EDITAR PRODUCTO\n\n"
				echo -e "Producto con codigo $codigo editado con exito\n"
				read -n1 -p "Pulsa una tecla para volver al menu"
				exit
			fi
		done

	elif [[ "$decision" == "B" || "$decision" == "b" ]]; then
		while true; do
			clear
			echo -e "ELIMINAR PRODUCTO\n"
			echo "Atencion"
			echo -e "Producto con codigo $codigo\n"
			read -p "Realmente desea eliminar este producto?[S/N] " decision

			if [[ "$decision" == "S" || "$decision" == "s" ]]; then
				echo -e "ELIMINAR PRODUCTO\n\n"
				rm "$ruta"
				echo -e "El producto $codigo fue eliminado con exito\n\n"
				read -n1 -p "Pulsa enter para volver al menu "
				exit
			elif [[ "$decision" == "N" || "$decision" == "n" ]]; then
				echo "El producto $codigo no fue eliminado"
				echo "Pulsa una enter para volver al menu"
				exit
			fi
		done


	elif [[ "$decision" == "V" || "$decision" == "v" ]]; then
		exit
	fi
done

