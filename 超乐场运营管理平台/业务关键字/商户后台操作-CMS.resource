*** Keywords ***
添加-广告位1
    Click Element    xpath=//span[text()='添加广告位']
    input text    //*[@id="advertising-space-create"]/form/div[1]/div/div[1]/input    微信广告
    Click Element    //*[@id="advertising-space-create"]/form/div[2]/div/div/div/div/div[1]    # 渠道
    Click Element    //*[@id="advertising-space-create"]/form/div[2]/div/div/div/div/div[2]/ul[2]/li[1]
    Click Element    //*[@id="advertising-space-create"]/form/div[3]/div/div/div[1]    # 广告位类型
    Click Element    //*[@id="advertising-space-create"]/form/div[3]/div/div/div[2]/ul[2]/li[2]
    Click Element    //*[@id="advertising-space-create"]/form/div[4]/div/div/div[1]    # 广告类型
    Click Element    //*[@id="advertising-space-create"]/form/div[4]/div/div/div[2]/ul[2]/li[1]
    Click Element    //*[@id="advertising-space-create"]/form/div[5]/div/div/div[1]/div/div/img    # 默认广告展示
    Set Text    C:\\Users\\ADMIN\\Pictures\\prd\\0201107124355.png
    等待    2
    Two Keys    ctrl    v
    One Key    enter

添加-广告位2
    功能按钮    添加广告位
    sleep    1
    输入框    广告位名称    label    微信广告
    下拉控件    渠道    label    微信
    下拉控件    广告位类型    label    Banner
    下拉控件    广告类型    label    静态图片
    Click Element    //*[@id="advertising-space-create"]/form/div[5]/div/div/div[1]/div/div/img    # 默认广告展示
    Set Text    C:\\Users\\ADMIN\\Pictures\\prd\\0201107124355.png
    等待    2
    Two Keys    ctrl    v
    One Key    enter
    功能按钮    取消

添加-广告位3
    功能按钮    button    添加广告位
    sleep    1
    输入框    广告位名称    label    微信广告Banner
    下拉控件    渠道    label    微信
    下拉控件    广告位类型    label    Banner
    下拉控件    广告类型    label    静态图片
    Click Element    //*[@id="advertising-space-create"]/form/div[5]/div/div/div[1]/div/div/img    # 默认广告展示
    Set Text    C:\\Users\\ADMIN\\Pictures\\prd\\0201107124355.png
    等待    2
    Two Keys    ctrl    v
    One Key    enter
    功能按钮    button    确定

demo-组织树
    树形-单选-组织机构    组织机构    span    上海闵行区上海浦江万达

demo-门店树
    树形-多选-组织机构    门店名称    span    上海闵行区上海浦江万达
