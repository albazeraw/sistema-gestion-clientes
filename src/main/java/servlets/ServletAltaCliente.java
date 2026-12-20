package servlets;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import datos.UsuariosDao;
import datosImpl.ClientesDaoImpl;
import datosImpl.UsuariosDaoImpl;
import entidad.Clientes;
import entidad.Usuarios;

/**
 * Servlet implementation class ServletAltaCliente
 */
@WebServlet("/ServletAltaCliente")
public class ServletAltaCliente extends HttpServlet {
	private static final long serialVersionUID = 1L;
       
    /**
     * @see HttpServlet#HttpServlet()
     */
    public ServletAltaCliente() {
        super();
        // TODO Auto-generated constructor stub
    }

	/**
	 * @see HttpServlet#doGet(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub
		response.getWriter().append("Served at: ").append(request.getContextPath());
	}

	/**
	 * @see HttpServlet#doPost(HttpServletRequest request, HttpServletResponse response)
	 */
	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		// TODO Auto-generated method stub


		if(request.getParameter("btnAlta")!=null) {
			ClientesDaoImpl Cdao= new ClientesDaoImpl();
			Clientes cl= new Clientes();
			//obtenemos los datos del formulario
			String Dni=request.getParameter("txtDni");
			String cuil=request.getParameter("txtCuil");
			String Nombre=request.getParameter("txtNombre");
			String Apellido=request.getParameter("txtApellido");
			String sexo=request.getParameter("ddlSexo");
			String Nacionalidad=request.getParameter("txtNacionalidad");
			String fechaNacimiento=request.getParameter("fechaNacimiento");
			String Direccion=request.getParameter("txtDireccion");
			String Localidad=request.getParameter("txtLocalidad");
			String provincia=request.getParameter("txtProvincia");
			String Email=request.getParameter("txtEmail");
			String Telefono=request.getParameter("txtTelefono");
			//seteamos los atributos
			cl.setDni(Dni);
			cl.setCuil(cuil);
			cl.setNombre(Nombre);
			cl.setApellido(Apellido);
			cl.setSexo(sexo);
			cl.setNacionalidad(Nacionalidad);
			cl.setFechaNacimiento(fechaNacimiento);
			cl.setDireccion(Direccion);
			cl.setLocalidad(Localidad);
			cl.setProvincia(provincia);
			cl.setCorreo(Email);
			cl.setTelefono(Telefono);
			//grabamos el cliente en la db
			int agrego=0;
			//enviamos parametro para mostrar mensaje 
			agrego=Cdao.agregarCliente(cl);
			System.out.println("agrego ="+agrego);
			if(agrego==1) {
				response.sendRedirect(response.encodeRedirectURL("AltaCliente.jsp?agrego=1"));
			}
			else {
				response.sendRedirect(response.encodeRedirectURL("AltaCliente.jsp?agrego=0"));
			}
			
					
		}
			

	}

}
