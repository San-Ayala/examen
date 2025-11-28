Algoritmo plano_cartesiano
    Definir x, _y Como Entero
    
    Escribir "Ingrese el valor de x:"
    Leer x
	
    Escribir "Ingrese el valor de y:"
    Leer _y
    
    Si x > 0 Y _y > 0 Entonces
        Escribir " el punto (", x, ",", _y, ") está en el Primer cuadrante"
    SiNo
        Si x < 0 Y _y > 0 Entonces
            Escribir " el punto (", x, ",", _y, ") está en el Segundo cuadrante"
        SiNo
            Si x < 0 Y _y < 0 Entonces
                Escribir " el punto (", x, ",", _y, ") está en el Tercer cuadrante"
            SiNo
                Si x > 0 Y _y < 0 Entonces
                    Escribir " el punto (", x, ",", _y, ") está en el Cuarto cuadrante"
                SiNo
                    Si x = 0 Y _y <> 0 Entonces
                        Escribir " el punto (", x, ",", _y, ") está sobre el eje Y"
                    SiNo
                        Si _y = 0 Y x <> 0 Entonces
                            Escribir " el punto (", x, ",", _y, ") está sobre el eje X"
                        SiNo
                            Escribir " el punto (", x, ",", _y, ") está en el Origen"
                        FinSi
                    FinSi
                FinSi
            FinSi
        FinSi
    FinSi
FinAlgoritmo
