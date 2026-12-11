; QuectoC LLVM IR, semantic v2.0 foundation
@.str88 = private unnamed_addr constant [30 x i8] c"\43\48\4F\4F\53\45\20\55\53\49\4E\47\20\54\48\52\45\45\20\46\41\43\54\4F\52\49\41\4C\53\00"
@.str90 = private unnamed_addr constant [3 x i8] c"\6E\3A\00"
@.str94 = private unnamed_addr constant [3 x i8] c"\6B\3A\00"
@.str98 = private unnamed_addr constant [4 x i8] c"\6E\21\3A\00"
@.str102 = private unnamed_addr constant [4 x i8] c"\6B\21\3A\00"
@.str106 = private unnamed_addr constant [8 x i8] c"\28\6E\2D\6B\29\21\3A\00"
@.str110 = private unnamed_addr constant [25 x i8] c"\44\65\6E\6F\6D\69\6E\61\74\6F\72\20\6B\21\20\2A\20\28\6E\2D\6B\29\21\3A\00"
@.str114 = private unnamed_addr constant [13 x i8] c"\43\68\6F\6F\73\65\28\6E\2C\6B\29\3A\00"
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
  %v82 = alloca i32
  %v87 = alloca i32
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
  br label %while.cond.2

while.cond.2:
  %t12 = load i32, ptr %v23
  %t13 = load i32, ptr %v6
  %t14 = icmp sle i32 %t12, %t13
  br i1 %t14, label %while.body.2, label %while.end.2

while.body.2:
  %t15 = load i32, ptr %v17
  %t16 = load i32, ptr %v23
  %t17 = mul i32 %t15, %t16
  store i32 %t17, ptr %v17
  %t18 = load i32, ptr %v23
  %t19 = add i32 %t18, 1
  store i32 %t19, ptr %v23
  br label %while.cond.2

while.end.2:
  store i32 2, ptr %v23
  br label %for.cond.3

for.cond.3:
  %t20 = load i32, ptr %v23
  %t21 = load i32, ptr %v11
  %t22 = icmp sle i32 %t20, %t21
  br i1 %t22, label %for.body.3, label %for.end.3

for.body.3:
  %t23 = load i32, ptr %v20
  %t24 = load i32, ptr %v23
  %t25 = mul i32 %t23, %t24
  store i32 %t25, ptr %v20
  br label %for.update.3

for.update.3:
  %t26 = load i32, ptr %v23
  %t27 = add i32 %t26, 1
  store i32 %t27, ptr %v23
  br label %for.cond.3

for.end.3:
  %t28 = load i32, ptr %v17
  %t29 = load i32, ptr %v20
  %t30 = mul i32 %t28, %t29
  store i32 %t30, ptr %v82
  %t31 = load i32, ptr %v14
  %t32 = load i32, ptr %v82
  %t33 = sdiv i32 %t31, %t32
  store i32 %t33, ptr %v87
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str88)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str90)
  %t34 = load i32, ptr %v2
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t34)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str94)
  %t35 = load i32, ptr %v6
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t35)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str98)
  %t36 = load i32, ptr %v14
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t36)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str102)
  %t37 = load i32, ptr %v17
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t37)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str106)
  %t38 = load i32, ptr %v20
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t38)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str110)
  %t39 = load i32, ptr %v82
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t39)
  call i32 (ptr, ...) @printf(ptr @.fmt.str, ptr @.str114)
  %t40 = load i32, ptr %v87
  call i32 (ptr, ...) @printf(ptr @.fmt.int, i32 %t40)
  ret i32 0
}
