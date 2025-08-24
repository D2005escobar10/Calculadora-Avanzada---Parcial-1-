<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Calculadora Avanzada</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="${pageContext.request.contextPath}/resources/css/styles.css" rel="stylesheet"/>
</head>
<body class="bg-light">
<div class="container py-5">
    <div class="row justify-content-center">
        <div class="col-lg-8">
            <div class="card shadow-sm border-0 rounded-4">
                <div class="card-body p-4 p-md-5">
                    <h1 class="h3 mb-3 text-center">Calculadora Avanzada</h1>
                    <p class="text-secondary text-center mb-4">Aritmética, Trigonometría y Conversión de Temperatura</p>

                    <!-- Ajusta la acción si tu servlet NO está en /calc -->
                    <form action="${pageContext.request.contextPath}/calc" method="post" id="calcForm" novalidate>
                        <div class="mb-4">
                            <label class="form-label" for="category">Categoría</label>
                            <select class="form-select" name="category" id="category" required>
                                <option value="arit" selected>Aritmética</option>
                                <option value="trig">Trigonometría</option>
                                <option value="temp">Temperatura</option>
                            </select>
                            <div class="invalid-feedback">Seleccione una categoría.</div>
                        </div>

                        <div class="mb-4" id="op-wrapper">
                            <label class="form-label" for="operation">Operación</label>
                            <select class="form-select" name="operation" id="operation" required></select>
                            <div class="invalid-feedback">Seleccione una operación.</div>
                        </div>

                        <div id="inputs-area">
                            <!-- ARIT -->
                            <div class="row g-3" data-for="arit">
                                <div class="col-md-6">
                                    <label class="form-label" for="a">A</label>
                                    <input type="number" step="any" class="form-control" id="a" name="a" placeholder="Ej: 12.5">
                                    <div class="invalid-feedback">Ingrese un número válido para A.</div>
                                </div>
                                <div class="col-md-6">
                                    <label class="form-label" for="b">B</label>
                                    <input type="number" step="any" class="form-control" id="b" name="b" placeholder="Ej: 3.4">
                                    <div class="invalid-feedback">Ingrese un número válido para B.</div>
                                </div>
                            </div>

                            <!-- TRIG -->
                            <div class="row g-3 d-none" data-for="trig">
                                <div class="col-12">
                                    <label class="form-label" for="x">Ángulo (grados)</label>
                                    <input type="number" step="any" class="form-control" id="x" name="x" placeholder="Ej: 45">
                                    <div class="invalid-feedback">Ingrese un número válido para el ángulo.</div>
                                </div>
                            </div>

                            <!-- TEMP -->
                            <div class="row g-3 d-none" data-for="temp">
                                <div class="col-12">
                                    <label class="form-label" for="t">Temperatura</label>
                                    <input type="number" step="any" class="form-control" id="t" name="t" placeholder="Ej: 100">
                                    <div class="invalid-feedback">Ingrese una temperatura válida.</div>
                                </div>
                            </div>
                        </div>

                        <div class="d-grid mt-4">
                            <button class="btn btn-primary btn-lg rounded-3" type="submit">Calcular</button>
                        </div>
                    </form>

                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Catálogo de operaciones por categoría
    const opsByCat = {
        arit: [
            {value: 'suma',  text: 'Suma (+)'},
            {value: 'resta', text: 'Resta (−)'},
            {value: 'mul',   text: 'Multiplicación (×)'},
            {value: 'div',   text: 'División (÷)'}
        ],
        trig: [
            {value: 'sin', text: 'Seno'},
            {value: 'cos', text: 'Coseno'},
            {value: 'tan', text: 'Tangente'},
            {value: 'cot', text: 'Cotangente'}
        ],
        temp: [
            {value: 'c2f', text: 'Celsius → Fahrenheit'},
            {value: 'f2c', text: 'Fahrenheit → Celsius'},
            {value: 'c2k', text: 'Celsius → Kelvin'},
            {value: 'k2c', text: 'Kelvin → Celsius'}
        ]
    };

    const categorySel = document.getElementById('category');
    const operationSel = document.getElementById('operation');
    const form = document.getElementById('calcForm');

    function setRequiredFor(cat) {
        // Limpia required de todos
        ['a','b','x','t'].forEach(id => {
            const el = document.getElementById(id);
            if (el) el.required = false;
        });
        // Activa required solo para los visibles de la categoría
        if (cat === 'arit') {
            document.getElementById('a').required = true;
            document.getElementById('b').required = true;
        } else if (cat === 'trig') {
            document.getElementById('x').required = true;
        } else if (cat === 'temp') {
            document.getElementById('t').required = true;
        }
    }

    function renderOperations(cat) {
        // Rellena el combo de operaciones
        operationSel.innerHTML = '';
        opsByCat[cat].forEach(o => {
            const opt = document.createElement('option');
            opt.value = o.value;
            opt.textContent = o.text;
            operationSel.appendChild(opt);
        });

        // Muestra/oculta bloques de inputs
        document.querySelectorAll('#inputs-area [data-for]').forEach(el => {
            el.classList.toggle('d-none', el.getAttribute('data-for') !== cat);
        });

        // Required correcto según categoría
        setRequiredFor(cat);
    }

    // Cambio de categoría
    categorySel.addEventListener('change', e => renderOperations(e.target.value));

    // Inicializa con la categoría por defecto
    renderOperations(categorySel.value);

    // Validación visual Bootstrap (opcional)
    (function () {
        form.addEventListener('submit', function (event) {
            if (!form.checkValidity()) {
                event.preventDefault();
                event.stopPropagation();
            }
            form.classList.add('was-validated');
        }, false);
    })();
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
