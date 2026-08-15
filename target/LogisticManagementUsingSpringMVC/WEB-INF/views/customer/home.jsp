<%@ page contentType="text/html;charset=UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<title>Customer Dashboard</title>

</head>

<body>

	<h1>Customer Dashboard</h1>

	<hr>

	<h2>Welcome, ${customer.fullName}!</h2>

	<p>
		Customer Code: <strong>${customer.customerCode}</strong>
	</p>

	<p>
		Username: <strong>${pageContext.request.userPrincipal.name}</strong>
	</p>

	<hr>

	<h3>Customer Information</h3>

	<table border="1">

		<tr>
			<th>Full Name</th>
			<td>${customer.fullName}</td>
		</tr>

		<tr>
			<th>Email</th>
			<td>${customer.email}</td>
		</tr>

		<tr>
			<th>Phone</th>
			<td>${customer.phone}</td>
		</tr>

		<tr>
			<th>Address</th>
			<td>${customer.address}</td>
		</tr>

		<tr>
			<th>Status</th>
			<td>${customer.status}</td>
		</tr>

	</table>

	<hr>

	<h3>Customer Services</h3>

	<ul>

		<li><a
			href="${pageContext.request.contextPath}/customer/cargo/new">
				Request Transportation </a></li>
		<li><a href="${pageContext.request.contextPath}/customer/cargo">
				My Cargo </a></li>

		<li><a href="#"> My Shipments </a></li>

		<li><a href="#"> Track Shipment </a></li>

		<li><a href="#"> My Payments </a></li>

		<li><a href="#"> My Invoices </a></li>

	</ul>

	<hr>

	<form action="${pageContext.request.contextPath}/logout" method="post">

		<button type="submit">Logout</button>

	</form>

</body>

</html>