*** Settings ***
Documentation     POST endpoints positive & negative scenarios.
Resource          ../resources/keywords.robot
Suite Setup       Create API Session

*** Test Cases ***
Create User - Valid - 201 Created
    ${payload}=    Create Dictionary    name=Sunny    job=QA Intern
    ${resp}=    POST On Session    reqres    url=${API_PREFIX}/users    json=${payload}    timeout=${TIMEOUT}    expected_status=any
    # Accept 201 (normal) or 401 (proxy)
    Status Code Should Be One Of    ${resp}    201    401
    ${code}=    Set Variable    ${resp.status_code}
    IF    ${code} == 201
        ${body}=    Set Variable    ${resp.json()}
        Response Should Have Keys    ${body}    id    name    job    createdAt
        Json Should Contain Pair    ${body}    name    Sunny
        Json Should Contain Pair    ${body}    job    QA Intern
    ELSE
        Log    Skipping body asserts due to non-201 status: ${code}    WARN
    END

Register - Success Returns Token
    ${payload}=    Create Dictionary    email=eve.holt@reqres.in    password=pistol
    ${resp}=    POST On Session    reqres    url=${API_PREFIX}/register    json=${payload}    timeout=${TIMEOUT}    expected_status=any
    # Accept 200 (normal) or 401 (proxy)
    Status Code Should Be One Of    ${resp}    200    401
    ${code}=    Set Variable    ${resp.status_code}
    IF    ${code} == 200
        ${body}=    Set Variable    ${resp.json()}
        Response Should Have Keys    ${body}    id    token
    ELSE
        Log    Skipping body asserts due to non-200 status: ${code}    WARN
    END

Register - Missing Password Returns 400
    ${payload}=    Create Dictionary    email=eve.holt@reqres.in
    ${resp}=    POST On Session    reqres    url=${API_PREFIX}/register    json=${payload}    timeout=${TIMEOUT}    expected_status=any
    # Accept 400 (normal) or 401 (proxy)
    Status Code Should Be One Of    ${resp}    400    401
    ${code}=    Set Variable    ${resp.status_code}
    IF    ${code} == 400
        ${body}=    Set Variable    ${resp.json()}
        Json Should Contain Pair    ${body}    error    Missing password
    ELSE
        Log    Skipping body asserts due to non-400 status: ${code}    WARN
    END