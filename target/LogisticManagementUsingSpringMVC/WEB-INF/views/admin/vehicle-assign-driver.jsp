<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<html>
<head>
<title>Assign Driver</title>
</head>

<body>

	<h2>Assign Driver to Vehicle</h2>

	<c:if test="${not empty error}">
		<p style="color: red">${error}</p>
	</c:if>

	<h3>Vehicle Details</h3>

	<p>Vehicle Code: ${vehicle.vehicleCode}</p>

	<p>Registration Number: ${vehicle.registrationNumber}</p>

	<p>Vehicle Type: ${vehicle.vehicleType}</p>

	<form method="post"
		action="${pageContext.request.contextPath}/admin/vehicle/assign-driver">

		<input type="hidden" name="vehicleId" value="${vehicle.vehicleId}">

		<label>Select Driver:</label> <select name="driverId" required>

			<option value="">-- Select Driver --</option>

			<c:forEach var="driver" items="${driverList}">

				<option value="${driver.driverId}">${driver.driverCode} -
					${driver.driverName}</option>

			</c:forEach>

		</select> <br>
		<br>

		<button type="submit">Assign Driver</button>

	</form>

	<br>

	<a href="${pageContext.request.contextPath}/admin/vehicle"> Back to
		Vehicles </a>

</body>
</html>