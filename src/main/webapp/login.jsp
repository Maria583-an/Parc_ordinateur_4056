<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>Connexion</title>
</head>
<body>
    <h1>Connexion</h1>

    <% String errorMessage = (String) request.getAttribute("errorMessage");
       if (errorMessage != null) { %>
        <div style="color: red;"><%= errorMessage %></div>
    <% } %>

    <form action="login" method="post">
        <label for="login">Login</label>
        <input type="text" id="login" name="login" required>
        <br><br>

        <label for="pwd">Mot de passe</label>
        <input type="password" id="pwd" name="pwd" required>
        <br><br>

        <button type="submit">Se connecter</button>
        <a href="ordi">continuer en tant que visiteur</a>
    </form>
</body>
</html>
