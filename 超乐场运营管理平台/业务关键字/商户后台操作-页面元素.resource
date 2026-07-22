*** Keywords ***
等待-某些按钮加载完毕
    [Arguments]    ${element_text}
    Wait Until element contains    xpath=//button/span[text()='${element_text}']    ${element_text}    10

等待-页面元素加载完毕
    [Arguments]    ${xpath}
    Wait Until Page Contains Element    ${xpath}    5    等待加载超时

登录
    打开浏览器    https://static-rc3.kiscloud.net/#/originlogin    Chrome    # Headless Chrome
    浏览器最大化
    input text    xpath=//input[@maxlength='11']    ${user}
    input text    xpath=//input[@type='password']    ${pwd}
    Click Element    xpath=//span[text()='登录']
    Wait Until element contains    xpath=//a[text()='权限']    权限    10

获取-操作结果
    Wait Until Page Contains Element    xpath=//div[@class='ivu-message-notice']/div/div[1]/div/span    10    操作结果未返回
    ${remsg}    Selenium2Library.Get Text    xpath=//div[@class='ivu-message-notice']/div/div[1]/div/span
    [Return]    ${remsg}

左侧功能-选择
    [Arguments]    ${text}    # 没有子菜单的功能标签
    Click Element    xpath=//li[@class='ivu-menu-item']/span[text()='${text}']

左侧菜单-选择
    [Arguments]    ${text}    # 可以折叠的菜单以及子菜单，可操作
    Click Element    xpath=//span[@data-v-689eca24='' and text()='${text}']

切换模块
    [Arguments]    ${text}
    Click Element    xpath=//a[text()='${text}']

导出
    Click Element    //button/span[text()='导出']

导入
    Click Element    xpath=//button/span[text()='导入']
    Click Element    xpath=//div[text()='下载模版']

上一页
    Click Element    //li[@title='上一页']

下一页
    Click Element    //li[@title='下一页']

选择页签
    [Arguments]    ${pagelink}
    Click Element    //span[@class='ivu-tag-text' and text()='${pagelink}']

关闭页签
    [Arguments]    ${page_name}
    Click Element    xpath=//span[text()='${page_name}']/following-sibling::i

关闭其他页签
    Mouse Over    xpath=//i[@class='ivu-icon ivu-icon-ios-close-circle-outline']
    sleep    1
    Mouse Over    //ul[@class='ivu-dropdown-menu']/li[text()='关闭其他']
    Click Element    //ul[@class='ivu-dropdown-menu']/li[text()='关闭其他']

二次确认
    [Arguments]    ${title}    ${isok}    # 提示内容，取消还是确认
    Click Element    //div[contains(text(),'${title}')]/../following-sibling::div//span[text()='${isok}']

日期控件
    [Arguments]    ${labtext}    ${label}    ${index}    ${date}    # 字段，标签，序号，值
    [Documentation]    \# 字段，标签，序号，值
    # js 处理 设置value 前端日期没有传参
    # Execute Javascript    document.getElementsByClassName('ivu-input ivu-input-default ivu-input-with-suffix')[0].removeAttribute('readonly')
    # Execute Javascript    document.getElementsByClassName('ivu-input ivu-input-default ivu-input-with-suffix')[0].value='${date}'
    # 第二种方案 配合键盘 ctrl C \ V 处理
    Execute Javascript    document.getElementsByClassName('ivu-input ivu-input-default ivu-input-with-suffix')[${index}].removeAttribute('readonly')
    Run Keyword If    '${label}'=='label'    input text    //label[contains(text(),'${labtext}')]/following-sibling::div[1]/div/div/div/input    ${date}
    Run Keyword If    '${label}'=='span'    input text    //span[contains(text(),'${labtext}')]/following-sibling::div[1]/div[1]/div[1]/input    ${date}
    Comment    Click Element    //span[text()='${labtext}']/following-sibling::div[1]/div[1]/div[1]/input
    Comment    Set Text    ${date}
    Comment    Two Keys    ctrl    v
    Comment    sleep    1
    Comment    Click Element    //div[@class='ivu-picker-confirm']/button[3]

下拉控件
    [Arguments]    ${labtext}    ${label}    ${itemtext}    # |字段文案| 字段标签| 填入内容
    [Documentation]    \# |字段文案| 字段标签| 填入内容
    Run Keyword If    '${label}'=='label'    Click Element    //label[contains(text(),'${labtext}')]/following-sibling::div[1]/div[1]
    Run Keyword If    '${label}'=='span'    Click Element    //span[contains(text(),'${labtext}')]/following-sibling::div[1]/div[1]
    sleep    1
    Run Keyword If    '${label}'=='label'    Click Element    //label[contains(text(),'${labtext}')]/following-sibling::div[1]/div[1]//li[text()='${itemtext}']
    Run Keyword If    '${label}'=='span'    Click Element    //span[contains(text(),'${labtext}')]/following-sibling::div[1]/div[1]//li[text()='${itemtext}']

下拉列表连续选择
    [Arguments]    ${itemtext}
    Click Element    //li[text()='${itemtext}']

输入框
    [Arguments]    ${inputlable}    ${label}    ${inputtext}    # 字段文案|字段标签|填入内容
    Run Keyword If    '${label}'=='label'    input text    //label[contains(text(),'${inputlable}')]/following-sibling::div[1]/div[1]/input    ${inputtext}
    Run Keyword If    '${label}'=='span'    input text    //span[contains(text(),'${inputlable}')]/following-sibling::div[1]/input    ${inputtext}

富文本输入框
    [Arguments]    ${inputlable}    ${label}    ${inputtext}    # 字段文案|字段标签|填入内容
    Run Keyword If    '${label}'=='label'    input text    //label[contains(text(),'${inputlable}')]/following-sibling::div//p    ${inputtext}
    Run Keyword If    '${label}'=='span'    input text    //span[contains(text(),'${inputlable}')]/following-sibling::div//p    ${inputtext}

功能按钮
    [Arguments]    ${label}    ${spantext}    # 按钮名称，标识 button 还是 list
    [Documentation]    \# 按钮名称，标识 button 还是 list
    Run Keyword If    '${label}'=='button'    Click Element    xpath=//button/span[text()='${spantext}']
    Run Keyword If    '${label}'=='list'    Click Element    xpath=//button/span[contains(text(),'${spantext}')]

更多筛选按钮
    Comment    Click Element    xpath=//button[@class='ivu-btn ivu-btn-default']
    功能按钮    list    更多筛选

多功能选择按钮
    [Arguments]    ${export}    ${litext}    # 创建，导出|具体明细
    [Documentation]    ${export} | ${litext}    # 导出，创建 |具体明细
    Click Element    xpath=//div[@class='ivu-dropdown-rel']/button/span[contains(text(),'${export}')]
    sleep    1
    Click Element    //ul[@class='ivu-dropdown-menu']/li[text()='${litext}']

基础设置-设置按钮
    [Arguments]    ${conftext}    # 配置标签名称
    Click Element    //p[text()='${conftext}']/../following-sibling::div[1]/button

树形-单选-组织机构
    [Arguments]    ${orgtext}    ${label}    ${org}    # 标签名,html标签,组织名
    [Documentation]    ${orgtext} | ${label} | ${org}\# 标签名,html标签,组织名
    # 直接操作
    Run Keyword If    '${label}'=='label'    input text    //label[contains(text(),'${orgtext}')]/following-sibling::div//input[@class='vue-treeselect__input']    ${org}
    Run Keyword If    '${label}'=='span'    input text    //span[contains(text(),'${orgtext}')]/following-sibling::div//input[@class='vue-treeselect__input']    ${org}
    sleep    1
    Click Element    //label[@class='vue-treeselect__label' and text()='${org}']

树形-多选-组织机构
    [Arguments]    ${labtext}    ${label}    ${org}    # 字段名，html标签，组织/门店
    [Documentation]    \# 字段名，html标签，组织/门店
    # 直接写input
    Run Keyword If    '${label}'=='label'    input text    //label[contains(text(),'${labtext}')]/following-sibling::div//input    ${org}
    Run Keyword If    '${label}'=='span'    input text    //span[contains(text(),'${labtext}')]/../following-sibling::div//input[@class='vue-treeselect__input']    ${org}
    sleep    1
    Click Element    //label[@class='vue-treeselect__label' and text()='${org}']

Radio单选
    [Arguments]    ${colname}    ${colvalue}    # 字段名，选择的值
    [Documentation]    \# 字段名，选择的值
    Click Element    //label[contains(text(),'${colname}')]/following-sibling::div/div/label[text()='${colvalue}']

上传图片
    [Arguments]    ${cloname}    ${imgpath}    # 图片路径，字段名
    [Documentation]    \# 图片路径，字段名
    Click Element    //label[contains(text(),'${cloname}')]/following-sibling::div[1]/div/div/div/div
    Set Clip Text    ${imgpath}
    等待    2
    Two Keys    ctrl    v
    One Key    enter

操作列-按钮
    [Arguments]    ${opname}    # 操作名
    [Documentation]    \# 操作名
    click element    //i[@title='${opname}']
    sleep    1

右侧浮窗-确认取消
    [Arguments]    ${isok}
    Click Element    xpath=//div[@class='ivu-col']/button/span[text()='${isok}']

权限树-节点选择
    [Arguments]    ${treename}    ${opt}
    [Documentation]    ${treename}, ${opt}
    ...    权限树节点，操作类型，折叠or勾选全部or 单个功能
    ...    '${opt}'=='click'---折叠
    ...    '${opt}'=='check'---勾选菜单，设置所有功能
    ...    '${opt}'=='select'---勾选单个功能点
    Run Keyword If    '${opt}'=='click'    Click Element    //span[text()='${treename}']
    Run Keyword If    '${opt}'=='check'    Click Element    //span[text()='${treename}']/preceding-sibling::label/span
    Run Keyword If    '${opt}'=='select'    Click Element    //label[contains(text(),'${treename}')]/span

门店选择-双列表
    [Arguments]    ${shop}
    click element    //span[text()='${shop}']/preceding-sibling::label//input
    click element    //div[@class='ivu-transfer-operation']/button/span/i[@class='ivu-icon ivu-icon-ios-arrow-forward']
    sleep    1
    click element    //div[@class='ivu-modal-footer']//button/span[text()='确定']
