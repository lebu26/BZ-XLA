; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

@0 = private unnamed_addr constant [4 x i8] zeroinitializer

; Function Attrs: uwtable
define void @cluster_84__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_2__XlaNumResourceArgs_0_.36(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %broadcast_select_fusion.kLoop_fusion.invar_address.dim.1 = alloca i64, align 8
  %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0 = alloca i64, align 8
  %bdim_ptr_i8 = getelementptr inbounds i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds ptr, ptr %buffer_table, i64 1
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds ptr, ptr %buffer_table, i64 2
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !align !3
  %2 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %broadcast_select_fusion = load ptr, ptr %2, align 8, !invariant.load !1, !align !2
  store i64 0, ptr %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_select_fusion.kLoop_fusion.loop_header.dim.0

return:                                           ; preds = %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.0
  ret void

broadcast_select_fusion.kLoop_fusion.loop_header.dim.0: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1, %entry
  %broadcast_select_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %3 = icmp uge i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.0, %bdim_value
  br i1 %3, label %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.0, label %broadcast_select_fusion.kLoop_fusion.loop_body.dim.0

broadcast_select_fusion.kLoop_fusion.loop_body.dim.0: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_header.dim.0
  store i64 0, ptr %broadcast_select_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1

broadcast_select_fusion.kLoop_fusion.loop_header.dim.1: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_body.dim.1, %broadcast_select_fusion.kLoop_fusion.loop_body.dim.0
  %broadcast_select_fusion.kLoop_fusion.indvar.dim.1 = load i64, ptr %broadcast_select_fusion.kLoop_fusion.invar_address.dim.1, align 4
  %4 = icmp uge i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.1, 16
  br i1 %4, label %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1, label %broadcast_select_fusion.kLoop_fusion.loop_body.dim.1

broadcast_select_fusion.kLoop_fusion.loop_body.dim.1: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1
  %5 = getelementptr inbounds [0 x [1 x i8]], ptr %arg1.2, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.0, i64 0
  %6 = load i8, ptr %5, align 1, !invariant.load !1, !noalias !4
  %constant.0 = load float, ptr @0, align 4
  %7 = getelementptr inbounds [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.0, i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.1
  %8 = load float, ptr %7, align 4, !invariant.load !1, !noalias !4
  %9 = trunc i8 %6 to i1
  %10 = select i1 %9, float %constant.0, float %8
  %11 = getelementptr inbounds [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.0, i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.1
  store float %10, ptr %11, align 4, !alias.scope !4
  %invar.inc1 = add nuw nsw i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.1, 1
  store i64 %invar.inc1, ptr %broadcast_select_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1

broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %broadcast_select_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc, ptr %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_select_fusion.kLoop_fusion.loop_header.dim.0, !llvm.loop !7

broadcast_select_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_header.dim.0
  br label %return
}

attributes #0 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{i64 16}
!4 = !{!5}
!5 = !{!"buffer: {index:0, offset:0, size:1024}", !6}
!6 = !{!"XLA global AA domain"}
!7 = distinct !{!7, !8}
!8 = !{!"llvm.loop.unroll.disable"}
