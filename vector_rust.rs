use std::fs::File;
use std::io::Write;
use std::time::{SystemTime, UNIX_EPOCH};

fn main() {
    // Crear un vector y añadir elementos
    let mut numeros: Vec<i32> = Vec::new();
    numeros.push(10);
    numeros.push(20);
    numeros.push(30);
    numeros.push(40);
    numeros.push(50);

    // Mostrar los elementos del vector
    println!("Elementos del vector:");
    for (indice, valor) in numeros.iter().enumerate() {
        println!("  [{}]: {}", indice, valor);
    }

    // Generar un nombre de archivo aleatorio usando el timestamp actual
    let start = SystemTime::now();
    let since_the_epoch = start.duration_since(UNIX_EPOCH).unwrap();
    let numero_aleatorio = since_the_epoch.as_millis() % 90000 + 10000;
    let nombre_archivo = format!("vector_{}.txt", numero_aleatorio);

    // Guardar el vector en el archivo
    let mut archivo = File::create(&nombre_archivo).expect("No se pudo crear el archivo");
    
    for valor in &numeros {
        writeln!(archivo, "{}", valor).expect("No se pudo escribir en el archivo");
    }

    println!("\nVector guardado en el archivo: {}", nombre_archivo);
}
