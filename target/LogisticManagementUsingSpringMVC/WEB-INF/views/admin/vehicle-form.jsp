<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html>

<head>
<title>Add Vehicle</title>
</head>

<body>

	<h1>Register Vehicle</h1>

	<c:if test="${not empty error}">
		<p style="color: red;">${error}</p>
	</c:if>

	<form method="post"
		action="${pageContext.request.contextPath}/admin/vehicle/add">

		<label>Registration Number:</label> <input type="text"
			name="registrationNumber" required /> <br>
		<br> <label>Vehicle Type:</label> <select name="vehicleType"
			required>

			<option value="">-- Select --</option>

			<option value="TRUCK">Truck</option>

			<option value="VAN">Van</option>

			<option value="CONTAINER">Container</option>

		</select> <br>
		<br> <label>Capacity (kg):</label> <input type="number"
			name="capacity" step="0.01" min="0.01" required /> <br>
		<br>


		<button type="submit">Register Vehicle</button>

	</form>

	<br>

	<a href="${pageContext.request.contextPath}/admin/vehicle"> Back to
		Vehicles </a>

</body>

</html>