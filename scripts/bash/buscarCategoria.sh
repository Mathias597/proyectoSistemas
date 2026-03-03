#!/bin/bash

ruta="/tiendas/mYm"

while true; do
	clear
	echo -e "BUSCAR CATEGORIA\n"
	echo -e "Estas son todas las categorias existentes\n"

	ls /tiendas/mYm/
	echo ""
	read -e -p "Introduzca el nombre de la categoria que quiere cambiar: " nombreCategoria
	echo ""
	if [[ ! -d "$ruta/$nombreCategoria" ]]; then
		read -n1 -p "No existe la categoria $nombreCategoria"
		echo ""
		read -p "Pulse enter para continuar o s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi
	else
		break
	fi
done

read -p "Que desea hacer? Editar(e), Borrar(b), Volver(v) " decision
if [[ "$decision" == "E" || "$decision" == "e" ]]; then
	while true; do
		clear
		echo -e "EDITAR CATEGORIA\n"
		read -e -p "Indique el nuevo nombre de la categoria: " nuevoNombreCategoria
		if [[ "$nuevoNombreCategoria" == "" ]]; then
			echo "No se ha introducido ningun nombre para la categoria"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nuevoNombreCategoria" =~ " " ]]; then
			echo "El nombre de la categoria no puede contener espacio en blanco"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nuevoNombreCategoria" =~ "/" ]];then
			echo "EL nombre de la categoria no puede contener el caracter /"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nuevoNombreCategoria" =~ [^a-zA-Z0-9_-] ]];then
			echo "EL nombre de la categoria no puede contener caracteres especiales"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi
			

		elif [[ -d "$ruta/$nuevoNombreCategoria" ]]; then
			while true; do
				clear
				read -p "Estas seguro de que quieres mantener el mismo nombre?[S/N] " confirmacion
				if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
					echo "El nombre de la categoria se mantuvo en $nombreCategoria "
					exit
				elif [[ "$confirmacion" == "N" || "$confirmacion" == "n" ]]; then
					break
				fi
			done
		else
			clear
			read -p "Estas seguro de que quieres cambiar el nombre de la categoria a $nuevoNombreCategoria? Pulsa s para confirmar " confirmacion
				if [[ "$confirmacion" == "s" || "$confirmacion" == "S" ]]; then
					mv $ruta/$nombreCategoria $ruta/$nuevoNombreCategoria
					echo "Se renombro la categoria a  $nuevoNombreCategoria"
					exit

				else
					echo "No se renombro la categoria"
					read -p "Pulse una tecla para continuar o s para salir " confirmacion
					if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
						exit
					fi
				fi
		fi
	done
elif [[ "$decision" == "B" || "$decision" == "b" ]]; then
	while true; do
		clear
		echo -e "ELIMINAR CATEGORIA\n"
		echo "Atencion"
		echo -e "Categoria con nombre $nombreCategoria\n"
		read -p "Realmente desea eliminar esta categoria?[S/N] " decision

		if [[ "$decision" == "S" || "$decision" == "s" ]]; then
			echo -e "ELIMINAR CATEGORIA\n\n"
			rm -r "$ruta/$nombreCategoria"
			echo -e "La categoria $nombreCategoria fue eliminada con exito\n\n"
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
