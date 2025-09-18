*** Settings ***
Documentation    Tests automatisés pour la page "QA In The Loop" - Formation Robot Framework
...              Ce fichier démontre les principales fonctionnalités de test avec Browser Library
...              
...              Fonctionnalités testées:
...              - Navigation et vérification des éléments de base
...              - Saisie de données dans les formulaires
...              - Interactions avec les listes déroulantes et boutons radio
...              - Vérification des changements dynamiques de contenu
...              - Tests des boutons avec temporisation
...              
...              Auteur: D.Willems
...              Date: 09/2025

Library          Browser
Library          Collections
Test Setup       Ouvrir Navigateur Et Page
Test Teardown    Fermer Navigateur

*** Variables ***
# Configuration de base
${URL}                   https://qaitl.github.io/sample_website/
${BROWSER}               chromium
${TIMEOUT}               10s
${SLOW_TIMEOUT}          6s

# Sélecteurs - Titres et éléments principaux
${TITRE_PRINCIPAL}        id=main-title
${SOUS_TITRE_1}          id=subtitle1
${SOUS_TITRE_2}          id=subtitle2
${FORMULAIRE}            id=main-form

# Sélecteurs - Champs de saisie
${CHAMP_TEXTE_1}         id=text1
${ZONE_TEXTE_2}          id=textarea2
${CASE_A_COCHER}         id=checkbox1
${LISTE_DEROULANTE}      id=dropdown

# Sélecteurs - Boutons radio
${RADIO_OPTION_1}        id=option1
${RADIO_OPTION_2}        id=option2
${RADIO_OPTION_3}        id=option3

# Sélecteurs - Boutons d'action
${BTN_SOUMETTRE}         css=button[type="submit"]
${BTN_MODIFIER_H2_LISTE}  id=change-h2-dropdown
${BTN_MODIFIER_H2_RADIO}  id=change-h2-radio
${BTN_CHANGER_TITRE}     id=change-title-btn

# Sélecteurs - Messages et résultats
${MESSAGE_SUCCES}        css=.success-message

# Données de test
${TEXTE_EXEMPLE_1}       Robot Framework est génial
${TEXTE_EXEMPLE_2}       Ceci est un test automatisé avec Browser Library
${NOUVEAU_TITRE_ATTENDU}  Nouveau titre après chargement


*** Test Cases ***
Vérifier La Structure De Base De La Page
    [Documentation]    Vérifie que tous les éléments principaux sont présents et visibles
    [Tags]    smoke    ui
    
    # Vérifier les titres
    Get Text    ${TITRE_PRINCIPAL}    ==    QA In The Loop
    Get Text    ${SOUS_TITRE_1}      ==    Automatisez-moi
    Get Text    ${SOUS_TITRE_2}      ==    Deuxième sous-titre
    
    # Vérifier la présence du formulaire
    Get Element    ${FORMULAIRE}
    
    # Vérifier tous les champs de saisie
    Get Element    ${CHAMP_TEXTE_1}
    Get Element    ${ZONE_TEXTE_2}
    Get Element    ${CASE_A_COCHER}
    Get Element    ${LISTE_DEROULANTE}
    
    # Vérifier les boutons radio
    Get Element    ${RADIO_OPTION_1}
    Get Element    ${RADIO_OPTION_2}
    Get Element    ${RADIO_OPTION_3}
    
    # Vérifier que le premier bouton radio est sélectionné par défaut
    Get Checkbox State    ${RADIO_OPTION_1}    ==    checked

Remplir Et Soumettre Le Formulaire Complet
    [Documentation]    Test complet de saisie et soumission du formulaire
    [Tags]    functional    form
    
    # Saisir du texte dans le premier champ
    Fill Text    ${CHAMP_TEXTE_1}    ${TEXTE_EXEMPLE_1}
    Get Property    ${CHAMP_TEXTE_1}    value    ==    ${TEXTE_EXEMPLE_1}
    
    # Saisir du texte dans la zone de texte
    Fill Text    ${ZONE_TEXTE_2}    ${TEXTE_EXEMPLE_2}
    Get Property    ${ZONE_TEXTE_2}    value    ==    ${TEXTE_EXEMPLE_2}
    
    # Cocher la case à cocher
    Check Checkbox    ${CASE_A_COCHER}
    Get Checkbox State    ${CASE_A_COCHER}    ==    checked
    
    # Sélectionner une option dans la liste déroulante
    Select Options By    ${LISTE_DEROULANTE}    value    2
    Get Property    ${LISTE_DEROULANTE}    value    ==    2
    
    # Sélectionner un autre bouton radio
    Check Checkbox    ${RADIO_OPTION_2}
    Get Checkbox State    ${RADIO_OPTION_2}    ==    checked
    Get Checkbox State    ${RADIO_OPTION_1}    ==    unchecked
    
    # Soumettre le formulaire
    Click    ${BTN_SOUMETTRE}
    
    # Vérifier le message de succès
    Wait For Elements State    ${MESSAGE_SUCCES}    visible    timeout=${TIMEOUT}
    Get Text    ${MESSAGE_SUCCES}    ==    Formulaire soumis avec succès !

Tester La Modification Du Premier Sous-Titre Avec Liste Déroulante
    [Documentation]    Test de la fonctionnalité de modification du H2 via liste déroulante
    [Tags]    functional    dynamic
    
    # Vérifier l'état initial
    Get Text    ${SOUS_TITRE_1}    ==    Automatisez-moi
    
    # Tester sans sélection (cas d'erreur)
    Click    ${BTN_MODIFIER_H2_LISTE}
    Get Text    ${SOUS_TITRE_1}    ==    Veuillez sélectionner une option dans la liste
    
    # Sélectionner l'option 3 et modifier
    Select Options By    ${LISTE_DEROULANTE}    value    3
    Click    ${BTN_MODIFIER_H2_LISTE}
    Get Text    ${SOUS_TITRE_1}    ==    Sous-titre modifié par liste déroulante: Option 3
    
    # Changer pour l'option 1
    Select Options By    ${LISTE_DEROULANTE}    value    1
    Click    ${BTN_MODIFIER_H2_LISTE}
    Get Text    ${SOUS_TITRE_1}    ==    Sous-titre modifié par liste déroulante: Option 1

Tester La Modification Du Deuxième Sous-Titre Avec Boutons Radio
    [Documentation]    Test de la fonctionnalité de modification du H2 via boutons radio
    [Tags]    functional    dynamic
    
    # Vérifier l'état initial
    Get Text    ${SOUS_TITRE_2}    ==    Deuxième sous-titre
    
    # Par défaut, Option A est sélectionnée
    Click    ${BTN_MODIFIER_H2_RADIO}
    Get Text    ${SOUS_TITRE_2}    ==    Sous-titre modifié par bouton radio: Option A
    
    # Sélectionner Option C et modifier
    Check Checkbox    ${RADIO_OPTION_3}
    Click    ${BTN_MODIFIER_H2_RADIO}
    Get Text    ${SOUS_TITRE_2}    ==    Sous-titre modifié par bouton radio: Option C
    
    # Sélectionner Option B et modifier
    Check Checkbox    ${RADIO_OPTION_2}
    Click    ${BTN_MODIFIER_H2_RADIO}
    Get Text    ${SOUS_TITRE_2}    ==    Sous-titre modifié par bouton radio: Option B

Tester Le Changement De Titre Avec Temporisation
    [Documentation]    Test du bouton avec loading et temporisation de 5 secondes
    [Tags]    functional    timing    slow
    
    # Vérifier le titre initial
    Get Text    ${TITRE_PRINCIPAL}    ==    QA In The Loop
    
    # Cliquer sur le bouton de changement de titre
    Click    ${BTN_CHANGER_TITRE}
    
    # Vérifier l'affichage du loading immédiatement
    Wait For Elements State    ${TITRE_PRINCIPAL}    visible    timeout=${TIMEOUT}
    Get Text    ${TITRE_PRINCIPAL}    ==    Loading...
    
    # Attendre le changement final (5 secondes)
    Wait For Elements State    ${TITRE_PRINCIPAL}    visible    timeout=${SLOW_TIMEOUT}
    Wait For Function    () => document.querySelector('#main-title').textContent === '${NOUVEAU_TITRE_ATTENDU}'    timeout=${SLOW_TIMEOUT}
    Get Text    ${TITRE_PRINCIPAL}    ==    ${NOUVEAU_TITRE_ATTENDU}

Tester Les Validations De Formulaire
    [Documentation]    Test des validations côté client (champ requis)
    [Tags]    validation    negative
    
    # Vérifier que le champ a bien l'attribut required
    ${required_attr}=    Get Attribute    ${CHAMP_TEXTE_1}    required
    Should Not Be Equal    ${required_attr}    ${None}
    
    # Laisser le champ requis vide
    Fill Text    ${CHAMP_TEXTE_1}    ${EMPTY}
    
    # Vérifier que le champ est vide
    Get Property    ${CHAMP_TEXTE_1}    value    ==    ${EMPTY}
    
    # Remplir le champ requis
    Fill Text    ${CHAMP_TEXTE_1}    Texte valide
    
    # Vérifier que la valeur a été saisie
    Get Property    ${CHAMP_TEXTE_1}    value    ==    Texte valide
    
    # Maintenant le formulaire devrait pouvoir être soumis
    Click    ${BTN_SOUMETTRE}
    Wait For Elements State    ${MESSAGE_SUCCES}    visible    timeout=${TIMEOUT}

Test Complet De Workflow Utilisateur
    [Documentation]    Test d'un scénario utilisateur complet combinant plusieurs actions
    [Tags]    integration    workflow
    
    # Étape 1: Remplir partiellement le formulaire
    Fill Text    ${CHAMP_TEXTE_1}    Test workflow complet
    Fill Text    ${ZONE_TEXTE_2}    Description détaillée du test
    Check Checkbox    ${CASE_A_COCHER}
    
    # Étape 2: Tester les modifications dynamiques
    Select Options By    ${LISTE_DEROULANTE}    value    2
    Click    ${BTN_MODIFIER_H2_LISTE}
    Get Text    ${SOUS_TITRE_1}    contains    Option 2
    
    Check Checkbox    ${RADIO_OPTION_3}
    Click    ${BTN_MODIFIER_H2_RADIO}
    Get Text    ${SOUS_TITRE_2}    contains    Option C
    
    # Étape 3: Finaliser et soumettre
    Click    ${BTN_SOUMETTRE}
    Get Text    ${MESSAGE_SUCCES}    ==    Formulaire soumis avec succès !

*** Keywords ***
Ouvrir Navigateur Et Page
    [Documentation]    Keyword de setup pour ouvrir le navigateur et charger la page
    New Browser    ${BROWSER}    headless=False
    New Page    ${URL}
    
    # Attendre que la page soit complètement chargée
    Wait For Load State    domcontentloaded
    
    # Vérifier que la page est bien chargée en vérifiant le titre
    Get Title    ==    QA In the loop - D.Willems

Fermer Navigateur
    [Documentation]    Keyword de teardown pour fermer le navigateur
    Close Browser

Element Text Should Be
    [Documentation]    Keyword personnalisé pour attendre qu'un élément ait un texte spécifique
    [Arguments]    ${selector}    ${expected_text}    ${timeout}=5s
    
    Wait For Function    () => {
        const element = document.querySelector('${selector}');
        return element && element.textContent.trim() === '${expected_text}';
    }    timeout=${timeout}

Vérifier État Liste Déroulante
    [Documentation]    Keyword pour vérifier l'état d'une liste déroulante
    [Arguments]    ${selector}    ${expected_value}
    
    ${actual_value}=    Get Property    ${selector}    value
    Should Be Equal    ${actual_value}    ${expected_value}

Attendre Et Vérifier Changement De Texte
    [Documentation]    Keyword pour attendre un changement de texte avec timeout personnalisé
    [Arguments]    ${selector}    ${expected_text}    ${timeout}=10s
    
    Wait For Function    
    ...    () => document.querySelector('${selector}').textContent.includes('${expected_text}')
    ...    timeout=${timeout}
    
    Get Text    ${selector}    contains    ${expected_text}