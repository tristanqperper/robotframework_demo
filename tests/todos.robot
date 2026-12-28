*** Settings ***
Resource          ../resources/api.resource
Test Tags         todos    regression

*** Test Cases ***
Get All Todos From JSONPlaceholder
    [Tags]    get
    ${response}=    When I request all todos
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Specific Todo With The Specified Id
    [Tags]    get
    ${response}=    When I request todo with id 1
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Todo 1 From Dataset
    [Tags]    get
    ${response}=    When I request todo with id 1
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Todo 2 From Dataset
    [Tags]    get
    ${response}=    When I request todo with id 2
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Todo 4 From Dataset
    [Tags]    get
    ${response}=    When I request todo with id 4
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Todo 8 From Dataset
    [Tags]    get
    ${response}=    When I request todo with id 8
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Create A Single Todo
    [Tags]    post
    ${payload}=    Given a todo payload for creation
    ${response}=    When I submit the todo payload    ${payload}
    Then the response status should be    ${response}    201
    And I log the response body    ${response}

*** Keywords ***
I request all todos
    ${response}=    Get JSON    /todos
    RETURN    ${response}

I request todo with id ${todo_id}
    ${response}=    Get JSON    /todos/${todo_id}
    RETURN    ${response}

A todo payload for creation
    &{payload}=    Create Dictionary
    ...    userId=101
    ...    id=101
    ...    title=Test todos creation
    ...    completed=${False}
    RETURN    ${payload}

I submit the todo payload
    [Arguments]    ${payload}
    ${response}=    Post JSON    /todos    ${payload}
    RETURN    ${response}

The response status should be
    [Arguments]    ${response}    ${expected_status}
    Response Status Should Be    ${response}    ${expected_status}

I log the response body
    [Arguments]    ${response}
    Log    ${response.json()}
