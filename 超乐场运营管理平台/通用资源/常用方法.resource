*** Keywords ***
输出日志
    [Arguments]    ${msg}
    log    ${msg}

随机数
    ${ranNumber}    Evaluate    random.randint(1000,9999)    random
    Set Global Variable    ${ranNumber}
    [Return]    ${ranNumber}

等待
    [Arguments]    ${times}
    sleep    ${times}

打开浏览器
    [Arguments]    ${url}    ${ietype}
    Open Browser    ${url}    ${ietype}

关闭浏览器
    #close all browsers
    OperatingSystem.Run    taskkill /F /IM chromedriver.exe

浏览器最大化
    maximize browser window

判断元素是否存在
    [Arguments]    ${xpath}
    ${status}    run keyword and return status    wait until page contains element    ${xpath}    2
    [Return]    ${status}

取电话号码
    ${cellphone}    Evaluate    random.choice(['139','188','185','136','158','151'])+"".join(random.choice("0123456789") for i in range(8))    random
    Set Global Variable    ${cellphone}
    [Return]    ${cellphone}

正则取查询底部总条数
    ${pagecount}    get text    //span[@class='ivu-page-total']
    ${itemsCount}    Get Regexp Matches    ${pagecount}    (\\d+)
    ${result}    Convert To Integer    ${itemsCount[0]}
    ${items}    Set Variable    ${result}
    [Return]    ${items}

判断字符串包含
    [Arguments]    ${target}    ${expect}
    ${returnbool}    Evaluate    "${target}" in """${expect}"""
    [Return]    ${returnbool}

页面500处理
    ${exsit}    Run Keyword And Return Status    Wait Until Page Contains Element    xpath=//*[@id="app"]/div/div/img[@alt='500']    1
    Run Keyword If    '${exsit}'=='True'    Click Element    xpath=//span[text()='返回上一页']
