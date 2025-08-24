package com.descobar.sitioweb.CalculadoraAvanzada.service;

import com.descobar.sitioweb.CalculadoraAvanzada.model.CalculationResult;
import java.util.Map;

public class ArithmeticOperation implements Operation {
    @Override public boolean supports(String category) { return "arit".equalsIgnoreCase(category); }

    @Override
    public CalculationResult process(String operation, Map<String, String> params) throws IllegalArgumentException {
        double a = CalculatorService.parseRequiredDouble(params, "a");
        double b = CalculatorService.parseRequiredDouble(params, "b");


        return switch (operation) {
            case "suma" -> CalculationResult.ok(a + b, a + " + " + b);
            case "resta" -> CalculationResult.ok(a - b, a + " - " + b);
            case "mul" -> CalculationResult.ok(a * b, a + " × " + b);
            case "div" -> {
                if (Math.abs(b) < 1e-15) throw new IllegalArgumentException("División por cero no permitida.");
                yield CalculationResult.ok(a / b, a + " ÷ " + b);
            }
            default -> throw new IllegalArgumentException("Operación aritmética no válida: " + operation);
        };
    }
    }




