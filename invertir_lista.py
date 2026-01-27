import random
import string

def invertir_y_guardar(lista, directorio="."):
    """
    Invierte una lista y la guarda en un archivo con nombre aleatorio.
    
    Args:
        lista: La lista a invertir
        directorio: Directorio donde guardar el archivo (por defecto es el directorio actual)
    
    Returns:
        str: El nombre del archivo creado
    """
    # Generar nombre aleatorio para el archivo
    longitud_nombre = 8
    caracteres = string.ascii_letters + string.digits
    nombre_archivo = ''.join(random.choice(caracteres) for _ in range(longitud_nombre))
    nombre_archivo += ".txt"
    
    # Crear la ruta completa del archivo
    import os
    ruta_completa = os.path.join(directorio, nombre_archivo)
    
    # Invertir la lista
    lista_invertida = lista[::-1]
    
    # Guardar la lista invertida en el archivo
    with open(ruta_completa, 'w') as archivo:
        for elemento in lista_invertida:
            archivo.write(str(elemento) + '\n')
    
    return nombre_archivo


# Ejemplo de uso
if __name__ == "__main__":
    # Lista de ejemplo
    mi_lista = [1, 2, 3, 4, 5, "hola", "mundo"]
    
    # Llamar a la función
    nombre = invertir_y_guardar(mi_lista)
    
    print(f"Lista original: {mi_lista}")
    print(f"Lista invertida guardada en: {nombre}")
    
    # Verificar el contenido del archivo
    with open(nombre, 'r') as archivo:
        print("\nContenido del archivo:")
        print(archivo.read())