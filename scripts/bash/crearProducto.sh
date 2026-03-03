#!/bin/bash

ruta="/tiendas/mYm"

while true; do
	clear
	echo -e "Estas son las categorias existentes\n"
	ls /tiendas/mYm/
	echo ""
	read -e -p "Introduzca la categoria a la que quiere acceder o pulse s para salir " nombreCategoria
	echo ""
	if [[ "$nombreCategoria" == "S" || "$nombreCategoria" == "s" ]]; then
		exit

	elif [[ -d "$ruta/$nombreCategoria" ]]; then
		contenido=$(ls "/tiendas/mYm/$nombreCategoria")
		if [[ -z "$contenido" ]]; then
			read -n1 -p "La categoria $nombreCategoria no tiene marcas disponibles, elige otra categoria o creale una marca"
			continue
		else
			while true; do
				clear
				echo "$contenido"
				echo -e "Estas son las marcas existente dentro de la categoria $nombreCategoria\n"
				ls "$ruta/$nombreCategoria/"
				echo ""
				read -p "Introduzca la marca a la que quiere acceder dentro de la categoria $nombreCategoria " nombreMarca
				echo ""

				if [[ -d "$ruta/$nombreCategoria/$nombreMarca" ]]; then
					while true; do
						clear
						echo -e "CREAR PRODUCTO\n\n"
						read -p "Indica el codigo de producto: " nombreProducto
						echo -e "\n"
						echo "Vas a proceder a crear el producto $nombreProducto"
						read -p "Es correcto?[S/N] " confirmacion

						productoExistente=$(find "$ruta" -name "$nombreProducto.json")
						if [[ -n "$productoExistente" ]]; then
							echo -e "Error, el codigo $codigo ya existe\n"
							read -p "Pulse una tecla para continuar o s para salir " confirmacion
							echo ""
							if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
								exit
							else
								continue
							fi

						else
							if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
							
								if [[ "$nombreProducto" == "" ]]; then
									echo -e "No se ha insertado ningun nombre para el producto\n"
									read -p "Pulse una tecla para continuar o s para salir " confirmacion
									echo ""
									if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
										exit
									fi

								elif [[ "$nombre" =~ [^a-zA-Z0-9_-] ]]; then
									echo -e "El nombre del producto solo puede contener numeros o letras\n"
										read -p "Pulse una tecla para continuar o s para salir " confirmacion
									if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
										exit
									fi

								elif [[ -d "$ruta/$nombreCategoria/$nombreMarca/$nombreProducto" ]]; then
									echo -e "Error, ya existe un producto con ese nombre\n"
									read -p "Pulse una tecla para continuar o s para salir " confirmacion
									if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
										exit
									fi
								else
									break
								fi

							elif [[ "$confirmacion" == "N" || "$confirmacion" == "n" ]]; then
								exit
							fi
						fi
					done

					while true; do
						error=false
						salir=true
						if [[ "$error" == true ]]; then
							echo -e "Error, alguno de los datos introducidos estan mal\n"
							read -p "Pulse una tecla para continuar o s para salir " confirmacion
							echo ""
							if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
								exit
							fi
						fi
						
						clear
						echo -e "Introduzca la informacion del producto\n"
						read -p "Nombre: " nombre
						if [[ "$nombre" == "" ]]; then
							echo -e "Error, no se ha introducido ningun nombre\n"
							salir=false
							error=true
						fi
						
						read -p "Descripción: " descripcion
						if [[ "$descripcion" == "" ]]; then
							echo -e "Error, no se ha introducido ningun nombre\n"
							salir=false
							error=true
						fi

						read -p "Precio: " precio
						if [[ ! "$precio" =~ ^[0-9]+([.][0-9]+)?$ ]]; then
							echo -e "El precio solo puede contener numeros y decimales\n"
							salir=false
							error=true

						fi
						read -p "Stock: " stock
						if [[ ! "$stock" =~ [0-9]+$ ]]; then
							echo -e "El stock solo puede ser un numero entero positivo\n"
							salir=false
							error=true
						fi

						read -p "Material: " material
						if [[ "$material" == "" ]]; then
							echo -e "Error, no se ha introducido ningun material\n"
							salir=false
							error=true
						fi

						read -p "Color: " color
						if [[ ! "$color" =~ [A-Za-z] ]]; then
							echo -e "El color solo puede contener letras\n"
							salir=false
							error=true

						fi
						read -p "Talla: " talla
						if [[ ! "$talla" =~ [0-9]+$ ]]; then
							echo -e "La talla solo puede ser un numero entero positivo\n"
							salir=false
							error=true
						fi

						if [[ "$salir" == true ]]; then
							break
						fi
						
					done

					while true; do
						clear
						echo -e "CREAR PRODUCTO\n"
						echo -e "Vas a proceder a crear el producto con codigo $nombreProducto. Revisa todos los campos\n" 

						echo "Nombre:  $nombre "
						echo "Descripcion: $descripcion"
						echo "Precio: $precio"
						echo "Stock: $stock "
						echo "Material: $material"
						echo "Color: $color"
						echo "Talla: $talla"
						echo ""

						read -p "La información es correcta?[S/N] " confirmacion
						
						if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
							productoJson="/tiendas/mYm/$nombreCategoria/$nombreMarca/$nombreProducto.json"
							touch "$productoJson"
							echo '{'                                > "$productoJson"
							echo "    \"nombre\": \"\","    >> "$productoJson"
							echo "    \"descripcion\": \"\"," >> "$productoJson"
							echo "    \"precio\": \"\","    >> "$productoJson"
							echo "    \"stock\": \"\","      >> "$productoJson"
							echo "    \"material\": \"\"," >> "$productoJson"
							echo "    \"color\": \"\","      >> "$productoJson"
							echo "    \"talla\": \"\""       >> "$productoJson"
							echo '}'                               >> "$productoJson"

							python3 scripts/python/actualizar.py "$productoJson" "$nombre" "$descripcion" "$precio" "$stock" "$material" "$color" "$talla"
							echo -e "\nSe ha creado el producto $nombreProducto correctamente\n "
							exit
						elif [[ "$confirmacion" == "N" || "$confirmacion" == "n" ]]; then
							clear
							read -n1 -p "No se creo el producto"
							exit
						fi
					done
				else
					echo -e "La marca no existe\n"
					read -p "Pulse cualquier tecla para continuar o s para salir " confirmacion
					if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
						exit
					fi
				fi

			done
		fi
	else
		echo -e "La categoria no existe\n"
		read -p "Desea continuar con la operacion? Pulse la tecla s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi
	fi

done

