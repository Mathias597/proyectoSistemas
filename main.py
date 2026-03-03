import curses
import json
import subprocess
from time import sleep
from pathlib import Path
import os

def crearCategoria():

	curses.endwin()
	subprocess.run(["bash", "./scripts/bash/crearCategoria.sh"])
	terminal.getch()



def crearMarca():
	curses.endwin()
	subprocess.run(["bash", "./scripts/bash/crearMarca.sh"])
	terminal.getch()
	
def crearProducto():

	curses.endwin()
	subprocess.run(["bash", "./scripts/bash/crearProducto.sh"])
	terminal.getch()



def menuCrear():

	opciones = ["CATEGORIA", "MARCA", "PRODUCTO", "VOLVER"]
	seleccion = 0
	
	while True:
		terminal.clear()
		terminal.addstr("CREAR MENU")
		terminal.addstr(7, 0, "Selecciona una opcion")
		
		for i, opcion in enumerate(opciones):
			if i == seleccion:
				terminal.addstr(i + 2, 0, opcion, curses.A_REVERSE)
			else: 
				terminal.addstr(i + 2, 0, opcion)
				

		tecla = terminal.getch()
		
		if tecla == ('q'):
			break
		elif tecla == curses.KEY_DOWN and seleccion < len(opciones) - 1:
			seleccion += 1
		elif tecla == curses.KEY_UP and seleccion > 0:
			seleccion -= 1
		elif tecla == ord("\n"):
			if seleccion == 0:
				crearCategoria()
			elif seleccion == 1:
				crearMarca()
			elif seleccion == 2:
				crearProducto()
			elif seleccion == 3:
				break


def buscarPorCodigo():
	curses.endwin()
	subprocess.run(["bash", "./scripts/bash/buscarPorCodigo.sh"])
	terminal.getch()


def buscarPorDescripcion():
	curses.endwin()
	subprocess.run(["bash", "./scripts/bash/buscarPorDescripcion.sh"])
	terminal.getch()

def buscarCategoria():
	curses.endwin()
	subprocess.run(["bash", "./scripts/bash/buscarCategoria.sh"])
	terminal.getch()

def buscarMarca():
	curses.endwin()
	subprocess.run(["bash", "./scripts/bash/buscarMarca.sh"])
	terminal.getch()




def salir():
	
	opciones = ["Si", "No"]
	seleccion = 0
	
	while True:
		
		terminal.clear()
		terminal.addstr("Realmente deseas salir?")
		terminal.addstr(4, 0,"Selecciona una opcion")
		for i, opcion in enumerate(opciones):
			
			columna = (i*10)+2
			if i == seleccion:
				terminal.addstr(2, columna, opcion, curses.A_REVERSE)
			else:
				terminal.addstr(2, columna, opcion)
				
		tecla = terminal.getch()
		if tecla == ord('q'):
			break
		elif tecla == curses.KEY_RIGHT and seleccion < len(opciones)-1:
			seleccion += 1
		elif tecla == curses.KEY_LEFT and seleccion > 0:
			seleccion -= 1
		elif tecla == ord('\n'):
			if seleccion == 0:
				exit()
			else:
				break


def menu(terminal):
	opciones = ["CREAR", "BUSCAR", "SALIR"]
	seleccion = 0
	
	while True:
		terminal.clear()
		
		terminal.addstr("MENU PRINCIAL")
		terminal.addstr(len(opciones)+3, 0, "Selecciona una opcion")
		for i, opcion in enumerate(opciones):
			if i == seleccion:
				terminal.addstr(i + 2, 0, opcion, curses.A_REVERSE)
			else: 
				terminal.addstr(i + 2, 0, opcion)
				

		tecla = terminal.getch()
		
		if tecla == ('q'):
			break
		elif tecla == curses.KEY_DOWN and seleccion < len(opciones) - 1:
			seleccion += 1
		elif tecla == curses.KEY_UP and seleccion > 0:
			seleccion -= 1
		elif tecla == ord("\n"):
			if seleccion == 0:
				menuCrear()
			elif seleccion == 1:
				menuBuscar()
			elif seleccion == 2:
				salir()

def menuBuscar():
	opciones = ["POR CODIGO PRODUCTO","POR DESCRIPCION PRODUCTO","CATEGORIA", "MARCA",  "VOLVER"]
	seleccion = 0

	while True:
		terminal.clear()
		terminal.addstr("MENU BUSCAR")
		terminal.addstr(8, 0, "Selecciona una opcion")
		for i, opcion in enumerate(opciones):
			if i == seleccion:
				terminal.addstr(i + 2, 0, opcion, curses.A_REVERSE)
			else:
				terminal.addstr(i + 2, 0, opcion)

		tecla = terminal.getch()

		if tecla == ('q'):
			break
		elif tecla == curses.KEY_DOWN and seleccion < len(opciones) - 1:
			seleccion += 1
		elif tecla == curses.KEY_UP and seleccion > 0:
			seleccion -= 1
		elif tecla == ord("\n"):
			if seleccion == 0:
				buscarPorCodigo()
			elif seleccion == 1:
				buscarPorDescripcion()
			elif seleccion == 2:
				buscarCategoria()
			elif seleccion == 3:
				buscarMarca()
			elif seleccion == 4:
				break


if __name__ == '__main__':
	print("menu")
	terminal = curses.initscr()
	
	terminal.keypad(True)
	curses.noecho()
	curses.cbreak()
	curses.curs_set(0)
	
	try:
		menu(terminal)
	finally:
		curses.nocbreak()
		terminal.keypad(False)
		curses.echo()
		curses.endwin()
