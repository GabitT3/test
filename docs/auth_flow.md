# Diagramme des cas d'utilisation - Authentification BBCI

```plantuml
@startuml Authentication Flow

left to right direction
actor "Utilisateur" as user

rectangle "Système d'authentification" {
  usecase "S'inscrire sur Mobile Money" as UC1
  usecase "S'inscrire sur Banque" as UC2
  usecase "Se connecter à Mobile Money" as UC3
  usecase "Se connecter à la Banque" as UC4
  usecase "Créer un PIN" as UC5
  usecase "Valider numéro de téléphone" as UC6
  usecase "Vérifier identité" as UC7
  
  ' Cas d'utilisation Mobile Money
  user --> UC1
  UC1 ..> UC6 : <<include>>
  UC1 ..> UC5 : <<include>>
  
  ' Cas d'utilisation Banque
  user --> UC2
  UC2 ..> UC7 : <<include>>
  UC2 ..> UC5 : <<include>>
  
  ' Cas de connexion
  user --> UC3
  user --> UC4
}

note right of UC1
  - Saisir numéro de téléphone
  - Saisir email (optionnel)
  - Saisir nom et prénom (optionnel)
  - Choisir méthode de vérification
end note

note right of UC2
  - Saisir code client
  - Saisir numéro de compte
  - Saisir informations personnelles
  - Créer code secret
end note

note right of UC3
  - Connexion avec numéro de téléphone
  - Saisir mot de passe
end note

note right of UC4
  - Connexion avec code client
  - ou Connexion avec numéro de compte
  - Saisir mot de passe
end note

@enduml
```

## Description des acteurs

- **Utilisateur** : Personne souhaitant utiliser l'application BBCI

## Description des cas d'utilisation

### 1. Inscription Mobile Money
- Saisie du numéro de téléphone (obligatoire)
- Saisie de l'email (optionnel)
- Saisie du nom et prénom (optionnel)
- Choix de la méthode de vérification (SMS ou Email)
- Création d'un code PIN de sécurité

### 2. Inscription Banque
- Saisie du code client
- Saisie du numéro de compte
- Saisie des informations personnelles
- Création d'un code PIN de sécurité
- Vérification de l'identité via pièce d'identité camerounaise

### 3. Connexion Mobile Money
- Connexion via numéro de téléphone
- Saisie du mot de passe
- Option "mot de passe oublié"

### 4. Connexion Banque
- Deux options de connexion :
  * Via code client
  * Via numéro de compte
- Saisie du mot de passe
- Option "mot de passe oublié"

### 5. Création de PIN
- Commun aux deux types d'inscription
- Saisie d'un code PIN à 4 chiffres
- Validation du PIN

### 6. Validation Numéro
- Vérification par SMS ou Email
- Saisie du code de vérification reçu

### 7. Vérification Identité
- Uniquement pour l'inscription bancaire
- Vérification de la pièce d'identité camerounaise
