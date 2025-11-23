package dao;

import config.Conexion;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;
import model.Cliente;

public class ClienteDAO {

    public List<Cliente> listar() {
        List<Cliente> lista = new ArrayList<>();
        String sql = "SELECT * FROM clientes";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Cliente c = new Cliente();
                c.setId_cliente(rs.getInt("id_cliente"));
                c.setNit(rs.getString("nit"));
                c.setNombres(rs.getString("nombres"));
                c.setApellidos(rs.getString("apellidos"));
                c.setGenero(rs.getBoolean("genero"));
                c.setTelefono(rs.getString("telefono"));
                c.setCorreo_electronico(rs.getString("correo_electronico"));
                c.setFecha_nacimiento(rs.getDate("fecha_nacimiento"));
                lista.add(c);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return lista;
    }

    public Cliente obtenerPorId(int id) {
        Cliente c = null;
        String sql = "SELECT * FROM clientes WHERE id_cliente = ?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    c = new Cliente();
                    c.setId_cliente(rs.getInt("id_cliente"));
                    c.setNit(rs.getString("nit"));
                    c.setNombres(rs.getString("nombres"));
                    c.setApellidos(rs.getString("apellidos"));
                    c.setGenero(rs.getBoolean("genero"));
                    c.setTelefono(rs.getString("telefono"));
                    c.setCorreo_electronico(rs.getString("correo_electronico"));
                    c.setFecha_nacimiento(rs.getDate("fecha_nacimiento"));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return c;
    }

    public boolean insertar(Cliente c) {
        String sql = "INSERT INTO clientes (nit, nombres, apellidos, genero, telefono, correo_electronico, fecha_nacimiento) "
                   + "VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getNit());
            ps.setString(2, c.getNombres());
            ps.setString(3, c.getApellidos());
            ps.setBoolean(4, c.isGenero());
            ps.setString(5, c.getTelefono());
            ps.setString(6, c.getCorreo_electronico());
            ps.setDate(7, c.getFecha_nacimiento());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean actualizar(Cliente c) {
        String sql = "UPDATE clientes SET nit=?, nombres=?, apellidos=?, genero=?, "
                   + "telefono=?, correo_electronico=?, fecha_nacimiento=? "
                   + "WHERE id_cliente=?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, c.getNit());
            ps.setString(2, c.getNombres());
            ps.setString(3, c.getApellidos());
            ps.setBoolean(4, c.isGenero());
            ps.setString(5, c.getTelefono());
            ps.setString(6, c.getCorreo_electronico());
            ps.setDate(7, c.getFecha_nacimiento());
            ps.setInt(8, c.getId_cliente());
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }

    public boolean eliminar(int id) {
        String sql = "DELETE FROM clientes WHERE id_cliente=?";
        try (Connection con = Conexion.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
            return true;
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return false;
    }
}
