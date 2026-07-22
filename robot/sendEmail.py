#!/usr/bin/python
# -*- coding: UTF-8 -*-

import time
import smtplib
import importlib, sys
import datetime
from email.mime.text import MIMEText
from email.mime.application import MIMEApplication
from email.mime.multipart import MIMEMultipart
import os.path
import re
import zipfile
from bs4 import BeautifulSoup
from robot.saveReports import handleAssetsFile

def send_email(receivers= ['254579676@qq.com'],logspath = r'C:\robot\logs'):
    print(receivers)
    #logspath = r'C:\robot\logs'
    log_path = os.path.join(logspath, 'log.html')
    report_path = os.path.join(logspath, 'report.html')
    metrics_path = os.path.join(logspath, 'regression_metrics.html')

    head = '''
                <head style="background-color: #D3D3D3"><style type="text/css">
                .report_style{margin:20px 10%}        
                .header{text-align:center;width:100%;font-family:"Times New Roman"}    
                .report_table {text-align:center; width:100%; font-family:"Times New Roman"}        
                .report_table_title  {height:40px; text-align:center; width:100%; font-weight: bold; font-size:24px} 
                .details {border: 1px solid #ccc; border-collapse: collapse; clear: both; width: 65em; margin-bottom: 1em;}
                .report_table_content {background-color:#99CCFF; width:27%; text-align:left; padding:0 10px;} 
                .report_table_total {background-color:#CCFFFF; width:18%; text-align:left; padding:0 10px;}
                .table_content_success {background-color: #6bff8f; width:16%; text-align:left; padding:0 10px;}        
                .table_content_fail {background-color: #ff6c6d; width:15%; text-align:left; padding:0 10px;}
                .table_elapsed_time {background-color:#99CCFF; width:24%; text-align:left; padding:0 10px;}
                .table_head {background-color: #66CCFF; text-align:center; font-weight:bold; padding:0 10px;} 
                .table_path {background-color:#FFCC99; width:0%; text-align:center; padding:0 10px;}
                </style></head>
                 <div style="background-color:#D3D3D3"> 
                 <div class="header"><h1>GMS-超乐场运营管理平台-自动化测试报告</h1></div>
                '''
    table_head = '''<div class="report_style"><table class="report_table">
                <tr><th colspan="6" class="report_table_title">table_title_name</th></tr>
                <br>
                <tr><td class="table_head">name</td><td class="table_head">Total</td><td class="table_head">Pass</td><td class="table_head">Fail</td><td class="table_head">Elapsed Time</td></tr>
                '''
    table_content = '<tr><td class="report_table_content">replace0</td><td class="report_table_total">replace1</td><td class="table_content_success">replace2</td><td class="table_content_fail">replace3</td><td class="table_elapsed_time">replace4</td></tr>'

    """
        读取log.html，使用正则获得所需数据内容
        :return:
        """
    soup = BeautifulSoup(open(log_path, 'rb+'), "html.parser")
    content = re.findall(r'stats\"] = (.+);', soup.decode())
    content_dict = eval(content[0])

    table_tile = ['Total Statistics', 'Statistics by Tag', 'Statistics by Suite']
    table_head_html = ''
    for a in range(len(content_dict)):
        table_dict = content_dict[a]
        table_head_html = table_head_html + '\r\n' + table_head.replace('table_title_name', table_tile[a])
        table_content_html = ''
        for b in range(len(table_dict)):
            table_content_html = table_content_html + '\r\n' + table_content
            # print(table_dict[b])
            name = table_dict[b]['label']
            total_num = table_dict[b]['pass'] + table_dict[b]['fail']
            pass_num = table_dict[b]['pass']
            fail_num = table_dict[b]['fail']
            elapsed_time = table_dict[b]['elapsed']
            table_list = [name, str(total_num), str(pass_num), str(fail_num), elapsed_time]
            # print(table_list)

            for c in range(5):
                table_content_html = table_content_html.replace('replace' + str(c), table_list[c])
            # print(table_content_html)
        table_head_html = table_head_html + '\r\n' + table_content_html + '</table></div>'

    all_html = head + table_head_html + '<br></div>'

    """
    腾讯企业邮箱发邮件
    :return:
    """
    mail_host = "smtp.exmail.qq.com"
    mail_pass = "2zEubu7i9J6zLnLk"
    sender = "chengwei@kiscloud.net"  # 发件人

    # receivers = ['vip.chengwei@qq.com','xumengrong@kiscloud.net']  # 收件人

    today = time.strftime('%Y-%m-%d', time.localtime(time.time()))
    detail_time = time.strftime('%H:%M:%S', time.localtime(time.time()))
    send_header = "自动化测试报告 " + today + " " + detail_time  # 邮件标题
    msg = MIMEMultipart()
    msg['Subject'] = send_header
    msg['From'] = sender
    msg['To'] = ";".join(receivers)
    # 发送html格式正文
    content = all_html
    msg.attach(MIMEText(content, _subtype='html', _charset='utf-8'))

    # # 发送regression_metrics.html附件
    # metrics_file = MIMEApplication(open(metrics_path, 'rb').read())
    # metrics_file.add_header('Content-Disposition', 'attachment', filename='regression_metrics.html')
    # msg.attach(metrics_file)
    #
    # # 发送log.html附件
    # log_file = MIMEApplication(open(log_path, 'rb').read())
    # log_file.add_header('Content-Disposition', 'attachment', filename='log.html')
    #
    # msg.attach(log_file)
    # # 发送report.html附件
    # report_file = MIMEApplication(open(report_path, 'rb').read())
    # report_file.add_header('Content-Disposition', 'attachment', filename='report.html')
    # msg.attach(report_file)

    # 发送zip附件
    daytimezip = datetime.datetime.now().strftime('%Y%m%d%H%M%S')+'.zip'
    zip_path = os.path.join(logspath, daytimezip)
    compress_attaches(files=[metrics_path,log_path,report_path],out_name= zip_path)

    zip_file = MIMEApplication(open(zip_path, 'rb').read())
    zip_file.add_header('Content-Disposition', 'attachment', filename=daytimezip)
    msg.attach(zip_file)

    try:
        server = smtplib.SMTP_SSL(mail_host, 465)
        server.login(sender, mail_pass)
        server.sendmail(sender, receivers, msg.as_string())
        server.close()
        print('邮件发送成功')
        # return True
    except Exception as e:
        print('邮件发送失败', e)
        # return False

def compress_attaches(files, out_name):
    f = zipfile.ZipFile(out_name, 'w', zipfile.ZIP_DEFLATED)
    for file in files:
        f.write(file)
    f.close()