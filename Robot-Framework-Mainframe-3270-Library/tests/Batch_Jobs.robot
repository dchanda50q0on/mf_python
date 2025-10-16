*** Settings ***
Library    SSHLibrary
Library    OperatingSystem

*** Variables ***
${HOSTNAME}    your_hostname
${USERNAME}    your_username
${PASSWORD}    your_password
${SOURCE_DIR}    /path/to/source
${TARGET_DIR}    /path/to/target
${PYTHON_SCRIPT}    PFAC010M.py
${LOCAL_DIR}    C:\\DRIVE

*** Test Cases ***
Automate Batch Process PFAC010M
    [Documentation]    Automates the batch process for PFAC010M
    Open Connection And Log In
    Ensure Input File Exists
    Navigate To Python Scripts Directory
    Execute Python Script
    Validate Output Files
    Extract Output Files To Local Drive
    Close Connection

*** Keywords ***
Open Connection And Log In
    Open Connection    ${HOSTNAME}    port=22
    Login    ${USERNAME}    ${PASSWORD}

Ensure Input File Exists
    Execute Command    ls ${SOURCE_DIR}/IMAPPROD.MONTH.END.TRANS
    ${output}=    Execute Command    echo $?
    Should Be Equal As Integers    ${output}    0

Navigate To Python Scripts Directory
    Execute Command    cd ${SOURCE_DIR}

Execute Python Script
    Execute Command    python ${PYTHON_SCRIPT}
    ${output}=    Execute Command    echo $?
    Should Be Equal As Integers    ${output}    0

Validate Output Files
    @{output_files}=    Create List    PFAC011M.OUT    PFAC012M.OUT    PFAC013M.OUT    PFAC014M.OUT
    FOR    ${file}    IN    @{output_files}
        Execute Command    ls ${TARGET_DIR}/${file}
        ${output}=    Execute Command    echo $?
        Should Be Equal As Integers    ${output}    0
    END

Extract Output Files To Local Drive
    FOR    ${file}    IN    @{output_files}
        Get File    ${TARGET_DIR}/${file}    ${LOCAL_DIR}/${file}
    END

Close Connection
    Close All Connections