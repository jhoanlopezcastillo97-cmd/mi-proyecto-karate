Feature: lista de los usuarios

  Background:
    * url 'https://jsonplaceholder.typicode.com'

  Scenario: listar de todos los usuarios
    Given path 'users'
    When method get
    Then status 200
