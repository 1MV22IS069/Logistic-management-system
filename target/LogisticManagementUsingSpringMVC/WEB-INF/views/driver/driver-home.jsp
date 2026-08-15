<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<title>Driver Home</title>
</head>

<body>

	<h1>Driver Dashboard</h1>

	<h2>Welcome, ${driver.driverName}</h2>

	<hr>

	<h2>Driver Home</h2>

	<h3>Driver Details</h3>

	<p>
		<strong>Driver Code:</strong> ${driver.driverCode}
	</p>

	<p>
		<strong>Name:</strong> ${driver.driverName}
	</p>

	<p>
		<strong>Phone:</strong> ${driver.phone}
	</p>

	<p>
		<strong>License Number:</strong> ${driver.licenseNumber}
	</p>

	<p>
		<strong>Status:</strong> ${driver.status}
	</p>


	<h3>Assigned Vehicle</h3>

	<c:choose>

		<c:when test="${vehicle != null}">

			<p>
				<strong>Vehicle Code:</strong> ${vehicle.vehicleCode}
			</p>

			<p>
				<strong>Registration Number:</strong> ${vehicle.registrationNumber}
			</p>

			<p>
				<strong>Vehicle Type:</strong> ${vehicle.vehicleType}
			</p>

			<p>
				<strong>Capacity:</strong> ${vehicle.capacity}
			</p>

			<p>
				<strong>Status:</strong> ${vehicle.status}
			</p>

		</c:when>

		<c:otherwise>

			<p>No vehicle has been assigned to you.</p>

		</c:otherwise>

	</c:choose>

	<form action="${pageContext.request.contextPath}/logout" method="post">

		<button type="submit">Logout</button>

	</form>

</body>
</html>