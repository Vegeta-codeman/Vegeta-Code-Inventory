#!/bin/bash

#中间命令失败
function func_01() #定义函数,并且函数名叫func_01
{
a=1 #赋值成功,成功返回0
copy asd asd #copy不是一条有效的命令行.所以失败返回非0
b=2 #赋值成功返回0,这是最后一行,选取这段返回码0
}

#强制函数返回非0数字
function func_02
{
a=1 #成功返回0
return 100 #返回指定码100,选返回码100
}

#最后一条命令失败
func_03()
{
a=1 #成功返回0
copy asd asd #失败返回非0,并且这是最后一行,选取这个返回码
}

func_01 #调用函数func_01
echo "func_01执行后返回值: $?" #打印,这里的$?是func_01函数代码段的最后一行的返回码

func_02
echo "func_01执行后返回值: $?"

func_02
echo "func_01执行后返回值: $?"