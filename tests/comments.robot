*** Settings ***
Resource          ../resources/api.resource
Test Tags         comments    regression

*** Test Cases ***
Get All Comments And Print Response
    [Tags]    get_comment    smoke
    ${response}=    Get JSON    /comments
    Response Status Should Be    ${response}    200
    Log    ${response.json()}

Get Specific Comment By Id And Print Response
    [Tags]    get_comment
    ${response}=    Get JSON    /comments/1
    Response Status Should Be    ${response}    200
    Log    ${response.json()}

Get Comment 1 From Examples
    [Tags]    get_comment
    Get Comment By Id    1

Get Comment 2 From Examples
    [Tags]    get_comment
    Get Comment By Id    2

Get Comment 3 From Examples
    [Tags]    get_comment
    Get Comment By Id    3

Post Comment
    [Tags]    post_comment
    &{payload}=    Create Dictionary
    ...    postId=100
    ...    id=100
    ...    name=Test name
    ...    email=testemail@gardner.biz
    ...    body=Test body
    &{headers}=    Create Dictionary    Content-Type=application/json
    ${response}=    Post JSON    /comments    ${payload}    ${headers}
    Response Status Should Be    ${response}    201

Post Comment Dataset 101
    [Tags]    post_comment
    Post Comment From Dataset    101    101    testemail101

Post Comment Dataset 102
    [Tags]    post_comment
    Post Comment From Dataset    102    102    testemail102

Post Comment Dataset 103
    [Tags]    post_comment
    Post Comment From Dataset    103    103    testemail103

*** Keywords ***
Get Comment By Id
    [Arguments]    ${comment_id}
    ${response}=    Get JSON    /comments/${comment_id}
    Response Status Should Be    ${response}    200
    Log    ${response.json()}

Post Comment From Dataset
    [Arguments]    ${post_id}    ${comment_id}    ${email_prefix}
    &{payload}=    Create Dictionary
    ...    postId=${post_id}
    ...    id=${comment_id}
    ...    name=Test name
    ...    email=${email_prefix}@gardner.biz
    ...    body=Test body
    &{headers}=    Create Dictionary    Content-Type=application/json
    ${response}=    Post JSON    /comments    ${payload}    ${headers}
    Response Status Should Be    ${response}    201
    Log    ${response.json()}
    Log    ${response.status_code}
