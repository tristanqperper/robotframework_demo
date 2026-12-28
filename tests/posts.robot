*** Settings ***
Resource          ../resources/api.resource
Test Tags         posts    regression

*** Test Cases ***
Get All Posts
    [Tags]    get
    ${response}=    When I request all posts
    Then the response status should be    ${response}    200

Get Specific Post
    [Tags]    get
    ${response}=    When I request post with id 1
    Then the response status should be    ${response}    200

Get Specific Post And Display Response
    [Tags]    get
    ${response}=    When I request post with id 1
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Post 1 From Examples
    [Tags]    get
    ${response}=    When I request post with id 1
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Post 2 From Examples
    [Tags]    get
    ${response}=    When I request post with id 2
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Post 3 From Examples
    [Tags]    get
    ${response}=    When I request post with id 3
    Then the response status should be    ${response}    200
    And I log the response body    ${response}

Get Post Two Comments And Verify Specific Comment
    [Tags]    get
    ${response}=    When I request comments for post 2
    Then the response status should be    ${response}    200
    And the response should include the expected comment    ${response}

Get Post Two Comments And Verify Specific Email
    [Tags]    get    verifyEmail
    ${response}=    When I request comments for post 2
    Then the response status should be    ${response}    200
    And the response should include the expected email    ${response}

Create A New Post
    [Tags]    post
    ${payload}    ${headers}=    Given a post payload for user 312, title Test posts, and body Mocked post request
    ${response}=    When I submit the post payload    ${payload}    ${headers}
    Then the response status should be    ${response}    201
    And I log the response body    ${response}

Create First Post From Dataset
    [Tags]    post
    ${payload}    ${headers}=    Given a post payload for user 101, title First Post, and body Mocked post request one
    ${response}=    When I submit the post payload    ${payload}    ${headers}
    Then the response status should be    ${response}    201
    And I log the response body    ${response}

Create Second Post From Dataset
    [Tags]    post
    ${payload}    ${headers}=    Given a post payload for user 102, title Second Post, and body Mocked post request two
    ${response}=    When I submit the post payload    ${payload}    ${headers}
    Then the response status should be    ${response}    201
    And I log the response body    ${response}

Create Third Post From Dataset
    [Tags]    post
    ${payload}    ${headers}=    Given a post payload for user 103, title Third Post, and body Mocked post request three
    ${response}=    When I submit the post payload    ${payload}    ${headers}
    Then the response status should be    ${response}    201
    And I log the response body    ${response}

*** Keywords ***
I request all posts
    ${response}=    Get JSON    /posts
    RETURN    ${response}

I request post with id ${post_id}
    ${response}=    Get JSON    /posts/${post_id}
    RETURN    ${response}

I request comments for post ${post_id}
    &{params}=    Create Dictionary    postId=${post_id}
    ${response}=    Get JSON    /comments    ${params}
    RETURN    ${response}

The response should include the expected comment
    [Arguments]    ${response}
    ${comments}=    Set Variable    ${response.json()}
    ${expected_body}=    Evaluate
    ...    "doloribus at sed quis culpa deserunt consectetur qui praesentium\\naccusamus fugiat dicta\\nvoluptatem rerum ut voluptate autem\\nvoluptatem repellendus aspernatur dolorem in"
    ${expected_post_id}=    Convert To Integer    2
    ${expected_comment_id}=    Convert To Integer    6
    &{expected}=    Create Dictionary
    ...    postId=${expected_post_id}
    ...    id=${expected_comment_id}
    ...    name=et fugit eligendi deleniti quidem qui sint nihil autem
    ...    email=Presley.Mueller@myrl.com
    ...    body=${expected_body}
    Should Contain    ${comments}    ${expected}

The response should include the expected email
    [Arguments]    ${response}
    ${comments}=    Set Variable    ${response.json()}
    ${emails}=    Evaluate    [comment["email"] for comment in $comments]
    Should Contain    ${emails}    Presley.Mueller@myrl.com

A post payload for user ${user_id}, title ${title}, and body ${body}
    &{payload}=    Create Dictionary    userId=${user_id}    title=${title}    body=${body}
    &{headers}=    Create Dictionary    Content-Type=application/json
    RETURN    ${payload}    ${headers}

I submit the post payload
    [Arguments]    ${payload}    ${headers}
    ${response}=    Post JSON    /posts    ${payload}    ${headers}
    RETURN    ${response}

The response status should be
    [Arguments]    ${response}    ${expected_status}
    Response Status Should Be    ${response}    ${expected_status}

I log the response body
    [Arguments]    ${response}
    Log    ${response.json()}
