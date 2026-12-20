<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page
	import="entidad.Clientes,entidad.Usuarios,datosImpl.ClientesDaoImpl,java.util.ArrayList"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Listar clientes</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
	rel="stylesheet">
<link rel="stylesheet" type="text/css"
	href="https://cdn.datatables.net/1.10.19/css/jquery.dataTables.css">
<script
	src="https://ajax.googleapis.com/ajax/libs/jquery/2.1.4/jquery.min.js"></script>
<script type="text/javascript" charset="utf8"
	src="https://cdn.datatables.net/1.10.19/js/jquery.dataTables.js"></script>
<script type="text/javascript">
	$(document).ready(function() {
		$('#tablaRendimientos').DataTable({
			"language": {
                "url": "//cdn.datatables.net/plug-ins/1.10.19/i18n/Spanish.json"
            }
		});
	});
</script>
</head>
<body class="bg-light">
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="Menu.jsp" />
			<div class="col-md-10 p-4">
				<h2>Usuario: ${sessionScope.usuario}</h2>
				<div class="card shadow-sm p-4 bg-white">
					<h4 class="mb-3">Listado de Clientes</h4>
					<%
					ClientesDaoImpl cd = new ClientesDaoImpl();
					ArrayList<Clientes> lc = cd.getClientes();
					%>
					<table border="1" id="tablaClientes" class="display table table-striped table-bordered">
						<thead>
							<tr>
								<th>DNI</th>
								<th>CUIL</th>
								<th>Nombre</th>
								<th>Apellido</th>
								<th>Sexo</th>
								<th>Fecha Nacimiento</th>
								<th>Direccion</th>
								<th>Nacionalidad</th>
								<th>Localidad</th>
								<th>Provincia</th>
								<th>Email</th>
								<th>Telefono</th>
							</tr>
						</thead>
						<tbody>
							<%
							if (lc != null) {
								for (Clientes cl : lc) {
							%>
							<tr>
								<td><%=cl.getDni()%></td>
								<td><%=cl.getCuil()%></td>
								<td><%=cl.getNombre()%></td>
								<td><%=cl.getApellido()%></td>
								<td><%=cl.getSexo()%></td>
								<td><%=cl.getFechaNacimiento()%></td>
								<td><%=cl.getDireccion()%></td>
								<td><%=cl.getNacionalidad()%></td>
								<td><%=cl.getLocalidad()%></td>
								<td><%=cl.getProvincia()%></td>
								<td><%=cl.getCorreo()%></td>
								<td><%=cl.getTelefono()%></td>
							</tr>
							<%
							}
							}
							%>

						</tbody>
					</table>

				</div>
			</div>

		</div>
	</div>
</body>
</html>