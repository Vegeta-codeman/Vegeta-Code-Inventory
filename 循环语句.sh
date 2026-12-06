#!/bin/bash
#无限循环与强制退出
while true #true命令永远返回0,条件恒真
do
	printf "条件true开始打印 \n"
	if [[ $0 = "循环语句.sh" ]];then #符合条件
		printf "条件true,强制打印结束 \n"
		break
	fi
done

#优先循环与自动退出
int=0
while (( $int<10 )) #算术判断,$int<10可写成int<10
do
	printf "条件int,第%s次打印 \n" $int # %s用$int填入,打印0-9
	let "int++" #自增
	if [[ ${int} -eq 10 ]];then #当打印到10时结束
		printf "条件int,打印结果 \n"
	fi
done
#以上会输出内容:第0行到第9行共10行,最后一行输出“条件int,打印结果“.接着10<10为假,退出

#循环与命令
while pwd #用命令的退出码决定: 成功(0)进入循环,失败(非0)不进入
do
	printf "pwd指令执行为真,开始打印 \n"
	if [[ $0="循环语句.sh" ]];then
		printf "pwd指令执行为真,打印结束 \n"
		break #临时添加break,为了跑下面的循环语段
	fi #注意:这里没有break
done
#pwd每次都执行成功,并且会将目录/root/scripts打印到屏幕,并且返回0--->循环体打印那两段printf后面的中文--->if恒真但结尾没有break,所以回回到while进行无限循环;
#最终效果就是: 目录+两行打印


#for无限循环替代while无限循环(前提是循环三里面有break,迫使来到了这里)
for (( ; ; )) #这是C风格的for循环; for (( 初始化; 条件判断; 更新表达式 ))
do
	printf "条件true开始打印 \n"
	if [[ $0 = "循环语句.sh" ]];then
		printf "条件true,强制打印结束 \n"
		break
	fi
done
#现象:进入循环,打印第1行:“条件true开始打印”--->if条件恒为真,开始打印第3行“条件true,强制打印结束"-->执行break,并跳出循环

# for与数组
arr=(0 1 2 3 4 5 6 7 8 9)
for i in ${arr[@]} #可使用arr[*]替代arr[@],单独展开10个数字0-9,并依次赋给下面的printf
do
	printf "arr 为${i} \n"
done

# for与可叠戴数列{数组的一种}
for i in 0 1 2 3 4 5 6 7 8 9
do
	printf "arr 为${i} \n"
done

# for与可叠戴文本(数组的一种)
for i in my first book is "i can do it" #这里的i会遍历 my, first, book, is, "i can do it"
do
	printf "arr为${i} \n"
done

#循环中的continue与break
while : #while内置空命令,永远成功,等价于true
do
	printf "continue 开始打印 \n"
	if [[ $0="循环语句.sh" ]];then	#如果文本名是为"循环语句.sh";
		printf "continue前一个语句 \n" #打印这句话
		continue	#直接结束并且跳到下一轮循环
		printf "continue后一个语句 \n"
	fi
done