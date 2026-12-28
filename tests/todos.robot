*** Settings ***
Resource          ../resources/api.resource
Test Tags         todos    regression

*** Test Cases ***
Get All Todos From JSONPlaceholder
    [Tags]    get
    ${response}=    Get JSON    /todos
    Response Status Should Be    ${response}    200
    Log    ${response.json()}

Get Specific Todo With The Specified Id
    [Tags]    get
    ${response}=    Get JSON    /todos/1
    Response Status Should Be    ${response}    200
    Log    ${response.json()}

Get Todo 1 From Dataset
    [Tags]    get
    Get Todo By Id    1

Get Todo 2 From Dataset
    [Tags]    get
    Get Todo By Id    2

Get Todo 4 From Dataset
    [Tags]    get
    Get Todo By Id    4

Get Todo 8 From Dataset
    [Tags]    get
    Get Todo By Id    8

Create A Single Todo
    [Tags]    post
    &{payload}=    Create Dictionary
    ...    userId=101
    ...    id=101
    ...    title=Test todos creation
    ...    completed=${False}
    ${response}=    Post JSON    /todos    ${payload}
    Response Status Should Be    ${response}    201
    Log    ${response.json()}

*** Keywords ***
Get Todo By Id
    [Arguments]    ${todo_id}
    ${response}=    Get JSON    /todos/${todo_id}
    Response Status Should Be    ${response}    200
    Log    ${response.json()}
