# 🐕 Bella Dogs - Plateforme d'adoption de chiens

Une application web moderne et sécurisée dédiée à la vente et l'adoption responsable de chiens, destinée aux éleveurs, refuges et particuliers.

## 📋 Table des matières

- [Caractéristiques](#caractéristiques)
- [Architecture](#architecture)
- [Installation](#installation)
- [Utilisation](#utilisation)
- [API REST](#api-rest)
- [Contribution](#contribution)

## ✨ Caractéristiques

### Fonctionnalités Utilisateur
- ✅ Création de compte et authentification sécurisée
- ✅ Navigation fluide dans le catalogue de chiens
- ✅ Filtres avancés (race, âge, sexe, prix, localisation)
- ✅ Fiche détaillée de chaque chien avec galerie d'images
- ✅ Système d'adoption (panier et commandes)
- ✅ Historique des commandes
- ✅ Contact avec les vendeurs

### Fonctionnalités Administrateur
- ✅ Tableau de bord avec statistiques
- ✅ Gestion complète des chiens (CRUD)
- ✅ Gestion des races
- ✅ Gestion des utilisateurs
- ✅ Gestion des commandes
- ✅ Validation des annonces

## 🏗️ Architecture

### Stack Technique
- **Frontend**: HTML5, CSS3 (Flexbox, Grid, Animations), JavaScript ES6+
- **Backend**: Java Spring Boot 3.2.1
- **Base de données**: PostgreSQL / MySQL
- **ORM**: JPA / Hibernate
- **Authentification**: JWT (JSON Web Tokens)
- **Sécurité**: Spring Security, BCrypt

### Structure MVC
```
┌──────────────┐
│   View       │ → HTML / CSS / JS
└──────▲───────┘
       │
┌──────┴───────┐
│ Controller   │ → Spring Controllers / REST API
└──────▲───────┘
       │
┌──────┴───────┐
│   Model      │ → Entities / DTO / Repository
└──────────────┘
```

## 🚀 Installation

### Prérequis
- Java 17+
- Maven 3.6+
- PostgreSQL 12+ (ou MySQL)
- Node.js (optionnel, pour les outils de build supplémentaires)

### Étapes d'installation

1. **Cloner le repository**
```bash
git clone https://github.com/yourusername/bella-dogs.git
cd bella-dogs
```

2. **Configurer la base de données**
Créez une base de données PostgreSQL:
```sql
CREATE DATABASE bella_dogs;
```

3. **Configurer application.yml**
Modifiez `src/main/resources/application.yml` avec vos identifiants:
```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/bella_dogs
    username: postgres
    password: your_password
```

4. **Compiler et lancer l'application**
```bash
mvn clean install
mvn spring-boot:run
```

L'application sera accessible à `http://localhost:8080`

## 📖 Utilisation

### Accès au site
- **Frontend**: `http://localhost:8080`
- **API**: `http://localhost:8080/api`

### Créer un compte administrateur
```bash
# Insérer manuellement dans la base de données
INSERT INTO users (nom, email, mot_de_passe, role, created_at, updated_at)
VALUES ('Admin', 'admin@belladogs.fr', '$2a$10/...', 'ADMIN', NOW(), NOW());
```

### Parcourir les chiens
1. Allez à la page "Nos chiens"
2. Utilisez les filtres pour affiner votre recherche
3. Cliquez sur "Détails" pour voir la fiche complète
4. Cliquez sur "Adopter" pour passer commande

## 📡 API REST

### Authentification
```
POST /api/auth/login
POST /api/auth/register
GET /api/auth/me
```

### Chiens
```
GET /api/chiens                 # Lister les chiens
GET /api/chiens/{id}          # Détail d'un chien
GET /api/chiens/filtrer        # Filtrer les chiens
POST /api/chiens               # Créer un chien (admin)
PUT /api/chiens/{id}           # Modifier un chien (admin)
DELETE /api/chiens/{id}        # Supprimer un chien (admin)
PATCH /api/chiens/{id}/statut  # Changer le statut
```

### Commandes
```
POST /api/commandes                      # Créer une commande
GET /api/commandes/{id}                  # Détail d'une commande
GET /api/commandes/user/mes-commandes    # Mes commandes
GET /api/commandes/admin/par-statut      # Commandes par statut (admin)
PUT /api/commandes/{id}/statut           # Modifier le statut (admin)
```

### Races
```
GET /api/races                 # Lister les races
GET /api/races/{id}           # Détail d'une race
POST /api/races               # Créer une race (admin)
PUT /api/races/{id}           # Modifier une race (admin)
DELETE /api/races/{id}        # Supprimer une race (admin)
```

## 🎨 Design System

### Palette de couleurs
- **Marron doux**: #6D4C41
- **Beige clair**: #F5F5DC
- **Orange chaleureux**: #FF9800
- **Blanc**: #FFFFFF
- **Gris foncé**: #263238

### Typographie
- Police principale: Segoe UI, Tahoma, Verdana
- Tailles: Responsive (mobile-first)

## 🔐 Sécurité

- ✅ Hashage des mots de passe avec BCrypt
- ✅ Authentification JWT sécurisée
- ✅ Contrôle d'accès basé sur les rôles (RBAC)
- ✅ Validation des données en entrée
- ✅ Protection CORS configurée
- ✅ Tokens JWT avec expiration

## 📝 Modèle de données

### Entités principales

**User**
- id, nom, email, motDePasse, telephone, adresse, role, timestamps

**Chien**
- id, nom, race_id, age, sexe, prix, description, statut, images[], localisation, timestamps

**Race**
- id, nom, description, timestamps

**Commande**
- id, user_id, chien_id, dateCommande, statut, notes, timestamps

## 🤝 Contribution

Les contributions sont bienvenues! Veuillez:

1. Fork le projet
2. Créer une branche (`git checkout -b feature/AmazingFeature`)
3. Committer vos changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 📞 Contact

- Email: info@belladogs.fr
- Website: www.belladogs.fr

---

Fait avec ❤️ par Bella Dogs Team
