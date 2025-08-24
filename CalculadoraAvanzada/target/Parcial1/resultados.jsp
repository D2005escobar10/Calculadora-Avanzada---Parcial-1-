<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width, initial-scale=1"/>
  <title>Resultados</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
  <link href="${pageContext.request.contextPath}/resources/css/styles.css" rel="stylesheet"/>
</head>
<body class="bg-light">
<div class="container py-5">
  <div class="row justify-content-center">
    <div class="col-lg-8">
      <div class="card shadow-sm border-0 rounded-4">
        <div class="card-body p-4 p-md-5">

          <div class="d-flex justify-content-between align-items-center mb-3">
            <h1 class="h4 m-0">Resultado</h1>
            <a href="${pageContext.request.contextPath}/index.jsp" class="btn btn-outline-secondary btn-sm">Nueva operación</a>
          </div>

          <!-- Mensaje de error si existe -->
          <c:if test="${not empty error}">
            <div class="alert alert-danger rounded-3" role="alert">
              <strong>Error:</strong> <c:out value="${error}"/>
            </div>
          </c:if>

          <!-- Mensaje de éxito si no hay error y resultOk es true -->
          <c:if test="${empty error and resultOk}">
            <div class="alert alert-success rounded-3" role="alert">
              <strong><c:out value="${resultExpr}"/></strong>
              <span class="ms-2">= <span class="fs-5 fw-bold"><c:out value="${resultValue}"/></span></span>
            </div>
          </c:if>

          <h2 class="h6 text-uppercase text-secondary mt-4">Historial (últimas 10)</h2>
          <div class="table-responsive">
            <table class="table align-middle">
              <thead>
              <tr>
                <th style="width: 20%">Fecha/Hora</th>
                <th style="width: 12%">Categoría</th>
                <th>Operación</th>
                <th style="width: 22%" class="text-end">Resultado</th>
              </tr>
              </thead>
              <tbody>
              <c:choose>
                <c:when test="${empty history}">
                  <tr>
                    <td colspan="4" class="text-center text-muted">Sin operaciones aún.</td>
                  </tr>
                </c:when>
                <c:otherwise>
                  <c:forEach var="e" items="${history}">
                    <tr>
                      <td class="text-nowrap">
                        <!-- Usa el formateado si existe; si no, timestamp crudo -->
                        <c:choose>
                          <c:when test="${not empty e.timestampFormatted}">
                            <c:out value="${e.timestampFormatted}"/>
                          </c:when>
                          <c:otherwise>
                            <c:out value="${e.timestamp}"/>
                          </c:otherwise>
                        </c:choose>
                      </td>
                      <td><span class="badge bg-light text-dark border"><c:out value="${e.category}"/></span></td>
                      <td><c:out value="${e.expression}"/></td>
                      <td class="text-end">
                        <c:choose>
                          <c:when test="${e.success}">
                            <span class="text-success fw-semibold"><c:out value="${e.resultOrError}"/></span>
                          </c:when>
                          <c:otherwise>
                            <span class="text-danger"><c:out value="${e.resultOrError}"/></span>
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

        </div> <!-- card-body -->
      </div>   <!-- card -->
    </div>     <!-- col -->
  </div>       <!-- row -->
</div>         <!-- container -->

<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>

