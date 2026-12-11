; QuectoC LLVM IR, semantic v2.0 foundation
@.str93 = private unnamed_addr constant [30 x i8] c"\43\48\4F\4F\53\45\20\55\53\49\4E\47\20\54\48\52\45\45\20\46\41\43\54\4F\52\49\41\4C\53\00"
@.str95 = private unnamed_addr constant [3 x i8] c"\6E\3A\00"
@.str99 = private unnamed_addr constant [3 x i8] c"\6B\3A\00"
@.str103 = private unnamed_addr constant [4 x i8] c"\6E\21\3A\00"
@.str107 = private unnamed_addr constant [4 x i8] c"\6B\21\3A\00"
@.str111 = private unnamed_addr constant [8 x i8] c"\28\6E\2D\6B\29\21\3A\00"
@.str115 = private unnamed_addr constant [25 x i8] c"\44\65\6E\6F\6D\69\6E\61\74\6F\72\20\6B\21\20\2A\20\28\6E\2D\6B\29\21\3A\00"
@.str119 = private unnamed_addr constant [13 x i8] c"\43\68\6F\6F\73\65\28\6E\2C\6B\29\3A\00"
@.fmt.int = private unnamed_addr constant [4 x i8] c"%d\0A\00"
@.fmt.str = private unnamed_addr constant [4 x i8] c"%s\0A\00"
declare i32 @printf(ptr, ...)

define i32 @main() {
entry:
  %v2 = alloca i32
  %v6 = alloca i32
  %v11 = alloca i32
  %v14 = alloca i32
  %v17 = alloca i32
  %v20 = alloca i32
  %v23 = alloca i32
  %v87 = alloca i32
  %v92 = alloca i32
  store i32 10, ptr %v2
  store i32 6, ptr %v6
  %t1 = load i32, ptr %v2
  %t2 = load i32, ptr %v6
  %t3 = sub i32 %t1, %t2
  store i32 %t3, ptr %v11
  store i32 1, ptr %v14
  store i32 1, ptr %v17
  store i32 1, ptr %v20
  store i32 0, ptr %v23
  store i32 2, ptr %v23
  br label %for.cond.1

for.cond.1:
  %t4 = load i32, ptr %v23
  %t5 = load i32, ptr %v2
  %t6 = icmp sle i32 %t4, %t5
  br i1 %t6, label %for.body.1, label %for.end.1

for.body.1:
  %t7 = load i32, ptr %v14
  %t8 = load i32, ptr %v23
  %t9 = mul i32 %t7, %t8
  store i32 %t9, ptr %v14
  br label %for.update.1

for.update.1:
  %t10 = load i32, ptr %v23
  %t11 = add i32 %t10, 1
  store i32 %t11, ptr %v23
  br label %for.cond.1

for.end.1:
  store i32 2, ptr %v23
  %t12 = load i32, ptr %v6
  %t13 = icmp sge i32 %t12, 2
  br i1 %t13, label %if.then.2, label %if.else.2

if.then.2:
  br label %do.body.3

do.body.3:
  %t14 = load i32, ptr %v17
  %t15 = load i32, ptr %v23
  %t16 = mul i32 %t14, %t15
  store i32 %t16, ptr %v17
  %t17 = load i32, ptr %v23
  %t18 = add i32 %t17, 1
  store i32 %t18, ptr %v23
  br label %do.cond.3

do.cond.3:
  %t19 = load i32, ptr %v23
  %t20 = load i32, ptr %v6
  %t21 = icmp sle i32 %t19, %t20
  br i1 %t21, label %do.body.3, label %do.end.3

do.end.3:
  br label %if.end.2

if.else.2:
  br label %if.end.2

if.end.2:
  store i32 2, ptr %v23
  br label %for.cond.4

for.cond.4:
  %t22 = load i32, ptr %v23
  %t23 = load i32, ptr %v11
  %t24 = icmp sle i32 %t22, %t23
  br i1 %t24, label %for.body.4, label %for.end.4

for.body.4:
  %t25 = load i32, ptr %v20
  %t26 = load i32, ptr %v23
  %t27 = mul i32 %t25, %t26
  store i32 %t27, ptr %v20
  br label %for.update.4

for.update.4:
  %t28 = load i32, ptr %v23
  %t29 = add i32 %t28, 1
  store i32 %t29, ptr %v23
  br label %for.cond.4

for.end.4:
  %t30 = load i32, ptr %v17
  %t31 = load i32, ptr %v20
  %t32 = mul i32 %t30, %t31
  store i32 %t32, ptr %v87
  %t33 = load i32, ptr %v14
  %t34 = load i32, ptr %v87
  %t35 = sdiv i32 %t33, %t34
  store i32 %t35, ptr %v92
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str93)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str95)
  %t36 = load i32, ptr %v2
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t36)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str99)
  %t37 = load i32, ptr %v6
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t37)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str103)
  %t38 = load i32, ptr %v14
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t38)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str107)
  %t39 = load i32, ptr %v17
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t39)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str111)
  %t40 = load i32, ptr %v20
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t40)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str115)
  %t41 = load i32, ptr %v87
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t41)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str119)
  %t42 = load i32, ptr %v92
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t42)
  ret i32 0
}
