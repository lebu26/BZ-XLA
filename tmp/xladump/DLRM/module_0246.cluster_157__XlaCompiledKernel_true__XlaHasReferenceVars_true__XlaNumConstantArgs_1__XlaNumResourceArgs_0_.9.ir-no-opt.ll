; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: uwtable
define void @cluster_157__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_1__XlaNumResourceArgs_0_.9(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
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

gather.5.elemental_loop.loop_header.dim.0:        ; preds = %gather.5.elemental_loop.loop_body.dim.0, %entry
  %gather.5.elemental_loop.indvar.dim.0 = load i64, ptr %gather.5.elemental_loop.invar_address.dim.0, align 4
  %3 = icmp uge i64 %gather.5.elemental_loop.indvar.dim.0, %bdim_value
  br i1 %3, label %gather.5.elemental_loop.loop_exit.dim.0, label %gather.5.elemental_loop.loop_body.dim.0

gather.5.elemental_loop.loop_body.dim.0:          ; preds = %gather.5.elemental_loop.loop_header.dim.0
  %4 = getelementptr inbounds [0 x i64], ptr %arg1.2, i64 0, i64 %gather.5.elemental_loop.indvar.dim.0
  %5 = load i64, ptr %4, align 4, !invariant.load !1, !noalias !3
  %6 = icmp sge i64 0, %5
  %7 = select i1 %6, i64 0, i64 %5
  %8 = icmp sle i64 15, %7
  %9 = select i1 %8, i64 15, i64 %7
  %10 = add i64 0, %9
  %11 = getelementptr inbounds [0 x i64], ptr %arg0.1, i64 0, i64 %10
  %12 = load i64, ptr %11, align 4, !invariant.load !1, !noalias !3
  %13 = getelementptr inbounds [0 x i64], ptr %gather.5, i64 0, i64 %gather.5.elemental_loop.indvar.dim.0
  store i64 %12, ptr %13, align 4, !alias.scope !3
  %invar.inc = add nuw nsw i64 %gather.5.elemental_loop.indvar.dim.0, 1
  store i64 %invar.inc, ptr %gather.5.elemental_loop.invar_address.dim.0, align 4
  br label %gather.5.elemental_loop.loop_header.dim.0

gather.5.elemental_loop.loop_exit.dim.0:          ; preds = %gather.5.elemental_loop.loop_header.dim.0
  br label %return
}

attributes #0 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:0, offset:0, size:128}", !5}
!5 = !{!"XLA global AA domain"}
