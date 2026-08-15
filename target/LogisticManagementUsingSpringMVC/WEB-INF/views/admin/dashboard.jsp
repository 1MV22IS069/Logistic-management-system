<%@ page contentType="text/html;charset=UTF-8" %>

<!DOCTYPE html>
<html>

<head>
    <title>Admin Dashboard</title>
</head>

<body>

    <h1>Admin Dashboard</h1>

    <p>Only ADMIN users can access this page.</p>

    <form action="${pageContext.request.contextPath}/logout"
          method="post">

        <button type="submit">Logout</button>

    </form>

</body>

</html>