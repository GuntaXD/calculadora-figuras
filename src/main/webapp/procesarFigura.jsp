
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Arrays" %>
<%@ page import="java.util.Locale" %>

<%
    request.setCharacterEncoding("UTF-8");

    // Recibir los valores enviados desde el formulario
    String[] parametros = {
        request.getParameter("valor1"),
        request.getParameter("valor2"),
        request.getParameter("valor3"),
        request.getParameter("valor4")
    };

    // Lista para almacenar los valores numéricos
    ArrayList<Double> valores = new ArrayList<>();

    String error = null;
    String figura = "";
    String clasificacion = "";

    double area = 0;
    double perimetro = 0;
    double radio = 0;
    double diametro = 0;
    double circunferencia = 0;

    // Validar y convertir los valores introducidos
    try {
        for (String parametro : parametros) {

            if (parametro != null && !parametro.trim().isEmpty()) {

                double numero = Double.parseDouble(parametro);

                if (!Double.isFinite(numero) || numero <= 0) {
                    throw new IllegalArgumentException(
                        "Todos los valores deben ser números positivos."
                    );
                }

                valores.add(numero);
            }
        }

        // Comprobar que se introdujo al menos un valor
        if (valores.isEmpty()) {
            error = "Debes introducir al menos un valor numérico.";
        }

    } catch (NumberFormatException e) {
        error = "Uno de los valores introducidos no es válido.";
    } catch (IllegalArgumentException e) {
        error = e.getMessage();
    }

    // Identificar la figura geométrica
    if (error == null) {

        int cantidad = valores.size();

        // CIRCULO
        if (cantidad == 1) {

            figura = "Círculo";

            radio = valores.get(0);

            diametro = radio * 2;

            circunferencia = 2 * Math.PI * radio;

            area = Math.PI * Math.pow(radio, 2);
        }

        // TRIANGULO
        else if (cantidad == 3) {

            double[] lados = {
                valores.get(0),
                valores.get(1),
                valores.get(2)
            };

            Arrays.sort(lados);

            double a = lados[0];
            double b = lados[1];
            double c = lados[2];

            // Validar la desigualdad triangular
            if (a + b <= c) {

                error = "Los valores introducidos no forman un triángulo válido.";

            } else {

                if (a == c) {
                    clasificacion = "Equilátero";
                } else if (a == b || b == c) {
                    clasificacion = "Isósceles";
                } else {
                    clasificacion = "Escaleno";
                }

                figura = "Triángulo " + clasificacion;

                // Fórmula de Herón
                double semiperimetro = (a + b + c) / 2;

                perimetro = a + b + c;

                area = Math.sqrt(
                    semiperimetro *
                    (semiperimetro - a) *
                    (semiperimetro - b) *
                    (semiperimetro - c)
                );
            }
        }

        // CUADRADO O RECTANGULO
        else if (cantidad == 4) {

            double[] lados = {
                valores.get(0),
                valores.get(1),
                valores.get(2),
                valores.get(3)
            };

            // Ordenar los valores para identificar
            // los pares de lados iguales
            Arrays.sort(lados);

            if (lados[0] == lados[3]) {

                // CUADRADO
                figura = "Cuadrado";

                double lado = lados[0];

                perimetro = lado * 4;

                area = Math.pow(lado, 2);

            } else if (
                lados[0] == lados[1] &&
                lados[2] == lados[3]
            ) {

                // RECTANGULO
                figura = "Rectángulo";

                double base = lados[3];
                double altura = lados[0];

                perimetro = 2 * (base + altura);

                area = base * altura;

            } else {

                error = "Los cuatro valores no corresponden a un cuadrado ni a un rectángulo.";
            }
        }

        // Cantidad de valores no permitida
        else {

            error = "Cantidad de valores incorrecta. Introduce 1, 3 o 4 valores.";
        }
    }
%>

<!DOCTYPE html>
<html lang="es">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Resultado - Figuras Geométricas</title>

    <link rel="stylesheet" href="css/estilos.css">
</head>

<body>

<main class="contenedor">

    <h1>Resultado del Análisis</h1>

    <% if (error != null) { %>

        <div class="mensaje-error">
            <h2>Error</h2>
            <p><%= error %></p>
        </div>

    <% } else { %>

        <div class="resultado">

            <h2><%= figura %></h2>

            <p class="descripcion">
                La figura geométrica fue identificada correctamente.
            </p>

            <% if (figura.equals("Círculo")) { %>

                <div class="dato">
                    <span>Radio:</span>
                    <strong><%= String.format(Locale.US, "%.2f", radio) %></strong>
                </div>

                <div class="dato">
                    <span>Diámetro:</span>
                    <strong><%= String.format(Locale.US, "%.2f", diametro) %></strong>
                </div>

                <div class="dato">
                    <span>Circunferencia:</span>
                    <strong><%= String.format(Locale.US, "%.2f", circunferencia) %></strong>
                </div>

                <div class="dato">
                    <span>Área:</span>
                    <strong><%= String.format(Locale.US, "%.2f", area) %></strong>
                </div>

            <% } else { %>

                <% if (figura.startsWith("Triángulo")) { %>

                    <div class="dato">
                        <span>Clasificación:</span>
                        <strong><%= clasificacion %></strong>
                    </div>

                <% } %>

                <div class="dato">
                    <span>Perímetro:</span>
                    <strong><%= String.format(Locale.US, "%.2f", perimetro) %></strong>
                </div>

                <div class="dato">
                    <span>Área:</span>
                    <strong><%= String.format(Locale.US, "%.2f", area) %></strong>
                </div>

            <% } %>

        </div>

    <% } %>

    <a href="index.jsp" class="btn-volver">
        Volver a la calculadora
    </a>

</main>

</body>
</html>
