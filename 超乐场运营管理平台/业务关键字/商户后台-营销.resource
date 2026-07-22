*** Keywords ***
优惠券-多选
    [Arguments]    ${yohui}    # 优惠券名称
    输入框    优惠券名称    span    ${yohui}
    功能按钮    button    查询
    # 勾选第一个
    click element    //table/tbody/tr/td[1]/div//span/input
    右侧浮窗-确认取消    确定

优惠券-单选
    [Arguments]    ${yohui}    # 优惠券名称
    输入框    优惠券名称    span    ${yohui}
    功能按钮    button    查询
    # 勾选第一个
    click element    //table/tbody/tr/td[1]/div/span/span
    右侧浮窗-确认取消    确定

满赠-新增一级礼包
    [Arguments]    ${index}    ${start_money}    ${end_money}    ${gift_jf}    # 礼包层级，最小金额，最大金额，赠送积分
    功能按钮    list    新增一级礼包
    input text    //div[@class='add-level'][${index}]//p[contains(text(),'金额满')]//following-sibling::div[1]//input    ${start_money}
    input text    //div[@class='add-level'][${index}]//p[contains(text(),'金额满')]//following-sibling::div[2]//input    ${end_money}
    input text    (//label[contains(text(),'赠送积分')]/following-sibling::div[1]/div[1]/input)[${index}]    ${gift_jf}
    click element    (//*[@id="drawCoupon"]/i)[${index}]
    优惠券-多选    CW代金券5块1123

金币排行榜-新增1战区
    [Arguments]    ${index}    ${zhanqu}    ${shop}    # 战区序号，战区名称，参与门店
    功能按钮    list    新增战区
    input text    (//label[contains(text(),'战区名称')]/following-sibling::div/div/input)[${index}]    ${zhanqu}
    click element    (//button/span[contains(text(),'添加门店')])[${index}]
    门店选择-双列表    ${shop}

金币排行榜-设置排名奖励
    [Arguments]    ${index}    ${top}    ${youhui}    ${num}    # 设置序号，排名，优惠券名称，数量
    click element    //p[contains(text(),'50个幸运奖')]/following-sibling::i[1]
    input text    //label[contains(text(),'设置排名幸运奖')]/../..//div//tbody[@class='ivu-table-tbody']/tr[${index}]/td[1]//input    ${top}
    click element    //label[contains(text(),'设置排名幸运奖')]/../..//div//tbody[@class='ivu-table-tbody']/tr[${index}]/td[2]//i[@data-v-cf4d106e='']
    优惠券-单选    ${youhui}
    input text    //label[contains(text(),'设置排名幸运奖')]/../..//div//tbody[@class='ivu-table-tbody']/tr[${index}]/td[3]//input    ${num}

金币排行榜-设置金币翻倍
    [Arguments]    ${index}    ${top}    ${fanbei}    ${maxnum}    # 设置序号，排名，倍数，最大金币数
    click element    //p[contains(text(),'每天下午2点开奖')]/following-sibling::i[1]
    input text    //label[contains(text(),'设置金币翻倍')]/../..//div//tbody[@class='ivu-table-tbody']/tr[${index}]/td[1]//input    ${top}
    input text    //label[contains(text(),'设置金币翻倍')]/../..//div//tbody[@class='ivu-table-tbody']/tr[${index}]/td[2]//input    ${fanbei}
    input text    //label[contains(text(),'设置金币翻倍')]/../..//div//tbody[@class='ivu-table-tbody']/tr[${index}]/td[3]//input    ${maxnum}

金币排行榜-设置飞豆兑换金币套餐
    [Arguments]    ${index}    ${start_num}    ${end_num}    # 套餐序号，起始数量，结束数量
    [Documentation]    \# 套餐序号，起始数量，结束数量
    ${var1}    Set Variable    ${index}
    ${var2}    Set Variable    ${1}
    ${xx}    evaluate    ${var1} - ${var2}
    Run Keyword If    ${index}>1    click element    (//i[@data-v-1132c532='' and @class='coupon-addicon ivu-icon ivu-icon-ios-add-circle'])[${xx}]
    input text    (//li[${index}]/div[@data-v-1132c532='']/input)[1]    ${start_num}
    input text    (//li[${index}]/div[@data-v-1132c532='']/input)[2]    ${end_num}
