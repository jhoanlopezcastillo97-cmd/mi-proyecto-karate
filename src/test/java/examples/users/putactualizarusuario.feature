@update
Feature: actualizar usuarios
  for help, see: https://github.com/karatelabs/karate/wiki/IDE-Support

  Background:
    * url 'https://serverest.dev'

  Scenario: actualizar un usuario existente
    * def userId = '0uxuPY0cbmQhpEz1'

    Given path 'usuarios', userId
    And request
    """
    {
      "nome": "Fulano da Silva",
      "email": "lopez@gmail.com",
      "password": "teste",
      "administrador": "true"
    }
    """
    When method put
    Then status 200
    And match response contains { message: '#string' }
