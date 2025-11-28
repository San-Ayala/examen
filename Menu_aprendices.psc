Algoritmo Menu_aprendices
    Definir nombres Como Caracter
    Definir estaturas Como Real
    Definir opcion, i, posMenor Como Entero
    Definir menorEstatura, suma, promedio Como Real
    
    Dimension nombres[6]
    Dimension estaturas[6]
    
    Definir nombresIngresados Como Logico
    nombresIngresados <- Falso
    
    Repetir
        Escribir ""
        Escribir "           MENU APRENDICES             "
        Escribir ""
        Escribir "1. Leer nombre de los aprendices"
        Escribir "2. Leer estatura de los aprendices"
        Escribir "3. Mostrar aprendiz de menor estatura"
        Escribir "4. Mostrar lista completa"
        Escribir "5. Mostrar promedio de estatura"
        Escribir "6. Salir"
        Escribir ""
        Escribir "Seleccione una opción: "
        Leer opcion
        
        Segun opcion Hacer
            1:
                Escribir " ingreso de nombres "
                Para i <- 1 Hasta 5 Con Paso 1 Hacer
                    Escribir "Ingrese el nombre del aprendiz ", i, ":"
                    Leer nombres[i]
                Fin Para
                nombresIngresados <- Verdadero
                Escribir "Nombres guardados correctamente."
                Escribir "Presione Enter para continuar..."
                Leer esperar
                
            2:
                Si nombresIngresados = Falso Entonces
                    Escribir "ERROR: Primero debe ingresar los nombres (Opción 1)."
                SiNo
                    Escribir "ingreso de estaturas"
                    Para i <- 1 Hasta 5 Con Paso 1 Hacer
                        Escribir "Ingrese la estatura de ", nombres[i], " (ej: 1.75):"
                        Leer estaturas[i]
                    Fin Para
                    Escribir "Estaturas guardadas correctamente."
                FinSi
                Escribir "Presione Enter para continuar..."
                Leer esperar
                
            3:
                Si nombresIngresados = Falso Entonces
                    Escribir "Faltan datos por ingresar."
                SiNo
                    menorEstatura <- estaturas[1]
                    posMenor <- 1
                    
                    Para i <- 1 Hasta 5 Con Paso 1 Hacer
                        Si estaturas[i] < menorEstatura Entonces
                            menorEstatura <- estaturas[i]
                            posMenor <- i
                        FinSi
                    Fin Para
                    
                    Escribir " Aprendiz de Menor Estatura "
                    Escribir "Nombre: ", nombres[posMenor]
                    Escribir "Estatura: ", menorEstatura
                FinSi
                Escribir "Presione Enter para continuar..."
                Leer esperar
                
            4:
                Si nombresIngresados = Falso Entonces
                    Escribir "Faltan datos por ingresar."
                SiNo
                    Escribir " Lista de Aprendices "
                    Para i <- 1 Hasta 5 Con Paso 1 Hacer
                        Escribir i, ". ", nombres[i], " - ", estaturas[i], " mts"
                    Fin Para
                FinSi
                Escribir "Presione Enter para continuar..."
                Leer esperar
                
            5:
                Si nombresIngresados = Falso Entonces
                    Escribir "Faltan datos por ingresar."
                SiNo
                    suma <- 0
                    Para i <- 1 Hasta 5 Con Paso 1 Hacer
                        suma <- suma + estaturas[i]
                    Fin Para
                    promedio <- suma / 5
                    Escribir " Promedio de Estaturas "
                    Escribir "El promedio es: ", promedio, " mts"
                FinSi
                Escribir "Presione Enter para continuar "
                Leer esperar
                
            6:
                Escribir "Saliendo del programa"
                
            De Otro Modo:
                Escribir "Opción no válida."
        Fin Segun
        
        Limpiar Pantalla
        
    Hasta Que opcion = 6
    
FinAlgoritmo