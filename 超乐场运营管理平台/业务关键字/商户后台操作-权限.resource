*** Keywords ***
添加-组织
    [Arguments]    ${per_org}    ${org_name}    ${sequence}    ${org_type}
    等待    1
    input text    xpath=//input[@class='vue-treeselect__input']    ${per_org}
    press keys    xpath=//input[@class='vue-treeselect__input']    \ue015
    press keys    xpath=//input[@class='vue-treeselect__input']    \ue007
    input text    xpath=//input[@placeholder='请输入组织名称']    ${org_name}
    input text    xpath=//input[@placeholder='请输入数字']    ${sequence}
    input text    xpath=//textarea[@placeholder='请输入组织描述']    robot add
    Click Element    xpath=//span[@class='ivu-select-selected-value']
    Click Element    xpath=//li[@class='ivu-select-item' and text()='${org_type}']
    Click Element    xpath=//button[@class='ivu-btn ivu-btn-primary']/span[text()='确定']

查询-组织
    [Arguments]    ${query_orgname}
    input text    xpath=//input[@maxlength='20']    ${query_orgname}
    查询按钮

编辑-组织
    [Arguments]    ${update_orgname}
    #先查再改
    input text    xpath=//input[@maxlength='20']    ${update_orgname}
    查询按钮
    等待    1
    Click Element    xpath=//i[@title='编辑']
    input text    xpath=//textarea[@placeholder='请输入组织描述']    robot update
    Click Element    xpath=//button[@class='ivu-btn ivu-btn-primary']/span[text()='确定']
    ${msg}    操作结果获取
    Should Contain    ${msg}    成功

删除-组织
    [Arguments]    ${del_orgname}
    #删除-先查出来
    input text    xpath=//input[@maxlength='20']    ${del_orgname}
    查询按钮
    等待    1
    # 判断状态是否是关闭
    ${orgstats}    get text    //span[@class='ivu-switch-inner']/span
    Run Keyword if    '${orgstats}'=='开'    Click Element    xpath=//span[@class='ivu-switch-inner']
    Click Element    xpath=//i[@title='删除']
    等待    1
    二次确认
    ${msg}    操作结果获取
    Should Contain    ${msg}    成功

添加-角色
    [Arguments]    ${rolename}    ${disc}
    添加按钮
    input text    xpath=//input[@maxlength='20']    ${rolename}
    input text    xpath=//textarea[@maxlength='300']    ${disc}
    确定按钮

编辑-角色
    [Arguments]    ${updaterole}
    input text    xpath=//textarea[@maxlength='300']    ${updaterole}
    确定按钮

复制-角色
    [Arguments]    ${copyrole}
    input text    xpath=//input[@placeholder='最多输入100字']    ${copyrole}
    Click Element    xpath=//button/span[text()='确认']
    ${msg}    操作结果获取
    Should Contain    ${msg}    成功

查询-角色
    [Arguments]    ${role}
    input text    xpath=//input[@placeholder='请输入']    ${role}
    查询按钮

删除-角色
    [Arguments]    ${del_role}
    #删除-先查出来
    input text    xpath=//input[@placeholder='请输入']    ${del_role}
    查询按钮
    等待    1
    # 判断状态是否是关闭
    ${orgstats}    get text    //span[@class='ivu-switch-inner']/span
    Run Keyword if    '${orgstats}'=='开'    Click Element    xpath=//span[@class='ivu-switch-inner']
    Click Element    xpath=//i[@title='删除']
    等待    1
    二次确认
    ${msg}    操作结果获取
    Should Contain    ${msg}    失败

设置-角色权限
    Click Element    xpath=//i[@title='设置权限']
    权限选择平台下拉列表

权限选择平台下拉列表
    Click Element    xpath=//span[@class='ivu-select-selected-value']
    Click Element    xpath=//ul[@class='ivu-select-dropdown-list']/li[1]
    Click Element    xpath=//ul[@class='ivu-select-dropdown-list']/li[2]
    Click Element    xpath=//ul[@class='ivu-select-dropdown-list']/li[3]
    Click Element    xpath=//ul[@class='ivu-select-dropdown-list']/li[4]
    Wait Until element contains    xpath=//span[@class='el-tree-node__label' and text()='权限']    权限    10
    通用确定

添加-员工
    [Arguments]    ${telephone}
    Click Element    xpath=//span[text()='添加']
    Wait Until Page Contains Element    xpath=//input[@placeholder='请输入手机号']    10    添加-员工页面未打开
    input text    xpath=//input[@placeholder='请输入手机号']    ${telephone}
    input text    xpath=//input[@placeholder='请输入姓名']    水豆腐
    ${str1}    catenate    SEPARATOR=    ${telephone}    @163.com
    input text    xpath=//input[@placeholder='请输入邮箱地址']    ${str1}
    # 选择组织机构
    input text    xpath=//input[@class='vue-treeselect__input']    大玩家超乐场
    press keys    xpath=//input[@class='vue-treeselect__input']    \ue015
    press keys    xpath=//input[@class='vue-treeselect__input']    \ue007
    # 选择角色
    input text    xpath=//input[@placeholder='请选择']    产品人员
    Click Element    xpath=//li[text()='产品人员']
    Click Element    xpath=//input[@placeholder='请输入姓名']
    通用确定
    ${msg}    操作结果获取
    Should Contain    ${msg}    成功

编辑-员工
    [Arguments]    ${update_phone}
    Click Element    xpath=//i[@title='编辑']
    Wait Until Page Contains Element    xpath=//input[@placeholder='请输入手机号']    10    编辑-员工页面未打开
    # input text    xpath=//input[@placeholder='请输入手机号']    ${update_phone}
    input text    xpath=//input[@placeholder='请输入姓名']    水豆腐呀
    ${str1}    catenate    SEPARATOR=    ${update_phone}    @163.com
    input text    xpath=//input[@placeholder='请输入邮箱地址']    ${str1}
    # 选择组织机构
    input text    xpath=//input[@class='vue-treeselect__input']    大玩家超乐场
    press keys    xpath=//input[@class='vue-treeselect__input']    \ue015
    press keys    xpath=//input[@class='vue-treeselect__input']    \ue007
    # 选择角色
    # input text    xpath=//input[@placeholder='请选择']    产品人员
    通用确定
    ${msg}    操作结果获取
    Should Contain    ${msg}    成功

删除-员工
    [Arguments]    ${del_phone}
    手机号查询-员工    ${del_phone}
    # 判断状态是否是关闭
    ${userstats}    get text    //span[@class='ivu-switch-inner']/span
    Run Keyword if    '${userstats}'=='开'    Click Element    xpath=//span[@class='ivu-switch-inner']
    Click Element    xpath=//i[@title='删除']
    等待    1
    二次确认

手机号查询-员工
    [Arguments]    ${query_phone}
    左侧树选择    员工管理
    input text    xpath=//input[@placeholder='手机号码']    ${query_phone}
    查询按钮

批量删除确认
    Wait Until Page Contains Element    xpath=/html/body/div[9]/div[2]/div/div/div/div/div[3]/button[2]    10    删除日志二次确认页面10s未打开
    Click Button    xpath=/html/body/div[9]/div[2]/div/div/div/div/div[3]/button[2]

添加-签赠设置
    Click Element    xpath=//span[text()='请选择角色']
    sleep    1
    Click Element    xpath=//li[text()='门店店长']
    input text    xpath=//input[@maxlength='6']    100
    确认按钮
    ${msg}    操作结果获取
    Run Keyword if    '${msg}'=='此设置已经存在'    取消按钮

添加-收银台
    [Arguments]    ${cashier}
    input text    xpath=//input[@placeholder='最多可输入14字']    ${cashier}
    Click Element    xpath=//span[text()='请选择']
    sleep    1
    Click Element    xpath=//li[text()='收银台']
    # 确定按钮
    Click Element    xpath=//form/div[3]/div/button[2]
    ${msg}    操作结果获取
    Run Keyword if    '${msg}'=='已有该收银点!'    Click Element    xpath=//form/div[3]/div/button[1]

添加-兑奖台
    [Arguments]    ${duijiang}
    input text    xpath=//input[@placeholder='最多可输入14字']    ${duijiang}
    Click Element    xpath=//span[text()='请选择']
    sleep    1
    Click Element    xpath=//li[text()='兑奖台']
    # 确定按钮
    Click Element    xpath=//form/div[3]/div/button[2]
    ${msg}    操作结果获取
    Run Keyword if    '${msg}'=='已有该收银点!'    Click Element    xpath=//form/div[3]/div/button[1]

添加-收银点一体机
    [Arguments]    ${yitiji}    ${yitiji_code}
    input text    xpath=//input[@placeholder='最多可输入14字']    ${yitiji}
    Click Element    xpath=//span[text()='请选择']
    sleep    1
    Click Element    xpath=//li[text()='一体机']
    input text    xpath=//input[@placeholder='最多可输入40字']    ${yitiji_code}
    # 确定按钮
    Click Element    xpath=/html/body/div[10]/div[2]/div/div/div[2]/form/div[4]/div/button[2]
    ${msg}    操作结果获取
    Run Keyword if    '${msg}'=='已有该收银点!'    Click Element    xpath=/html/body/div[10]/div[2]/div/div/div[2]/form/div[4]/div/button[1]
