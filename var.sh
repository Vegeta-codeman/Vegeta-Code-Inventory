#!/bin/bash
#变量的简单赋值,等号两边不能有空格,否则解析成命令,单引号和双引号也有些区别
var_1=1
var_2="$0"
var_3='$0'
#变量的引用于修改,被修改的var_1值,不会让引用它的var4被修改
var_4=${var_1}
printf "var_1修改前:${var_1} \n" #var_1修改前:1
printf "var_4=${var_4} \n"      #var_4=1
var_1="1--1"
printf "var_1修改后:${var_1} \n" #var_1修改后:1--1
printf "var_4=${var_4} \n"      #var_4=1
#不被初始化的变量,默认值为null
var_5=
printf "不被初始化的变量var_5=${var_5} \n"  #不被初始化的变量var5= 这里的字符串为空,而不是null
#如果想要显示var5=null,需要自己设置默认值
printf 'var5=%s\n' "${var_5:-null}" #var5=null
#获取指令变量,可使用$()或反引号
var_6=$(pwd)
var_7=`pwd`
printf "${var_6} is ${var_7} \n" #/root/scripts is /root/scripts
#只读变量设置后,不能被删除,删除变量的方法为unset
var_8="我是只读变量"
readonly var_8 #readonly的本质是给变量加一道防护栏:它让值在当前shell脚本进程中锁定,防止后面的代码(或是自己的误操作)将其改掉或删掉
unset var_8 #unset的本质是删除命令
printf "${var_8}, 我不能被删除"  #输出结果: var.sh: 第 25 行:unset: var_8: 无法反设定: 只读 variable