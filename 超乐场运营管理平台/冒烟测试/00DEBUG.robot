*** Settings ***
Library           SeleniumLibrary
Library           OperatingSystem

*** Test Cases ***
996-打开本地html
    Open Browser    C:\\robot\\logs\\report.html    Chrome
    Maximize Browser Window
    Set Selenium Speed    5

996-百度搜索
    Open Browser    https://www.baidu.com/    Chrome    options=add_experimental_option("detach", True);
    Set Selenium Speed    2
    Maximize Browser Window
    # xpath
    input text    //*[@id="kw"]    自动化测试
    click element    //*[@id="su"]
    # css
    input text    css=#kw    百草味
    click element    css=#su
    # js
    Execute Javascript    document.querySelector("#kw").value='纯牛奶'
    Execute Javascript    document.querySelector("#su").click()
    # JQuery
    Execute Javascript    $('#kw').val('手机排行榜')
    Execute Javascript    $('#su').click()
