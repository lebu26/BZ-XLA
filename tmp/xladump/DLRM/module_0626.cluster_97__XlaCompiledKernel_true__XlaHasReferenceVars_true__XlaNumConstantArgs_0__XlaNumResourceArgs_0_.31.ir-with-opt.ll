; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_97__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.31(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 16
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !align !2
  %2 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 24
  %arg2.3 = load ptr, ptr %2, align 8, !invariant.load !1, !align !2
  %3 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 32
  %arg3.4 = load ptr, ptr %3, align 8, !invariant.load !1, !align !2
  %4 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 40
  %arg4.5 = load ptr, ptr %4, align 8, !invariant.load !1, !align !2
  %5 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 48
  %arg5.6 = load ptr, ptr %5, align 8, !invariant.load !1, !align !2
  %6 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 56
  %arg6.7 = load ptr, ptr %6, align 8, !invariant.load !1, !align !2
  %7 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 64
  %arg7.8 = load ptr, ptr %7, align 8, !invariant.load !1, !align !2
  %8 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 72
  %arg8.9 = load ptr, ptr %8, align 8, !invariant.load !1, !align !2
  %9 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 80
  %arg9.10 = load ptr, ptr %9, align 8, !invariant.load !1, !align !2
  %10 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 88
  %arg10.11 = load ptr, ptr %10, align 8, !invariant.load !1, !align !2
  %11 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 96
  %arg11.12 = load ptr, ptr %11, align 8, !invariant.load !1, !align !2
  %12 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 104
  %arg12.13 = load ptr, ptr %12, align 8, !invariant.load !1, !align !2
  %concatenate.27 = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !align !2
  %.not13.not = icmp eq i64 %bdim_value, 0
  br i1 %.not13.not, label %concatenate.27.loop_exit.concat.0, label %concatenate.27.loop_body.concat.0

concatenate.27.loop_body.concat.0:                ; preds = %entry, %concatenate.27.loop_body.concat.0
  %concatenate.27.invar_address.concat.0.014 = phi i64 [ %invar.inc, %concatenate.27.loop_body.concat.0 ], [ 0, %entry ]
  %target_region = getelementptr inbounds nuw [0 x [13 x float]], ptr %concatenate.27, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %src_addr = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg0.1, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %13 = load float, ptr %src_addr, align 4, !invariant.load !1, !noalias !3
  store float %13, ptr %target_region, align 4, !alias.scope !3
  %src_addr1 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg1.2, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %14 = getelementptr i8, ptr %target_region, i64 4
  %15 = load float, ptr %src_addr1, align 4, !invariant.load !1, !noalias !3
  store float %15, ptr %14, align 4, !alias.scope !3
  %src_addr2 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg2.3, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %16 = getelementptr i8, ptr %target_region, i64 8
  %17 = load float, ptr %src_addr2, align 4, !invariant.load !1, !noalias !3
  store float %17, ptr %16, align 4, !alias.scope !3
  %src_addr3 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg3.4, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %18 = getelementptr i8, ptr %target_region, i64 12
  %19 = load float, ptr %src_addr3, align 4, !invariant.load !1, !noalias !3
  store float %19, ptr %18, align 4, !alias.scope !3
  %src_addr4 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg4.5, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %20 = getelementptr i8, ptr %target_region, i64 16
  %21 = load float, ptr %src_addr4, align 4, !invariant.load !1, !noalias !3
  store float %21, ptr %20, align 4, !alias.scope !3
  %src_addr5 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg5.6, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %22 = getelementptr i8, ptr %target_region, i64 20
  %23 = load float, ptr %src_addr5, align 4, !invariant.load !1, !noalias !3
  store float %23, ptr %22, align 4, !alias.scope !3
  %src_addr6 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg6.7, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %24 = getelementptr i8, ptr %target_region, i64 24
  %25 = load float, ptr %src_addr6, align 4, !invariant.load !1, !noalias !3
  store float %25, ptr %24, align 4, !alias.scope !3
  %src_addr7 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg7.8, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %26 = getelementptr i8, ptr %target_region, i64 28
  %27 = load float, ptr %src_addr7, align 4, !invariant.load !1, !noalias !3
  store float %27, ptr %26, align 4, !alias.scope !3
  %src_addr8 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg8.9, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %28 = getelementptr i8, ptr %target_region, i64 32
  %29 = load float, ptr %src_addr8, align 4, !invariant.load !1, !noalias !3
  store float %29, ptr %28, align 4, !alias.scope !3
  %src_addr9 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg9.10, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %30 = getelementptr i8, ptr %target_region, i64 36
  %31 = load float, ptr %src_addr9, align 4, !invariant.load !1, !noalias !3
  store float %31, ptr %30, align 4, !alias.scope !3
  %src_addr10 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg10.11, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %32 = getelementptr i8, ptr %target_region, i64 40
  %33 = load float, ptr %src_addr10, align 4, !invariant.load !1, !noalias !3
  store float %33, ptr %32, align 4, !alias.scope !3
  %src_addr11 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg11.12, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %34 = getelementptr i8, ptr %target_region, i64 44
  %35 = load float, ptr %src_addr11, align 4, !invariant.load !1, !noalias !3
  store float %35, ptr %34, align 4, !alias.scope !3
  %src_addr12 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg12.13, i64 0, i64 %concatenate.27.invar_address.concat.0.014, i64 0
  %36 = getelementptr i8, ptr %target_region, i64 48
  %37 = load float, ptr %src_addr12, align 4, !invariant.load !1, !noalias !3
  store float %37, ptr %36, align 4, !alias.scope !3
  %invar.inc = add nuw nsw i64 %concatenate.27.invar_address.concat.0.014, 1
  %exitcond.not = icmp eq i64 %invar.inc, %bdim_value
  br i1 %exitcond.not, label %concatenate.27.loop_exit.concat.0, label %concatenate.27.loop_body.concat.0

concatenate.27.loop_exit.concat.0:                ; preds = %concatenate.27.loop_body.concat.0, %entry
  ret void
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:0, offset:0, size:832}", !5}
!5 = !{!"XLA global AA domain"}
