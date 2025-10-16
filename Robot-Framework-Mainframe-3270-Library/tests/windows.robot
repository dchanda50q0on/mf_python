*** Settings ***
Library    RPA.Windows
Library    RPA.Robocorp.Vault
Library    Mainframe3270
Library    Process
Library    Collections
Library    String
Library    RPA.Desktop
Library    FlaUILibrary 

*** Test Cases ***
Open Notepad
    Start Process    notepad.exe
    # Now use RPA.Windows keywords to interact with Notepad    
    Type Text       Hello, this is a test in Notepad!
    Press Keys      ctrl+sHello, this is a test in Notepad!            
    Type Text    xpath=//Window[@Name='Save As']/TextBox    C:\\Users\\Public\\Documents\\test_notepad.txt
    Press Keys    xpath=//Window[@Name='Save As']    enter  
    ${window_text}=    Get Text    xpath=//Window[@Name='Untitled - Notepad']
    Should Contain    ${window_text}    test_notepad.txt
    Press Keys    xpath=//Window[@Name='Untitled - Notepad']    ctrl+w       
    [Teardown]    Close All Applications

Basic Calculator Test
    [Documentation]    Opens Calculator and verifies it is running
    Start Process    calc.exe
    Wait For Element    xpath=//Window[contains(@Name, 'Calculator')]
    Element Should Exist    xpath=//Window[contains(@Name, 'Calculator')]
    [Teardown]    Close All Applications

Close All Applications