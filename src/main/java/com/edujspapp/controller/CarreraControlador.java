package com.edujspapp.controller;

import com.edujspapp.model.Carrera;
import com.edujspapp.service.CarreraService;
import jakarta.servlet.*;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;
import java.io.IOException;
import java.util.Arrays;

@WebServlet("/carreras")
public class CarreraControlador extends HttpServlet {
    private final CarreraService carreraService = new CarreraService();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String action = request.getParameter("action");
        if (action == null) action = "list";
        switch (action) {
            case "new":
                request.getRequestDispatcher("/WEB-INF/views/carreras/form.jsp").forward(request, response);
                break;
            case "edit":
                int id = Integer.parseInt(request.getParameter("id"));
                request.setAttribute("carrera", carreraService.obtenerPorId(id));
                request.getRequestDispatcher("/WEB-INF/views/carreras/form.jsp").forward(request, response);
                break;
            case "delete":
                carreraService.eliminar(Integer.parseInt(request.getParameter("id")));
                response.sendRedirect("carreras?action=list");
                break;
            default:
                request.setAttribute("listaCarreras", carreraService.listar());
                request.getRequestDispatcher("/WEB-INF/views/carreras/list.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        int id = request.getParameter("id") == null || request.getParameter("id").isEmpty() ? 0 : Integer.parseInt(request.getParameter("id"));
        String nombre = request.getParameter("nombre");
        String codigo = request.getParameter("codigo");
        String facultad = request.getParameter("facultad");
        String nivel = request.getParameter("nivel");
        String[] modalidades = request.getParameterValues("modalidades");
        boolean estadoActiva = request.getParameter("estadoActiva") != null;
        String descripcion = request.getParameter("descripcion");

        Carrera carrera = new Carrera(id, nombre, codigo, facultad, nivel, modalidades != null ? Arrays.asList(modalidades) : null, estadoActiva, descripcion);
        if (id > 0) carreraService.actualizar(carrera); else carreraService.agregar(carrera);
        response.sendRedirect("carreras?action=list");
    }
}
