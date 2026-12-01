<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>Calculadora de Figuras Geométricas</title>

    <link rel="stylesheet" href="css/estilos.css">
</head>

<body>

    <main class="contenedor">

        <h1>Calculadora de Figuras Geométricas</h1>

        <p class="descripcion">
            Introduce los valores numéricos para identificar
            automáticamente una figura geométrica y calcular sus propiedades.
        </p>

        <form action="procesarFigura.jsp" method="post">

            <div class="campos ">

                <div class="campo">
                    <label for="valor1">Valor 1</label>
                    <input type="number" id="valor1" name="valor1"
                           step="any" min="0" placeholder="Ej. 5">
                </div>

                <div class="campo">
                    <label for="valor2">Valor 2</label>
                    <input type="number" id="valor2" name="valor2"
                           step="any" min="0" placeholder="Ej. 4">
                </div>

                <div class="campo">
                    <label for="valor3">Valor 3</label>
                    <input type="number" id="valor3" name="valor3"
                           step="any" min="0" placeholder="Ej. 3">
                </div>

                <div class="campo">
                    <label for="valor4">Valor 4</label>
                    <input type="number" id="valor4" name="valor4"
                           step="any" min="0" placeholder="Ej. 4">
                </div>

            </div>

            <button type="submit">Identificar figura</button>

            <button type="reset" class="btn-limpiar">
                Limpiar campos
            </button>

        </form>

    </main>

</body>
</html>