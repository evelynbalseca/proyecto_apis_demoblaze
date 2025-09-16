
Feature: Pruebas API de Demoblaze (Signup & Login)

  Background:
    * url 'https://api.demoblaze.com'
    * header Content-Type = 'application/json'

  # Crear un nuevo usuario en signup
  Scenario: Crear nuevo usuario
    Given path 'signup'
    And request { username: 'userF102', password: 'Prueba123' }
    When method post
    Then status 200


  # Intentar crear un usuario ya existente
  Scenario: Crear usuario ya existente
    Given path 'signup'
    And request { username: 'userF102', password: 'Prueba123' }
    When method post
    Then status 200
    And match response.errorMessage == "This user already exist."


 # Usuario y password correcto en login
  Scenario: Ingresar usuario y password correcto en login
    Given path 'login'
    And request { username: 'userF102', password: 'Prueba123' }
    When method post
    Then status 200
    And match response contains 'Auth_token'


 # Usuario y password incorrecto en login
  Scenario: Ingresar usuario y password incorrecto en login
    Given path 'login'
    And request { username: 'userEve01', password: 'Prueba1234' }
    When method post
    Then status 200
    And match response.errorMessage == 'Wrong password.'
    * print 'Respuesta del servicio:', response
