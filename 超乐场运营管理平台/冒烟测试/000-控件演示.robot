*** Settings ***
Suite Setup       Run Keywords    运行参数
...               AND    登录
Resource          ../业务关键字/商户后台操作-CMS.resource
Library           SeleniumLibrary
Resource          ../通用资源/常用方法.resource
Resource          ../业务关键字/商户后台操作-权限.resource
Resource          ../通用资源/环境变量.resource
Library           OperatingSystem
Resource          ../业务关键字/商户后台操作-页面元素.resource
Library           win_fileupload
Resource          ../业务关键字/商户后台-营销.resource

*** Test Cases ***
000-员工管理-组织结构查询
    切换模块    权限
    左侧菜单-选择    员工管理
    关闭页签    商户管理
    更多筛选按钮
    树形-单选-组织机构    组织机构    span    上海闵行区上海浦江万达
    功能按钮    button    查询

000-员工管理-新增-组织结构选择
    功能按钮    button    添加
    输入框    手机号码    label    13612000004
    输入框    姓名    label    欧阳圣二凤
    输入框    邮箱地址    label    13612000004@163.com
    树形-单选-组织机构    组织机构    label    上海闵行区上海浦江万达
    下拉控件    角色    label    所有角色测试
    click element    //label[contains(text(),'邮箱地址')]
    功能按钮    button    确定
    ${msg}    获取-操作结果
    Should Contain    ${msg}    成功

000-角色管理-设置权限
    左侧菜单-选择    角色管理
    输入框    角色名称    span    测试权限随时变动
    功能按钮    button    查询
    操作列-按钮    设置权限
    下拉控件    操作系统    label    店务通
    # 需要等待权限树加载
    # 默认权限是折叠状态
    权限树-节点选择    设备管理    click
    权限树-节点选择    资产管理    click
    权限树-节点选择    机台收货    select
    功能按钮    button    确定

012-营销-优惠券管理-新建-优惠券
    切换模块    营销
    左侧菜单-选择    优惠券
    功能按钮    button    添加
    输入框    优惠券名称    label    CW代金券5块1126
    输入框    面额    label    5
    下拉控件    有效期    label    相对时间
    下拉控件    可用渠道    label    收银台
    One Key    vk_escape
    输入框    最低消费    label    5
    # 有效期 默认值=相对时间
    下拉控件    类型    label    代金券
    输入框    时长    label    30
    下拉控件    适用产品    label    游戏币
    One Key    vk_escape
    下拉控件    获取类型    label    促销活动赠送
    # 获取类型 默认值=活动赠送
    上传图片    上传图片    C:\\Users\\ADMIN\\Pictures\\prd\\0201107124355.png
    功能按钮    button    确定

012-营销-优惠券管理-优惠券-启用
    输入框    优惠券名称    span    CW代金券5块1123
    功能按钮    button    查询
    ${status}    判断元素是否存在    //div/i[@title='启用']
    Run Keyword If    '${status}'=='True'    run keywords    操作列-按钮    启用
    ...    AND    二次确认    你确定要启用吗    确定

012-营销-促销管理-新建-满赠活动
    [Setup]
    切换模块    营销
    左侧功能-选择    促销管理
    关闭其他页签
    多功能选择按钮    创建    满赠活动
    输入框    活动名称    label    CW满赠活动202011
    ${time} =    Get Time
    日期控件    开始时间    label    ${0}    ${time}
    日期控件    结束时间    label    ${1}    2020-12-20 00:00:00
    下拉控件    面向会员    label    V0
    下拉列表连续选择    V1
    下拉列表连续选择    V2
    下拉列表连续选择    V3
    下拉列表连续选择    V4
    One Key    vk_escape
    树形-多选-组织机构    面向门店    label    上海闵行区上海浦江万达
    One Key    vk_escape
    下拉控件    营销渠道    label    收银台
    One Key    vk_escape
    下拉控件    适用产品    label    游戏币
    One Key    vk_escape
    Radio单选    发放规则    系统自动发放
    下拉控件    领取规则    label    一次性发放
    功能按钮    list    新增一级礼包
    # 设置满赠区间
    input text    //div[@class='add-level'][1]//p[contains(text(),'金额满')]//following-sibling::div[1]//input    10
    input text    //div[@class='add-level'][1]//p[contains(text(),'金额满')]//following-sibling::div[2]//input    100
    输入框    赠送积分    label    200
    # 选择优惠券
    click element    (//*[@id="drawCoupon"]/i)[1]
    输入框    优惠券名称    span    CW代金券5块1123
    功能按钮    button    查询
    # 勾选第一个
    click element    //table/tbody/tr/td[1]/div/label/span/input
    右侧浮窗-确认取消    确定
    满赠-新增一级礼包    ${2}    110    300    303
    sleep    1
    功能按钮    button    取消

012-营销-活动管理-新建-金币排行榜活动
    左侧功能-选择    活动管理
    关闭其他页签
    多功能选择按钮    创建    金币排行榜
    输入框    活动名称    label    CW金币排行榜202011
    ${time} =    Get Time
    日期控件    开始时间    label    ${0}    ${time}
    日期控件    结束时间    label    ${1}    2020-12-20 00:00:00
    树形-多选-组织机构    面向门店    label    研发部测试片区
    输入框    消耗飞豆换算金币比例系数    label    1
    输入框    获得飞豆换算金币比例系数    label    2
    下拉控件    多出飞豆是否换算    label    换算
    输入框    战区名称    label    北方战区
    功能按钮    list    添加门店
    门店选择-双列表    北京通州万达
    功能按钮    list    添加门店
    门店选择-双列表    北京总部测试店
    金币排行榜-新增1战区    ${2}    南方战区    北京西铁营万达
    上传图片    详情页banner图    C:\\Users\\ADMIN\\Pictures\\prd\\20201107124518.png
    上传图片    分享后展示图    C:\\Users\\ADMIN\\Pictures\\prd\\20201107124422.png
    功能按钮    button    下一步
    下拉控件    设置飞豆兑换金币套餐    label    是
    sleep    1
    下拉控件    是否限制每天兑换次数    label    是
    输入框    每天最多兑换次数    label    5
    金币排行榜-设置飞豆兑换金币套餐    1    100    500
    金币排行榜-设置飞豆兑换金币套餐    2    501    1000
    金币排行榜-设置飞豆兑换金币套餐    3    1001    2000
    下拉控件    设置排名幸运奖    label    是
    金币排行榜-设置排名奖励    1    5    CW代金券5块    3
    金币排行榜-设置排名奖励    2    15    CW代金券5块    1
    下拉控件    设置金币翻倍    label    是
    金币排行榜-设置金币翻倍    1    10    2    10000
    金币排行榜-设置金币翻倍    2    5    3    50000
    富文本输入框    活动规则    label    金币排行榜活动规则
    功能按钮    button    保存
996-打开本地html
    Open Browser    C:\\robot\\logs\\report.html    Chrome

996-百度搜索
    Open Browser    https://www.baidu.com/    Chrome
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