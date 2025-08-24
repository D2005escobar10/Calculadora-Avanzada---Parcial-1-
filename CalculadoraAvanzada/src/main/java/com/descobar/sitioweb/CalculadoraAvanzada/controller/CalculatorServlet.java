package com.descobar.sitioweb.CalculadoraAvanzada.controller;

import com.descobar.sitioweb.CalculadoraAvanzada.model.CalculationResult;
import com.descobar.sitioweb.CalculadoraAvanzada.service.ArithmeticOperation;
import com.descobar.sitioweb.CalculadoraAvanzada.service.CalculatorService;
import com.descobar.sitioweb.CalculadoraAvanzada.service.TemperatureOperation;
import com.descobar.sitioweb.CalculadoraAvanzada.service.TrigonometricOperation;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

@WebServlet("/calc")
public class CalculatorServlet extends HttpServlet {

    private CalculatorService calculator;

    @Override
    public void init() {
        // Registra las operaciones disponibles en el servicio
        calculator = new CalculatorService(
                List.of(new ArithmeticOperation(), new TrigonometricOperation(), new TemperatureOperation())
        );
        getServletContext().log("CalculatorServlet iniciado");
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws IOException {
        // Si navegan a /calc por GET, los enviamos al formulario principal
        resp.sendRedirect(req.getContextPath() + "/index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        req.setCharacterEncoding("UTF-8");

        // Estos name vienen del index.jsp
        String category  = req.getParameter("category");   // arit | trig | temp
        String operation = req.getParameter("operation");  // suma/resta/mul/div | sin/cos/tan/cot | c2f/f2c/c2k/k2c

        // Solo recoge los parámetros presentes; el servicio validará los requeridos según categoría/operación
        Map<String, String> params = new HashMap<>();
        for (String k : new String[]{"a","b","x","t"}) {
            String v = req.getParameter(k);
            if (v != null && !v.isBlank()) params.put(k, v.trim());
        }

        boolean ok = false;
        Double value = null;
        String expr = null;
        String error = null;

        try {
            CalculationResult r = calculator.process(category, operation, params);
            ok = r.isOk();
            if (ok) {
                value = r.getValue();
                expr  = r.getExpression();
                calculator.logOk(category, expr, value);
            } else {
                error = r.getError();
                calculator.logError(category, operation, error);
            }
        } catch (IllegalArgumentException ex) {
            error = ex.getMessage(); // p.ej. "Falta parámetro: a" o "Parámetro 'a' no es numérico."
            calculator.logError(category, operation, error);
        } catch (Exception ex) {
            error = "Error inesperado: " + ex.getMessage();
            calculator.logError(category, operation, error);
        }

        // Atributos que consume resultados.jsp
        req.setAttribute("resultOk", ok);
        req.setAttribute("resultValue", value);
        req.setAttribute("resultExpr", expr);
        req.setAttribute("error", error);
        req.setAttribute("history", calculator.getHistory());

        // Forward a la vista de resultados
        req.getRequestDispatcher("/resultados.jsp").forward(req, resp);
    }
}
