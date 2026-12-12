# Qui a le drapeau ? — ESN Marseille

Page unique (`index.html`) qui montre qui a le drapeau. Les données sont dans Supabase et partagées entre tous les visiteurs.

1. **Base** : Supabase > SQL Editor > coller `setup.sql` > Run (une seule fois).
2. **Clés** : dans `index.html`, remplir `SUPABASE_URL` et `SUPABASE_KEY` (clé publique, jamais la clé secrète).
3. **Hébergement** : téléverser `index.html` dans un dépôt GitHub public, puis Settings > Pages > branche `main`.
4. **QR code** : `python3 make_qr.py https://PSEUDO.github.io/drapeau-esn/` (nécessite `pip install "qrcode[pil]"`).
5. **Remise à zéro** (le jour de l'AG) : SQL Editor > coller `reset.sql` > Run. Kevin redevient détenteur « depuis 3 jours ».
6. Les visiteurs peuvent seulement lire et ajouter un prénom (1 à 30 caractères) : rien ne peut être modifié ni effacé depuis la page.
