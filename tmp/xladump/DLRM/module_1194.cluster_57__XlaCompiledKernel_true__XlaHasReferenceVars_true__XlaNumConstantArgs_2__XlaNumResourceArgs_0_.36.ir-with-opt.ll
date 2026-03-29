; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_57__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_2__XlaNumResourceArgs_0_.36(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 16
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !align !3
  %broadcast_select_fusion = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !align !2
  %.not3.not = icmp eq i64 %bdim_value, 0
  br i1 %.not3.not, label %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.0, label %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1.preheader

broadcast_select_fusion.kLoop_fusion.loop_header.dim.1.preheader: ; preds = %entry, %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1
  %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04 = phi i64 [ %invar.inc, %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1 ], [ 0, %entry ]
  %2 = getelementptr inbounds nuw [0 x [1 x i8]], ptr %arg1.2, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 0
  %3 = load i8, ptr %2, align 1, !invariant.load !1, !noalias !4
  %.fr5 = freeze i8 %3
  %4 = trunc i8 %.fr5 to i1
  br i1 %4, label %broadcast_select_fusion.kLoop_fusion.loop_body.dim.1.us.preheader, label %broadcast_select_fusion.kLoop_fusion.loop_body.dim.1.preheader

broadcast_select_fusion.kLoop_fusion.loop_body.dim.1.preheader: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1.preheader
  %5 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 0
  %6 = load float, ptr %5, align 64, !invariant.load !1, !noalias !4
  %7 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 0
  store float %6, ptr %7, align 64, !alias.scope !4
  %8 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 1
  %9 = load float, ptr %8, align 4, !invariant.load !1, !noalias !4
  %10 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 1
  store float %9, ptr %10, align 4, !alias.scope !4
  %11 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 2
  %12 = load float, ptr %11, align 8, !invariant.load !1, !noalias !4
  %13 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 2
  store float %12, ptr %13, align 8, !alias.scope !4
  %14 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 3
  %15 = load float, ptr %14, align 4, !invariant.load !1, !noalias !4
  %16 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 3
  store float %15, ptr %16, align 4, !alias.scope !4
  %17 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 4
  %18 = load float, ptr %17, align 16, !invariant.load !1, !noalias !4
  %19 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 4
  store float %18, ptr %19, align 16, !alias.scope !4
  %20 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 5
  %21 = load float, ptr %20, align 4, !invariant.load !1, !noalias !4
  %22 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 5
  store float %21, ptr %22, align 4, !alias.scope !4
  %23 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 6
  %24 = load float, ptr %23, align 8, !invariant.load !1, !noalias !4
  %25 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 6
  store float %24, ptr %25, align 8, !alias.scope !4
  %26 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 7
  %27 = load float, ptr %26, align 4, !invariant.load !1, !noalias !4
  %28 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 7
  store float %27, ptr %28, align 4, !alias.scope !4
  %29 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 8
  %30 = load float, ptr %29, align 32, !invariant.load !1, !noalias !4
  %31 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 8
  store float %30, ptr %31, align 32, !alias.scope !4
  %32 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 9
  %33 = load float, ptr %32, align 4, !invariant.load !1, !noalias !4
  %34 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 9
  store float %33, ptr %34, align 4, !alias.scope !4
  %35 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 10
  %36 = load float, ptr %35, align 8, !invariant.load !1, !noalias !4
  %37 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 10
  store float %36, ptr %37, align 8, !alias.scope !4
  %38 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 11
  %39 = load float, ptr %38, align 4, !invariant.load !1, !noalias !4
  %40 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 11
  store float %39, ptr %40, align 4, !alias.scope !4
  %41 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 12
  %42 = load float, ptr %41, align 16, !invariant.load !1, !noalias !4
  %43 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 12
  store float %42, ptr %43, align 16, !alias.scope !4
  %44 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 13
  %45 = load float, ptr %44, align 4, !invariant.load !1, !noalias !4
  %46 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 13
  store float %45, ptr %46, align 4, !alias.scope !4
  %47 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 14
  %48 = load float, ptr %47, align 8, !invariant.load !1, !noalias !4
  %49 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 14
  store float %48, ptr %49, align 8, !alias.scope !4
  %50 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 15
  %51 = load float, ptr %50, align 4, !invariant.load !1, !noalias !4
  %52 = getelementptr inbounds nuw [0 x [16 x float]], ptr %broadcast_select_fusion, i64 0, i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, i64 15
  store float %51, ptr %52, align 4, !alias.scope !4
  br label %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1

broadcast_select_fusion.kLoop_fusion.loop_body.dim.1.us.preheader: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1.preheader
  %53 = shl i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, 6
  %scevgep = getelementptr i8, ptr %broadcast_select_fusion, i64 %53
  tail call void @llvm.memset.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %scevgep, i8 0, i64 64, i1 false), !alias.scope !4
  br label %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1

broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_body.dim.1.preheader, %broadcast_select_fusion.kLoop_fusion.loop_body.dim.1.us.preheader
  %invar.inc = add nuw nsw i64 %broadcast_select_fusion.kLoop_fusion.invar_address.dim.0.04, 1
  %exitcond.not = icmp eq i64 %invar.inc, %bdim_value
  br i1 %exitcond.not, label %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.0, label %broadcast_select_fusion.kLoop_fusion.loop_header.dim.1.preheader, !llvm.loop !7

broadcast_select_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %broadcast_select_fusion.kLoop_fusion.loop_exit.dim.1, %entry
  ret void
}

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: write)
declare void @llvm.memset.p0.i64(ptr writeonly captures(none), i8, i64, i1 immarg) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { nocallback nofree nounwind willreturn memory(argmem: write) }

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
