program leer_guardar_aleatorio
    implicit none
    integer, parameter :: max_datos = 100
    integer :: datos(max_datos)
    integer :: i, n_datos, io_status
    character(len=20) :: entrada_nombre = 'datos_entrada.txt'
    character(len=50) :: salida_nombre
    integer :: semilla(8)
    integer :: valores_tiempo(8)
    real :: r
    
    ! Obtener valores del tiempo para generar una semilla
    call date_and_time(values=valores_tiempo)
    semilla(1) = valores_tiempo(8)  ! milisegundos
    semilla(2) = valores_tiempo(7)  ! segundos
    semilla(3) = valores_tiempo(6)  ! minutos
    semilla(4) = valores_tiempo(5)  ! horas
    semilla(5) = valores_tiempo(3)  ! día
    semilla(6) = valores_tiempo(2)  ! mes
    semilla(7) = valores_tiempo(1)  ! año
    semilla(8) = valores_tiempo(4)  ! día del año
    
    call random_seed(put=semilla)
    
    ! Generar un nombre aleatorio para el archivo de salida
    call random_number(r)
    write(salida_nombre, '(A,I0,A)') 'datos_salida_', int(r*1000000), '.txt'
    
    ! Abrir archivo de entrada
    open(unit=10, file=entrada_nombre, status='old', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo abrir el archivo de entrada: ', entrada_nombre
        stop
    end if
    
    ! Leer datos
    n_datos = 0
    do i = 1, max_datos
        read(10, *, iostat=io_status) datos(i)
        if (io_status /= 0) exit
        n_datos = n_datos + 1
    end do
    
    close(10)
    
    print *, 'Se leyeron', n_datos, 'datos del archivo:', entrada_nombre
    
    ! Abrir archivo de salida con nombre aleatorio
    open(unit=20, file=salida_nombre, status='replace', iostat=io_status)
    if (io_status /= 0) then
        print *, 'Error: No se pudo crear el archivo de salida: ', salida_nombre
        stop
    end if
    
    ! Escribir datos en el archivo de salida
    do i = 1, n_datos
        write(20, *) datos(i)
    end do
    
    close(20)
    
    print *, 'Datos guardados en el archivo:', salida_nombre

end program leer_guardar_aleatorio