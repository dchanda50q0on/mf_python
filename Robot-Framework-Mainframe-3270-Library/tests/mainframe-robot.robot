*** Settings ***
Library    Mainframe3270
Library    SeleniumLibrary

*** Variables ***
${HOST}    localhost
${PORT}    3270
${USERNAME}  HERC02
${PASSWORD}  CUL8TR 
${TIMEOUT}    10 s

*** Test Cases ***
Test Mainframe
 
    Open Connection  host=${HOST}  port=${PORT}
    Wait Until String    Terminal    ${TIMEOUT}
    Send Enter
    Wait Until String  INPUT NOT RECOGNIZED    ${TIMEOUT}
    Write  ${USERNAME}
    Send Enter
    Write  ${PASSWORD}
    Send Enter
    Take Screenshot
    Send Enter
    Take Screenshot
    Send Enter
    Take Screenshot
    Wait Until String    ISPF primary option menu    ${TIMEOUT}
    Read    3    10    17
    Take Screenshot
    #Page Should Contain String    ENTER APPLICATION
    Wait Until String    Terminate ISPF using log and list defaults    ${TIMEOUT}
    Write    0
    Send Enter
    Take Screenshot
    Write    1
    Send Enter
    Take Screenshot
    Write    X
    Send Enter
    Write    X
    Send Enter
    Write    X
    Send Enter
    Write     LOGOFF
    Close Connection





