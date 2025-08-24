package com.descobar.sitioweb.CalculadoraAvanzada.service;

import com.descobar.sitioweb.CalculadoraAvanzada.model.CalculationResult;
import com.descobar.sitioweb.CalculadoraAvanzada.model.OperationLogEntry;

import java.util.*;

public class CalculatorService {
    private final List<Operation> operations;
    private static final int HISTORY_LIMIT = 10;
    private static final Deque<OperationLogEntry> HISTORY = new ArrayDeque<>();

    public CalculatorService(List<Operation> operations) { this.operations = operations; }

    public CalculationResult process(String category, String operation, Map<String,String> params) {
        if (category == null || category.isBlank()) throw new IllegalArgumentException("Debe elegir categoría.");
        if (operation == null || operation.isBlank()) throw new IllegalArgumentException("Debe elegir operación.");
        Operation op = operations.stream()
                .filter(o -> o.supports(category))
                .findFirst()
                .orElseThrow(() -> new IllegalArgumentException("Categoría no soportada: " + category));
        return op.process(operation, params);
    }

    // ---- Historial
    public void logOk(String category, String expr, double value) {
        add(OperationLogEntry.ok(category, expr, value));
    }
    public void logError(String category, String expr, String error) {
        add(OperationLogEntry.error(category != null ? category : "-", expr != null ? expr : "-", error));
    }
    private void add(OperationLogEntry e) {
        synchronized (HISTORY) {
            HISTORY.addFirst(e);
            while (HISTORY.size() > HISTORY_LIMIT) HISTORY.removeLast();
        }
    }
    public List<OperationLogEntry> getHistory() {
        synchronized (HISTORY) { return List.copyOf(HISTORY); }
    }

    // ---- Utilidad de parseo
    public static double parseRequiredDouble(Map<String, String> params, String key) {
        String raw = params.get(key);
        if (raw == null || raw.isBlank()) throw new IllegalArgumentException("Falta parámetro: " + key);
        try { return Double.parseDouble(raw); }
        catch (NumberFormatException e) { throw new IllegalArgumentException("Parámetro '" + key + "' no es numérico."); }
    }
}



