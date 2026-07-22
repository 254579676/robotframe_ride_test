*** Settings ***
Suite Setup       Run Keywords    运行参数
...               AND    登录
Suite Teardown    关闭浏览器
Library           OperatingSystem
Resource          ../通用资源/常用方法.resource
Library           Selenium2Library
Resource          ../业务关键字/商户后台操作-权限.resource
Resource          ../通用资源/环境变量.resource
Library           String
Resource          ../业务关键字/商户后台操作-页面元素.resource

*** Test Cases ***
模块检查
    切换模块    权限
    #切换模块    CMS
    #切换模块    统计
    #切换模块    资产
    #切换模块    供应链
    #切换模块    库存
    #切换模块    营销
    #切换模块    支付
    #切换模块    订单
    #切换模块    商品
    #切换模块    会员

系统管理-商户管理-查看
    判断元素是否存在    //span[@data-v-689eca24 and text()='商户管理']
    左侧菜单-选择    商户管理
    #左侧树选择    组织机构
    #左侧树选择    角色管理
    #左侧树选择    员工管理

系统管理-组织机构-默认查询
    左侧菜单-选择    组织机构
    查询按钮

系统管理-组织机构-添加组织
    添加按钮
    随机数
    添加-组织    大玩家超乐场    ${add_org_name}    ${ranNumber}    门店
    ${msg}    获取-操作结果
    ${return}    判断字符串包含    成功    ${msg}
    Run Keyword if    ${return}==False    关闭页签    新增组织

系统管理-组织机构-查询翻页
    ${items}    正则取查询底部总条数
    Run Keyword if    ${items}>10    下一页

系统管理-组织机构-组织名称-查询
    input text    xpath=//input[@maxlength='20']    北京
    查询按钮
    input text    xpath=//input[@maxlength='20']    小店
    查询按钮
    input text    xpath=//input[@maxlength='20']    北京石景山万达店
    查询按钮

系统管理-组织机构-组织状态-查询
    重置按钮
    Click Element    xpath=//span[@class='ivu-select-selected-value']
    等待    1
    Click Element    xpath=//li[@class='ivu-select-item' and text()='启用']
    查询按钮

系统管理-组织机构-编辑组织
    选择页签    组织机构
    编辑-组织    北京石景山万达店

系统管理-组织机构-组织详情
    查询-组织    ${add_org_name}
    Click Element    xpath=//i[@title='查看详情']

系统管理-组织机构-删除组织
    选择页签    组织机构
    删除-组织    ${add_org_name}

系统管理-组织机构-组织成员穿透
    [Setup]    选择页签    组织机构
    查询-组织    大玩家超乐场
    Click Element    //span[@class='active']

系统管理-组织机构-导出
    [Setup]    选择页签    组织机构
    选择页签    组织机构
    重置按钮
    导出

系统管理-组织机构-导入
    [Setup]    选择页签    组织机构
    导入

系统管理-角色管理-默认查询
    左侧菜单-选择    角色管理
    查询按钮

系统管理-角色管理-翻页
    ${items}    正则取查询底部总条数
    Run Keyword if    ${items}>10    下一页

系统管理-角色管理-添加角色
    添加-角色    ${add_role_name}    撒旦画富士康的付款就好了圣诞节分配无人批

系统管理-角色管理-角色名称-查询
    Wait Until element contains    xpath=//button/span[text()='查询']    查询    10
    input text    xpath=//input[@maxlength='100']    ${add_role_name}
    查询按钮

系统管理-角色管理-角色状态-查询
    重置按钮
    Click Element    xpath=//span[@class='ivu-select-selected-value']
    等待    1
    Click Element    xpath=//li[@class='ivu-select-item' and text()='启用']
    查询按钮

系统管理-角色管理-导入
    导入
    Click Element    xpath=//span[text()='角色导入']/following-sibling::i

系统管理-角色管理-导出
    重置按钮
    导出

系统管理-角色管理-角色人员穿透
    查询-角色    超级管理员
    Click Element    //span[@class='active']
    [Teardown]    关闭页签    角色成员

系统管理-角色管理-详情
    查询-角色    ${add_role_name}
    Click Element    xpath=//i[@title='查看详情']
    [Teardown]    关闭页签    角色详情

系统管理-角色管理-编辑
    查询-角色    ${add_role_name}
    Click Element    xpath=//i[@title='编辑']
    编辑-角色    update角色说明

系统管理-角色管理-复制
    [Setup]    查询-角色    ${add_role_name}
    Click Element    xpath=//i[@title='复制']
    复制-角色    AotuCopy
    [Teardown]

系统管理-角色管理-权限设置
    [Setup]    查询-角色    ${add_role_name}
    设置-角色权限

系统管理-角色管理-删除
    [Setup]    查询-角色    ${add_role_name}
    选择页签    角色管理
    删除-角色    ${add_role_name}

系统管理-员工管理-默认查询
    左侧菜单-选择    员工管理
    查询按钮

系统管理-员工管理-手机号-查询
    input text    xpath=//input[@placeholder='手机号码']    13800000000
    查询按钮
    [Teardown]    重置按钮

系统管理-员工管理-姓名-查询
    input text    xpath=//input[@placeholder='姓名']    超级管理员
    查询按钮
    [Teardown]    重置按钮

系统管理-员工管理-导入
    导入
    [Teardown]    关闭页签    员工导入

系统管理-员工管理-导出
    导出

系统管理-员工管理-添加
    添加-员工    ${add_user}

系统管理-员工管理-查看详情
    手机号查询-员工    ${add_user}
    Click Element    xpath=//i[@title='查看详情']
    [Teardown]    关闭页签    员工详情

系统管理-员工管理-重置密码
    手机号查询-员工    ${add_user}
    Click Element    xpath=//i[@title='重置密码']
    等待    1
    二次确认    确定
    ${msg}    获取-操作结果
    Should Contain    ${msg}    成功

系统管理-员工管理-编辑
    [Setup]
    手机号查询-员工    ${add_user}
    编辑-员工    ${add_user}

系统管理-员工管理-删除
    手机号查询-员工    ${add_user}
    删除-员工    ${add_user}
