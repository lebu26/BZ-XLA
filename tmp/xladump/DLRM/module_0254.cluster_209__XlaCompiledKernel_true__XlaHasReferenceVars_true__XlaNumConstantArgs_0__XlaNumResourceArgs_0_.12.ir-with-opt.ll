; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_209__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.12(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %arg0.1 = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !align !2
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %slice_bitcast_fusion = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %.not1.not = icmp eq i64 %bdim_value, 0
  br i1 %.not1.not, label %slice_bitcast_fusion.kLoop_fusion.loop_exit.dim.0, label %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader

slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader: ; preds = %entry
  %min.iters.check = icmp ult i64 %bdim_value, 5
  br i1 %min.iters.check, label %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader5, label %vector.ph

vector.ph:                                        ; preds = %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader
  %n.mod.vf = and i64 %bdim_value, 3
  %1 = icmp eq i64 %n.mod.vf, 0
  %2 = select i1 %1, i64 4, i64 %n.mod.vf
  %n.vec = sub i64 %bdim_value, %2
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %3 = or disjoint i64 %index, 2
  %4 = getelementptr inbounds nuw [0 x [2 x i64]], ptr %arg0.1, i64 0, i64 %index, i64 0
  %5 = getelementptr inbounds nuw [0 x [2 x i64]], ptr %arg0.1, i64 0, i64 %3, i64 0
  %wide.vec = load <4 x i64>, ptr %4, align 64, !invariant.load !1, !noalias !3
  %strided.vec = shufflevector <4 x i64> %wide.vec, <4 x i64> poison, <2 x i32> <i32 0, i32 2>
  %wide.vec3 = load <4 x i64>, ptr %5, align 32, !invariant.load !1, !noalias !3
  %strided.vec4 = shufflevector <4 x i64> %wide.vec3, <4 x i64> poison, <2 x i32> <i32 0, i32 2>
  %6 = getelementptr inbounds nuw [0 x i64], ptr %slice_bitcast_fusion, i64 0, i64 %index
  %7 = getelementptr inbounds nuw i8, ptr %6, i64 16
  store <2 x i64> %strided.vec, ptr %6, align 32, !alias.scope !3
  store <2 x i64> %strided.vec4, ptr %7, align 16, !alias.scope !3
  %index.next = add nuw i64 %index, 4
  %8 = icmp eq i64 %index.next, %n.vec
  br i1 %8, label %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader5, label %vector.body, !llvm.loop !6

slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader5: ; preds = %vector.body, %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader
  %slice_bitcast_fusion.kLoop_fusion.invar_address.dim.0.02.ph = phi i64 [ 0, %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader ], [ %n.vec, %vector.body ]
  br label %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0

slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0: ; preds = %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader5, %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0
  %slice_bitcast_fusion.kLoop_fusion.invar_address.dim.0.02 = phi i64 [ %invar.inc, %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0 ], [ %slice_bitcast_fusion.kLoop_fusion.invar_address.dim.0.02.ph, %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0.preheader5 ]
  %9 = getelementptr inbounds nuw [0 x [2 x i64]], ptr %arg0.1, i64 0, i64 %slice_bitcast_fusion.kLoop_fusion.invar_address.dim.0.02, i64 0
  %10 = load i64, ptr %9, align 16, !invariant.load !1, !noalias !3
  %11 = getelementptr inbounds nuw [0 x i64], ptr %slice_bitcast_fusion, i64 0, i64 %slice_bitcast_fusion.kLoop_fusion.invar_address.dim.0.02
  store i64 %10, ptr %11, align 8, !alias.scope !3
  %invar.inc = add nuw nsw i64 %slice_bitcast_fusion.kLoop_fusion.invar_address.dim.0.02, 1
  %exitcond.not = icmp eq i64 %invar.inc, %bdim_value
  br i1 %exitcond.not, label %slice_bitcast_fusion.kLoop_fusion.loop_exit.dim.0, label %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0, !llvm.loop !9

slice_bitcast_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %slice_bitcast_fusion.kLoop_fusion.loop_body.dim.0, %entry
  ret void
}

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:1, offset:0, size:128}", !5}
!5 = !{!"XLA global AA domain"}
!6 = distinct !{!6, !7, !8}
!7 = !{!"llvm.loop.isvectorized", i32 1}
!8 = !{!"llvm.loop.unroll.runtime.disable"}
!9 = distinct !{!9, !8, !7}
