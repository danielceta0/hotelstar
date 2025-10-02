/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package com.hotel.hotelstar.resources;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 * ReservaServlet
 * Servlet que procesa el formulario de reservas desde index.jsp.
 * - Recibe parámetros: nombre, habitacion, noches
 * - Realiza validación mínima
 * - Reenvía los datos a reserva.jsp para mostrar la confirmación
 *
 * NOTA: mantener el mapping "/reserva" si el formulario usa action="reserva"
 */
@WebServlet("/reserva")
public class ReservaServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    /**
     * Procesa solicitudes POST desde el formulario de reserva.
     * Se usa POST porque se envían datos del formulario.
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Evitar problemas con caracteres especiales (acentos)
        request.setCharacterEncoding("UTF-8");

        // 1. Obtener parámetros enviados desde index.jsp
        String nombre = request.getParameter("nombre");
        String habitacion = request.getParameter("habitacion");
        String nochesParam = request.getParameter("noches");

        // 2. Validación mínima (ejemplo requerido por la guía)
        if (nombre == null || nombre.trim().isEmpty()) {
            // Si falta el nombre, devolvemos al formulario con un mensaje de error
            request.setAttribute("error", "El nombre es obligatorio.");
            request.getRequestDispatcher("index.jsp").forward(request, response);
            return;
        }

        // 3. Convertir noches a entero con manejo de excepción
        int noches = 1; // valor por defecto
        try {
            noches = Integer.parseInt(nochesParam);
            if (noches < 1) {
                noches = 1; // garantizar mínimo 1 noche
            }
        } catch (NumberFormatException e) {
            // Si no es un número válido, dejamos el valor por defecto (1)
        }

        // 4. Guardar los datos como atributos de request para la JSP de confirmación
        request.setAttribute("cliente", nombre);
        request.setAttribute("habitacion", (habitacion == null ? "No especificada" : habitacion));
        request.setAttribute("noches", noches);

        // 5. Forward a la página de confirmación (reserva.jsp)
        request.getRequestDispatcher("reserva.jsp").forward(request, response);
    }

    /**
     * Si alguien accede por GET al servlet, lo redirigimos al formulario.
     * (Buena práctica para que la URL /reserva no quede sin respuesta por GET)
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect("index.jsp");
    }
}
