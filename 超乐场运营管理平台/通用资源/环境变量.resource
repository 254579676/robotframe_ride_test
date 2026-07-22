*** Keywords ***
运行参数
    #全局设置操作间隔时间s
    # Set Selenium Speed    0.3
    #测试环境url
    ${url}    Set Variable    https://static-rc3.kiscloud.net/#/originlogin
    Set Global Variable    ${url}
    #管理后台登录账号信息
    ${user}    Set Variable    15300000000
    Set Global Variable    ${user}
    ${pwd}    Set Variable    00000000
    Set Global Variable    ${pwd}
    # 添加组织
    ${add_org_name}    Set Variable    京东旗舰店
    Set Global Variable    ${add_org_name}
    # 添加角色
    ${add_role_name}    Set Variable    aotu
    Set Global Variable    ${add_role_name}
    # 添加用户
    ${add_user}    Set Variable    18100000000
    Set Global Variable    ${add_user}
    ${add_user_name}    Set Variable    水豆腐
    Set Global Variable    ${add_user_name}
    # 查询门店名称
    ${query_shopname}    Set Variable    上海闵行区上海浦江万达
    Set Global Variable    ${query_shopname}
