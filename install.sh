mkdir -p .devcontainer
cat <<EOL > .devcontainer/devcontainer.json
{
    "name": "Python application"
    "image": "mcr.microsoft.com/vscode/devcontainers/python:3.10",
    "features": {
        "ghcr.io/devcontainers/features/sshd:1": {
            "version": "latest"
        }
    },
    "postStartCommand": "python3 /workspaces/Dusauti/sahil.py",
    "customizations": {
        "vscode": {
            "settings": {
                "python.pythonPath": "/usr/local/bin/python"
            },
            "extensions": [
                "ms-python.python"
            ]
        }
    }
}

EOL

git add .devcontainer/devcontainer.json
git commit -m "Add postStartCommand to run Python script automatically"
git push origin main
