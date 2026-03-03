#!/bin/bash

ruta="/tiendas/mYm"

while true; do
	clear
	echo -e "CREAR CATEGORIA\n"

	read -p "Indica el nombre de la nueva categoria: " nombreCategoria
	
	if [[ "$nombreCategoria" == "" ]]; then
		echo "No se ha introducido ningun nombre para la categoria"
		read -p "Pulse una tecla para continuar o s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi

	elif [[ "$nombreCategoria" =~ " " ]]; then
		echo "El nombre de la categoria no puede contener espacio en blanco"
		read -p "Pulse una tecla para continuar o s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi

	elif [[ "$nombreCategoria" =~ "/" ]];then
		echo "EL nombre de la categoria no puede contener el caracter /"
		read -p "Pulse una tecla para continuar o s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi

	elif [[ "$nombreCategoria" =~ [^a-zA-Z0-9_-] ]];then
		echo "EL nombre de la categoria no puede contener caracteres especiales"
		read -p "Pulse una tecla para continuar o s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi
		

	elif [[ -d "$ruta/$nombreCategoria" ]]; then
		echo "Error la categoria ya existe indique otra\n"
		read -p "Pulse una tecla para continuar o s para salir " confirmacion
		if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
			exit
		fi

	else 
		clear
		read -p " Estas seguro de que quieres crear la categoria $nombreCategoria? Pulsa s para aceptar " confirmacion
			if [[ "$confirmacion" == "s" || "$confirmacion" == "S" ]]; then
				mkdir "$ruta/$nombreCategoria"
				echo "Se creo la categoria $nombreCategoria"
				exit

			else
				echo "No se creo la categoria"
				read -p "Pulse una tecla para continuar o s para salir " confirmacion
				if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
					exit
				fi
			fi
	fi
done
