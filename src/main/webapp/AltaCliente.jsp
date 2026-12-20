<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Formulario de cliente</title>
<link
	href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.8/dist/css/bootstrap.min.css"
	rel="stylesheet">
</head>
<body class="bg-light">
	<div class="container-fluid">
		<div class="row">
			<jsp:include page="Menu.jsp" />
			<div class="col-md-10 p-4">
				<h1>Formulario de cliente</h1>
				<h2>Usuario:${sessionScope.usuario}</h2>
				<div class="container mt-4">
					<div class="card shadow-sm bg-white col-md-8 mx-auto p-4">
						<form class="row g-3" class="text-center" method="post"
							action="ServletAltaCliente">
							<div class="col-md-6">
								<label for="DNI" class="form-label">DNI</label> <input
									type="text" class="form-control" minlenght="8" maxlenght="8"
									pattern="[0-9]{8}" placeholder="44555666" id="txtDni"
									name="txtDni" required>

							</div>
							<div class="col-md-6">
								<label for="CUIL" class="form-label">CUIL</label> <input
									type="text" minlenght="11" maxlenght="11"
									placheholder="20445556667" pattern="[0-9]{11}"
									class="form-control" id="txtCuil" name="txtCuil">
							</div>
							<div class="col-md-6">
								<label for="Nombre" class="form-label">Nombre</label> <input
									type="text" class="form-control" id="txtNombre"
									name="txtNombre" required>
							</div>
							<div class="col-md-6">
								<label for="Apellido" class="form-label">Apelllido</label> <input
									type="text" class="form-control" id="txtApellido"
									name="txtApellido" requried>
							</div>
							<div class="col-md-6">
								<label for="Sexo" class="form-label">Sexo</label> <select
									id="ddlSexo" class="form-select" name="ddlSexo">
									<option value="" selected disabled>----Seleccione----</option>
									<option value="Masculino">M</option>
									<option value="Femenino">F</option>
								</select>
							</div>
							<div class="col-md-6">
								<label for="Nacionalidad" class="form-label">Nacionalidad</label>
								<input type="text" class="form-control" id="txtNacionalidad"
									name="txtNacionalidad" required>

							</div>
							<div class="col-md-6">
								<label for="fecha" class="form-label">Fecha nacimiento</label> <input
									type="date" class="form-control" id="FechaNacimiento"
									name="fechaNacimiento" required>
							</div>
							<script>
								document.getElementById("FechaNacimiento").max = new Date()
										.toISOString().split("T")[0];
							</script>
							<div class="col-md-6">
								<label for="Direccion" class="form-label">Direccion</label> <input
									type="text" class="form-control" id="txtDireccion"
									name="txtDireccion" required>
							</div>
							<div class="col-md-6">
								<label for="Localidad" class="form-label">Localidad</label> <input
									type="text" class="form-control" id="txtLocalidad"
									name="txtLocalidad" required>
							</div>
							<div class="col-md-6">
								<label for="Provincia" class="form-label">Provincia</label> <input
									type="text" class="form-control" id="txtProvincia"
									name="txtProvincia" required>
							</div>
							<div class="col-md-6">
								<label for="Correo" class="form-label">Correo
									electronico</label> <input type="email" class="form-control"
									id="txtEmail" name="txtEmail" required>


							</div>
							<div class="col-md-6">
								<label for="Telefono" class="form-label">Telefono</label> <input
									type="text" class="form-control" id="txtTelefono"
									name="txtTelefono" required>
							</div>
							<div class="col-md-3">
								<input type="submit" class="btn btn-primary" value="guardar"
									name="btnAlta">

							</div>
							<br>
							<%
							if (request.getParameter("agrego") != null) {
								int agrego = Integer.parseInt(request.getParameter("agrego"));
								if (agrego == 1) {
							%>
							<div style="color: green">El cliente fue agregado
								correctamente</div>
							<%
							} else {
							%>
							<div style="color: red">Ocurrio un error a la hora de
								registrar el cliente intentelo nuevamente</div>
							<%
							}
							}
							%>

						</form>
					</div>
				</div>
			</div>
		</div>
	</div>
</body>
</html>