## Guide de démarrage rapide

### 1. Configuration de la base de données

#### PostgreSQL
```sql
CREATE DATABASE bella_dogs;
```

**Ou avec MySQL:**
```sql
CREATE DATABASE bella_dogs CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
```

### 2. Configuration application.yml

Éditer `src/main/resources/application.yml`:

```yaml
spring:
  datasource:
    url: jdbc:postgresql://localhost:5432/bella_dogs
    username: postgres
    password: your_password
    # OU pour MySQL:
    # url: jdbc:mysql://localhost:3306/bella_dogs?useSSL=false&serverTimezone=UTC
    # username: root
    # password: your_password
    # driver-class-name: com.mysql.cj.jdbc.Driver
  jpa:
    hibernate:
      ddl-auto: create-drop  # Pour dev (recrée les tables), utiliser "update" en production
    properties:
      hibernate:
        dialect: org.hibernate.dialect.PostgreSQLDialect
        # OU pour MySQL:
        # dialect: org.hibernate.dialect.MySQL8Dialect
```

### 3. Démarrer l'application

```bash
# Compiler et démarrer
mvn clean install
mvn spring-boot:run

# L'application sera accessible à http://localhost:8080
```

### 4. Accès initial

**Admin par défaut (via data.sql):**
- Email: `admin@belladogs.fr`
- Password: `admin123`

### 5. Utilisateur test

- Email: `jean@belladogs.fr`
- Password: `admin123`

## Structure du projet

```
bella-dogs/
├── src/
│   ├── main/
│   │   ├── java/com/belladog/
│   │   │   ├── BellaDogAdoptionApplication.java  (Entry point)
│   │   │   ├── controller/                       (REST Controllers)
│   │   │   ├── service/                          (Business logic)
│   │   │   ├── model/                            (JPA Entities)
│   │   │   ├── repository/                       (Data access)
│   │   │   ├── dto/                              (Data Transfer Objects)
│   │   │   ├── security/                         (JWT & Security)
│   │   │   └── config/                           (Spring configuration)
│   │   ├── resources/
│   │   │   ├── application.yml                   (Config)
│   │   │   ├── data.sql                          (Initial data)
│   │   │   └── static/                           (Frontend)
│   │   │       ├── index.html
│   │   │       ├── css/style.css
│   │   │       └── js/
│   │   │           ├── config.js
│   │   │           ├── auth.js
│   │   │           ├── api.js
│   │   │           ├── pages.js
│   │   │           └── main.js
│   └── test/
├── pom.xml                                       (Maven config)
└── README.md
```

## API Endpoints

### Authentication
- `POST /api/auth/login` - Se connecter
- `POST /api/auth/register` - S'inscrire
- `GET /api/auth/me` - Profil courant

### Dogs
- `GET /api/chiens` - Lister les chiens disponibles
- `GET /api/chiens/{id}` - Détail d'un chien
- `GET /api/chiens/filtrer` - Filtrer les chiens
- `POST /api/chiens` - Créer un chien (auth requis)
- `PUT /api/chiens/{id}` - Modifier un chien
- `DELETE /api/chiens/{id}` - Supprimer un chien
- `PATCH /api/chiens/{id}/statut` - Changer le statut

### Orders
- `POST /api/commandes` - Créer une commande
- `GET /api/commandes/{id}` - Détail d'une commande
- `GET /api/commandes/user/mes-commandes` - Mes commandes
- `PUT /api/commandes/{id}/statut` - Changer le statut

### Races
- `GET /api/races` - Lister les races
- `POST /api/races` - Créer une race
- `PUT /api/races/{id}` - Modifier une race
- `DELETE /api/races/{id}` - Supprimer une race

### Dashboard
- `GET /dashboard/profile` - Mon profil
- `GET /dashboard/mes-commandes` - Mes commandes

### Admin
- `GET /admin/stats` - Statistiques
- `GET /admin/commandes` - Commandes en attente
- `GET /admin/commandes/par-statut` - Commandes par statut

## Développement

### Variables CSS
Les couleurs et styles sont définis dans `:root` dans `style.css`:
```css
--marron-doux: #6D4C41;
--beige-clair: #F5F5DC;
--orange-chaleureux: #FF9800;
--blanc: #FFFFFF;
--gris-fonce: #263238;
```

### Authentification JWT
Les tokens JWT sont stockés dans `localStorage`:
```javascript
localStorage.getItem('token')    // Token JWT
localStorage.getItem('user')     // Données utilisateur
```

### Ajouter une nouvelle page
1. Créer un objet page dans `pages.js`:
```javascript
const MyNewPage = {
    async render(container) {
        container.innerHTML = `...`;
    }
};
```

2. L'enregistrer dans le router:
```javascript
router.register('/my-page', MyNewPage);
```

### Appels API
Utiliser la classe `API`:
```javascript
const data = await API.get('/endpoint');
const result = await API.post('/endpoint', { key: 'value' });
const updated = await API.put('/endpoint/id', { key: 'new-value' });
await API.delete('/endpoint/id');
```

## Troubleshooting

### Port 8080 déjà utilisé
```bash
# Windows
netstat -ano | findstr :8080
taskkill /PID <PID> /F

# Linux/Mac
lsof -i :8080
kill -9 <PID>
```

### Erreur de connexion à la BD
- Vérifier que PostgreSQL/MySQL est en cours d'exécution
- Vérifier les identifiants dans `application.yml`
- Vérifier que la base de données existe

### CORS Error
- Les CORS sont configurés dans `WebConfig.java`
- Modifier si besoin pour les origines autorisées

## Prochaines étapes

- [ ] Implémenter le système de panier complet
- [ ] Ajouter des images pour les chiens
- [ ] Système de notation/avis
- [ ] Email de confirmation de commande
- [ ] Intégration de paiement (Stripe, PayPal)
- [ ] Tests unitaires et d'intégration
- [ ] Documentation Swagger/OpenAPI
- [ ] Déploiement (Docker, Heroku, AWS)
