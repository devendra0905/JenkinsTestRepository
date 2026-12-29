<%
    String env = System.getenv("APP_ENV");
    String port = System.getenv("APP_PORT");
    if (env == null || env.isEmpty()) env = "Unknown";
    if (port == null || port.isEmpty()) port = "Unknown";
%>
<html>
<body>
    <h2>Build & Deploy succeeded for <%= env %>! App is running on port <%= port %></h2>
</body>
</html>
