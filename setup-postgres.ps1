# Script de configuration d'une base de données PostgreSQL

Write-Host "🗄️  Configuration de la base de données PostgreSQL"
Write-Host ""

# Vérifier si podman est disponible
$podmanInstalled = podman --version 2>&1 | Select-String "podman"

if ($podmanInstalled) {
    Write-Host "✅ Podman est disponible"
    Write-Host ""
    Write-Host "🚀 Lancement d'un conteneur PostgreSQL..."
    Write-Host ""
    
    podman run -d `
        --name bella-postgres `
        -e POSTGRES_DB=bella_dogs `
        -e POSTGRES_USER=postgres `
        -e POSTGRES_PASSWORD=postgres `
        -p 5432:5432 `
        postgres:15
    
    Write-Host "✅ PostgreSQL lancé sur localhost:5432"
    Write-Host ""
    Write-Host "🔧 Configuration:"
    Write-Host "   Adresse: localhost:5432"
    Write-Host "   Base de données: bella_dogs"
    Write-Host "   Utilisateur: postgres"
    Write-Host "   Mot de passe: postgres"
    Write-Host ""
    Write-Host "📝 Pour lancer l'application avec PostgreSQL:"
    Write-Host "   mvn spring-boot:run -Dspring-boot.run.arguments='--spring.profiles.active=postgres'"
} else {
    Write-Host "⚠️  Podman n'est pas installé"
    Write-Host ""
    Write-Host "💡 Alternatives:"
    Write-Host "   1. Installer Docker Desktop"
    Write-Host "   2. Installer Podman"
    Write-Host "   3. Installer PostgreSQL localement"
    Write-Host "   4. Utiliser H2 Database (actuellement configurée)"
}
