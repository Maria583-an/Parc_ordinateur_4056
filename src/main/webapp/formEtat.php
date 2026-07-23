<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <title>État d'un ordinateur</title>

    <script>
        fetch('http://localhost:8080/ordinateur/ordi/liste')
            .then(response => response.json())
            .then(ordinateurs => {
                const select = document.querySelector('select[name="id_ordinateur"]');
                ordinateurs.forEach(ordinateur => {
                    const option = document.createElement('option');
                    option.value = ordinateur.id;
                    option.textContent = ordinateur.modele.libelle;
                    select.appendChild(option);
                });
            })
            .catch(error => console.error('Erreur lors du chargement des ordinateurs:', error));
    </script>

</head>
<body>

    <div class="container">

    <h2>Changer l'état d'un ordinateur</h2>

    <?php
    if(isset($message)){
        echo "<div class='success'>$message</div>";
    }
    ?>

    <form>

    <label>Ordinateur</label>
    <select name="id_ordinateur" required>
        <option value="">-- Choisir --</option>
    </select>


    <label>État</label>
    <select name="etat" required>
        <option value="">-- Choisir --</option>
        <option value="1">Fonctionnel</option>
        <option value="2">En panne</option>
    </select>

    <label>Date</label>
    <input type="date" name="date">

    <label>Observations</label>
    <textarea name="observations"></textarea>

    <button type="submit">
        Enregistrer
    </button>

    </form>

    </div>

    <script>
        const form = document.querySelector('form');

        form.addEventListener('submit', function(event) {
            event.preventDefault();

            const formData = new FormData(form);
            const params = new URLSearchParams(formData);

            fetch(`http://localhost:8080/ordinateur/ordi/etat?${params.toString()}`)
                .then(response => {
                    if (!response.ok) {
                        throw new Error(`Erreur HTTP : ${response.status}`);
                    }

                    return response.json();
                })
                .then(resultat => {
                    console.log(resultat.message);

                    if (resultat.success) {
                        alert(resultat.message);
                        form.reset();
                    }
                })
                .catch(error => {
                    console.error("Erreur :", error);
                });
        });
    </script>

</body>
</html>