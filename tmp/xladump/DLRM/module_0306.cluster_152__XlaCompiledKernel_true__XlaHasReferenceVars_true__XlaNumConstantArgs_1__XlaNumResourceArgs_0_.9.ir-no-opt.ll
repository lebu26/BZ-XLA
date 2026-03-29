; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: uwtable
define void @cluster_152__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_1__XlaNumResourceArgs_0_.9(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %gather.5.elemental_loop.invar_address.dim.1 = alloca i64, align 8
  %gather.5.elemental_loop.invar_address.dim.0 = alloca i64, align 8
  %bdim_ptr_i8 = getelementptr inbounds i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds ptr, ptr %buffer_table, i64 1
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds ptr, ptr %buffer_table, i64 2
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !align !2
  %2 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %gather.5 = load ptr, ptr %2, align 8, !invariant.load !1, !align !2
  store i64 0, ptr %gather.5.elemental_loop.invar_address.dim.0, align 4
  br label %gather.5.elemental_loop.loop_header.dim.0

return:                                           ; preds = %gather.5.elemental_loop.loop_exit.dim.0
  ret void

gather.5.elemental_loop.loop_header.dim.0:        ; preds = %gather.5.elemental_loop.loop_exit.dim.1, %entry
  %gather.5.elemental_loop.indvar.dim.0 = load i64, ptr %gather.5.elemental_loop.invar_address.dim.0, align 4
  %3 = icmp uge i64 %gather.5.elemental_loop.indvar.dim.0, %bdim_value
  br i1 %3, label %gather.5.elemental_loop.loop_exit.dim.0, label %gather.5.elemental_loop.loop_body.dim.0

gather.5.elemental_loop.loop_body.dim.0:          ; preds = %gather.5.elemental_loop.loop_header.dim.0
  store i64 0, ptr %gather.5.elemental_loop.invar_address.dim.1, align 4
  br label %gather.5.elemental_loop.loop_header.dim.1

gather.5.elemental_loop.loop_header.dim.1:        ; preds = %gather.5.elemental_loop.loop_body.dim.1, %gather.5.elemental_loop.loop_body.dim.0
  %gather.5.elemental_loop.indvar.dim.1 = load i64, ptr %gather.5.elemental_loop.invar_address.dim.1, align 4
  %4 = icmp uge i64 %gather.5.elemental_loop.indvar.dim.1, 2
  br i1 %4, label %gather.5.elemental_loop.loop_exit.dim.1, label %gather.5.elemental_loop.loop_body.dim.1

gather.5.elemental_loop.loop_body.dim.1:          ; preds = %gather.5.elemental_loop.loop_header.dim.1
  %5 = getelementptr inbounds [0 x i64], ptr %arg1.2, i64 0, i64 %gather.5.elemental_loop.indvar.dim.0
  %6 = load i64, ptr %5, align 4, !invariant.load !1, !noalias !3
  %7 = icmp sge i64 0, %6
  %8 = select i1 %7, i64 0, i64 %6
  %9 = icmp sle i64 15, %8
  %10 = select i1 %9, i64 15, i64 %8
  %11 = add i64 0, %10
  %12 = getelementptr inbounds [0 x [2 x i64]], ptr %arg0.1, i64 0, i64 %11, i64 %gather.5.elemental_loop.indvar.dim.1
  %13 = load i64, ptr %12, align 4, !invariant.load !1, !noalias !3
  %14 = getelementptr inbounds [0 x [2 x i64]], ptr %gather.5, i64 0, i64 %gather.5.elemental_loop.indvar.dim.0, i64 %gather.5.elemental_loop.indvar.dim.1
  store i64 %13, ptr %14, align 4, !alias.scope !3
  %invar.inc1 = add nuw nsw i64 %gather.5.elemental_loop.indvar.dim.1, 1
  store i64 %invar.inc1, ptr %gather.5.elemental_loop.invar_address.dim.1, align 4
  br label %gather.5.elemental_loop.loop_header.dim.1

gather.5.elemental_loop.loop_exit.dim.1:          ; preds = %gather.5.elemental_loop.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %gather.5.elemental_loop.indvar.dim.0, 1
  store i64 %invar.inc, ptr %gather.5.elemental_loop.invar_address.dim.0, align 4
  br label %gather.5.elemental_loop.loop_header.dim.0, !llvm.loop !6

gather.5.elemental_loop.loop_exit.dim.0:          ; preds = %gather.5.elemental_loop.loop_header.dim.0
  br label %return
}

attributes #0 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:0, offset:0, size:256}", !5}
!5 = !{!"XLA global AA domain"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.unroll.disable"}
