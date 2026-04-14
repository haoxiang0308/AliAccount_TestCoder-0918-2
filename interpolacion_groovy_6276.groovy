// Ejemplos de cadenas interpoladas en Groovy

def nombre = "Groovy"
def version = "4.0"
def año = 2024

// Interpolación básica con variables
def saludo = "¡Bienvenido a ${nombre} versión ${version}!"
println saludo

// Interpolación con expresiones aritméticas
def calculo = "El resultado de 2 + 3 es ${2 + 3}"
println calculo

// Interpolación con métodos y propiedades
def texto = "hola mundo"
def interpolacion = "El texto en mayúsculas es: ${texto.toUpperCase()}"
println interpolacion

// Interpolación en multilínea
def mensajeMultilinea = """
    Este es un mensaje multilinea
    que usa ${nombre}
    y fue creado en ${año}
    El doble de 5 es ${5 * 2}
"""
println mensajeMultilinea

// Interpolación con listas
def lenguajes = ["Java", "Kotlin", "Scala"]
def listaInterpolada = "Lenguajes JVM: ${lenguajes.join(', ')}"
println listaInterpolada

// Interpolación con condiciones
def edad = 25
def mensajeEdad = "La persona es ${edad >= 18 ? 'mayor' : 'menor'} de edad"
println mensajeEdad
