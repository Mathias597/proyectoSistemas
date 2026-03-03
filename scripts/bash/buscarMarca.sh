#!/bin/bash

ruta="/tiendas/mYm"

while true; do
	clear
	echo -e "BUSCAR MARCA\n"
	echo -e "Estas son todas las categorias existentes elija una "
	echo ""
	ls /tiendas/mYm/
	echo ""
	read -e -p "Introduzca el nombre de la categoria o pulse s para salir " nombreCategoria
	echo ""
	if [[ "$nombreCategoria" == "S" || "$nombreCategoria" == "s" ]]; then
		exit
	elif [[ -d "$ruta/$nombreCategoria" ]]; then
		contenido=$(ls "/tiendas/mYm/$nombreCategoria")
		if [[ -z "$contenido" ]]; then
			read -n1 -p "La categoria $nombreCategoria no tiene marcas disponibles, elige otra categoria o creale una marca"
			continue
			read -n1 -p "La categoria $nombreCategoria no existe "
			echo ""
			read -p "Pulse enter para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi
		else
			break
		fi
	else
		echo -e "La categoria no existe\n"
		read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi
	fi
done

while true; do
	clear
	echo -e "Estas son las marcas existentes dentro de la categoria $nombreCategoria\n"
	ls /tiendas/mYm/$nombreCategoria
	echo ""
	read -e -p "Introduzca el nombre de la marca a la que quiere acceder " nombreMarca
	echo ""
	if [[ ! -d "$ruta/$nombreCategoria/$nombreMarca" ]]; then
		read -n1 -p "No existe la marca $nombreMarca dentro de esta categoria"
		echo ""
		read -p "Pulse enter para continuar o s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi
	else
		break
	fi
done

while true; do
	clear
	echo -e "Marca: $nombreMarca \n"
	read -p "Que desea hacer? Editar(e), Borrar(b), Volver(v) " decision
	if [[ "$decision" == "E" || "$decision" == "e" ]]; then
		read -e -p "Indique el nuevo nombre de la marca " nuevoNombreMarca

		if [[ "$nuevoNombreMarca" == "" ]]; then
			echo -e "No se ha introducido ningun nombre para la marca\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nuevoNombreMarca" =~ " " ]]; then
			echo -e "El nombre de la marca no puede contener espacio en blanco\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nuevoNombreMarca" == ^. ]];then
			echo -e "El nombre de la marca no puede empezar por punto\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nuevoNombreMarca" =~ "/" ]];then
			echo -e "El nombre de la marca no puede contener el caracter /\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nuevoNombreMarca" =~ [^a-zA-Z0-9_-] ]];then
			echo -e "El nombre de la marca solo puede contener letras, numeros, guion y guion bajo\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi
			

		elif [[ -d "$ruta/$nombreCategoria/$nuevoNombreMarca" ]]; then
			while true; do
				clear
				read -p "Estas seguro de que quieres mantener el mismo nombre?[S/N] " confirmacion
				if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
					echo "El nombre de la marca se mantuvo en $nombreMarca"
					exit
				elif [[ "$confirmacion" == "N" || "$confirmacion" == "n" ]]; then
					break
				fi
			done

		else
		clear
		read -p "Estas seguro de que quieres cambiar el nombre de la marca a $nuevoNombreMarca? Pulsa s para confirmar " confirmacion
			if [[ "$confirmacion" == "s" || "$confirmacion" == "S" ]]; then
				mv $ruta/$nombreCategoria/$nombreMarca $ruta/$nombreCategoria/$nuevoNombreMarca
				echo "Se renombro la marca a  $nuevoNombreMarca"
				exit

			else
				echo "No se renombro la categoria"
				read -p "Pulse una tecla para continuar o s para salir " confirmacion
				if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
					exit
				fi
			fi
		fi

	elif [[ "$decision" == "B" || "$decision" == "b" ]]; then
		while true; do
			clear
			echo -e "ELIMINAR MARCA\n"
			echo "Atencion"
			echo -e "Marca con nombre $nombreMarca\n"
			read -p "Realmente desea eliminar esta marca?[S/N] " decision

			if [[ "$decision" == "S" || "$decision" == "s" ]]; then
				echo -e "ELIMINAR MARCA\n\n"
				rm -r "$ruta/$nombreCategoria/$nombreMarca"
				echo -e "La marca $nombreNombre fue eliminada con exito\n\n"
				echo "Pulsa enter para volver al menu"
				exit
			elif [[ "$decision" == "N" || "$decision" == "n" ]]; then
				echo "La categoria $nombreCategoria no fue eliminada"
				echo "Pulsa enter para volver al menu"
				exit
			fi
		done

	elif [[ "$decision" == "V" || "$decision" == "v" ]]; then
		exit
	fi
done
