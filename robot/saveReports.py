#!/usr/bin/python
# -*- coding: UTF-8 -*-

import os
import shutil
import datetime
import importlib,sys
import zipfile
importlib.reload(sys)

 
def handleAssetsFile(sourceResDir,dstResDir):

    #复制目录，olddir和newdir都只能是目录，且newdir必须不存在
    print('copy from directory:',sourceResDir)
    daystr = datetime.datetime.now().strftime('%Y%m%d')
    daytimestr = datetime.datetime.now().strftime('%Y%m%d%H%M%S')
    dstDir = os.path.join(dstResDir,daystr,daytimestr)
    print('copy to directory:',dstDir)
    try:
        if os.path.exists(dstDir):
            print('Existence delete first')
            shutil.rmtree(dstDir)

        print('copy start...')
        os.system(r'workon robotframework-ride  && robotmetrics --inputpath "C:\robot\logs"  -M regression_metrics.html')
        shutil.copytree(sourceResDir, dstDir)
        zipfie=r'/'+daytimestr+'.zip'
        zipDir(sourceResDir, dstDir+zipfie)

    except Exception as e:
        print(e)
        print("Proogram ERROR,Please check and try again")
        return False

def zipDir(dirpath,outFullName):
    """
    压缩指定文件夹
    :param dirpath: 目标文件夹路径
    :param outFullName: 压缩文件保存路径+xxxx.zip
    :return: 无
    """
    zip = zipfile.ZipFile(outFullName,"w",zipfile.ZIP_DEFLATED)
    for path,dirnames,filenames in os.walk(dirpath):
        # 去掉目标跟路径，只对目标文件夹下边的文件及文件夹进行压缩
        fpath = path.replace(dirpath,'')

        for filename in filenames:
            zip.write(os.path.join(path,filename),os.path.join(fpath,filename))
    zip.close()

if __name__ == "__main__":
    sourceResDir = "C:/robotframework/logs"
    dstResDir = "C:/robotframework/historyLogs"
    handleAssetsFile(sourceResDir,dstResDir)
