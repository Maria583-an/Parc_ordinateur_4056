<%@ page import="model.*" %>
<%@ page import="java.util.Vector" %>
<%
    Vector<Ordinateur> ordinateurs = (Vector<Ordinateur>) request.getAttribute("ordinateurs");
    HttpSession userSession = request.getSession(false);
    boolean isConnected = userSession != null && userSession.getAttribute("userLogin") != null;
    Model model = new Model();
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>LISTE DES ORDINATEURS</h1>
    <% if (isConnected) { %>
        <a href="logout">Se deconnecter</a> | <a href="form.jsp">Ajouter un ordinateur</a> | <a href="formEtat.php">ajouter un etat</a> | <a href="informations.jsp">voir les informations des etats</a>
    <% } else { %>
        <a href="login">Se connecter</a> | <a href="form.jsp">Ajouter un ordinateur</a> 
    <% } %>

    <h2>ETU-004056</h2>

    <table border="1" style="border-collapse: collapse;">
        <tr>
            <th>marque</th>
            <th>modele</th>
            <th>Ram</th>
            <th>Processeur</th>
            <th>Disque dur</th>
            <th>modifier</th>
            <th>supprimer</th>
        </tr>
        <% for (Ordinateur ordinateur : ordinateurs) { %>
            <tr>
                <td><%= model.getMarqueLibelle_fromId(ordinateur.getId_modele()) %></td>
                <td><%= model.getModelLibelle_fromId(ordinateur.getId_modele()) %></td>
                <td><%= ordinateur.getRam() %></td>
                <td><%= ordinateur.getProcesseur() %></td>
                <td><%= ordinateur.getDisque_dur() %></td>
                <td>
                    <% if (isConnected) { %>
                        <a href="ordi?id=<%= ordinateur.getId_ordinateur() %>">modifier</a>
                    <% } else { %>
                        <a href="login" onclick="return confirm('Vous devez etre connecte pour modifier');">modifier</a>
                    <% } %>
                </td>
                <td>
                    <% if (isConnected) { %>
                        <a href="ordi?id=<%= ordinateur.getId_ordinateur() %>&delete=true" onclick="return confirm('Etes-vous sur de vouloir supprimer cet ordinateur ?');">supprimer</a>
                    <% } else { %>
                        <a href="login" onclick="return confirm('Vous devez être connecté pour supprimer');">supprimer</a>
                    <% } %>
                </td>
            </tr>
        <% } %>
    </table>
</body>
</html>
