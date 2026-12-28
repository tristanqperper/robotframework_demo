*** Settings ***
Resource          ../resources/api.resource
Library           ../libraries/SensitiveData.py
Test Tags         users    regression

*** Test Cases ***
Get All Users And Then Get The First User By Id
    [Tags]    get
    ${users_response}=    When I request all users
    Then the response status should be    ${users_response}    200
    ${user_response}=    When I request the first user from    ${users_response}
    Then the response status should be    ${user_response}    200

Create A User And Then Get It By Id
    [Tags]    post
    ${user}=    Given I have a new user payload
    ${response}=    When I create the user    ${user}
    Then the response status should be    ${response}    201
    And I log the created user id from    ${response}

Mask Sensitive Values Before Logging
    [Tags]    utility
    ${log_text}=    Given sensitive log text
    ${masked_log}=    When I mask sensitive values in    ${log_text}
    Then sensitive values are masked in    ${masked_log}

*** Keywords ***
I request all users
    ${response}=    Get JSON    /users
    RETURN    ${response}

I request the first user from
    [Arguments]    ${users_response}
    ${users}=    Set Variable    ${users_response.json()}
    ${first_user_id}=    Set Variable    ${users}[0][id]
    ${response}=    Get JSON    /users/${first_user_id}
    RETURN    ${response}

I have a new user payload
    &{address}=    Create Dictionary
    ...    street=Has No Name
    ...    suite=Apt. 123
    ...    city=Electri
    ...    zipcode=54321-6789
    &{user}=    Create Dictionary
    ...    name=Test User
    ...    username=testuser
    ...    email=test@user.com
    ...    address=${address}
    RETURN    ${user}

I create the user
    [Arguments]    ${user}
    ${response}=    Post JSON    /users    ${user}
    RETURN    ${response}

I log the created user id from
    [Arguments]    ${response}
    ${created_user}=    Set Variable    ${response.json()}
    ${created_id}=    Set Variable    ${created_user}[id]
    Log    created id is: ${created_id}

Sensitive log text
    ${log_text}=    Set Variable
    ...    {"email":"demo@example.com","password":"demo-password","authorization":"Bearer demo-token"}
    RETURN    ${log_text}

I mask sensitive values in
    [Arguments]    ${log_text}
    ${masked_log}=    Mask Sensitive Data    ${log_text}
    RETURN    ${masked_log}

Sensitive values are masked in
    [Arguments]    ${masked_log}
    Log    ${masked_log}
    Should Be Equal
    ...    ${masked_log}
    ...    {"email":"***","password":"***","authorization":"***"}

The response status should be
    [Arguments]    ${response}    ${expected_status}
    Response Status Should Be    ${response}    ${expected_status}
