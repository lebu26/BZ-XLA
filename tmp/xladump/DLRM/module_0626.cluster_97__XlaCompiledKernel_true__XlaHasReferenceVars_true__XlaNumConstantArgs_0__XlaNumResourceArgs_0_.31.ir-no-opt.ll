; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: uwtable
define void @cluster_97__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.31(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %concatenate.27.invar_address.concat.0 = alloca i64, align 8
  %bdim_ptr_i8 = getelementptr inbounds i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds ptr, ptr %buffer_table, i64 1
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds ptr, ptr %buffer_table, i64 2
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !align !2
  %2 = getelementptr inbounds ptr, ptr %buffer_table, i64 3
  %arg2.3 = load ptr, ptr %2, align 8, !invariant.load !1, !align !2
  %3 = getelementptr inbounds ptr, ptr %buffer_table, i64 4
  %arg3.4 = load ptr, ptr %3, align 8, !invariant.load !1, !align !2
  %4 = getelementptr inbounds ptr, ptr %buffer_table, i64 5
  %arg4.5 = load ptr, ptr %4, align 8, !invariant.load !1, !align !2
  %5 = getelementptr inbounds ptr, ptr %buffer_table, i64 6
  %arg5.6 = load ptr, ptr %5, align 8, !invariant.load !1, !align !2
  %6 = getelementptr inbounds ptr, ptr %buffer_table, i64 7
  %arg6.7 = load ptr, ptr %6, align 8, !invariant.load !1, !align !2
  %7 = getelementptr inbounds ptr, ptr %buffer_table, i64 8
  %arg7.8 = load ptr, ptr %7, align 8, !invariant.load !1, !align !2
  %8 = getelementptr inbounds ptr, ptr %buffer_table, i64 9
  %arg8.9 = load ptr, ptr %8, align 8, !invariant.load !1, !align !2
  %9 = getelementptr inbounds ptr, ptr %buffer_table, i64 10
  %arg9.10 = load ptr, ptr %9, align 8, !invariant.load !1, !align !2
  %10 = getelementptr inbounds ptr, ptr %buffer_table, i64 11
  %arg10.11 = load ptr, ptr %10, align 8, !invariant.load !1, !align !2
  %11 = getelementptr inbounds ptr, ptr %buffer_table, i64 12
  %arg11.12 = load ptr, ptr %11, align 8, !invariant.load !1, !align !2
  %12 = getelementptr inbounds ptr, ptr %buffer_table, i64 13
  %arg12.13 = load ptr, ptr %12, align 8, !invariant.load !1, !align !2
  %13 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %concatenate.27 = load ptr, ptr %13, align 8, !invariant.load !1, !align !2
  store i64 0, ptr %concatenate.27.invar_address.concat.0, align 4
  br label %concatenate.27.loop_header.concat.0

return:                                           ; preds = %concatenate.27.loop_exit.concat.0
  ret void

concatenate.27.loop_header.concat.0:              ; preds = %concatenate.27.loop_body.concat.0, %entry
  %concatenate.27.indvar.concat.0 = load i64, ptr %concatenate.27.invar_address.concat.0, align 4
  %14 = icmp uge i64 %concatenate.27.indvar.concat.0, %bdim_value
  br i1 %14, label %concatenate.27.loop_exit.concat.0, label %concatenate.27.loop_body.concat.0

concatenate.27.loop_body.concat.0:                ; preds = %concatenate.27.loop_header.concat.0
  %target_region = getelementptr inbounds [0 x [13 x float]], ptr %concatenate.27, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %src_addr = getelementptr inbounds [0 x [1 x float]], ptr %arg0.1, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %15 = getelementptr i8, ptr %target_region, i64 0
  %16 = load float, ptr %src_addr, align 4, !invariant.load !1, !noalias !3
  store float %16, ptr %15, align 4, !alias.scope !3
  %src_addr1 = getelementptr inbounds [0 x [1 x float]], ptr %arg1.2, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %17 = getelementptr i8, ptr %target_region, i64 4
  %18 = load float, ptr %src_addr1, align 4, !invariant.load !1, !noalias !3
  store float %18, ptr %17, align 4, !alias.scope !3
  %src_addr2 = getelementptr inbounds [0 x [1 x float]], ptr %arg2.3, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %19 = getelementptr i8, ptr %target_region, i64 8
  %20 = load float, ptr %src_addr2, align 4, !invariant.load !1, !noalias !3
  store float %20, ptr %19, align 4, !alias.scope !3
  %src_addr3 = getelementptr inbounds [0 x [1 x float]], ptr %arg3.4, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %21 = getelementptr i8, ptr %target_region, i64 12
  %22 = load float, ptr %src_addr3, align 4, !invariant.load !1, !noalias !3
  store float %22, ptr %21, align 4, !alias.scope !3
  %src_addr4 = getelementptr inbounds [0 x [1 x float]], ptr %arg4.5, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %23 = getelementptr i8, ptr %target_region, i64 16
  %24 = load float, ptr %src_addr4, align 4, !invariant.load !1, !noalias !3
  store float %24, ptr %23, align 4, !alias.scope !3
  %src_addr5 = getelementptr inbounds [0 x [1 x float]], ptr %arg5.6, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %25 = getelementptr i8, ptr %target_region, i64 20
  %26 = load float, ptr %src_addr5, align 4, !invariant.load !1, !noalias !3
  store float %26, ptr %25, align 4, !alias.scope !3
  %src_addr6 = getelementptr inbounds [0 x [1 x float]], ptr %arg6.7, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %27 = getelementptr i8, ptr %target_region, i64 24
  %28 = load float, ptr %src_addr6, align 4, !invariant.load !1, !noalias !3
  store float %28, ptr %27, align 4, !alias.scope !3
  %src_addr7 = getelementptr inbounds [0 x [1 x float]], ptr %arg7.8, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %29 = getelementptr i8, ptr %target_region, i64 28
  %30 = load float, ptr %src_addr7, align 4, !invariant.load !1, !noalias !3
  store float %30, ptr %29, align 4, !alias.scope !3
  %src_addr8 = getelementptr inbounds [0 x [1 x float]], ptr %arg8.9, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %31 = getelementptr i8, ptr %target_region, i64 32
  %32 = load float, ptr %src_addr8, align 4, !invariant.load !1, !noalias !3
  store float %32, ptr %31, align 4, !alias.scope !3
  %src_addr9 = getelementptr inbounds [0 x [1 x float]], ptr %arg9.10, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %33 = getelementptr i8, ptr %target_region, i64 36
  %34 = load float, ptr %src_addr9, align 4, !invariant.load !1, !noalias !3
  store float %34, ptr %33, align 4, !alias.scope !3
  %src_addr10 = getelementptr inbounds [0 x [1 x float]], ptr %arg10.11, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %35 = getelementptr i8, ptr %target_region, i64 40
  %36 = load float, ptr %src_addr10, align 4, !invariant.load !1, !noalias !3
  store float %36, ptr %35, align 4, !alias.scope !3
  %src_addr11 = getelementptr inbounds [0 x [1 x float]], ptr %arg11.12, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %37 = getelementptr i8, ptr %target_region, i64 44
  %38 = load float, ptr %src_addr11, align 4, !invariant.load !1, !noalias !3
  store float %38, ptr %37, align 4, !alias.scope !3
  %src_addr12 = getelementptr inbounds [0 x [1 x float]], ptr %arg12.13, i64 0, i64 %concatenate.27.indvar.concat.0, i64 0
  %39 = getelementptr i8, ptr %target_region, i64 48
  %40 = load float, ptr %src_addr12, align 4, !invariant.load !1, !noalias !3
  store float %40, ptr %39, align 4, !alias.scope !3
  %invar.inc = add nuw nsw i64 %concatenate.27.indvar.concat.0, 1
  store i64 %invar.inc, ptr %concatenate.27.invar_address.concat.0, align 4
  br label %concatenate.27.loop_header.concat.0

concatenate.27.loop_exit.concat.0:                ; preds = %concatenate.27.loop_header.concat.0
  br label %return
}

attributes #0 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:0, offset:0, size:832}", !5}
!5 = !{!"XLA global AA domain"}
