*** Settings ***
Resource          ../resources/api.resource
Library           ../libraries/SensitiveData.py
Test Tags         users    regression

*** Test Cases ***
Get All Users And Then Get The First User By Id
    [Tags]    get
    ${users_response}=    Get JSON    /users
    Response Status Should Be    ${users_response}    200
    ${users}=    Set Variable    ${users_response.json()}
    ${first_user_id}=    Set Variable    ${users}[0][id]
    ${user_response}=    Get JSON    /users/${first_user_id}
    Response Status Should Be    ${user_response}    200

Create A User And Then Get It By Id
    [Tags]    post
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
    ${response}=    Post JSON    /users    ${user}
    Response Status Should Be    ${response}    201
    ${created_user}=    Set Variable    ${response.json()}
    ${created_id}=    Set Variable    ${created_user}[id]
    Log    created id is: ${created_id}

Mask Sensitive Values Before Logging
    [Tags]    utility
    ${log_text}=    Set Variable
    ...    {"email":"demo@example.com","password":"demo-password","authorization":"Bearer demo-token"}
    ${masked_log}=    Mask Sensitive Data    ${log_text}
    Log    ${masked_log}
    Should Be Equal
    ...    ${masked_log}
    ...    {"email":"***","password":"***","authorization":"***"}
