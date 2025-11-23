package controller;

import java.io.IOException;
import java.sql.Date;
import java.util.List;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import dao.ClienteDAO;
import model.Cliente;

@WebServlet(name = "ClienteServlet", urlPatterns = {"/ClienteServlet"})
public class ClienteServlet extends HttpServlet {

    private ClienteDAO dao = new ClienteDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String accion = request.getParameter("accion");
        if (accion == null) accion = "listar";

        switch (accion) {
            case "nuevo":
                request.setAttribute("cliente", null);
                request.getRequestDispatcher("cliente-form.jsp").forward(request, response);
                break;

            case "editar":
                int idEditar = Integer.parseInt(request.getParameter("id"));
                Cliente c = dao.obtenerPorId(idEditar);
                request.setAttribute("cliente", c);
                request.getRequestDispatcher("cliente-form.jsp").forward(request, response);
                break;

            case "eliminar":
                int idEliminar = Integer.parseInt(request.getParameter("id"));
                dao.eliminar(idEliminar);
                response.sendRedirect("ClienteServlet?accion=listar");
                break;

            default: // listar
                List<Cliente> lista = dao.listar();
                request.setAttribute("listaClientes", lista);
                request.getRequestDispatcher("clientes.jsp").forward(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idStr      = request.getParameter("id_cliente");
        String nit        = request.getParameter("nit");
        String nombres    = request.getParameter("nombres");
        String apellidos  = request.getParameter("apellidos");
        String generoStr  = request.getParameter("genero");
        String telefono   = request.getParameter("telefono");
        String correo     = request.getParameter("correo_electronico");
        String fechaStr   = request.getParameter("fecha_nacimiento");

        boolean genero = "M".equalsIgnoreCase(generoStr);
        Date fechaNac = (fechaStr != null && !fechaStr.isEmpty()) ? Date.valueOf(fechaStr) : null;

        Cliente c = new Cliente();
        c.setNit(nit);
        c.setNombres(nombres);
        c.setApellidos(apellidos);
        c.setGenero(genero);
        c.setTelefono(telefono);
        c.setCorreo_electronico(correo);
        c.setFecha_nacimiento(fechaNac);

        if (idStr == null || idStr.isEmpty()) {
            dao.insertar(c);
        } else {
            c.setId_cliente(Integer.parseInt(idStr));
            dao.actualizar(c);
        }

        response.sendRedirect("ClienteServlet?accion=listar");
    }
}
