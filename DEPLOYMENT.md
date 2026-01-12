# 🚀 Guide de déploiement - Bella Dogs

## Préparation avant déploiement

### 1. Sécurité

**Avant de déployer en production:**

- [ ] Changer `jwt.secret` dans `application.yml` par une clé sécurisée de 32+ caractères
- [ ] Changer tous les mots de passe par défaut
- [ ] Mettre `ddl-auto: validate` (jamais `create-drop`)
- [ ] Activer HTTPS
- [ ] Configurer une source d'authentification robuste
- [ ] Ajouter un WAF (Web Application Firewall)

```yaml
jwt.secret: ${JWT_SECRET_ENV_VARIABLE}  # Utiliser des variables d'environnement
```

### 2. Configuration de base de données

**Production - PostgreSQL recommandé:**
```yaml
spring:
  datasource:
    url: ${DB_URL}
    username: ${DB_USER}
    password: ${DB_PASSWORD}
  jpa:
    hibernate:
      ddl-auto: validate  # Ne jamais créer/dropper en production
```

### 3. Build pour production

```bash
# Build optimisé
mvn clean package -DskipTests

# Le JAR sera dans target/bella-dog-adoption-1.0.0.jar
```

## Déploiement avec Docker

### Dockerfile

```dockerfile
FROM openjdk:17-jdk-slim

WORKDIR /app

COPY target/bella-dog-adoption-1.0.0.jar app.jar

EXPOSE 8080

ENV JAVA_OPTS="-Xmx512m -Xms256m"

ENTRYPOINT ["java", "-jar", "app.jar"]
```

### docker-compose.yml

```yaml
version: '3.8'

services:
  db:
    image: postgres:15
    environment:
      POSTGRES_DB: bella_dogs
      POSTGRES_USER: postgres
      POSTGRES_PASSWORD: secure_password_here
    volumes:
      - postgres_data:/var/lib/postgresql/data
    ports:
      - "5432:5432"

  app:
    build: .
    ports:
      - "8080:8080"
    environment:
      SPRING_DATASOURCE_URL: jdbc:postgresql://db:5432/bella_dogs
      SPRING_DATASOURCE_USERNAME: postgres
      SPRING_DATASOURCE_PASSWORD: secure_password_here
      JWT_SECRET: your-secure-secret-key-here-minimum-32-chars
    depends_on:
      - db
    volumes:
      - ./logs:/app/logs

volumes:
  postgres_data:
```

**Lancer avec Docker Compose:**
```bash
docker-compose up -d
```

## Déploiement sur Heroku

### 1. Préparer l'application

Créer un `Procfile` à la racine:
```
web: java -Xmx512m -Xms256m -Dserver.port=$PORT $JAVA_OPTS -jar target/bella-dog-adoption-1.0.0.jar
```

### 2. Configuration système.properties

```properties
java.runtime.version=17
```

### 3. Déployer

```bash
# Login
heroku login

# Créer une app
heroku create bella-dogs-app

# Ajouter PostgreSQL
heroku addons:create heroku-postgresql:hobby-dev

# Définir les variables d'environnement
heroku config:set JWT_SECRET="your-secure-secret"
heroku config:set SPRING_JPA_HIBERNATE_DDL_AUTO="validate"

# Déployer
git push heroku main
```

## Déploiement sur AWS

### EC2 + RDS

#### 1. Instance EC2
- Ubuntu 22.04 LTS
- t2.small minimum
- Installer Java 17: `sudo apt install openjdk-17-jdk`
- Installer Maven: `sudo apt install maven`

#### 2. RDS PostgreSQL
- db.t3.micro pour dev, db.t3.small pour prod
- Multi-AZ pour production
- Backup automatique 30 jours

#### 3. Script de démarrage

```bash
#!/bin/bash
cd /opt/bella-dogs
java -jar bella-dog-adoption-1.0.0.jar \
  --spring.datasource.url=jdbc:postgresql://your-rds-endpoint:5432/bella_dogs \
  --spring.datasource.username=postgres \
  --spring.datasource.password=$DB_PASSWORD \
  --jwt.secret=$JWT_SECRET
```

#### 4. Nginx reverse proxy

```nginx
server {
    listen 80;
    server_name belladogs.fr www.belladogs.fr;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}
```

## Monitoring et Logs

### 1. Logs
```properties
# application.yml
logging:
  file:
    name: logs/bella-dogs.log
  pattern:
    file: "%d{yyyy-MM-dd HH:mm:ss} - %msg%n"
  level:
    root: WARN
    com.belladog: INFO
```

### 2. Health Check
```
GET http://localhost:8080/api/actuator/health
```

Ajouter à pom.xml:
```xml
<dependency>
    <groupId>org.springframework.boot</groupId>
    <artifactId>spring-boot-starter-actuator</artifactId>
</dependency>
```

### 3. Monitoring avec Prometheus

```xml
<!-- pom.xml -->
<dependency>
    <groupId>io.micrometer</groupId>
    <artifactId>micrometer-registry-prometheus</artifactId>
</dependency>
```

```yaml
# application.yml
management:
  endpoints:
    web:
      exposure:
        include: health,metrics,prometheus
  metrics:
    export:
      prometheus:
        enabled: true
```

## HTTPS / SSL

### Let's Encrypt avec Certbot

```bash
sudo apt install certbot python3-certbot-nginx
sudo certbot certonly --nginx -d belladogs.fr -d www.belladogs.fr
```

### Configuration Nginx SSL

```nginx
server {
    listen 443 ssl http2;
    server_name belladogs.fr www.belladogs.fr;

    ssl_certificate /etc/letsencrypt/live/belladogs.fr/fullchain.pem;
    ssl_certificate_key /etc/letsencrypt/live/belladogs.fr/privkey.pem;
    
    ssl_protocols TLSv1.2 TLSv1.3;
    ssl_ciphers HIGH:!aNULL:!MD5;

    location / {
        proxy_pass http://localhost:8080;
        proxy_set_header Host $host;
        proxy_set_header X-Real-IP $remote_addr;
        proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
        proxy_set_header X-Forwarded-Proto $scheme;
    }
}

# Redirection HTTP -> HTTPS
server {
    listen 80;
    server_name belladogs.fr www.belladogs.fr;
    return 301 https://$server_name$request_uri;
}
```

## Checklist de déploiement

- [ ] Tester en environnement de staging
- [ ] Sauvegarder la base de données
- [ ] Changer JWT_SECRET
- [ ] Configurer HTTPS/SSL
- [ ] Configurer les backups automatiques
- [ ] Mettre en place le monitoring
- [ ] Configurer les alertes
- [ ] Tester la récupération suite à un crash
- [ ] Documenter les procédures d'urgence
- [ ] Former l'équipe à la maintenance

## Maintenance

### Mise à jour des dépendances
```bash
mvn versions:display-dependency-updates
mvn versions:display-plugin-updates
```

### Sauvegarde PostgreSQL
```bash
pg_dump bella_dogs > backup_$(date +%Y%m%d).sql
```

### Restauration
```bash
psql bella_dogs < backup_20240101.sql
```

## Support et Documentation

Pour plus d'informations:
- [Spring Boot Documentation](https://spring.io/projects/spring-boot)
- [PostgreSQL Documentation](https://www.postgresql.org/docs/)
- [Docker Documentation](https://docs.docker.com/)
