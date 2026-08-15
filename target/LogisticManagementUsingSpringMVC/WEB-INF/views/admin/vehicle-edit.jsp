<%@ page contentType="text/html;charset=UTF-8"%>

<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>

<html>

<head>
<title>Edit Vehicle</title>
</head>

<body>

	<h1>Edit Vehicle</h1>

	<c:if test="${not empty error}">

		<p style="color: red;">${error}</p>

	</c:if>


	<form method="post"
		action="${pageContext.request.contextPath}/admin/vehicle/edit">

		<input type="hidden" name="vehicleId" value="${vehicle.vehicleId}" />


		<p>
			Vehicle Code: <strong> ${vehicle.vehicleCode} </strong>
		</p>


		<label>Registration Number:</label> <input type="text"
			name="registrationNumber" value="${vehicle.registrationNumber}"
			required /> <br>
		<br> <label>Vehicle Type:</label> <input type="text"
			name="vehicleType" value="${vehicle.vehicleType}" required /> <br>
		<br> <label>Capacity:</label> <input type="number"
			name="capacity" value="${vehicle.capacity}" step="0.01" min="0.01"
			required /> <br>
		<br>


		<p>
			Status: <strong> ${vehicle.status} </strong>
		</p>


		<p>
			Driver: <strong> ${vehicle.driverId} </strong>
		</p>


		<button type="submit">Update Vehicle</button>

	</form>


	<br>

	<a href="${pageContext.request.contextPath}/admin/vehicle"> Back </a>

</body>

</html>