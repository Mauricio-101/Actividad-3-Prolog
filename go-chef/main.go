package main

import (
	"bufio"
	"fmt"
	"os"
	"strings"
)

// Platillo representa un guiso y la lista de ingredientes necesarios.
type Platillo struct {
	Nombre       string
	Ingredientes []string
}

// Base de conocimiento: menú del restaurante.
var menu = map[string]Platillo{
	"mole": {
		Nombre:       "Mole",
		Ingredientes: []string{"pollo", "chile", "chocolate", "ajo", "cebolla", "tortilla"},
	},
	"cochinita": {
		Nombre:       "Cochinita pibil",
		Ingredientes: []string{"cerdo", "achiote", "naranja_agria", "ajo", "cebolla_morada"},
	},
	"tacos_pollo": {
		Nombre:       "Tacos de pollo",
		Ingredientes: []string{"pollo", "tortilla", "cebolla", "cilantro", "limon"},
	},
	"sopa_lima": {
		Nombre:       "Sopa de lima",
		Ingredientes: []string{"pollo", "lima", "jitomate", "ajo", "cebolla", "tortilla"},
	},
	"enchiladas": {
		Nombre:       "Enchiladas",
		Ingredientes: []string{"tortilla", "pollo", "salsa_roja", "crema", "queso", "cebolla"},
	},
}

// Base de conocimiento: inventario disponible en cocina.
var inventario = map[string]bool{
	"pollo":         true,
	"chile":         true,
	"chocolate":     true,
	"ajo":           true,
	"cebolla":       true,
	"tortilla":      true,
	"cerdo":         false,
	"achiote":       true,
	"naranja_agria": false,
	"cebolla_morada": true,
	"cilantro":      true,
	"limon":         false,
	"lima":          true,
	"jitomate":      true,
	"salsa_roja":    true,
	"crema":         false,
	"queso":         true,
}

// IngredientesFaltantes aplica la regla experta:
// un platillo se puede preparar si todos sus ingredientes existen en inventario.
func IngredientesFaltantes(clave string) ([]string, bool) {
	platillo, existe := menu[clave]
	if !existe {
		return nil, false
	}

	faltantes := []string{}
	for _, ingrediente := range platillo.Ingredientes {
		if !inventario[ingrediente] {
			faltantes = append(faltantes, ingrediente)
		}
	}
	return faltantes, true
}

func listarPlatillos() {
	fmt.Println("\nPlatillos disponibles:")
	for clave, platillo := range menu {
		fmt.Printf("- %s: %s\n", clave, platillo.Nombre)
	}
}

func mostrarIngredientes(clave string) {
	platillo, existe := menu[clave]
	if !existe {
		fmt.Println("No existe ese platillo en el menú.")
		return
	}
	fmt.Printf("\nIngredientes de %s:\n", platillo.Nombre)
	for _, ingrediente := range platillo.Ingredientes {
		fmt.Println("-", ingrediente)
	}
}

func verificarPlatillo(clave string) {
	platillo, existe := menu[clave]
	if !existe {
		fmt.Println("No existe ese platillo en el menú.")
		return
	}

	faltantes, _ := IngredientesFaltantes(clave)
	if len(faltantes) == 0 {
		fmt.Printf("\nSí se puede preparar %s. Hay todos los ingredientes.\n", platillo.Nombre)
		return
	}

	fmt.Printf("\nNo se puede preparar %s. Faltan ingredientes:\n", platillo.Nombre)
	for _, ingrediente := range faltantes {
		fmt.Println("-", ingrediente)
	}
}

func leerTexto(scanner *bufio.Scanner, mensaje string) string {
	fmt.Print(mensaje)
	scanner.Scan()
	return strings.TrimSpace(strings.ToLower(scanner.Text()))
}

func main() {
	scanner := bufio.NewScanner(os.Stdin)

	for {
		fmt.Println("\n=== Sistema Experto de Chef en Go ===")
		fmt.Println("1. Listar platillos")
		fmt.Println("2. Ver ingredientes de un platillo")
		fmt.Println("3. Verificar si se puede preparar un platillo")
		fmt.Println("4. Salir")

		opcion := leerTexto(scanner, "Selecciona una opción: ")

		switch opcion {
		case "1":
			listarPlatillos()
		case "2":
			clave := leerTexto(scanner, "Escribe la clave del platillo: ")
			mostrarIngredientes(clave)
		case "3":
			clave := leerTexto(scanner, "Escribe la clave del platillo: ")
			verificarPlatillo(clave)
		case "4":
			fmt.Println("Programa finalizado.")
			return
		default:
			fmt.Println("Opción no válida.")
		}
	}
}
