<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="java.util.Map" %>
<!DOCTYPE html>
<html>
<head>
    <title>Etats</title>
</head>
<body>
        <h1>ETU-004056</h1>


    <h2>Rechercher un etat</h2>

    <form action="ordinateuretat" method="get">
        <label for="date_recherche">Date : </label>
        <input type="date" id="date_recherche" name="date_recherche" value="${dateChoisie}" required />
        <button type="submit">Rechercher</button>
    </form>



    <%
        Map<String, Integer> statsEtat = (Map<String, Integer>) request.getAttribute("statsEtat");
        Map<String, Integer> statsPannes = (Map<String, Integer>) request.getAttribute("statsPannes");
        
        if (statsEtat != null) {
            int fonctionnels = statsEtat.getOrDefault("fonctionnel", 0);
            int disfonctionnels = statsEtat.getOrDefault("disfonctionnel", 0);
    %>

        <h3>Date du : ${dateChoisie}</h3>
        
        <p><strong>Fonctionnel :</strong> <%= fonctionnels %></p>
        <p><strong>Non fonctionnel :</strong> <%= disfonctionnels %></p>

        <h3>Raison de la panne :</h3>
        <% if (statsPannes != null && !statsPannes.isEmpty()) { %>
            <ul>
                <% for (Map.Entry<String, Integer> entry : statsPannes.entrySet()) { %>
                   <li><strong><%= entry.getKey() %> :</strong> <%= entry.getValue() %></li>
                <% } %>
            </ul>
        <% } else { %>
            <p>Aucune panne</p>
        <% } %>

    <% } %>

</body>
</html>