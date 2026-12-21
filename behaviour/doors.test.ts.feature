Feature: Workitem doors

  @UC-WORKITEM-16
  Scenario: an agent asks for the shown item
    When an agent asks for the shown item
    Then the tool reports what I see
