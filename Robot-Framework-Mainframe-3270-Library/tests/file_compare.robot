*** Settings ***
Library  DiffLibrary
Library  OperatingSystem
Library  String
Library  Collections

*** Variables ***
${file1}  C:/Users/debajyoti.chanda/mf_python/Robot-Framework-Mainframe-3270-Library/tests/file1.txt
${file2}  C:/Users/debajyoti.chanda/mf_python/Robot-Framework-Mainframe-3270-Library/tests/file2.txt
${output_file}  C:/Users/debajyoti.chanda/mf_python/Robot-Framework-Mainframe-3270-Library/tests/diff_output.txt
${diff_result_string}    
${datadir}  ${CURDIR}${/} 

*** Test Cases ***
Compare Two Files and Save Differences
    ${file_exists1} =  File Should Exist  ${file1}
    ${file_exists2} =  File Should Exist  ${file2}
    ${diff_result} =  Diff Files  ${file1}  ${file2} fail=${True}
    Log  Diff result: ${diff_result}  # Log the diff result for debugging purposes
    Log Diff Result To File  ${diff_result}


Diff two files with content as the second file is different
    #${filename} =  Generate Random String   8  [LOWER]
    ${content} =  Get File  ${datadir}/file1.txt
    #Create File  ${TEMPDIR}/${filename}.txt  ${content}
    Run Keyword And Expect Error  *differences*   Diff Files  ${CURDIR}/file1.txt   ${datadir}/file2.txt
    #Remove File  ${TEMPDIR}/${filename}.txt

*** Keywords ***
Log Diff Result To File
    [Arguments]  ${diff_result}
    # Initialize the diff_result_string variable
    Set Variable  ${diff_result_string}  No differences found.

    # Check if the diff_result contains 'differences found' and capture the result
    Run Keyword If  '${diff_result}' contains 'differences found'
    ...  Set Variable  ${diff_result_string}  ${diff_result}
    Run Keyword If  '${diff_result}' does not contain 'differences found'
    ...  Set Variable  ${diff_result_string}  No differences found.

    # Check the diff result and log it for debugging
    Log  Diff result saved to ${output_file} with content: ${diff_result_string}

    # Write the differences (or "No differences found") to the output file
    Create File  ${output_file}  ${diff_result_string}


