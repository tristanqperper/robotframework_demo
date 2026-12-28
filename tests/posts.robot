*** Settings ***
Resource          ../resources/api.resource
Test Tags         posts    regression

*** Test Cases ***
Get All Posts
    [Tags]    get
    ${response}=    Get JSON    /posts
    Response Status Should Be    ${response}    200

Get Specific Post
    [Tags]    get
    ${response}=    Get JSON    /posts/1
    Response Status Should Be    ${response}    200

Get Specific Post And Display Response
    [Tags]    get
    ${response}=    Get JSON    /posts/1
    Response Status Should Be    ${response}    200
    Log    ${response.json()}

Get Post 1 From Examples
    [Tags]    get
    Get Post By Id    1

Get Post 2 From Examples
    [Tags]    get
    Get Post By Id    2

Get Post 3 From Examples
    [Tags]    get
    Get Post By Id    3

Get Post Two Comments And Verify Specific Comment
    [Tags]    get
    &{params}=    Create Dictionary    postId=2
    ${response}=    Get JSON    /comments    ${params}
    Response Status Should Be    ${response}    200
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

Get Post Two Comments And Verify Specific Email
    [Tags]    get    verifyEmail
    &{params}=    Create Dictionary    postId=2
    ${response}=    Get JSON    /comments    ${params}
    Response Status Should Be    ${response}    200
    ${comments}=    Set Variable    ${response.json()}
    ${emails}=    Evaluate    [comment["email"] for comment in $comments]
    Should Contain    ${emails}    Presley.Mueller@myrl.com

Create A New Post
    [Tags]    post
    &{payload}=    Create Dictionary
    ...    userId=312
    ...    title=Test posts
    ...    body=Mocked post request
    &{headers}=    Create Dictionary    Content-Type=application/json
    ${response}=    Post JSON    /posts    ${payload}    ${headers}
    Response Status Should Be    ${response}    201
    Log    ${response.json()}

Create First Post From Dataset
    [Tags]    post
    Post Post From Dataset    101    First Post    Mocked post request one

Create Second Post From Dataset
    [Tags]    post
    Post Post From Dataset    102    Second Post    Mocked post request two

Create Third Post From Dataset
    [Tags]    post
    Post Post From Dataset    103    Third Post    Mocked post request three

*** Keywords ***
Get Post By Id
    [Arguments]    ${post_id}
    ${response}=    Get JSON    /posts/${post_id}
    Response Status Should Be    ${response}    200
    Log    ${response.json()}

Post Post From Dataset
    [Arguments]    ${user_id}    ${title}    ${body}
    &{payload}=    Create Dictionary    userId=${user_id}    title=${title}    body=${body}
    &{headers}=    Create Dictionary    Content-Type=application/json
    ${response}=    Post JSON    /posts    ${payload}    ${headers}
    Response Status Should Be    ${response}    201
    Log    ${response.json()}
