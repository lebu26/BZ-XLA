; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_171__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_1__XlaNumResourceArgs_0_.9(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 16
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !align !2
  %gather.5 = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !align !2
  switch i64 %bdim_value, label %vector.ph [
    i64 0, label %gather.5.elemental_loop.loop_exit.dim.0
    i64 1, label %gather.5.elemental_loop.loop_body.dim.0.preheader
  ]

vector.ph:                                        ; preds = %entry
  %n.vec = and i64 %bdim_value, -2
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %2 = or disjoint i64 %index, 1
  %3 = getelementptr inbounds nuw [0 x i64], ptr %arg1.2, i64 0, i64 %index
  %4 = getelementptr inbounds nuw [0 x i64], ptr %arg1.2, i64 0, i64 %2
  %5 = load i64, ptr %3, align 16, !invariant.load !1, !noalias !3
  %6 = load i64, ptr %4, align 8, !invariant.load !1, !noalias !3
  %7 = tail call i64 @llvm.smax.i64(i64 %5, i64 0)
  %8 = tail call i64 @llvm.smax.i64(i64 %6, i64 0)
  %9 = tail call i64 @llvm.umin.i64(i64 %7, i64 15)
  %10 = tail call i64 @llvm.umin.i64(i64 %8, i64 15)
  %11 = getelementptr inbounds nuw [0 x i64], ptr %arg0.1, i64 0, i64 %9
  %12 = getelementptr inbounds nuw [0 x i64], ptr %arg0.1, i64 0, i64 %10
  %13 = load i64, ptr %11, align 8, !invariant.load !1, !noalias !3
  %14 = load i64, ptr %12, align 8, !invariant.load !1, !noalias !3
  %15 = getelementptr inbounds nuw [0 x i64], ptr %gather.5, i64 0, i64 %index
  %16 = getelementptr inbounds nuw [0 x i64], ptr %gather.5, i64 0, i64 %2
  store i64 %13, ptr %15, align 16, !alias.scope !3
  store i64 %14, ptr %16, align 8, !alias.scope !3
  %index.next = add nuw i64 %index, 2
  %17 = icmp eq i64 %index.next, %n.vec
  br i1 %17, label %middle.block, label %vector.body, !llvm.loop !6

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %bdim_value, %n.vec
  br i1 %cmp.n, label %gather.5.elemental_loop.loop_exit.dim.0, label %gather.5.elemental_loop.loop_body.dim.0.preheader

gather.5.elemental_loop.loop_body.dim.0.preheader: ; preds = %entry, %middle.block
  %gather.5.elemental_loop.invar_address.dim.0.02.ph = phi i64 [ 0, %entry ], [ %n.vec, %middle.block ]
  br label %gather.5.elemental_loop.loop_body.dim.0

gather.5.elemental_loop.loop_body.dim.0:          ; preds = %gather.5.elemental_loop.loop_body.dim.0.preheader, %gather.5.elemental_loop.loop_body.dim.0
  %gather.5.elemental_loop.invar_address.dim.0.02 = phi i64 [ %invar.inc, %gather.5.elemental_loop.loop_body.dim.0 ], [ %gather.5.elemental_loop.invar_address.dim.0.02.ph, %gather.5.elemental_loop.loop_body.dim.0.preheader ]
  %18 = getelementptr inbounds nuw [0 x i64], ptr %arg1.2, i64 0, i64 %gather.5.elemental_loop.invar_address.dim.0.02
  %19 = load i64, ptr %18, align 8, !invariant.load !1, !noalias !3
  %20 = tail call i64 @llvm.smax.i64(i64 %19, i64 0)
  %21 = tail call i64 @llvm.umin.i64(i64 %20, i64 15)
  %22 = getelementptr inbounds nuw [0 x i64], ptr %arg0.1, i64 0, i64 %21
  %23 = load i64, ptr %22, align 8, !invariant.load !1, !noalias !3
  %24 = getelementptr inbounds nuw [0 x i64], ptr %gather.5, i64 0, i64 %gather.5.elemental_loop.invar_address.dim.0.02
  store i64 %23, ptr %24, align 8, !alias.scope !3
  %invar.inc = add nuw nsw i64 %gather.5.elemental_loop.invar_address.dim.0.02, 1
  %exitcond.not = icmp eq i64 %invar.inc, %bdim_value
  br i1 %exitcond.not, label %gather.5.elemental_loop.loop_exit.dim.0, label %gather.5.elemental_loop.loop_body.dim.0, !llvm.loop !9

gather.5.elemental_loop.loop_exit.dim.0:          ; preds = %gather.5.elemental_loop.loop_body.dim.0, %middle.block, %entry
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
!4 = !{!"buffer: {index:0, offset:0, size:128}", !5}
!5 = !{!"XLA global AA domain"}
!6 = distinct !{!6, !7, !8}
!7 = !{!"llvm.loop.isvectorized", i32 1}
!8 = !{!"llvm.loop.unroll.runtime.disable"}
!9 = distinct !{!9, !7}
