*** Settings ***
Resource          ../resources/api.resource
Test Tags         comments    regression

*** Test Cases ***
Get All Comments And Print Response
    [Tags]    get_comment    smoke
    ${response}=    When I request all comments
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Specific Comment By Id And Print Response
    [Tags]    get_comment
    ${response}=    When I request comment with id 1
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Comment 1 From Examples
    [Tags]    get_comment
    ${response}=    When I request comment with id 1
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Comment 2 From Examples
    [Tags]    get_comment
    ${response}=    When I request comment with id 2
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Comment 3 From Examples
    [Tags]    get_comment
    ${response}=    When I request comment with id 3
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Post Comment
    [Tags]    post_comment
    ${payload}    ${headers}=    Given a comment payload for post 100, comment 100, and email testemail@gardner.biz
    ${response}=    When I submit the comment    ${payload}    ${headers}
    Then the response status should be    ${response}    201

Post Comment Dataset 101
    [Tags]    post_comment
    ${payload}    ${headers}=    Given a comment payload for post 101, comment 101, and email testemail101
    ${response}=    When I submit the comment    ${payload}    ${headers}
    Then the response status should be    ${response}    201
    And I log the response    ${response}

Post Comment Dataset 102
    [Tags]    post_comment
    ${payload}    ${headers}=    Given a comment payload for post 102, comment 102, and email testemail102
    ${response}=    When I submit the comment    ${payload}    ${headers}
    Then the response status should be    ${response}    201
    And I log the response    ${response}

Post Comment Dataset 103
    [Tags]    post_comment
    ${payload}    ${headers}=    Given a comment payload for post 103, comment 103, and email testemail103
    ${response}=    When I submit the comment    ${payload}    ${headers}
    Then the response status should be    ${response}    201
    And I log the response    ${response}

*** Keywords ***
I request all comments
    ${response}=    Get JSON    /comments
    RETURN    ${response}

I request comment with id ${comment_id}
    ${response}=    Get JSON    /comments/${comment_id}
    RETURN    ${response}

A comment payload for post ${post_id}, comment ${comment_id}, and email ${email}
    &{payload}=    Create Dictionary
    ...    postId=${post_id}
    ...    id=${comment_id}
    ...    name=Test name
    ...    email=${email}
    ...    body=Test body
    &{headers}=    Create Dictionary    Content-Type=application/json
    RETURN    ${payload}    ${headers}

I submit the comment
    [Arguments]    ${payload}    ${headers}
    ${response}=    Post JSON    /comments    ${payload}    ${headers}
    RETURN    ${response}

The response status should be
    [Arguments]    ${response}    ${expected_status}
    Response Status Should Be    ${response}    ${expected_status}

I log the response body
    [Arguments]    ${response}
    Log    ${response.json()}

I log the response
    [Arguments]    ${response}
    Log    ${response.json()}
    Log    ${response.status_code}
