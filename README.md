# Network and Soundproof — Application de gestion des installations télécom & vidéosurveillance

Application mobile Flutter + API REST Node.js + MySQL pour la gestion et supervision des installations télécom et de vidéosurveillance de la société **Network and Soundproof** (Mohammedia, Maroc).

---

## Stack technique

| Couche | Technologie |
|---|---|
| Application mobile | Flutter (stable) · Dart · MVVM / Clean Architecture |
| État | Provider (ChangeNotifier) |
| Client HTTP | Dio + intercepteur JWT |
| API | Node.js v20+ · Express |
| ORM | Sequelize |
| Base de données | MySQL 8 |
| Auth | JWT (jsonwebtoken) + bcrypt |
| Conteneurisation | Docker + Docker Compose |
| CI/CD | GitHub Actions |

---

## Structure du projet

```
network-soundproof/
├─ backend/          # API REST Node.js / Express / Sequelize
├─ mobile/           # Application Flutter
├─ docker-compose.yml
└─ .github/workflows/ci.yml
```

---

## Prérequis

- Node.js ≥ 20 + npm
- Docker Desktop
- Flutter SDK (stable) + Android SDK
- Git

---

## Démarrage rapide (développement local)

### 1. Cloner le dépôt

```bash
git clone <url-du-repo>
cd network-soundproof
```

### 2. Démarrer la base de données MySQL via Docker

```bash
docker-compose up db -d
```

### 3. Configurer et démarrer le backend

```bash
cd backend
cp .env.example .env        # éditer les valeurs si besoin
npm install
npm run seed                # créer les tables + données de test
npm run dev                 # démarre sur http://localhost:3000
```

Compte ADMIN par défaut (seed) : `admin@netsound.ma` / `Admin1234!`

### 4. Lancer l'application Flutter

```bash
cd mobile
flutter pub get
flutter run --dart-define=API_URL=http://10.0.2.2:3000/api
```

> `10.0.2.2` est l'alias de `localhost` depuis l'émulateur Android.  
> Sur appareil physique, utiliser l'IP locale de la machine.

---

## Stack complète via Docker Compose

```bash
docker-compose up --build
```

L'API sera disponible sur `http://localhost:3000/api`.

---

## Variables d'environnement (backend)

Voir `backend/.env.example`. Ne jamais commiter `.env`.

| Variable | Description |
|---|---|
| `PORT` | Port d'écoute de l'API (défaut : 3000) |
| `DB_HOST` / `DB_PORT` / `DB_NAME` / `DB_USER` / `DB_PASSWORD` | Connexion MySQL |
| `JWT_SECRET` | Clé secrète JWT (longue, aléatoire en prod) |
| `JWT_EXPIRES_IN` | Durée de validité du token (ex. `7d`) |

---

## Rôles

| Rôle | Description |
|---|---|
| `ADMIN` | Accès complet — gestion utilisateurs, clients, sites, équipements, interventions |
| `SUPERVISEUR` | Lecture/écriture sur clients, sites, équipements, interventions (sauf gestion utilisateurs) |
| `TECHNICIEN` | Lecture seule sur clients/sites/équipements ; interventions assignées uniquement |

---

## Plan de développement

| Phase | Contenu | Statut |
|---|---|---|
| 0 | Init monorepo, Git, README, .gitignore | ✅ |
| 1 | Backend : modèles Sequelize, auth JWT, middlewares, seeder | ⏳ |
| 2 | Backend : CRUD complet, interventions, rapports, dashboard | ⏳ |
| 3 | Flutter : projet, thème, routing, Dio, AuthProvider, LoginScreen | ⏳ |
| 4 | Flutter : tous les écrans, providers, UI française | ⏳ |
| 5 | DevOps : Docker Compose, CI, APK release | ⏳ |
| 6 | Tests, collection Postman, captures d'écran, README final | ⏳ |

---

*Projet réalisé dans le cadre d'un stage de fin d'études — Network and Soundproof, Mohammedia.*
