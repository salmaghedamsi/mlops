
# 1. Image de base : Linux minimal avec Python 3.11
FROM python:3.11-slim

# 2. Définir le dossier de travail dans l'image
# (créé automatiquement s'il n'existe pas)
WORKDIR /app

# 3. Copier uniquement la liste des bibliothèques
COPY requirements.txt .

# Installer les dépendances
RUN pip install --no-cache-dir -r requirements.txt

# 4. Copier le code et le modèle
COPY app.py .
COPY model/ model/

# 5. Définir le dossier du modèle par défaut
ENV MODEL_URI=model

# 6. Documenter le port utilisé par l'API
# Cette instruction ne publie pas le port
EXPOSE 8000

# 7. Commande exécutée au démarrage du conteneur
# --host 0.0.0.0 : écouter sur toutes les interfaces réseau
# pour rendre l'API accessible depuis l'extérieur du conteneur

CMD ["uvicorn", "app:app", "--host", "0.0.0.0", "--port", "8000"]
