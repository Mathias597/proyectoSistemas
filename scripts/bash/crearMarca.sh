#!bin/bash

ruta="/tiendas/mYm"

while true; do
	clear
	echo -e "Estas son las categorias existentes:\n"
	ls /tiendas/mYm/
	echo ""
	read -p "Introduzca la categoria a la que quiere acceder o pulsa s para volver al menu anterior " nombreCategoria
	if [[ "$nombreCategoria" == "S" || "$nombreCategoria" == "s" ]]; then
		exit
	fi
	echo ""
	
	if [[ -d "$ruta/$nombreCategoria" ]]; then
		read -p "Introduzca el nombre de la nueva marca " nombreMarca
		echo ""
		if [[ "$nombreMarca" == "" ]]; then
			echo -e "No se ha introducido ningun nombre para la marca\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nombreMarca" =~ " " ]]; then
			echo -e "El nombre de la marca no puede contener espacio en blanco\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nombreMarca" == ^. ]];then
			echo -e "El nombre de la marca no puede empezar por punto\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nombreMarca" =~ "/" ]];then
			echo -e "El nombre de la marca no puede contener el caracter /\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi

		elif [[ "$nombreMarca" =~ [^a-zA-Z0-9_-] ]];then
			echo -e "El nombre de la marca solo puede contener letras, numeros, guion y guion bajo\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi
			

		elif [[ -d "$ruta/$nombreCategoria/$nombreMarca" ]]; then
			echo -e "Error la marca ya existe\n"
			read -p "Pulse una tecla para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi
		else
			mkdir "$ruta/$nombreCategoria/$nombreMarca"
			echo "Se creo la marca $nombreMarca "
			exit
		fi

	else
		echo -e "La categoria no existe\n"
		read -p "Pulse enter para continuar o s para salir " confirmacion
			if [[ "$confirmacion" == "S" || "$confirmacion" == "s" ]]; then
				exit
			fi
	fi
done
