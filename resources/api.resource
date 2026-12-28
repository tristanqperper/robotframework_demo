*** Settings ***
Library           RequestsLibrary
Library           Collections
Variables         ../variables.py

*** Keywords ***
Get JSON
    [Arguments]    ${path}    ${params}=${NONE}
    ${response}=    GET    ${BASE_URL}${path}    params=${params}    expected_status=anything
    RETURN    ${response}

Post JSON
    [Arguments]    ${path}    ${payload}    ${headers}=${NONE}
    ${response}=    POST    ${BASE_URL}${path}    json=${payload}    headers=${headers}    expected_status=anything
    RETURN    ${response}

Response Status Should Be
    [Arguments]    ${response}    ${expected_status}
    Should Be Equal As Integers    ${response.status_code}    ${expected_status}
