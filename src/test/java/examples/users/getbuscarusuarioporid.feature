Feature: buscar usuario por ID
  for help, see: https://github.com/karatelabs/karate/wiki/IDE-Support

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario: buscar usuario por ID
    Given path 'users',2
    When method get
    Then status 200

