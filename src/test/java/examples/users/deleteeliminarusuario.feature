@delete
Feature: eliminar usuario
  for help, see: https://github.com/karatelabs/karate/wiki/IDE-Support

  Background:
    * url 'https://serverest.dev'

  Scenario: Deletar um usuário existente
    * def userId = '0mmXry6I3TL8GPaO'

    Given path 'usuarios', userId
    When method delete
    Then status 200
    And match response contains { message: '#string' }