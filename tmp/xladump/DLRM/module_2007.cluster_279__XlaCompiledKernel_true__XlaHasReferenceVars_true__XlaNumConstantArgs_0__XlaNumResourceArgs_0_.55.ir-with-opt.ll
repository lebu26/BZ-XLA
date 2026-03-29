; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_279__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.55(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 24
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !dereferenceable !3, !align !2
  %2 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 16
  %arg2.3 = load ptr, ptr %2, align 8, !invariant.load !1, !dereferenceable !3, !align !2
  %custom-call = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !dereferenceable !4, !align !2
  store i64 %bdim_value, ptr %custom-call, align 64
  %3 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 88
  %broadcast_divide_fusion = load ptr, ptr %3, align 8, !invariant.load !1, !dereferenceable !5, !align !2
  %.not20.not = icmp eq i64 %bdim_value, 0
  %4 = trunc i64 %bdim_value to i32
  %5 = sitofp i32 %4 to float
  br i1 %.not20.not, label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0.preheader.thread, label %reduce.1.inner.loop_header.reduction_dim.0.preheader.us.preheader

reduce.1.inner.loop_header.reduction_dim.0.preheader.us.preheader: ; preds = %entry
  %min.iters.check = icmp eq i64 %bdim_value, 1
  %n.vec = and i64 %bdim_value, -2
  %cmp.n = icmp eq i64 %bdim_value, %n.vec
  br label %reduce.1.inner.loop_header.reduction_dim.0.preheader.us

reduce.1.inner.loop_header.reduction_dim.0.preheader.us: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.preheader.us.preheader, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us
  %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us = phi i64 [ %invar.inc.us, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us ], [ 0, %reduce.1.inner.loop_header.reduction_dim.0.preheader.us.preheader ]
  br i1 %min.iters.check, label %reduce.1.inner.loop_body.reduction_dim.0.us.preheader, label %vector.body

vector.body:                                      ; preds = %reduce.1.inner.loop_header.reduction_dim.0.preheader.us, %vector.body
  %index = phi i64 [ %index.next, %vector.body ], [ 0, %reduce.1.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi = phi float [ %11, %vector.body ], [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi49 = phi float [ %12, %vector.body ], [ -0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.preheader.us ]
  %6 = or disjoint i64 %index, 1
  %7 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %index, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %8 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %6, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %9 = load float, ptr %7, align 4, !invariant.load !1, !noalias !6
  %10 = load float, ptr %8, align 4, !invariant.load !1, !noalias !6
  %11 = fadd reassoc float %vec.phi, %9
  %12 = fadd reassoc float %vec.phi49, %10
  %index.next = add nuw i64 %index, 2
  %13 = icmp eq i64 %index.next, %n.vec
  br i1 %13, label %middle.block, label %vector.body, !llvm.loop !12

middle.block:                                     ; preds = %vector.body
  %bin.rdx = fadd reassoc float %12, %11
  br i1 %cmp.n, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.preheader.us, %middle.block
  %accumulator_0.022.us.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.preheader.us ], [ %bin.rdx, %middle.block ]
  %reduce.1.inner.invar_address.reduction_dim.0.021.us.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.preheader.us ], [ %n.vec, %middle.block ]
  %14 = sub i64 %bdim_value, %reduce.1.inner.invar_address.reduction_dim.0.021.us.ph
  %xtraiter = and i64 %14, 3
  %lcmp.mod.not = icmp eq i64 %xtraiter, 0
  br i1 %lcmp.mod.not, label %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.1.inner.loop_body.reduction_dim.0.us.prol

reduce.1.inner.loop_body.reduction_dim.0.us.prol: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.prol
  %accumulator_0.022.us.prol = phi float [ %add.131.i.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ], [ %accumulator_0.022.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.021.us.prol = phi i64 [ %invar.inc1.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ], [ %reduce.1.inner.invar_address.reduction_dim.0.021.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ]
  %prol.iter = phi i64 [ %prol.iter.next, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ], [ 0, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ]
  %15 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us.prol, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %16 = load float, ptr %15, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.prol = fadd reassoc float %accumulator_0.022.us.prol, %16
  %invar.inc1.us.prol = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.1.inner.loop_body.reduction_dim.0.us.prol, !llvm.loop !15

reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader
  %add.131.i.us.lcssa85.unr = phi float [ poison, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.131.i.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ]
  %accumulator_0.022.us.unr = phi float [ %accumulator_0.022.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.131.i.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ]
  %reduce.1.inner.invar_address.reduction_dim.0.021.us.unr = phi i64 [ %reduce.1.inner.invar_address.reduction_dim.0.021.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %invar.inc1.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ]
  %17 = sub i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us.ph, %bdim_value
  %18 = icmp ugt i64 %17, -4
  br i1 %18, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us

reduce.1.inner.loop_body.reduction_dim.0.us:      ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.1.inner.loop_body.reduction_dim.0.us
  %accumulator_0.022.us = phi float [ %add.131.i.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us ], [ %accumulator_0.022.us.unr, %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %reduce.1.inner.invar_address.reduction_dim.0.021.us = phi i64 [ %invar.inc1.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us ], [ %reduce.1.inner.invar_address.reduction_dim.0.021.us.unr, %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %19 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %20 = load float, ptr %19, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us = fadd reassoc float %accumulator_0.022.us, %20
  %invar.inc1.us = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 1
  %21 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %22 = load float, ptr %21, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.1 = fadd reassoc float %add.131.i.us, %22
  %invar.inc1.us.1 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 2
  %23 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us.1, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %24 = load float, ptr %23, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.2 = fadd reassoc float %add.131.i.us.1, %24
  %invar.inc1.us.2 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 3
  %25 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us.2, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %26 = load float, ptr %25, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.3 = fadd reassoc float %add.131.i.us.2, %26
  %invar.inc1.us.3 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 4
  %exitcond.not.3 = icmp eq i64 %invar.inc1.us.3, %bdim_value
  br i1 %exitcond.not.3, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us, !llvm.loop !17

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.1.inner.loop_body.reduction_dim.0.us, %middle.block
  %add.131.i.us.lcssa = phi float [ %bin.rdx, %middle.block ], [ %add.131.i.us.lcssa85.unr, %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit ], [ %add.131.i.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us ]
  %divide.1.us = fdiv float %add.131.i.us.lcssa, %5
  %27 = getelementptr inbounds nuw [64 x float], ptr %broadcast_divide_fusion, i64 0, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  store float %divide.1.us, ptr %27, align 4, !alias.scope !18, !noalias !19
  %invar.inc.us = add nuw nsw i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us, 1
  %exitcond35 = icmp eq i64 %invar.inc.us, 64
  br i1 %exitcond35, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, label %reduce.1.inner.loop_header.reduction_dim.0.preheader.us

reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us
  %add_rsqrt_fusion = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 256
  %min.iters.check51 = icmp eq i64 %bdim_value, 1
  %n.vec54 = and i64 %bdim_value, -2
  %cmp.n62 = icmp eq i64 %bdim_value, %n.vec54
  br label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

reduce.0.inner.loop_header.reduction_dim.0.preheader.us: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us
  %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us = phi i64 [ %invar.inc3.us, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader ]
  %28 = getelementptr inbounds nuw [64 x float], ptr %broadcast_divide_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %29 = load float, ptr %28, align 4, !alias.scope !18, !noalias !19
  br i1 %min.iters.check51, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, label %vector.body55

vector.body55:                                    ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us, %vector.body55
  %index56 = phi i64 [ %index.next59, %vector.body55 ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi57 = phi float [ %39, %vector.body55 ], [ 0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi58 = phi float [ %40, %vector.body55 ], [ -0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %30 = or disjoint i64 %index56, 1
  %31 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %index56, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %32 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %30, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %33 = load float, ptr %31, align 4, !invariant.load !1, !noalias !6
  %34 = load float, ptr %32, align 4, !invariant.load !1, !noalias !6
  %35 = fsub float %33, %29
  %36 = fsub float %34, %29
  %37 = fmul float %35, %35
  %38 = fmul float %36, %36
  %39 = fadd reassoc float %vec.phi57, %37
  %40 = fadd reassoc float %vec.phi58, %38
  %index.next59 = add nuw i64 %index56, 2
  %41 = icmp eq i64 %index.next59, %n.vec54
  br i1 %41, label %middle.block60, label %vector.body55, !llvm.loop !20

middle.block60:                                   ; preds = %vector.body55
  %bin.rdx61 = fadd reassoc float %40, %39
  br i1 %cmp.n62, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader

reduce.0.inner.loop_body.reduction_dim.0.us.preheader: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us, %middle.block60
  %accumulator_04.026.us.ph = phi float [ 0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %bin.rdx61, %middle.block60 ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph = phi i64 [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %n.vec54, %middle.block60 ]
  %42 = sub i64 %bdim_value, %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph
  %xtraiter86 = and i64 %42, 3
  %lcmp.mod87.not = icmp eq i64 %xtraiter86, 0
  br i1 %lcmp.mod87.not, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol

reduce.0.inner.loop_body.reduction_dim.0.us.prol: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, %reduce.0.inner.loop_body.reduction_dim.0.us.prol
  %accumulator_04.026.us.prol = phi float [ %add.311.i.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ %accumulator_04.026.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol = phi i64 [ %invar.inc5.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %prol.iter88 = phi i64 [ %prol.iter88.next, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ 0, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %43 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %44 = load float, ptr %43, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.prol = fsub float %44, %29
  %multiply.3.us.prol = fmul float %subtract.1.us.prol, %subtract.1.us.prol
  %add.311.i.us.prol = fadd reassoc float %accumulator_04.026.us.prol, %multiply.3.us.prol
  %invar.inc5.us.prol = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol, 1
  %prol.iter88.next = add i64 %prol.iter88, 1
  %prol.iter88.cmp.not = icmp eq i64 %prol.iter88.next, %xtraiter86
  br i1 %prol.iter88.cmp.not, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol, !llvm.loop !21

reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader
  %add.311.i.us.lcssa82.unr = phi float [ poison, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.311.i.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ]
  %accumulator_04.026.us.unr = phi float [ %accumulator_04.026.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.311.i.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.unr = phi i64 [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ], [ %invar.inc5.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ]
  %45 = sub i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %bdim_value
  %46 = icmp ugt i64 %45, -4
  br i1 %46, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us

reduce.0.inner.loop_body.reduction_dim.0.us:      ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.0.inner.loop_body.reduction_dim.0.us
  %accumulator_04.026.us = phi float [ %add.311.i.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %accumulator_04.026.us.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us = phi i64 [ %invar.inc5.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %47 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %48 = load float, ptr %47, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us = fsub float %48, %29
  %multiply.3.us = fmul float %subtract.1.us, %subtract.1.us
  %add.311.i.us = fadd reassoc float %accumulator_04.026.us, %multiply.3.us
  %invar.inc5.us = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 1
  %49 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %50 = load float, ptr %49, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.1 = fsub float %50, %29
  %multiply.3.us.1 = fmul float %subtract.1.us.1, %subtract.1.us.1
  %add.311.i.us.1 = fadd reassoc float %add.311.i.us, %multiply.3.us.1
  %invar.inc5.us.1 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 2
  %51 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us.1, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %52 = load float, ptr %51, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.2 = fsub float %52, %29
  %multiply.3.us.2 = fmul float %subtract.1.us.2, %subtract.1.us.2
  %add.311.i.us.2 = fadd reassoc float %add.311.i.us.1, %multiply.3.us.2
  %invar.inc5.us.2 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 3
  %53 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us.2, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %54 = load float, ptr %53, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.3 = fsub float %54, %29
  %multiply.3.us.3 = fmul float %subtract.1.us.3, %subtract.1.us.3
  %add.311.i.us.3 = fadd reassoc float %add.311.i.us.2, %multiply.3.us.3
  %invar.inc5.us.3 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 4
  %exitcond37.not.3 = icmp eq i64 %invar.inc5.us.3, %bdim_value
  br i1 %exitcond37.not.3, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us, !llvm.loop !22

reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.0.inner.loop_body.reduction_dim.0.us, %middle.block60
  %add.311.i.us.lcssa = phi float [ %bin.rdx61, %middle.block60 ], [ %add.311.i.us.lcssa82.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ], [ %add.311.i.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ]
  %divide.0.us = fdiv float %add.311.i.us.lcssa, %5
  %add.1.us = fadd float %divide.0.us, 0x3F50624DE0000000
  %55 = tail call float @llvm.sqrt.f32(float %add.1.us)
  %56 = fdiv float 1.000000e+00, %55
  %57 = getelementptr inbounds nuw [64 x float], ptr %add_rsqrt_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  store float %56, ptr %57, align 4, !alias.scope !23, !noalias !24
  %invar.inc3.us = add nuw nsw i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us, 1
  %exitcond38 = icmp eq i64 %invar.inc3.us, 64
  br i1 %exitcond38, label %vector.ph66.preheader, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

vector.ph66.preheader:                            ; preds = %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us
  %58 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 272
  %wide.load70 = load <4 x float>, ptr %add_rsqrt_fusion, align 64, !alias.scope !23, !noalias !24
  %wide.load71 = load <4 x float>, ptr %58, align 16, !alias.scope !23, !noalias !24
  %59 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 16
  %wide.load72 = load <4 x float>, ptr %arg1.2, align 64, !invariant.load !1, !noalias !25
  %wide.load73 = load <4 x float>, ptr %59, align 16, !invariant.load !1, !noalias !25
  %60 = fmul <4 x float> %wide.load70, %wide.load72
  %61 = fmul <4 x float> %wide.load71, %wide.load73
  %62 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 16
  %wide.load74 = load <4 x float>, ptr %arg2.3, align 64, !invariant.load !1, !noalias !25
  %wide.load75 = load <4 x float>, ptr %62, align 16, !invariant.load !1, !noalias !25
  %63 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 16
  %wide.load76 = load <4 x float>, ptr %broadcast_divide_fusion, align 64, !alias.scope !18, !noalias !19
  %wide.load77 = load <4 x float>, ptr %63, align 16, !alias.scope !18, !noalias !19
  %64 = fmul <4 x float> %60, %wide.load76
  %65 = fmul <4 x float> %61, %wide.load77
  %66 = fsub <4 x float> %wide.load74, %64
  %67 = fsub <4 x float> %wide.load75, %65
  %68 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 288
  %69 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 304
  %wide.load70.1 = load <4 x float>, ptr %68, align 32, !alias.scope !23, !noalias !24
  %wide.load71.1 = load <4 x float>, ptr %69, align 16, !alias.scope !23, !noalias !24
  %70 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 32
  %71 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 48
  %wide.load72.1 = load <4 x float>, ptr %70, align 32, !invariant.load !1, !noalias !25
  %wide.load73.1 = load <4 x float>, ptr %71, align 16, !invariant.load !1, !noalias !25
  %72 = fmul <4 x float> %wide.load70.1, %wide.load72.1
  %73 = fmul <4 x float> %wide.load71.1, %wide.load73.1
  %74 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 32
  %75 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 48
  %wide.load74.1 = load <4 x float>, ptr %74, align 32, !invariant.load !1, !noalias !25
  %wide.load75.1 = load <4 x float>, ptr %75, align 16, !invariant.load !1, !noalias !25
  %76 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 32
  %77 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 48
  %wide.load76.1 = load <4 x float>, ptr %76, align 32, !alias.scope !18, !noalias !19
  %wide.load77.1 = load <4 x float>, ptr %77, align 16, !alias.scope !18, !noalias !19
  %78 = fmul <4 x float> %72, %wide.load76.1
  %79 = fmul <4 x float> %73, %wide.load77.1
  %80 = fsub <4 x float> %wide.load74.1, %78
  %81 = fsub <4 x float> %wide.load75.1, %79
  %82 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 320
  %83 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 336
  %wide.load70.2 = load <4 x float>, ptr %82, align 64, !alias.scope !23, !noalias !24
  %wide.load71.2 = load <4 x float>, ptr %83, align 16, !alias.scope !23, !noalias !24
  %84 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 64
  %85 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 80
  %wide.load72.2 = load <4 x float>, ptr %84, align 64, !invariant.load !1, !noalias !25
  %wide.load73.2 = load <4 x float>, ptr %85, align 16, !invariant.load !1, !noalias !25
  %86 = fmul <4 x float> %wide.load70.2, %wide.load72.2
  %87 = fmul <4 x float> %wide.load71.2, %wide.load73.2
  %88 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 64
  %89 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 80
  %wide.load74.2 = load <4 x float>, ptr %88, align 64, !invariant.load !1, !noalias !25
  %wide.load75.2 = load <4 x float>, ptr %89, align 16, !invariant.load !1, !noalias !25
  %90 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 64
  %91 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 80
  %wide.load76.2 = load <4 x float>, ptr %90, align 64, !alias.scope !18, !noalias !19
  %wide.load77.2 = load <4 x float>, ptr %91, align 16, !alias.scope !18, !noalias !19
  %92 = fmul <4 x float> %86, %wide.load76.2
  %93 = fmul <4 x float> %87, %wide.load77.2
  %94 = fsub <4 x float> %wide.load74.2, %92
  %95 = fsub <4 x float> %wide.load75.2, %93
  %96 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 352
  %97 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 368
  %wide.load70.3 = load <4 x float>, ptr %96, align 32, !alias.scope !23, !noalias !24
  %wide.load71.3 = load <4 x float>, ptr %97, align 16, !alias.scope !23, !noalias !24
  %98 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 96
  %99 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 112
  %wide.load72.3 = load <4 x float>, ptr %98, align 32, !invariant.load !1, !noalias !25
  %wide.load73.3 = load <4 x float>, ptr %99, align 16, !invariant.load !1, !noalias !25
  %100 = fmul <4 x float> %wide.load70.3, %wide.load72.3
  %101 = fmul <4 x float> %wide.load71.3, %wide.load73.3
  %102 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 96
  %103 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 112
  %wide.load74.3 = load <4 x float>, ptr %102, align 32, !invariant.load !1, !noalias !25
  %wide.load75.3 = load <4 x float>, ptr %103, align 16, !invariant.load !1, !noalias !25
  %104 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 96
  %105 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 112
  %wide.load76.3 = load <4 x float>, ptr %104, align 32, !alias.scope !18, !noalias !19
  %wide.load77.3 = load <4 x float>, ptr %105, align 16, !alias.scope !18, !noalias !19
  %106 = fmul <4 x float> %100, %wide.load76.3
  %107 = fmul <4 x float> %101, %wide.load77.3
  %108 = fsub <4 x float> %wide.load74.3, %106
  %109 = fsub <4 x float> %wide.load75.3, %107
  %110 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 384
  %111 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 400
  %wide.load70.4 = load <4 x float>, ptr %110, align 64, !alias.scope !23, !noalias !24
  %wide.load71.4 = load <4 x float>, ptr %111, align 16, !alias.scope !23, !noalias !24
  %112 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 128
  %113 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 144
  %wide.load72.4 = load <4 x float>, ptr %112, align 64, !invariant.load !1, !noalias !25
  %wide.load73.4 = load <4 x float>, ptr %113, align 16, !invariant.load !1, !noalias !25
  %114 = fmul <4 x float> %wide.load70.4, %wide.load72.4
  %115 = fmul <4 x float> %wide.load71.4, %wide.load73.4
  %116 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 128
  %117 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 144
  %wide.load74.4 = load <4 x float>, ptr %116, align 64, !invariant.load !1, !noalias !25
  %wide.load75.4 = load <4 x float>, ptr %117, align 16, !invariant.load !1, !noalias !25
  %118 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 128
  %119 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 144
  %wide.load76.4 = load <4 x float>, ptr %118, align 64, !alias.scope !18, !noalias !19
  %wide.load77.4 = load <4 x float>, ptr %119, align 16, !alias.scope !18, !noalias !19
  %120 = fmul <4 x float> %114, %wide.load76.4
  %121 = fmul <4 x float> %115, %wide.load77.4
  %122 = fsub <4 x float> %wide.load74.4, %120
  %123 = fsub <4 x float> %wide.load75.4, %121
  %124 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 416
  %125 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 432
  %wide.load70.5 = load <4 x float>, ptr %124, align 32, !alias.scope !23, !noalias !24
  %wide.load71.5 = load <4 x float>, ptr %125, align 16, !alias.scope !23, !noalias !24
  %126 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 160
  %127 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 176
  %wide.load72.5 = load <4 x float>, ptr %126, align 32, !invariant.load !1, !noalias !25
  %wide.load73.5 = load <4 x float>, ptr %127, align 16, !invariant.load !1, !noalias !25
  %128 = fmul <4 x float> %wide.load70.5, %wide.load72.5
  %129 = fmul <4 x float> %wide.load71.5, %wide.load73.5
  %130 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 160
  %131 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 176
  %wide.load74.5 = load <4 x float>, ptr %130, align 32, !invariant.load !1, !noalias !25
  %wide.load75.5 = load <4 x float>, ptr %131, align 16, !invariant.load !1, !noalias !25
  %132 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 160
  %133 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 176
  %wide.load76.5 = load <4 x float>, ptr %132, align 32, !alias.scope !18, !noalias !19
  %wide.load77.5 = load <4 x float>, ptr %133, align 16, !alias.scope !18, !noalias !19
  %134 = fmul <4 x float> %128, %wide.load76.5
  %135 = fmul <4 x float> %129, %wide.load77.5
  %136 = fsub <4 x float> %wide.load74.5, %134
  %137 = fsub <4 x float> %wide.load75.5, %135
  %138 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 448
  %139 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 464
  %wide.load70.6 = load <4 x float>, ptr %138, align 64, !alias.scope !23, !noalias !24
  %wide.load71.6 = load <4 x float>, ptr %139, align 16, !alias.scope !23, !noalias !24
  %140 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 192
  %141 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 208
  %wide.load72.6 = load <4 x float>, ptr %140, align 64, !invariant.load !1, !noalias !25
  %wide.load73.6 = load <4 x float>, ptr %141, align 16, !invariant.load !1, !noalias !25
  %142 = fmul <4 x float> %wide.load70.6, %wide.load72.6
  %143 = fmul <4 x float> %wide.load71.6, %wide.load73.6
  %144 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 192
  %145 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 208
  %wide.load74.6 = load <4 x float>, ptr %144, align 64, !invariant.load !1, !noalias !25
  %wide.load75.6 = load <4 x float>, ptr %145, align 16, !invariant.load !1, !noalias !25
  %146 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 192
  %147 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 208
  %wide.load76.6 = load <4 x float>, ptr %146, align 64, !alias.scope !18, !noalias !19
  %wide.load77.6 = load <4 x float>, ptr %147, align 16, !alias.scope !18, !noalias !19
  %148 = fmul <4 x float> %142, %wide.load76.6
  %149 = fmul <4 x float> %143, %wide.load77.6
  %150 = fsub <4 x float> %wide.load74.6, %148
  %151 = fsub <4 x float> %wide.load75.6, %149
  %152 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 480
  %153 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 496
  %wide.load70.7 = load <4 x float>, ptr %152, align 32, !alias.scope !23, !noalias !24
  %wide.load71.7 = load <4 x float>, ptr %153, align 16, !alias.scope !23, !noalias !24
  %154 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 224
  %155 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 240
  %wide.load72.7 = load <4 x float>, ptr %154, align 32, !invariant.load !1, !noalias !25
  %wide.load73.7 = load <4 x float>, ptr %155, align 16, !invariant.load !1, !noalias !25
  %156 = fmul <4 x float> %wide.load70.7, %wide.load72.7
  %157 = fmul <4 x float> %wide.load71.7, %wide.load73.7
  %158 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 224
  %159 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 240
  %wide.load74.7 = load <4 x float>, ptr %158, align 32, !invariant.load !1, !noalias !25
  %wide.load75.7 = load <4 x float>, ptr %159, align 16, !invariant.load !1, !noalias !25
  %160 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 224
  %161 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 240
  %wide.load76.7 = load <4 x float>, ptr %160, align 32, !alias.scope !18, !noalias !19
  %wide.load77.7 = load <4 x float>, ptr %161, align 16, !alias.scope !18, !noalias !19
  %162 = fmul <4 x float> %156, %wide.load76.7
  %163 = fmul <4 x float> %157, %wide.load77.7
  %164 = fsub <4 x float> %wide.load74.7, %162
  %165 = fsub <4 x float> %wide.load75.7, %163
  br label %vector.ph66

broadcast_add_fusion.kLoop_fusion.loop_header.dim.0.preheader.thread: ; preds = %entry
  %divide.1 = fdiv float 0.000000e+00, %5
  store float %divide.1, ptr %broadcast_divide_fusion, align 64, !alias.scope !18, !noalias !19
  %166 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4
  store float %divide.1, ptr %166, align 4, !alias.scope !18, !noalias !19
  %167 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 8
  store float %divide.1, ptr %167, align 8, !alias.scope !18, !noalias !19
  %168 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 12
  store float %divide.1, ptr %168, align 4, !alias.scope !18, !noalias !19
  %169 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 16
  store float %divide.1, ptr %169, align 16, !alias.scope !18, !noalias !19
  %170 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 20
  store float %divide.1, ptr %170, align 4, !alias.scope !18, !noalias !19
  %171 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 24
  store float %divide.1, ptr %171, align 8, !alias.scope !18, !noalias !19
  %172 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 28
  store float %divide.1, ptr %172, align 4, !alias.scope !18, !noalias !19
  %173 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 32
  store float %divide.1, ptr %173, align 32, !alias.scope !18, !noalias !19
  %174 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 36
  store float %divide.1, ptr %174, align 4, !alias.scope !18, !noalias !19
  %175 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 40
  store float %divide.1, ptr %175, align 8, !alias.scope !18, !noalias !19
  %176 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 44
  store float %divide.1, ptr %176, align 4, !alias.scope !18, !noalias !19
  %177 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 48
  store float %divide.1, ptr %177, align 16, !alias.scope !18, !noalias !19
  %178 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 52
  store float %divide.1, ptr %178, align 4, !alias.scope !18, !noalias !19
  %179 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 56
  store float %divide.1, ptr %179, align 8, !alias.scope !18, !noalias !19
  %180 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 60
  store float %divide.1, ptr %180, align 4, !alias.scope !18, !noalias !19
  %181 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 64
  store float %divide.1, ptr %181, align 64, !alias.scope !18, !noalias !19
  %182 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 68
  store float %divide.1, ptr %182, align 4, !alias.scope !18, !noalias !19
  %183 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 72
  store float %divide.1, ptr %183, align 8, !alias.scope !18, !noalias !19
  %184 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 76
  store float %divide.1, ptr %184, align 4, !alias.scope !18, !noalias !19
  %185 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 80
  store float %divide.1, ptr %185, align 16, !alias.scope !18, !noalias !19
  %186 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 84
  store float %divide.1, ptr %186, align 4, !alias.scope !18, !noalias !19
  %187 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 88
  store float %divide.1, ptr %187, align 8, !alias.scope !18, !noalias !19
  %188 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 92
  store float %divide.1, ptr %188, align 4, !alias.scope !18, !noalias !19
  %189 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 96
  store float %divide.1, ptr %189, align 32, !alias.scope !18, !noalias !19
  %190 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 100
  store float %divide.1, ptr %190, align 4, !alias.scope !18, !noalias !19
  %191 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 104
  store float %divide.1, ptr %191, align 8, !alias.scope !18, !noalias !19
  %192 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 108
  store float %divide.1, ptr %192, align 4, !alias.scope !18, !noalias !19
  %193 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 112
  store float %divide.1, ptr %193, align 16, !alias.scope !18, !noalias !19
  %194 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 116
  store float %divide.1, ptr %194, align 4, !alias.scope !18, !noalias !19
  %195 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 120
  store float %divide.1, ptr %195, align 8, !alias.scope !18, !noalias !19
  %196 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 124
  store float %divide.1, ptr %196, align 4, !alias.scope !18, !noalias !19
  %197 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 128
  store float %divide.1, ptr %197, align 64, !alias.scope !18, !noalias !19
  %198 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 132
  store float %divide.1, ptr %198, align 4, !alias.scope !18, !noalias !19
  %199 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 136
  store float %divide.1, ptr %199, align 8, !alias.scope !18, !noalias !19
  %200 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 140
  store float %divide.1, ptr %200, align 4, !alias.scope !18, !noalias !19
  %201 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 144
  store float %divide.1, ptr %201, align 16, !alias.scope !18, !noalias !19
  %202 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 148
  store float %divide.1, ptr %202, align 4, !alias.scope !18, !noalias !19
  %203 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 152
  store float %divide.1, ptr %203, align 8, !alias.scope !18, !noalias !19
  %204 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 156
  store float %divide.1, ptr %204, align 4, !alias.scope !18, !noalias !19
  %205 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 160
  store float %divide.1, ptr %205, align 32, !alias.scope !18, !noalias !19
  %206 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 164
  store float %divide.1, ptr %206, align 4, !alias.scope !18, !noalias !19
  %207 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 168
  store float %divide.1, ptr %207, align 8, !alias.scope !18, !noalias !19
  %208 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 172
  store float %divide.1, ptr %208, align 4, !alias.scope !18, !noalias !19
  %209 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 176
  store float %divide.1, ptr %209, align 16, !alias.scope !18, !noalias !19
  %210 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 180
  store float %divide.1, ptr %210, align 4, !alias.scope !18, !noalias !19
  %211 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 184
  store float %divide.1, ptr %211, align 8, !alias.scope !18, !noalias !19
  %212 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 188
  store float %divide.1, ptr %212, align 4, !alias.scope !18, !noalias !19
  %213 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 192
  store float %divide.1, ptr %213, align 64, !alias.scope !18, !noalias !19
  %214 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 196
  store float %divide.1, ptr %214, align 4, !alias.scope !18, !noalias !19
  %215 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 200
  store float %divide.1, ptr %215, align 8, !alias.scope !18, !noalias !19
  %216 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 204
  store float %divide.1, ptr %216, align 4, !alias.scope !18, !noalias !19
  %217 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 208
  store float %divide.1, ptr %217, align 16, !alias.scope !18, !noalias !19
  %218 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 212
  store float %divide.1, ptr %218, align 4, !alias.scope !18, !noalias !19
  %219 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 216
  store float %divide.1, ptr %219, align 8, !alias.scope !18, !noalias !19
  %220 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 220
  store float %divide.1, ptr %220, align 4, !alias.scope !18, !noalias !19
  %221 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 224
  store float %divide.1, ptr %221, align 32, !alias.scope !18, !noalias !19
  %222 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 228
  store float %divide.1, ptr %222, align 4, !alias.scope !18, !noalias !19
  %223 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 232
  store float %divide.1, ptr %223, align 8, !alias.scope !18, !noalias !19
  %224 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 236
  store float %divide.1, ptr %224, align 4, !alias.scope !18, !noalias !19
  %225 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 240
  store float %divide.1, ptr %225, align 16, !alias.scope !18, !noalias !19
  %226 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 244
  store float %divide.1, ptr %226, align 4, !alias.scope !18, !noalias !19
  %227 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 248
  store float %divide.1, ptr %227, align 8, !alias.scope !18, !noalias !19
  %228 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 252
  store float %divide.1, ptr %228, align 4, !alias.scope !18, !noalias !19
  %.pre = load i32, ptr %custom-call, align 64, !alias.scope !26, !noalias !27
  %.pre42 = sitofp i32 %.pre to float
  %add_rsqrt_fusion44 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 256
  %divide.0 = fdiv float 0.000000e+00, %.pre42
  %add.1 = fadd float %divide.0, 0x3F50624DE0000000
  %229 = tail call float @llvm.sqrt.f32(float %add.1)
  %230 = fdiv float 1.000000e+00, %229
  store float %230, ptr %add_rsqrt_fusion44, align 64, !alias.scope !23, !noalias !24
  %231 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 260
  store float %230, ptr %231, align 4, !alias.scope !23, !noalias !24
  %232 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 264
  store float %230, ptr %232, align 8, !alias.scope !23, !noalias !24
  %233 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 268
  store float %230, ptr %233, align 4, !alias.scope !23, !noalias !24
  %234 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 272
  store float %230, ptr %234, align 16, !alias.scope !23, !noalias !24
  %235 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 276
  store float %230, ptr %235, align 4, !alias.scope !23, !noalias !24
  %236 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 280
  store float %230, ptr %236, align 8, !alias.scope !23, !noalias !24
  %237 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 284
  store float %230, ptr %237, align 4, !alias.scope !23, !noalias !24
  %238 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 288
  store float %230, ptr %238, align 32, !alias.scope !23, !noalias !24
  %239 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 292
  store float %230, ptr %239, align 4, !alias.scope !23, !noalias !24
  %240 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 296
  store float %230, ptr %240, align 8, !alias.scope !23, !noalias !24
  %241 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 300
  store float %230, ptr %241, align 4, !alias.scope !23, !noalias !24
  %242 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 304
  store float %230, ptr %242, align 16, !alias.scope !23, !noalias !24
  %243 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 308
  store float %230, ptr %243, align 4, !alias.scope !23, !noalias !24
  %244 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 312
  store float %230, ptr %244, align 8, !alias.scope !23, !noalias !24
  %245 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 316
  store float %230, ptr %245, align 4, !alias.scope !23, !noalias !24
  %246 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 320
  store float %230, ptr %246, align 64, !alias.scope !23, !noalias !24
  %247 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 324
  store float %230, ptr %247, align 4, !alias.scope !23, !noalias !24
  %248 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 328
  store float %230, ptr %248, align 8, !alias.scope !23, !noalias !24
  %249 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 332
  store float %230, ptr %249, align 4, !alias.scope !23, !noalias !24
  %250 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 336
  store float %230, ptr %250, align 16, !alias.scope !23, !noalias !24
  %251 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 340
  store float %230, ptr %251, align 4, !alias.scope !23, !noalias !24
  %252 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 344
  store float %230, ptr %252, align 8, !alias.scope !23, !noalias !24
  %253 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 348
  store float %230, ptr %253, align 4, !alias.scope !23, !noalias !24
  %254 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 352
  store float %230, ptr %254, align 32, !alias.scope !23, !noalias !24
  %255 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 356
  store float %230, ptr %255, align 4, !alias.scope !23, !noalias !24
  %256 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 360
  store float %230, ptr %256, align 8, !alias.scope !23, !noalias !24
  %257 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 364
  store float %230, ptr %257, align 4, !alias.scope !23, !noalias !24
  %258 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 368
  store float %230, ptr %258, align 16, !alias.scope !23, !noalias !24
  %259 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 372
  store float %230, ptr %259, align 4, !alias.scope !23, !noalias !24
  %260 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 376
  store float %230, ptr %260, align 8, !alias.scope !23, !noalias !24
  %261 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 380
  store float %230, ptr %261, align 4, !alias.scope !23, !noalias !24
  %262 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 384
  store float %230, ptr %262, align 64, !alias.scope !23, !noalias !24
  %263 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 388
  store float %230, ptr %263, align 4, !alias.scope !23, !noalias !24
  %264 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 392
  store float %230, ptr %264, align 8, !alias.scope !23, !noalias !24
  %265 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 396
  store float %230, ptr %265, align 4, !alias.scope !23, !noalias !24
  %266 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 400
  store float %230, ptr %266, align 16, !alias.scope !23, !noalias !24
  %267 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 404
  store float %230, ptr %267, align 4, !alias.scope !23, !noalias !24
  %268 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 408
  store float %230, ptr %268, align 8, !alias.scope !23, !noalias !24
  %269 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 412
  store float %230, ptr %269, align 4, !alias.scope !23, !noalias !24
  %270 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 416
  store float %230, ptr %270, align 32, !alias.scope !23, !noalias !24
  %271 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 420
  store float %230, ptr %271, align 4, !alias.scope !23, !noalias !24
  %272 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 424
  store float %230, ptr %272, align 8, !alias.scope !23, !noalias !24
  %273 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 428
  store float %230, ptr %273, align 4, !alias.scope !23, !noalias !24
  %274 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 432
  store float %230, ptr %274, align 16, !alias.scope !23, !noalias !24
  %275 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 436
  store float %230, ptr %275, align 4, !alias.scope !23, !noalias !24
  %276 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 440
  store float %230, ptr %276, align 8, !alias.scope !23, !noalias !24
  %277 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 444
  store float %230, ptr %277, align 4, !alias.scope !23, !noalias !24
  %278 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 448
  store float %230, ptr %278, align 64, !alias.scope !23, !noalias !24
  %279 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 452
  store float %230, ptr %279, align 4, !alias.scope !23, !noalias !24
  %280 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 456
  store float %230, ptr %280, align 8, !alias.scope !23, !noalias !24
  %281 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 460
  store float %230, ptr %281, align 4, !alias.scope !23, !noalias !24
  %282 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 464
  store float %230, ptr %282, align 16, !alias.scope !23, !noalias !24
  %283 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 468
  store float %230, ptr %283, align 4, !alias.scope !23, !noalias !24
  %284 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 472
  store float %230, ptr %284, align 8, !alias.scope !23, !noalias !24
  %285 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 476
  store float %230, ptr %285, align 4, !alias.scope !23, !noalias !24
  %286 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 480
  store float %230, ptr %286, align 32, !alias.scope !23, !noalias !24
  %287 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 484
  store float %230, ptr %287, align 4, !alias.scope !23, !noalias !24
  %288 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 488
  store float %230, ptr %288, align 8, !alias.scope !23, !noalias !24
  %289 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 492
  store float %230, ptr %289, align 4, !alias.scope !23, !noalias !24
  %290 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 496
  store float %230, ptr %290, align 16, !alias.scope !23, !noalias !24
  %291 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 500
  store float %230, ptr %291, align 4, !alias.scope !23, !noalias !24
  %292 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 504
  store float %230, ptr %292, align 8, !alias.scope !23, !noalias !24
  %293 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 508
  store float %230, ptr %293, align 4, !alias.scope !23, !noalias !24
  br label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0

vector.ph66:                                      ; preds = %vector.ph66.preheader, %vector.ph66
  %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032 = phi i64 [ %invar.inc10, %vector.ph66 ], [ 0, %vector.ph66.preheader ]
  %294 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 0
  %295 = getelementptr inbounds nuw i8, ptr %294, i64 16
  %wide.load = load <4 x float>, ptr %294, align 64, !invariant.load !1, !noalias !6
  %wide.load69 = load <4 x float>, ptr %295, align 16, !invariant.load !1, !noalias !6
  %296 = fmul <4 x float> %wide.load, %60
  %297 = fmul <4 x float> %wide.load69, %61
  %298 = fadd <4 x float> %296, %66
  %299 = fadd <4 x float> %297, %67
  %300 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 0
  %301 = getelementptr inbounds nuw i8, ptr %300, i64 16
  store <4 x float> %298, ptr %300, align 64, !alias.scope !29, !noalias !30
  store <4 x float> %299, ptr %301, align 16, !alias.scope !29, !noalias !30
  %302 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 8
  %303 = getelementptr inbounds nuw i8, ptr %302, i64 16
  %wide.load.1 = load <4 x float>, ptr %302, align 32, !invariant.load !1, !noalias !6
  %wide.load69.1 = load <4 x float>, ptr %303, align 16, !invariant.load !1, !noalias !6
  %304 = fmul <4 x float> %wide.load.1, %72
  %305 = fmul <4 x float> %wide.load69.1, %73
  %306 = fadd <4 x float> %304, %80
  %307 = fadd <4 x float> %305, %81
  %308 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 8
  %309 = getelementptr inbounds nuw i8, ptr %308, i64 16
  store <4 x float> %306, ptr %308, align 32, !alias.scope !29, !noalias !30
  store <4 x float> %307, ptr %309, align 16, !alias.scope !29, !noalias !30
  %310 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 16
  %311 = getelementptr inbounds nuw i8, ptr %310, i64 16
  %wide.load.2 = load <4 x float>, ptr %310, align 64, !invariant.load !1, !noalias !6
  %wide.load69.2 = load <4 x float>, ptr %311, align 16, !invariant.load !1, !noalias !6
  %312 = fmul <4 x float> %wide.load.2, %86
  %313 = fmul <4 x float> %wide.load69.2, %87
  %314 = fadd <4 x float> %312, %94
  %315 = fadd <4 x float> %313, %95
  %316 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 16
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 16
  store <4 x float> %314, ptr %316, align 64, !alias.scope !29, !noalias !30
  store <4 x float> %315, ptr %317, align 16, !alias.scope !29, !noalias !30
  %318 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 24
  %319 = getelementptr inbounds nuw i8, ptr %318, i64 16
  %wide.load.3 = load <4 x float>, ptr %318, align 32, !invariant.load !1, !noalias !6
  %wide.load69.3 = load <4 x float>, ptr %319, align 16, !invariant.load !1, !noalias !6
  %320 = fmul <4 x float> %wide.load.3, %100
  %321 = fmul <4 x float> %wide.load69.3, %101
  %322 = fadd <4 x float> %320, %108
  %323 = fadd <4 x float> %321, %109
  %324 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 24
  %325 = getelementptr inbounds nuw i8, ptr %324, i64 16
  store <4 x float> %322, ptr %324, align 32, !alias.scope !29, !noalias !30
  store <4 x float> %323, ptr %325, align 16, !alias.scope !29, !noalias !30
  %326 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 32
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %wide.load.4 = load <4 x float>, ptr %326, align 64, !invariant.load !1, !noalias !6
  %wide.load69.4 = load <4 x float>, ptr %327, align 16, !invariant.load !1, !noalias !6
  %328 = fmul <4 x float> %wide.load.4, %114
  %329 = fmul <4 x float> %wide.load69.4, %115
  %330 = fadd <4 x float> %328, %122
  %331 = fadd <4 x float> %329, %123
  %332 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 32
  %333 = getelementptr inbounds nuw i8, ptr %332, i64 16
  store <4 x float> %330, ptr %332, align 64, !alias.scope !29, !noalias !30
  store <4 x float> %331, ptr %333, align 16, !alias.scope !29, !noalias !30
  %334 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 40
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 16
  %wide.load.5 = load <4 x float>, ptr %334, align 32, !invariant.load !1, !noalias !6
  %wide.load69.5 = load <4 x float>, ptr %335, align 16, !invariant.load !1, !noalias !6
  %336 = fmul <4 x float> %wide.load.5, %128
  %337 = fmul <4 x float> %wide.load69.5, %129
  %338 = fadd <4 x float> %336, %136
  %339 = fadd <4 x float> %337, %137
  %340 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 40
  %341 = getelementptr inbounds nuw i8, ptr %340, i64 16
  store <4 x float> %338, ptr %340, align 32, !alias.scope !29, !noalias !30
  store <4 x float> %339, ptr %341, align 16, !alias.scope !29, !noalias !30
  %342 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 48
  %343 = getelementptr inbounds nuw i8, ptr %342, i64 16
  %wide.load.6 = load <4 x float>, ptr %342, align 64, !invariant.load !1, !noalias !6
  %wide.load69.6 = load <4 x float>, ptr %343, align 16, !invariant.load !1, !noalias !6
  %344 = fmul <4 x float> %wide.load.6, %142
  %345 = fmul <4 x float> %wide.load69.6, %143
  %346 = fadd <4 x float> %344, %150
  %347 = fadd <4 x float> %345, %151
  %348 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 48
  %349 = getelementptr inbounds nuw i8, ptr %348, i64 16
  store <4 x float> %346, ptr %348, align 64, !alias.scope !29, !noalias !30
  store <4 x float> %347, ptr %349, align 16, !alias.scope !29, !noalias !30
  %350 = getelementptr inbounds nuw [0 x [64 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 56
  %351 = getelementptr inbounds nuw i8, ptr %350, i64 16
  %wide.load.7 = load <4 x float>, ptr %350, align 32, !invariant.load !1, !noalias !6
  %wide.load69.7 = load <4 x float>, ptr %351, align 16, !invariant.load !1, !noalias !6
  %352 = fmul <4 x float> %wide.load.7, %156
  %353 = fmul <4 x float> %wide.load69.7, %157
  %354 = fadd <4 x float> %352, %164
  %355 = fadd <4 x float> %353, %165
  %356 = getelementptr inbounds nuw [0 x [64 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 56
  %357 = getelementptr inbounds nuw i8, ptr %356, i64 16
  store <4 x float> %354, ptr %356, align 32, !alias.scope !29, !noalias !30
  store <4 x float> %355, ptr %357, align 16, !alias.scope !29, !noalias !30
  %invar.inc10 = add nuw nsw i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, 1
  %exitcond41.not = icmp eq i64 %invar.inc10, %bdim_value
  br i1 %exitcond41.not, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0, label %vector.ph66, !llvm.loop !31

broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %vector.ph66, %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0.preheader.thread
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{i64 256}
!4 = !{i64 4096}
!5 = !{i64 512}
!6 = !{!7, !9, !10, !11}
!7 = !{!"buffer: {index:0, offset:0, size:4}", !8}
!8 = !{!"XLA global AA domain"}
!9 = !{!"buffer: {index:0, offset:0, size:4096}", !8}
!10 = !{!"buffer: {index:11, offset:0, size:256}", !8}
!11 = !{!"buffer: {index:11, offset:256, size:256}", !8}
!12 = distinct !{!12, !13, !14}
!13 = !{!"llvm.loop.isvectorized", i32 1}
!14 = !{!"llvm.loop.unroll.runtime.disable"}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
!17 = distinct !{!17, !13}
!18 = !{!10}
!19 = !{!7, !9, !11}
!20 = distinct !{!20, !13, !14}
!21 = distinct !{!21, !16}
!22 = distinct !{!22, !13}
!23 = !{!11}
!24 = !{!7, !9, !10}
!25 = !{!9, !10, !11}
!26 = !{!7}
!27 = !{!28, !10, !11}
!28 = !{!"buffer: {index:4, offset:0, size:4}", !8}
!29 = !{!9}
!30 = !{!10, !11}
!31 = distinct !{!31, !16}
