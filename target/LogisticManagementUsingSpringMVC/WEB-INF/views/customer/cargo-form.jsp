<%@ page contentType="text/html;charset=UTF-8"%>
<%@ taglib prefix="c"
           uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>

<html>

<head>

<title>Request Transportation</title>

</head>

<body>

	<h1>Request Transportation</h1>

	<form action="${pageContext.request.contextPath}/customer/cargo"
		method="post">

		<label>Description:</label> <input type="text" name="description"
			required> <br>
		<br> <label>Cargo Type:</label> <input type="text"
			name="cargoType"> <br>
		<br> <label>Weight (kg):</label> <input type="number"
			name="weight" step="0.01" min="0"> <br>
		<br> <label>Quantity:</label> <input type="number"
			name="quantity" min="1"> <br>
		<br> <label>Source:</label> <input type="text" name="source"
			required> <br>
		<br> <label>Destination:</label> <input type="text"
			name="destination" required> <br>
		<br>


		<button type="submit">Request Transportation</button>

	</form>

	<br>

	<a href="${pageContext.request.contextPath}/customer/home"> Back to
		Dashboard </a>

</body>

</html>