# Función para calcular la desviación estándar
calcular_desviacion_estandar <- function(datos) {
  if (is.numeric(datos) && length(datos) > 1) {
    # Calcular la varianza
    varianza <- var(datos)
    # Calcular la desviación estándar como la raíz cuadrada de la varianza
    desviacion_estandar <- sqrt(varianza)
    return(desviacion_estandar)
  } else {
    stop("El argumento debe ser un vector numérico con al menos dos elementos.")
  }
}

# Ejemplo de uso
# datos_ejemplo <- c(1, 2, 3, 4, 5)
# resultado <- calcular_desviacion_estandar(datos_ejemplo)
# print(resultado)