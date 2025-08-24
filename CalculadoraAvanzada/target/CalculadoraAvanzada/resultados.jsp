<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es" data-bs-theme="dark">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title>Resultados</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <style>
    :root{
      --bg-0:#0b0b0c; --bg-1:#121214; --bg-2:#1a1b1f;
      --tx-1:#e6e7eb; --tx-2:#a5a6ad;
      --accent:#67e8f9; --accent-2:#22d3ee;
      --border:#2a2b31; --shadow:0 20px 60px rgba(0,0,0,.6);
    }
    body{ background: var(--bg-0); color:var(--tx-1); font-family: ui-sans-serif, system-ui, -apple-system, "Segoe UI", Roboto; }
    .card-glass{ background: linear-gradient(180deg, rgba(255,255,255,.04), rgba(255,255,255,.02)); border:1px solid var(--border); border-radius:18px; box-shadow: var(--shadow);}
    .brand{ letter-spacing:.4px; font-weight:700; color:var(--tx-1); }
    .brand .dot{ color:var(--accent); }
    .muted{ color:var(--tx-2); }

    .badge-soft{
      background: rgba(255,255,255,.04);
      border:1px solid var(--border);
      color:var(--tx-2);
      border-radius:999px;
      padding:.3rem .6rem;
      font-size:.8rem;
    }
    .result-box{
      border:1px solid var(--border);
      background: var(--bg-2);
      border-radius:14px;
      padding:1rem 1.2rem;
    }
    .result-value{
      font-weight:800; font-size:1.4rem;
      background: linear-gradient(90deg, var(--accent) 0%, var(--accent-2) 100%);
      -webkit-background-clip:text; background-clip:text; color:transparent;
    }
    table.table > :not(caption) > * > *{
      background: transparent !important;
      color: var(--tx-1);
      border-color: var(--border);
    }
  </style>
</head>
<body>
<div class="container py-4">
  <div class="row justify-content-center">
    <div class="col-12 col-lg-8">
      <div class="d-flex align-items-center justify-content-between mb-3">
        <h1 class="brand h3 m-0">Resultados<span class="dot">•</span></h1>
        <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-light btn-sm" style="border-radius:10px;border-color:var(--border);">Nueva operación</a>
      </div>

      <!-- Notificaciones -->
      <c:if test="${not empty error}">
        <div class="alert alert-danger border-0" role="alert" style="border-radius:14px;">
          <strong>Error:</strong> <c:out value="${error}"/>
        </div>
      </c:if>

      <c:if test="${empty error and resultOk}">
        <div class="result-box mb-4">
          <div class="d-flex align-items-center justify-content-between">
            <div>
              <div class="muted">Expresión</div>
              <div class="fs-5"><c:out value="${resultExpr}"/></div>
            </div>
            <div class="text-end">
              <div class="muted">Resultado</div>
              <div class="result-value"><c:out value="${resultValue}"/></div>
            </div>
          </div>
        </div>
      </c:if>

      <!-- Historial -->
      <div class="card-glass p-3">
        <div class="d-flex align-items-center justify-content-between mb-2">
          <div class="muted">Historial (últimas 10)</div>
          <span class="badge-soft">Log</span>
        </div>
        <div class="table-responsive">
          <table class="table align-middle mb-0">
            <thead>
            <tr>
              <th style="width:20%">Fecha/Hora</th>
              <th style="width:12%">Categoría</th>
              <th>Operación</th>
              <th class="text-end" style="width:22%">Resultado</th>
            </tr>
            </thead>
            <tbody>
            <c:choose>
              <c:when test="${empty history}">
                <tr><td colspan="4" class="text-center muted">Sin operaciones aún.</td></tr>
              </c:when>
              <c:otherwise>
                <c:forEach var="e" items="${history}">
                  <tr>
                    <td class="text-nowrap">
                      <c:choose>
                        <c:when test="${not empty e.timestampFormatted}">
                          <c:out value="${e.timestampFormatted}"/>
                        </c:when>
                        <c:otherwise>
                          <c:out value="${e.timestamp}"/>
                        </c:otherwise>
                      </c:choose>
                    </td>
                    <td><span class="badge-soft"><c:out value="${e.category}"/></span></td>
                    <td><c:out value="${e.expression}"/></td>
                    <td class="text-end">
                      <c:choose>
                        <c:when test="${e.success}">
                          <span style="color:#86efac;"><c:out value="${e.resultOrError}"/></span>
                        </c:when>
                        <c:otherwise>
                          <span style="color:#fca5a5;"><c:out value="${e.resultOrError}"/></span>
                        </c:otherwise>
                      </c:choose>
                    </td>
                  </tr>
                </c:forEach>
              </c:otherwise>
            </c:choose>
            </tbody>
          </table>
        </div>
      </div>

      <p class="text-center mt-3" style="color:var(--tx-2);font-size:.9rem;">Tema oscuro · Minimalista · Coherente con el formulario</p>
    </div>
  </div>
</div>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>



