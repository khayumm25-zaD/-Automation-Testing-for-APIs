*** Settings ***
Library    RequestsLibrary
Library    Collections
Resource   variables.robot

*** Keywords ***
Create API Session
    [Documentation]    Create a reusable HTTP session to ${BASE_URL}
    ${DEFAULT_HEADERS}=    Create Dictionary    Accept=application/json    Content-Type=application/json    User-Agent=Mozilla/5.0
    # Bypass any system/corporate proxy that may inject 401/400:
    ${PROXIES}=    Create Dictionary    http=${None}    https=${None}
    # verify=False tolerates SSL interception; proxies=${PROXIES} forces direct connect
    Create Session    reqres    ${BASE_URL}    headers=${DEFAULT_HEADERS}    verify=${False}    disable_warnings=1    proxies=${PROXIES}

Response Should Have Keys
    [Arguments]    ${json}    @{keys}
    FOR    ${k}    IN    @{keys}
        Dictionary Should Contain Key    ${json}    ${k}
    END

Status Code Should Be
    [Arguments]    ${resp}    ${expected}
    Should Be Equal As Integers    ${resp.status_code}    ${expected}

Status Code Should Be One Of
    [Arguments]    ${resp}    @{allowed}
    ${code}=    Convert To Integer    ${resp.status_code}
    ${ALLOWED_INT}=    Create List
    FOR    ${a}    IN    @{allowed}
        ${a_int}=    Convert To Integer    ${a}
        Append To List    ${ALLOWED_INT}    ${a_int}
    END
    List Should Contain Value    ${ALLOWED_INT}    ${code}

Json Should Contain Pair
    [Arguments]    ${json}    ${key}    ${expected}
    Dictionary Should Contain Key    ${json}    ${key}
    Should Be Equal    ${json}[${key}]    ${expected}

# --- Aliases / helpers ---
Create ReqRes Session
    [Documentation]    Alias that calls Create API Session (for older test names)
    Create API Session

GET Users Page
    [Documentation]    GET /users?page=${page}
    [Arguments]    ${page}
    ${resp}=    GET On Session    reqres    url=${API_PREFIX}/users?page=${page}    timeout=${TIMEOUT}    expected_status=any
    RETURN    ${resp}

Should Be Status
    [Documentation]    Assert HTTP status code equals expected
    [Arguments]    ${resp}    ${expected}
    Should Be Equal As Integers    ${resp.status_code}    ${expected}

Should Have Keys
    [Arguments]    ${json}    @{keys}
    FOR    ${k}    IN    @{keys}
        Dictionary Should Contain Key    ${json}    ${k}
    END

Length Should Be Greater Than
    [Arguments]    ${list}    ${n}
    ${len}=    Get Length    ${list}
    Should Be True    ${len} > ${n}

Length Should Be
    [Arguments]    ${list}    ${n}
    ${len}=    Get Length    ${list}
    Should Be Equal As Integers    ${len}    ${n}
