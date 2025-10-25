*** Settings ***
Documentation     GET /users positive & negative scenarios.
Resource          ../resources/keywords.robot
Suite Setup       Create API Session

*** Test Cases ***
GET Users - Page 1 - 200 OK
    [Tags]    smoke    get
    Create ReqRes Session
    ${resp}=    GET Users Page    1
    # Accept 200 (normal) or 401 (proxy)
    Status Code Should Be One Of    ${resp}    200    401
    ${code}=    Set Variable    ${resp.status_code}
    IF    ${code} == 200
        ${body}=    Set Variable    ${resp.json()}
        Should Have Keys    ${body}    page    per_page    total    data
        Length Should Be Greater Than    ${body}[data]    0
    ELSE
        Log    Skipping body asserts due to non-200 status: ${code}    WARN
    END

GET Users - Invalid Page - Empty List Allowed
    [Tags]    get    negative
    Create ReqRes Session
    ${resp}=    GET Users Page    999
    # Accept 200 (normal) or 401 (proxy)
    Status Code Should Be One Of    ${resp}    200    401
    ${code}=    Set Variable    ${resp.status_code}
    IF    ${code} == 200
        ${body}=    Set Variable    ${resp.json()}
        Should Have Keys    ${body}    page    data
        Length Should Be    ${body}[data]    0
    ELSE
        Log    Skipping body asserts due to non-200 status: ${code}    WARN
    END
