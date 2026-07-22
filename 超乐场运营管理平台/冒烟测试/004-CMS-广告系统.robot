*** Settings ***
Suite Setup       Run Keywords    运行参数
...               AND    登录
Resource          ../业务关键字/商户后台操作-CMS.resource
Library           Selenium2Library
Resource          ../通用资源/常用方法.resource
Resource          ../业务关键字/商户后台操作-权限.resource
Resource          ../通用资源/环境变量.resource
Library           OperatingSystem
Resource          ../业务关键字/商户后台操作-页面元素.resource
Library           win_fileupload

*** Test Cases ***
广告位管理-查询-默认
    切换模块    CMS
    # 左侧树选择    广告系统
    # 更多筛选按钮
    功能按钮    list    更多筛选
    # demo-单选-组织机构
    Comment    切换模块    权限
    Comment    左侧菜单-选择    员工管理
    Comment    更多筛选按钮
    Comment    demo-组织树
    Comment    功能按钮    button    查询
    # demo-多选-组织机构
    Comment    左侧功能-选择    门店告警信息
    Comment    demo-门店树
    Comment    功能按钮    button    查询

广告位管理-添加广告位
    # 切换模块    CMS
    # 左侧树选择    广告系统
    # 左侧树选择    广告位管理
    # 添加-广告位1
    # 添加-广告位2
    添加-广告位3

广告位管理-查询-广告位
    输入框    广告位    span    首页上面
    功能按钮    button    查询

广告位管理-查询-渠道
    下拉控件    渠道    span    微信
    功能按钮    button    查询
    功能按钮    button    重置

广告位管理-查询-广告位类型
    下拉控件    广告位类型    span    Banner
    功能按钮    button    查询

广告位管理-查询-创建时间
    功能按钮    button    重置
    日期控件    创建时间    span    ${0}    2020-10-01 00:00:00 - 2020-11-30 00:00:00
    功能按钮    button    查询
    关闭页签    广告位管理

广告管理-默认查询
    左侧菜单-选择    广告管理
    功能按钮    list    更多筛选

广告管理-查询-广告名称
    输入框    广告名称    span    十五周年集徽章
    功能按钮    button    查询

广告管理-查询-广告位
    功能按钮    button    重置
    下拉控件    广告位类型    span    微信通栏
    功能按钮    button    查询

广告管理-查询-创建人
    功能按钮    button    重置
    输入框    创建人    span    李玉洲
    功能按钮    button    查询

广告管理-查询-展示时间
    功能按钮    button    重置
    日期控件    展示时间    span    ${0}    2020-05-12 00:00:00 - 2020-05-31 23:59:59
    功能按钮    button    查询

广告管理-查询-创建时间
    功能按钮    button    重置
    日期控件    展示时间    span    ${0}    2020-05-12 00:00:00 - 2020-05-31 23:59:59
    功能按钮    button    查询

广告管理-添加广告
    功能按钮    button    添加广告
    sleep    1
    输入框    广告名称    label    中国机长
    下拉控件    广告位    label    微信通栏
    Radio单选    投放类型    按门店
    树形-多选-组织机构    投放门店    label    上海闵行区上海浦江万达
    日期控件    展示时间    label    ${0}    2020-11-18 00:00:00 - 2020-12-16 00:00:00
    上传图片    广告素材    C:\\Users\\ADMIN\\Pictures\\prd\\0201107124355.png
    Radio单选    跳转方式    内部小程序页面
    输入框    跳转链接    label    /home
    功能按钮    button    确定

广告管理-查看
    # 先查出唯一广告
    输入框    广告名称    span    十五周年集徽章
    功能按钮    button    查询
    sleep    1
    操作列-按钮    查看
    关闭页签    广告详情
    操作列-按钮    编辑
    上传图片    广告素材    C:\\Users\\ADMIN\\Pictures\\prd\\0201107124355.png
    功能按钮    button    确定
    ${msg}    获取-操作结果
    Should Contain    ${msg}    成功
    ${status}    判断元素是否存在    //i[title='上架']
    run keyword if    '${status}'=='True'    run keywords    操作列-按钮    上架
    ...    AND    二次确认    你确定要下架    取消
    run keyword if    '${status}'=='False'    run keywords    操作列-按钮    下架
    ...    AND    二次确认    你确定要下架    取消

广告管理-编辑
    操作列-按钮    编辑
    上传图片    广告素材    C:\\Users\\ADMIN\\Pictures\\prd\\0201107124355.png
    功能按钮    button    确定
    ${msg}    获取-操作结果
    Should Contain    ${msg}    成功

广告管理-上下架
    ${status}    判断元素是否存在    //i[title='上架']
    run keyword if    '${status}'=='True'    run keywords    操作列-按钮    上架
    ...    AND    二次确认    你确定要下架    取消
    run keyword if    '${status}'=='False'    run keywords    操作列-按钮    下架
    ...    AND    二次确认    你确定要下架    取消
