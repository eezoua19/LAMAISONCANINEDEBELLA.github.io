# Script de configuration d'une base de données MySQL

Write-Host "🗄️  Configuration de la base de données MySQL"
Write-Host ""

# Vérifier si podman est disponible
$podmanInstalled = podman --version 2>&1 | Select-String "podman"

if ($podmanInstalled) {
    Write-Host "✅ Podman est disponible"
    Write-Host ""
    Write-Host "🚀 Lancement d'un conteneur MySQL..."
    Write-Host ""
    
    podman run -d `
        --name bella-mysql `
        -e MYSQL_ROOT_PASSWORD=root `
        -e MYSQL_DATABASE=bella_dogs `
        -p 3306:3306 `
        mysql:8.0
    
    Write-Host "✅ MySQL lancé sur localhost:3306"
    Write-Host ""
    Write-Host "🔧 Configuration:"
    Write-Host "   Adresse: localhost:3306"
    Write-Host "   Base de données: bella_dogs"
    Write-Host "   Utilisateur: root"
    Write-Host "   Mot de passe: root"
    Write-Host ""
    Write-Host "📝 Pour lancer l'application avec MySQL:"
    Write-Host "   mvn spring-boot:run -Dspring-boot.run.arguments='--spring.profiles.active=mysql'"
} else {
    Write-Host "⚠️  Podman n'est pas installé"
    Write-Host ""
    Write-Host "💡 Alternatives:"
    Write-Host "   1. Installer Docker Desktop"
    Write-Host "   2. Installer Podman"
    Write-Host "   3. Installer MySQL Server localement"
    Write-Host "   4. Utiliser H2 Database (actuellement configurée)"
}
