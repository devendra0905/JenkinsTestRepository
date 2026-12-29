<%
    String env = System.getenv("APP_ENV");
    String port = System.getenv("APP_PORT");
    if (env == null) env = "Dev";
    if (port == null) port = "8085";
%>
<html>
<body>
    <h2>Build & Deploy succeeded for <%= env %>! App is running on port <%= port %></h2>
</body>
</html>
