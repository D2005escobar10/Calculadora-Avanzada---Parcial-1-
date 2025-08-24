<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es" data-bs-theme="dark">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Calculadora Avanzada</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        :root{
            --bg-0:#0b0b0c;
            --bg-1:#121214;
            --bg-2:#1a1b1f;
            --tx-1:#e6e7eb;
            --tx-2:#a5a6ad;
            --accent:#67e8f9;
            --accent-2:#22d3ee;
            --border:#2a2b31;
            --shadow:0 20px 60px rgba(0,0,0,.6);
            --glow:0 0 0 rgba(103,232,249,.0);
            --glow-focus:0 0 24px rgba(103,232,249,.25);
        }
        html,body{height:100%;}
        body{
            background: radial-gradient(1200px 600px at 10% -10%, rgba(34,211,238,.08) 0, rgba(0,0,0,0) 60%),
            radial-gradient(900px 500px at 100% 10%, rgba(103,232,249,.06) 0, rgba(0,0,0,0) 60%),
            var(--bg-0);
            color:var(--tx-1);
            font-family: ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto, "Helvetica Neue", Arial;
        }
        .card-glass{
            background: linear-gradient(180deg, rgba(255,255,255,.04), rgba(255,255,255,.02));
            border:1px solid var(--border);
            border-radius:18px;
            box-shadow: var(--shadow);
        }
        .brand{
            letter-spacing:.4px;
            font-weight:700;
            color:var(--tx-1);
        }
        .brand .dot{ color:var(--accent); }
        .muted{ color:var(--tx-2); }

        .form-label{ color:var(--tx-1); font-weight:600; }
        .form-select, .form-control{
            background:var(--bg-2);
            border:1px solid var(--border);
            color:var(--tx-1);
            border-radius:12px;
            padding:.8rem .9rem;
            transition: box-shadow .2s ease, border-color .2s ease, transform .06s ease;
            box-shadow: var(--glow);
        }
        .form-select:focus, .form-control:focus{
            border-color:var(--accent);
            box-shadow: var(--glow-focus);
            transform: translateY(-1px);
        }

        .btn-accent{
            background: linear-gradient(90deg, var(--accent) 0%, var(--accent-2) 100%);
            border:0;
            color:#0b0d10;
            font-weight:700;
            letter-spacing:.2px;
            border-radius:12px;
            padding:.9rem 1rem;
            transition: filter .15s ease, transform .06s ease;
            text-shadow: 0 1px 0 rgba(255,255,255,.2);
        }
        .btn-accent:hover{ filter:brightness(1.04); transform: translateY(-1px); }
        .btn-accent:active{ transform: translateY(0); }

        .chip{
            display:inline-flex; align-items:center; gap:.5rem;
            font-size:.875rem; color:var(--tx-2);
            background:rgba(255,255,255,.04);
            border:1px solid var(--border);
            padding:.35rem .7rem; border-radius:999px;
        }
        .divider{ border-top:1px dashed var(--border); }

        /* helper de visibilidad */
        .d-none{ display:none !important; }
    </style>
</head>
<body class="d-flex align-items-center justify-content-center">
<div class="container py-4">
    <div class="row justify-content-center">
        <div class="col-12 col-lg-7 col-xl-6">
            <div class="card-glass p-4 p-md-5">
                <div class="d-flex align-items-center justify-content-between mb-3">
                    <h1 class="brand h3 m-0">Calculadora<span class="dot">•</span>Avanzada</h1>
                    <span class="chip">Arit · Trig · Temp</span>
                </div>
                <p class="muted mb-4">Bienvenido a mi calculadora, escoge una categoría y has calculos</p>

                <form action="${pageContext.request.contextPath}/calc" method="post" id="calcForm" novalidate>
                    <!-- Categoría -->
                    <div class="mb-3">
                        <label class="form-label" for="category">Categoría</label>
                        <select class="form-select" name="category" id="category" required>
                            <option value="arit" selected>Aritmética</option>
                            <option value="trig">Trigonometría</option>
                            <option value="temp">Temperatura</option>
                        </select>
                    </div>

                    <!-- Operación -->
                    <div class="mb-3">
                        <label class="form-label" for="operation">Operación</label>
                        <select class="form-select" name="operation" id="operation" required></select>
                    </div>

                    <div class="divider my-4"></div>

                    <!-- Inputs dinámicos -->
                    <div id="inputs-area">
                        <!-- Arit -->
                        <div class="row g-3" data-for="arit">
                            <div class="col-md-6">
                                <label class="form-label" for="a">Valor A</label>
                                <input type="number" step="any" class="form-control" id="a" name="a" placeholder="Ej: 12.5">
                            </div>
                            <div class="col-md-6">
                                <label class="form-label" for="b">Valor B</label>
                                <input type="number" step="any" class="form-control" id="b" name="b" placeholder="Ej: 3.4">
                            </div>
                        </div>

                        <!-- Trig -->
                        <div class="row g-3 d-none" data-for="trig">
                            <div class="col-12">
                                <label class="form-label" for="x">Ángulo (grados)</label>
                                <input type="number" step="any" class="form-control" id="x" name="x" placeholder="Ej: 45">
                            </div>
                        </div>

                        <!-- Temp -->
                        <div class="row g-3 d-none" data-for="temp">
                            <div class="col-12">
                                <label class="form-label" for="t">Temperatura</label>
                                <input type="number" step="any" class="form-control" id="t" name="t" placeholder="Ej: 100">
                            </div>
                        </div>
                    </div>

                    <div class="d-grid mt-4">
                        <button class="btn btn-accent btn-lg" type="submit">Calcular</button>
                    </div>
                </form>
            </div>

            <p class="text-center mt-3 muted" style="font-size:.9rem;">
                Tema oscuro · Minimalista · Accesible
            </p>
        </div>
    </div>
</div>

<script>
    // Catálogo de operaciones
    const opsByCat = {
        arit: [
            {value: 'suma',  text: 'Suma (a + b)'},
            {value: 'resta', text: 'Resta (a − b)'},
            {value: 'mul',   text: 'Multiplicación (a × b)'},
            {value: 'div',   text: 'División (a ÷ b)'}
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
        ['a','b','x','t'].forEach(id => { const el = document.getElementById(id); if (el) el.required = false; });
        if (cat === 'arit') { a.required = true; b.required = true; }
        else if (cat === 'trig') { x.required = true; }
        else if (cat === 'temp') { t.required = true; }
    }

    function renderOperations(cat) {
        operationSel.innerHTML = '';
        opsByCat[cat].forEach(o => {
            const opt = document.createElement('option');
            opt.value = o.value; opt.textContent = o.text;
            operationSel.appendChild(opt);
        });

        document.querySelectorAll('#inputs-area [data-for]').forEach(el => {
            el.classList.toggle('d-none', el.getAttribute('data-for') !== cat);
        });

        setRequiredFor(cat);
    }

    categorySel.addEventListener('change', e => renderOperations(e.target.value));
    renderOperations(categorySel.value);

    // Validación visual básica
    form.addEventListener('submit', function (event) {
        if (!form.checkValidity()) { event.preventDefault(); event.stopPropagation(); }
        form.classList.add('was-validated');
    });
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>



