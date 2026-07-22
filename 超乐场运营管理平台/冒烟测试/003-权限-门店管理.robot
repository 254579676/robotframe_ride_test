*** Settings ***
Suite Setup       Run Keywords    运行参数
...               AND    登录
Suite Teardown
Test Setup
Library           Selenium2Library
Resource          ../通用资源/常用方法.resource
Resource          ../业务关键字/商户后台操作-权限.resource
Resource          ../通用资源/环境变量.resource
Library           OperatingSystem
Resource          ../业务关键字/商户后台操作-页面元素.resource

*** Test Cases ***
门店列表-导入
    切换模块    权限
    左侧菜单-选择    门店管理
    左侧菜单-选择    门店列表
    导入
    [Teardown]    关闭页签    门店导入

门店列表-导出
    [Setup]
    导出

门店列表-组织名称-查询
    input text    xpath=//input[@maxlength='20']    ${query_shopname}
    查询按钮
    等待-某些按钮加载完毕    查询
    # 模糊查询
    input text    xpath=//input[@maxlength='20']    北京
    查询按钮
    重置按钮

门店列表-类型-查询
    # 点击下拉列表框
    Click Element    //span[text()='类型:']/following-sibling::div[1]/div[1]/div/span
    # 选择 列表
    Click Element    xpath=//li[text()='直营店']
    查询按钮
    等待-某些按钮加载完毕    查询
    Click Element    //span[text()='类型:']/following-sibling::div[1]/div[1]/div/span
    Click Element    xpath=//li[text()='加盟店']
    查询按钮
    重置按钮

门店列表-片区-查询
    # 更多筛选
    Click Element    xpath=//*[@id="shop-list"]/div[1]/div[1]/div[2]/div[2]/button/span
    # 点击下拉列表框
    Click Element    //span[text()='片区：']/following-sibling::div[1]/div[1]/div/span
    sleep    1
    Click Element    xpath=//li[text()='东区']
    查询按钮
    等待-某些按钮加载完毕    查询
    Click Element    //span[text()='片区：']/following-sibling::div[1]/div[1]/div/span
    Click Element    xpath=//li[text()='西区']
    查询按钮
    等待-某些按钮加载完毕    查询
    Click Element    //span[text()='片区：']/following-sibling::div[1]/div[1]/div/span
    Click Element    xpath=//li[text()='南区']
    查询按钮
    等待-某些按钮加载完毕    查询
    Click Element    //span[text()='片区：']/following-sibling::div[1]/div[1]/div/span
    Click Element    xpath=//li[text()='北区']
    查询按钮
    重置按钮

门店列表-品牌-查询
    # 点击品牌下拉列表框
    Click Element    //span[text()='品牌：']/following-sibling::div[1]/div[1]/div/span
    # 选择列表
    Click Element    xpath=//li[text()='大玩家']
    查询按钮
    等待-某些按钮加载完毕    查询
    Click Element    //span[text()='品牌：']/following-sibling::div[1]/div[1]/div/span
    Click Element    xpath=//li[text()='蜜柚']
    查询按钮
    重置按钮

门店列表-门店查看详情
    input text    xpath=//input[@maxlength='20']    ${query_shopname}
    查询按钮
    等待-某些按钮加载完毕    查询
    Click Element    xpath=//i[@title='查看详情']
    等待-某些按钮加载完毕    返回
    Click Element    xpath=//button/span[text()='返回']

门店列表-编辑-门店基础信息
    Click Element    xpath=//i[@title='编辑']
    等待-某些按钮加载完毕    确定
    # Click Element    xpath=//label[1]

门店列表-编辑-门店标签管理
    Click Element    xpath=//label[2]

门店列表-编辑-业务及其他
    Click Element    xpath=//label[3]
    sleep    1
    Click Element    xpath=//*[@id="edit-shop"]/div/form[3]/div[10]/div/button[1]

门店列表-生产二维码
    Click Element    xpath=//i[@title='生成二维码']
    等待-某些按钮加载完毕    取消
    Click Element    xpath=//span[text()='请选择']
    Click Element    xpath=//li[text()='注册会员']
    input text    xpath=//form/div[2]/div/div[1]/div/div/input    shuipai
    input text    xpath=//form/div[3]/div/div[1]/div/div/input    水牌二维码
    Click Element    xpath=//button/span[text()='生成二维码']
    ${exsit}    Run Keyword And Return Status    Wait Until element contains    xpath=//*[@class='ivu-modal-header-inner' and text()='门店二维码']    门店二维码    10
    Run Keyword If    '${exsit}'=='True'    Click Element    xpath=//button/span[text()='确认']
    [Teardown]    页面500处理

门店设置-营业日结算时间设置
    [Setup]    选择页签    门店列表
    Click Element    xpath=//i[@title='设置']
    等待-某些按钮加载完毕    查询
    Click Element    xpath=//div/div/div[1]/p[1][text()='营业日结算时间设置']/../following-sibling::div[1]/button/span[text()='设置']
    确认按钮

门店设置-非会员彩票打印极值设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='非会员彩票打印极值设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确定
    确定按钮

门店设置-跑马灯设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='跑马灯设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确认
    确认按钮

门店设置-游戏币单价设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='游戏币单价设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确认
    确认按钮

门店设置-签赠设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='签赠设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    Click Element    xpath=//button/span[text()='添加']
    添加-签赠设置
    关闭页签    签赠设置
    [Teardown]

门店设置-收银台支付方式显示设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='收银台支付方式显示设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确定
    确定按钮

门店设置-打印小票开关配置
    Click Element    xpath=//div/div/div[1]/p[1][text()='打印小票开关配置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确定
    确定按钮

门店设置-收银点设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='收银点设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    收银点设置

门店设置-收银点设置-添加收银台
    Click Element    xpath=//div/div/div[1]/p[1][text()='收银点设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    # 点击添加
    添加按钮
    添加-收银台    自主-收银台

门店设置-收银点设置-添加兑奖台
    添加按钮
    添加-兑奖台    自主-兑奖台

门店设置-收银点设置-添加一体机
    添加按钮
    添加-收银点一体机    自主-一体机    cdf91325fc895555

门店设置-收款项设置
    [Setup]    选择页签    门店设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='收款项设置']/../following-sibling::div[1]/button/span[text()='设置']
    sleep    2
    关闭页签    收款项设置

门店设置-套餐设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='套餐设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    套餐设置

门店设置-水吧商品类别设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='水吧商品类别设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    水吧商品类别设置

门店设置-水吧套餐设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='水吧套餐设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    水吧套餐设置

门店设置-水吧打印设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='水吧打印设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确定
    取消按钮

门店设置-礼品商品设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='礼品商品设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    礼品商品设置

门店设置-自采供应商设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='自采供应商设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    自采供应商设置

门店设置-礼品类别设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='礼品类别设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    礼品类别设置

门店设置-水吧商品设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='水吧商品设置']/../following-sibling::div[1]/button/span[text()='设置']
    sleep    1
    关闭页签    水吧商品设置

门店设置-出彩票类型配置
    Click Element    xpath=//div/div/div[1]/p[1][text()='出彩票类型配置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确认
    确认按钮

门店设置-刷卡器待机动画设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='刷卡器待机动画设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确认
    确认按钮

门店设置-固件升级设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='固件升级设置']/../following-sibling::div[1]/button/span[text()='设置']
    sleep    1
    关闭页签    固件升级设置

门店设置-兑换券设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='兑换券设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    添加
    关闭页签    兑换券设置

门店设置-兑奖台存币开关
    Click Element    xpath=//div/div/div[1]/p[1][text()='兑奖台存币开关']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确定
    确定按钮

门店设置-全电子币经营模式
    Click Element    xpath=//div/div/div[1]/p[1][text()='全电子币经营模式']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确定
    确定按钮

门店设置-SVIP权益设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='SVIP权益设置']/../following-sibling::div[1]/button/span[text()='设置']
    sleep    1
    关闭页签    SVIP权益设置

门店设置-门店短信警告配置
    Click Element    xpath=//div/div/div[1]/p[1][text()='门店短信警告配置']/../following-sibling::div[1]/button/span[text()='设置']
    sleep    1
    关闭页签    门店短信警告配置

门店设置-一体机操作设置
    Click Element    xpath=//div/div/div[1]/p[1][text()='一体机操作设置']/../following-sibling::div[1]/button/span[text()='设置']
    等待-某些按钮加载完毕    确认
    确认按钮

分组管理-查询
    左侧菜单-选择    分组管理
    input text    xpath=//span[text()='名称:']/following-sibling::div[1]/input    全国活动
    查询按钮

分组管理-新建分组
    Click Element    xpath=//button/span[text()='新建分组']
    input text    xpath=//*[@id="create_group"]/div/div/form/div[1]/div/div/input    全国活动
    确定按钮
    ${msg}    获取-操作结果
    # Should Contain    ${msg}    成功
    Run Keyword if    '${msg}'=='标签分组名称重复'    Click Element    xpath=//button/span[text()='取消']

分组管理-编辑
    # 先查询
    input text    xpath=//span[text()='名称:']/following-sibling::div[1]/input    全国活动
    查询按钮
    Click Element    xpath=//i[@title='编辑']
    确定按钮

分组管理-查看
    # 先查询
    input text    xpath=//span[text()='名称:']/following-sibling::div[1]/input    全国活动
    查询按钮
    Click Element    xpath=//i[@title='查看']

分组管理-标签管理-新建标签
    [Setup]    选择页签    标签管理
    Click Element    xpath=//button/span[text()='新建标签']
    input text    xpath=//*[@id="create_tag"]/div/div/form/div[2]/div/div/input    金币排行榜
    确定按钮
    ${msg}    获取-操作结果
    # Should Contain    ${msg}    成功
    Run Keyword if    '${msg}'=='标签名称重复'    Click Element    xpath=//button/span[text()='取消']

分组管理-标签管理-修改标签
    # 先查询
    input text    xpath=//span[text()='名称:']/following-sibling::div[1]/input    金币排行榜
    查询按钮
    Click Element    xpath=//i[@title='编辑']
    确定按钮

分组管理-标签管理-删除标签
    # 新建一个标签
    Click Element    xpath=//button/span[text()='新建标签']
    input text    xpath=//*[@id="create_tag"]/div/div/form/div[2]/div/div/input    JJ地主
    确定按钮
    # ${msg}    获取-操作结果
    # Should Contain    ${msg}    成功
    # 查询新建的标签
    input text    xpath=//span[text()='名称:']/following-sibling::div[1]/input    JJ地主
    查询按钮
    # 删除新建的标签
    Click Element    xpath=//i[@title='删除']
    # 二次确认
    Click Element    //div[@class=='foot']/button/span[text()='确认']
    ${msg}    获取-操作结果
    Should Contain    ${msg}    成功

分组管理-删除
    [Setup]    选择页签    分组管理
    Click Element    xpath=//button/span[text()='新建分组']
    input text    xpath=//*[@id="create_group"]/div/div/form/div[1]/div/div/input    欢乐购活动
    确定按钮
    input text    xpath=//span[text()='名称:']/following-sibling::div[1]/input    欢乐购活动
    查询按钮
    Click Element    xpath=//i[@title='删除']
    二次确认    确定
    ${msg}    获取-操作结果
    Should Contain    ${msg}    成功

分组管理-标签管理
    [Setup]    选择页签    分组管理
    Click Element    xpath=//button/span[text()='标签管理']

分组管理-标签管理-导出
    Click Element    xpath=//button/span[text()='导出']
