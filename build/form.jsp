<%@ page import="dao.*" %>
<%@ page import="java.util.Vector" %>
<%@ page import="model.*" %>
<%
    HttpSession userSession = request.getSession(false);
    if (userSession == null || userSession.getAttribute("userLogin") == null) {
        response.sendRedirect("login");
        return;
    }

    String mode = (String) request.getAttribute("mode");
    if (mode == null) mode = "add";

    Ordinateur ordinateur = (Ordinateur) request.getAttribute("ordinateur");
    if (ordinateur == null) ordinateur = new Ordinateur();

    Vector<Model> models = new Vector<>();
    Vector<Marque> marques = new Vector<>();
    try {
        models = new ModelDao().findAll();
        marques = new MarqueDao().findAll();
    } catch (Exception e) {
        e.printStackTrace();
    }
%>
<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Document</title>
</head>
<body>
    <h1>INSERER UN ORDINATEUR</h1>
    <a href="logout">Se deconnecter</a> | <a href="ordi">Retour a la liste</a>

    <h2>ETU-004056</h2>

    <form action="ordi" method="post">
        <% if ("edit".equals(mode)) { %>
            <input type="hidden" name="id" value="<%= ordinateur.getId_ordinateur() %>">
        <% } %>

        model: <select name="model">
            <option value="">selectionner une model</option>
            <% for (Model modele : models) { %>
                <option value="<%= modele.getId_model() %>"
                    <%= modele.getId_model().equals(ordinateur.getId_modele()) ? "selected" : "" %>>
                    <%= modele.getLibelle() %>
                </option>
            <% } %>
        </select><br><br>

        marque: <select name="marque">
            <option value="">selectionner une marque</option>
            <% for (Marque marque : marques) { %>
                <option value="<%= marque.getId_marque() %>"><%= marque.getLibelle() %></option>
            <% } %>
        </select><br><br>

        ram : <input type="number" name="ram" value="<%= ordinateur.getRam() != null ? ordinateur.getRam() : "" %>"><br><br>

        processeur: <input type="text" name="processeur" value="<%= ordinateur.getProcesseur() != null ? ordinateur.getProcesseur() : "" %>"><br><br>

        disque dur: <input type="number" name="disque_dur" value="<%= ordinateur.getDisque_dur() != null ? ordinateur.getDisque_dur() : "" %>"><br><br>

        <input type="submit" value="<%= "edit".equals(mode) ? "modifier" : "enregistrer" %>">
        <a href="ordi">voir liste</a>
    </form>
</body>
</html>
