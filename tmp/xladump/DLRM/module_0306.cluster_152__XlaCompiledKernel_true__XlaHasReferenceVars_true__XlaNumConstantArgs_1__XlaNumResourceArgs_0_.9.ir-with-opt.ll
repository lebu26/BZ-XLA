; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_152__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_1__XlaNumResourceArgs_0_.9(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 16
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !align !2
  %gather.5 = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !align !2
  %.not3.not = icmp eq i64 %bdim_value, 0
  br i1 %.not3.not, label %gather.5.elemental_loop.loop_exit.dim.0, label %gather.5.elemental_loop.loop_header.dim.1.preheader

gather.5.elemental_loop.loop_header.dim.1.preheader: ; preds = %entry, %gather.5.elemental_loop.loop_header.dim.1.preheader
  %gather.5.elemental_loop.invar_address.dim.0.04 = phi i64 [ %invar.inc, %gather.5.elemental_loop.loop_header.dim.1.preheader ], [ 0, %entry ]
  %2 = getelementptr inbounds nuw [0 x i64], ptr %arg1.2, i64 0, i64 %gather.5.elemental_loop.invar_address.dim.0.04
  %3 = load i64, ptr %2, align 8, !invariant.load !1, !noalias !3
  %4 = tail call i64 @llvm.smax.i64(i64 %3, i64 0)
  %5 = tail call i64 @llvm.umin.i64(i64 %4, i64 15)
  %6 = getelementptr inbounds nuw [0 x [2 x i64]], ptr %arg0.1, i64 0, i64 %5, i64 0
  %7 = load i64, ptr %6, align 16, !invariant.load !1, !noalias !3
  %8 = getelementptr inbounds nuw [0 x [2 x i64]], ptr %gather.5, i64 0, i64 %gather.5.elemental_loop.invar_address.dim.0.04, i64 0
  store i64 %7, ptr %8, align 16, !alias.scope !3
  %9 = getelementptr inbounds nuw [0 x [2 x i64]], ptr %arg0.1, i64 0, i64 %5, i64 1
  %10 = load i64, ptr %9, align 8, !invariant.load !1, !noalias !3
  %11 = getelementptr inbounds nuw [0 x [2 x i64]], ptr %gather.5, i64 0, i64 %gather.5.elemental_loop.invar_address.dim.0.04, i64 1
  store i64 %10, ptr %11, align 8, !alias.scope !3
  %invar.inc = add nuw nsw i64 %gather.5.elemental_loop.invar_address.dim.0.04, 1
  %exitcond.not = icmp eq i64 %invar.inc, %bdim_value
  br i1 %exitcond.not, label %gather.5.elemental_loop.loop_exit.dim.0, label %gather.5.elemental_loop.loop_header.dim.1.preheader, !llvm.loop !6

gather.5.elemental_loop.loop_exit.dim.0:          ; preds = %gather.5.elemental_loop.loop_header.dim.1.preheader, %entry
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.smax.i64(i64, i64) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare i64 @llvm.umin.i64(i64, i64) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:0, offset:0, size:256}", !5}
!5 = !{!"XLA global AA domain"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.unroll.disable"}
