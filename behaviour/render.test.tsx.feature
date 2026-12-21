Feature: Workitem render

  @UC-WORKITEM-1
  Scenario: I select a change
    When I select a change
    Then I see details and related issues while it refreshes

  @UC-WORKITEM-2
  Scenario: I read Markdown with raw HTML
    When I read Markdown with raw HTML
    Then markup stays inert and links go through the host

  @UC-WORKITEM-3
  Scenario: I request older comments
    When I request older comments
    Then the discussion expands beyond the newest page

  @UC-WORKITEM-4
  Scenario: the tracker goes offline
    When the tracker goes offline
    Then the last reading remains with its time

  @UC-WORKITEM-5
  Scenario: I select an unknown item
    When I select an unknown item
    Then the page explains its absence

  @UC-WORKITEM-6
  Scenario: I select a recent item
    When I select a recent item
    Then the space selection follows

  @UC-WORKITEM-7
  Scenario: I press a pipeline stage
    When I press a pipeline stage
    Then its jobs appear

  @UC-WORKITEM-8
  Scenario: I inspect required approvals
    When I inspect required approvals
    Then the reviewer count shows progress

  @UC-WORKITEM-9
  Scenario: I open a repetitive bot thread
    When I open a repetitive bot thread
    Then similar reports fold together

  @UC-WORKITEM-10
  Scenario: I inspect a file chip
    When I inspect a file chip
    Then the full path remains available

  @UC-WORKITEM-11
  Scenario: I expand a long comment
    When I expand a long comment
    Then its full text appears

  @UC-WORKITEM-12
  Scenario: I view embedded pictures
    When I view embedded pictures
    Then the host fetches them

  @UC-WORKITEM-13
  Scenario: a picture is refused
    When a picture is refused
    Then its alternative text remains

  @UC-WORKITEM-14
  Scenario: I open a thumbnail
    When I open a thumbnail
    Then Escape closes the full-size view

  @UC-WORKITEM-17
  Scenario: Refresh the other selected item
    When I switch items and press Refresh
    Then the tracker refreshes only the item now shown
