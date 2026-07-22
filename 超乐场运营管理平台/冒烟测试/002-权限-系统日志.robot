*** Settings ***
Suite Setup       Run Keywords    运行参数
...               AND    登录
Suite Teardown
Test Setup
Library           SeleniumLibrary
Resource          ../通用资源/常用方法.resource
Resource          ../业务关键字/商户后台操作-权限.resource
Resource          ../通用资源/环境变量.resource
Library           OperatingSystem
Resource          ../业务关键字/商户后台操作-页面元素.resource
Resource          ../业务关键字/商户后台操作-CMS.resource

*** Test Cases ***
系统日志-日志管理
    切换模块    权限
    左侧菜单-选择    系统日志
    左侧菜单-选择    日志管理

系统日志-日志管理-操作系统查询
    Click Element    xpath=//span[text()='请选择']
    Click Element    xpath=//li[@class='ivu-select-item'][1]
    查询按钮
    Wait Until Page Contains Element    xpath=//span[text()='批量操作']    10    日志查询页面10s未打开
    Click Element    xpath=//div[@class='ivu-select ivu-select-single ivu-select-default']
    Click Element    xpath=//li[@class='ivu-select-item'][2]
    查询按钮
    Wait Until Page Contains Element    xpath=//span[text()='批量操作']    10    日志查询页面10s未打开
    Click Element    xpath=//div[@class='ivu-select ivu-select-single ivu-select-default']
    Click Element    xpath=//li[@class='ivu-select-item'][3]
    查询按钮

系统日志-日志管理-操作人员查询
    input text    xpath=//input[@placeholder='请输入']    豆豆
    查询按钮
    Wait Until Page Contains Element    xpath=//span[text()='批量操作']    10    日志查询页面10s未打开
    [Teardown]    重置按钮

系统日志-日志管理-操作时间查询
    Execute Javascript    document.getElementsByClassName('ivu-input ivu-input-default ivu-input-with-suffix')[0].removeAttribute('readonly')
    Execute Javascript    document.getElementsByClassName('ivu-input ivu-input-default ivu-input-with-suffix')[0].value='2020-10-01'
    查询按钮
    Wait Until Page Contains Element    xpath=//span[text()='批量操作']    10    日志查询页面10s未打开

系统日志-日志管理-删除1条记录
    Click Element    xpath=//table/tbody/tr[1]/td[1]/div/label/span/input
    Click Element    xpath=//span[text()='批量操作']
    Wait Until Page Contains Element    xpath=//li[text()='批量删除']    10    【批量删除-按钮】10s未打开
    Click Element    xpath=//li[text()='批量删除']
    批量删除确认
    ${msg}    获取-操作结果
    Should Contain    ${msg}    成功
