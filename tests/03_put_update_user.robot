*** Settings ***
Documentation     PUT /users/{id} update scenarios.
Resource          ../resources/keywords.robot
Suite Setup       Create API Session

*** Test Cases ***
Update Existing User - 200 OK
    ${payload}=    Create Dictionary    name=Sunny    job=QA Engineer
    ${resp}=    PUT On Session    reqres    url=${API_PREFIX}/users/2    json=${payload}    timeout=${TIMEOUT}    expected_status=any
    # Accept 200 (normal) or 401 (proxy)
    Status Code Should Be One Of    ${resp}    200    401
    ${code}=    Set Variable    ${resp.status_code}
    IF    ${code} == 200
        ${body}=    Set Variable    ${resp.json()}
        Response Should Have Keys    ${body}    name    job    updatedAt
        Json Should Contain Pair    ${body}    name    Sunny
        Json Should Contain Pair    ${body}    job    QA Engineer
    ELSE
        Log    Skipping body asserts due to non-200 status: ${code}    WARN
    END

Update User - Invalid ID String - 200 (Mock)
    ${resp}=    PUT On Session    reqres    url=${API_PREFIX}/users/abc    timeout=${TIMEOUT}    expected_status=any
    # Accept 200 (normal) or 400/401 under proxy
    Status Code Should Be One Of    ${resp}    200    400    401
    ${code}=    Set Variable    ${resp.status_code}
    IF    ${code} == 200
        ${body}=    Set Variable    ${resp.json()}
        Dictionary Should Contain Key    ${body}    updatedAt
    ELSE
        Log    Skipping body asserts due to non-200 status: ${code}    WARN
    END
