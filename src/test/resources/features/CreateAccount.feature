Feature: Account Creation


  Scenario: Create account with valid details
    Given I am on the Create Account page
    When I enter "Pranshu" in the First Name field
    And I enter "Bhatnagar" in the Last Name field
    And I enter "pranshu@abc.com" in the Email Address field
    And I enter "12345678" in the Password field
    And I click the Create button
    Then I should be redirected to the homepage with the Log out link visible


  Scenario: Submit empty Create Account form
    Given I am on the Create Account page
    When I click the Create button without entering any details
    Then I should see error messages for email and password field


  Scenario: Create account with existing email
    Given I am on the Create Account page
    When I enter "Pranshu" in the First Name field
    And I enter "Bhatnagar" in the Last Name field
    And I enter "pranshu12@abc.com" in the Email Address field
    And I enter "Pranshu12345" in the Password field
    And I click the Create button
    Then I should see an error message saying the email already exists