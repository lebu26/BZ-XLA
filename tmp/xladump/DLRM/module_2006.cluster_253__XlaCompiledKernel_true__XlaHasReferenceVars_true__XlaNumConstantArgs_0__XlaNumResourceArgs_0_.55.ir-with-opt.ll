; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_253__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.55(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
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
  br i1 %.not20.not, label %vector.ph81, label %reduce.1.inner.loop_header.reduction_dim.0.preheader.us.preheader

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
  %vec.phi48 = phi float [ %12, %vector.body ], [ -0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.preheader.us ]
  %6 = or disjoint i64 %index, 1
  %7 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %index, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %8 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %6, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %9 = load float, ptr %7, align 4, !invariant.load !1, !noalias !6
  %10 = load float, ptr %8, align 4, !invariant.load !1, !noalias !6
  %11 = fadd reassoc float %vec.phi, %9
  %12 = fadd reassoc float %vec.phi48, %10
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
  %15 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us.prol, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %16 = load float, ptr %15, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.prol = fadd reassoc float %accumulator_0.022.us.prol, %16
  %invar.inc1.us.prol = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us.prol, 1
  %prol.iter.next = add i64 %prol.iter, 1
  %prol.iter.cmp.not = icmp eq i64 %prol.iter.next, %xtraiter
  br i1 %prol.iter.cmp.not, label %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.1.inner.loop_body.reduction_dim.0.us.prol, !llvm.loop !15

reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader
  %add.131.i.us.lcssa101.unr = phi float [ poison, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.131.i.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ]
  %accumulator_0.022.us.unr = phi float [ %accumulator_0.022.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.131.i.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ]
  %reduce.1.inner.invar_address.reduction_dim.0.021.us.unr = phi i64 [ %reduce.1.inner.invar_address.reduction_dim.0.021.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %invar.inc1.us.prol, %reduce.1.inner.loop_body.reduction_dim.0.us.prol ]
  %17 = sub i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us.ph, %bdim_value
  %18 = icmp ugt i64 %17, -4
  br i1 %18, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us

reduce.1.inner.loop_body.reduction_dim.0.us:      ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.1.inner.loop_body.reduction_dim.0.us
  %accumulator_0.022.us = phi float [ %add.131.i.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us ], [ %accumulator_0.022.us.unr, %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %reduce.1.inner.invar_address.reduction_dim.0.021.us = phi i64 [ %invar.inc1.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us ], [ %reduce.1.inner.invar_address.reduction_dim.0.021.us.unr, %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %19 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %20 = load float, ptr %19, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us = fadd reassoc float %accumulator_0.022.us, %20
  %invar.inc1.us = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 1
  %21 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %22 = load float, ptr %21, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.1 = fadd reassoc float %add.131.i.us, %22
  %invar.inc1.us.1 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 2
  %23 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us.1, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %24 = load float, ptr %23, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.2 = fadd reassoc float %add.131.i.us.1, %24
  %invar.inc1.us.2 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 3
  %25 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us.2, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %26 = load float, ptr %25, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.3 = fadd reassoc float %add.131.i.us.2, %26
  %invar.inc1.us.3 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 4
  %exitcond.not.3 = icmp eq i64 %invar.inc1.us.3, %bdim_value
  br i1 %exitcond.not.3, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us, !llvm.loop !17

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.1.inner.loop_body.reduction_dim.0.us, %middle.block
  %add.131.i.us.lcssa = phi float [ %bin.rdx, %middle.block ], [ %add.131.i.us.lcssa101.unr, %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit ], [ %add.131.i.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us ]
  %divide.1.us = fdiv float %add.131.i.us.lcssa, %5
  %27 = getelementptr inbounds nuw [256 x float], ptr %broadcast_divide_fusion, i64 0, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  store float %divide.1.us, ptr %27, align 4, !alias.scope !18, !noalias !19
  %invar.inc.us = add nuw nsw i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us, 1
  %exitcond35 = icmp eq i64 %invar.inc.us, 256
  br i1 %exitcond35, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, label %reduce.1.inner.loop_header.reduction_dim.0.preheader.us

vector.ph81:                                      ; preds = %entry
  %divide.1 = fdiv float 0.000000e+00, %5
  %broadcast.splatinsert = insertelement <4 x float> poison, float %divide.1, i64 0
  %broadcast.splat = shufflevector <4 x float> %broadcast.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  %28 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 16
  store <4 x float> %broadcast.splat, ptr %broadcast_divide_fusion, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %28, align 16, !alias.scope !18, !noalias !19
  %29 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 32
  %30 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 48
  store <4 x float> %broadcast.splat, ptr %29, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %30, align 16, !alias.scope !18, !noalias !19
  %31 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 64
  %32 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 80
  store <4 x float> %broadcast.splat, ptr %31, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %32, align 16, !alias.scope !18, !noalias !19
  %33 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 96
  %34 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 112
  store <4 x float> %broadcast.splat, ptr %33, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %34, align 16, !alias.scope !18, !noalias !19
  %35 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 128
  %36 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 144
  store <4 x float> %broadcast.splat, ptr %35, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %36, align 16, !alias.scope !18, !noalias !19
  %37 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 160
  %38 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 176
  store <4 x float> %broadcast.splat, ptr %37, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %38, align 16, !alias.scope !18, !noalias !19
  %39 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 192
  %40 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 208
  store <4 x float> %broadcast.splat, ptr %39, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %40, align 16, !alias.scope !18, !noalias !19
  %41 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 224
  %42 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 240
  store <4 x float> %broadcast.splat, ptr %41, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %42, align 16, !alias.scope !18, !noalias !19
  %43 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 256
  %44 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 272
  store <4 x float> %broadcast.splat, ptr %43, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %44, align 16, !alias.scope !18, !noalias !19
  %45 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 288
  %46 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 304
  store <4 x float> %broadcast.splat, ptr %45, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %46, align 16, !alias.scope !18, !noalias !19
  %47 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 320
  %48 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 336
  store <4 x float> %broadcast.splat, ptr %47, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %48, align 16, !alias.scope !18, !noalias !19
  %49 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 352
  %50 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 368
  store <4 x float> %broadcast.splat, ptr %49, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %50, align 16, !alias.scope !18, !noalias !19
  %51 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 384
  %52 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 400
  store <4 x float> %broadcast.splat, ptr %51, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %52, align 16, !alias.scope !18, !noalias !19
  %53 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 416
  %54 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 432
  store <4 x float> %broadcast.splat, ptr %53, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %54, align 16, !alias.scope !18, !noalias !19
  %55 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 448
  %56 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 464
  store <4 x float> %broadcast.splat, ptr %55, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %56, align 16, !alias.scope !18, !noalias !19
  %57 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 480
  %58 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 496
  store <4 x float> %broadcast.splat, ptr %57, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %58, align 16, !alias.scope !18, !noalias !19
  %59 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 512
  %60 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 528
  store <4 x float> %broadcast.splat, ptr %59, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %60, align 16, !alias.scope !18, !noalias !19
  %61 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 544
  %62 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 560
  store <4 x float> %broadcast.splat, ptr %61, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %62, align 16, !alias.scope !18, !noalias !19
  %63 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 576
  %64 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 592
  store <4 x float> %broadcast.splat, ptr %63, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %64, align 16, !alias.scope !18, !noalias !19
  %65 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 608
  %66 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 624
  store <4 x float> %broadcast.splat, ptr %65, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %66, align 16, !alias.scope !18, !noalias !19
  %67 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 640
  %68 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 656
  store <4 x float> %broadcast.splat, ptr %67, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %68, align 16, !alias.scope !18, !noalias !19
  %69 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 672
  %70 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 688
  store <4 x float> %broadcast.splat, ptr %69, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %70, align 16, !alias.scope !18, !noalias !19
  %71 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 704
  %72 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 720
  store <4 x float> %broadcast.splat, ptr %71, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %72, align 16, !alias.scope !18, !noalias !19
  %73 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 736
  %74 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 752
  store <4 x float> %broadcast.splat, ptr %73, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %74, align 16, !alias.scope !18, !noalias !19
  %75 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 768
  %76 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 784
  store <4 x float> %broadcast.splat, ptr %75, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %76, align 16, !alias.scope !18, !noalias !19
  %77 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 800
  %78 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 816
  store <4 x float> %broadcast.splat, ptr %77, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %78, align 16, !alias.scope !18, !noalias !19
  %79 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 832
  %80 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 848
  store <4 x float> %broadcast.splat, ptr %79, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %80, align 16, !alias.scope !18, !noalias !19
  %81 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 864
  %82 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 880
  store <4 x float> %broadcast.splat, ptr %81, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %82, align 16, !alias.scope !18, !noalias !19
  %83 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 896
  %84 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 912
  store <4 x float> %broadcast.splat, ptr %83, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %84, align 16, !alias.scope !18, !noalias !19
  %85 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 928
  %86 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 944
  store <4 x float> %broadcast.splat, ptr %85, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %86, align 16, !alias.scope !18, !noalias !19
  %87 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 960
  %88 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 976
  store <4 x float> %broadcast.splat, ptr %87, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %88, align 16, !alias.scope !18, !noalias !19
  %89 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 992
  %90 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1008
  store <4 x float> %broadcast.splat, ptr %89, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %90, align 16, !alias.scope !18, !noalias !19
  %divide.0 = fdiv float 0.000000e+00, %5
  %add.1 = fadd float %divide.0, 0x3F50624DE0000000
  %91 = tail call float @llvm.sqrt.f32(float %add.1)
  %92 = fdiv float 1.000000e+00, %91
  %broadcast.splatinsert89 = insertelement <4 x float> poison, float %92, i64 0
  %broadcast.splat90 = shufflevector <4 x float> %broadcast.splatinsert89, <4 x float> poison, <4 x i32> zeroinitializer
  %add_rsqrt_fusion42 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1024
  %93 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1040
  store <4 x float> %broadcast.splat90, ptr %add_rsqrt_fusion42, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %93, align 16, !alias.scope !20, !noalias !21
  %94 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1056
  %95 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1072
  store <4 x float> %broadcast.splat90, ptr %94, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %95, align 16, !alias.scope !20, !noalias !21
  %96 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1088
  %97 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1104
  store <4 x float> %broadcast.splat90, ptr %96, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %97, align 16, !alias.scope !20, !noalias !21
  %98 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1120
  %99 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1136
  store <4 x float> %broadcast.splat90, ptr %98, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %99, align 16, !alias.scope !20, !noalias !21
  %100 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1152
  %101 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1168
  store <4 x float> %broadcast.splat90, ptr %100, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %101, align 16, !alias.scope !20, !noalias !21
  %102 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1184
  %103 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1200
  store <4 x float> %broadcast.splat90, ptr %102, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %103, align 16, !alias.scope !20, !noalias !21
  %104 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1216
  %105 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1232
  store <4 x float> %broadcast.splat90, ptr %104, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %105, align 16, !alias.scope !20, !noalias !21
  %106 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1248
  %107 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1264
  store <4 x float> %broadcast.splat90, ptr %106, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %107, align 16, !alias.scope !20, !noalias !21
  %108 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1280
  %109 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1296
  store <4 x float> %broadcast.splat90, ptr %108, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %109, align 16, !alias.scope !20, !noalias !21
  %110 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1312
  %111 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1328
  store <4 x float> %broadcast.splat90, ptr %110, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %111, align 16, !alias.scope !20, !noalias !21
  %112 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1344
  %113 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1360
  store <4 x float> %broadcast.splat90, ptr %112, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %113, align 16, !alias.scope !20, !noalias !21
  %114 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1376
  %115 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1392
  store <4 x float> %broadcast.splat90, ptr %114, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %115, align 16, !alias.scope !20, !noalias !21
  %116 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1408
  %117 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1424
  store <4 x float> %broadcast.splat90, ptr %116, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %117, align 16, !alias.scope !20, !noalias !21
  %118 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1440
  %119 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1456
  store <4 x float> %broadcast.splat90, ptr %118, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %119, align 16, !alias.scope !20, !noalias !21
  %120 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1472
  %121 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1488
  store <4 x float> %broadcast.splat90, ptr %120, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %121, align 16, !alias.scope !20, !noalias !21
  %122 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1504
  %123 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1520
  store <4 x float> %broadcast.splat90, ptr %122, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %123, align 16, !alias.scope !20, !noalias !21
  %124 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1536
  %125 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1552
  store <4 x float> %broadcast.splat90, ptr %124, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %125, align 16, !alias.scope !20, !noalias !21
  %126 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1568
  %127 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1584
  store <4 x float> %broadcast.splat90, ptr %126, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %127, align 16, !alias.scope !20, !noalias !21
  %128 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1600
  %129 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1616
  store <4 x float> %broadcast.splat90, ptr %128, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %129, align 16, !alias.scope !20, !noalias !21
  %130 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1632
  %131 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1648
  store <4 x float> %broadcast.splat90, ptr %130, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %131, align 16, !alias.scope !20, !noalias !21
  %132 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1664
  %133 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1680
  store <4 x float> %broadcast.splat90, ptr %132, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %133, align 16, !alias.scope !20, !noalias !21
  %134 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1696
  %135 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1712
  store <4 x float> %broadcast.splat90, ptr %134, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %135, align 16, !alias.scope !20, !noalias !21
  %136 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1728
  %137 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1744
  store <4 x float> %broadcast.splat90, ptr %136, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %137, align 16, !alias.scope !20, !noalias !21
  %138 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1760
  %139 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1776
  store <4 x float> %broadcast.splat90, ptr %138, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %139, align 16, !alias.scope !20, !noalias !21
  %140 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1792
  %141 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1808
  store <4 x float> %broadcast.splat90, ptr %140, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %141, align 16, !alias.scope !20, !noalias !21
  %142 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1824
  %143 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1840
  store <4 x float> %broadcast.splat90, ptr %142, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %143, align 16, !alias.scope !20, !noalias !21
  %144 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1856
  %145 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1872
  store <4 x float> %broadcast.splat90, ptr %144, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %145, align 16, !alias.scope !20, !noalias !21
  %146 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1888
  %147 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1904
  store <4 x float> %broadcast.splat90, ptr %146, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %147, align 16, !alias.scope !20, !noalias !21
  %148 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1920
  %149 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1936
  store <4 x float> %broadcast.splat90, ptr %148, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %149, align 16, !alias.scope !20, !noalias !21
  %150 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1952
  %151 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1968
  store <4 x float> %broadcast.splat90, ptr %150, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %151, align 16, !alias.scope !20, !noalias !21
  %152 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1984
  %153 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2000
  store <4 x float> %broadcast.splat90, ptr %152, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %153, align 16, !alias.scope !20, !noalias !21
  %154 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2016
  %155 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2032
  store <4 x float> %broadcast.splat90, ptr %154, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %155, align 16, !alias.scope !20, !noalias !21
  br label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0

reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us
  %add_rsqrt_fusion = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1024
  %min.iters.check50 = icmp eq i64 %bdim_value, 1
  %n.vec53 = and i64 %bdim_value, -2
  %cmp.n61 = icmp eq i64 %bdim_value, %n.vec53
  br label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

reduce.0.inner.loop_header.reduction_dim.0.preheader.us: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us
  %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us = phi i64 [ %invar.inc3.us, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader ]
  %156 = getelementptr inbounds nuw [256 x float], ptr %broadcast_divide_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %157 = load float, ptr %156, align 4, !alias.scope !18, !noalias !19
  br i1 %min.iters.check50, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, label %vector.body54

vector.body54:                                    ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us, %vector.body54
  %index55 = phi i64 [ %index.next58, %vector.body54 ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi56 = phi float [ %167, %vector.body54 ], [ 0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi57 = phi float [ %168, %vector.body54 ], [ -0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %158 = or disjoint i64 %index55, 1
  %159 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %index55, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %160 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %158, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %161 = load float, ptr %159, align 4, !invariant.load !1, !noalias !6
  %162 = load float, ptr %160, align 4, !invariant.load !1, !noalias !6
  %163 = fsub float %161, %157
  %164 = fsub float %162, %157
  %165 = fmul float %163, %163
  %166 = fmul float %164, %164
  %167 = fadd reassoc float %vec.phi56, %165
  %168 = fadd reassoc float %vec.phi57, %166
  %index.next58 = add nuw i64 %index55, 2
  %169 = icmp eq i64 %index.next58, %n.vec53
  br i1 %169, label %middle.block59, label %vector.body54, !llvm.loop !22

middle.block59:                                   ; preds = %vector.body54
  %bin.rdx60 = fadd reassoc float %168, %167
  br i1 %cmp.n61, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader

reduce.0.inner.loop_body.reduction_dim.0.us.preheader: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us, %middle.block59
  %accumulator_04.026.us.ph = phi float [ 0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %bin.rdx60, %middle.block59 ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph = phi i64 [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %n.vec53, %middle.block59 ]
  %170 = sub i64 %bdim_value, %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph
  %xtraiter102 = and i64 %170, 3
  %lcmp.mod103.not = icmp eq i64 %xtraiter102, 0
  br i1 %lcmp.mod103.not, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol

reduce.0.inner.loop_body.reduction_dim.0.us.prol: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, %reduce.0.inner.loop_body.reduction_dim.0.us.prol
  %accumulator_04.026.us.prol = phi float [ %add.311.i.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ %accumulator_04.026.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol = phi i64 [ %invar.inc5.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %prol.iter104 = phi i64 [ %prol.iter104.next, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ 0, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %171 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %172 = load float, ptr %171, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.prol = fsub float %172, %157
  %multiply.3.us.prol = fmul float %subtract.1.us.prol, %subtract.1.us.prol
  %add.311.i.us.prol = fadd reassoc float %accumulator_04.026.us.prol, %multiply.3.us.prol
  %invar.inc5.us.prol = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol, 1
  %prol.iter104.next = add i64 %prol.iter104, 1
  %prol.iter104.cmp.not = icmp eq i64 %prol.iter104.next, %xtraiter102
  br i1 %prol.iter104.cmp.not, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol, !llvm.loop !23

reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader
  %add.311.i.us.lcssa98.unr = phi float [ poison, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.311.i.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ]
  %accumulator_04.026.us.unr = phi float [ %accumulator_04.026.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ], [ %add.311.i.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.unr = phi i64 [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ], [ %invar.inc5.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ]
  %173 = sub i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %bdim_value
  %174 = icmp ugt i64 %173, -4
  br i1 %174, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us

reduce.0.inner.loop_body.reduction_dim.0.us:      ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.0.inner.loop_body.reduction_dim.0.us
  %accumulator_04.026.us = phi float [ %add.311.i.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %accumulator_04.026.us.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us = phi i64 [ %invar.inc5.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %175 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %176 = load float, ptr %175, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us = fsub float %176, %157
  %multiply.3.us = fmul float %subtract.1.us, %subtract.1.us
  %add.311.i.us = fadd reassoc float %accumulator_04.026.us, %multiply.3.us
  %invar.inc5.us = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 1
  %177 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %178 = load float, ptr %177, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.1 = fsub float %178, %157
  %multiply.3.us.1 = fmul float %subtract.1.us.1, %subtract.1.us.1
  %add.311.i.us.1 = fadd reassoc float %add.311.i.us, %multiply.3.us.1
  %invar.inc5.us.1 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 2
  %179 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us.1, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %180 = load float, ptr %179, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.2 = fsub float %180, %157
  %multiply.3.us.2 = fmul float %subtract.1.us.2, %subtract.1.us.2
  %add.311.i.us.2 = fadd reassoc float %add.311.i.us.1, %multiply.3.us.2
  %invar.inc5.us.2 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 3
  %181 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us.2, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %182 = load float, ptr %181, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.3 = fsub float %182, %157
  %multiply.3.us.3 = fmul float %subtract.1.us.3, %subtract.1.us.3
  %add.311.i.us.3 = fadd reassoc float %add.311.i.us.2, %multiply.3.us.3
  %invar.inc5.us.3 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 4
  %exitcond37.not.3 = icmp eq i64 %invar.inc5.us.3, %bdim_value
  br i1 %exitcond37.not.3, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us, !llvm.loop !24

reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.0.inner.loop_body.reduction_dim.0.us, %middle.block59
  %add.311.i.us.lcssa = phi float [ %bin.rdx60, %middle.block59 ], [ %add.311.i.us.lcssa98.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ], [ %add.311.i.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ]
  %divide.0.us = fdiv float %add.311.i.us.lcssa, %5
  %add.1.us = fadd float %divide.0.us, 0x3F50624DE0000000
  %183 = tail call float @llvm.sqrt.f32(float %add.1.us)
  %184 = fdiv float 1.000000e+00, %183
  %185 = getelementptr inbounds nuw [256 x float], ptr %add_rsqrt_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  store float %184, ptr %185, align 4, !alias.scope !20, !noalias !21
  %invar.inc3.us = add nuw nsw i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us, 1
  %exitcond38 = icmp eq i64 %invar.inc3.us, 256
  br i1 %exitcond38, label %vector.ph65, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

vector.ph65:                                      ; preds = %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1
  %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032 = phi i64 [ %invar.inc10, %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1 ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us ]
  br label %vector.body66

vector.body66:                                    ; preds = %vector.body66, %vector.ph65
  %index67 = phi i64 [ 0, %vector.ph65 ], [ %index.next77, %vector.body66 ]
  %186 = getelementptr inbounds nuw [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 %index67
  %187 = getelementptr inbounds nuw i8, ptr %186, i64 16
  %wide.load = load <4 x float>, ptr %186, align 32, !invariant.load !1, !noalias !6
  %wide.load68 = load <4 x float>, ptr %187, align 16, !invariant.load !1, !noalias !6
  %188 = getelementptr inbounds nuw [256 x float], ptr %add_rsqrt_fusion, i64 0, i64 %index67
  %189 = getelementptr inbounds nuw i8, ptr %188, i64 16
  %wide.load69 = load <4 x float>, ptr %188, align 32, !alias.scope !20, !noalias !21
  %wide.load70 = load <4 x float>, ptr %189, align 16, !alias.scope !20, !noalias !21
  %190 = getelementptr inbounds nuw [256 x float], ptr %arg1.2, i64 0, i64 %index67
  %191 = getelementptr inbounds nuw i8, ptr %190, i64 16
  %wide.load71 = load <4 x float>, ptr %190, align 32, !invariant.load !1, !noalias !25
  %wide.load72 = load <4 x float>, ptr %191, align 16, !invariant.load !1, !noalias !25
  %192 = fmul <4 x float> %wide.load69, %wide.load71
  %193 = fmul <4 x float> %wide.load70, %wide.load72
  %194 = fmul <4 x float> %wide.load, %192
  %195 = fmul <4 x float> %wide.load68, %193
  %196 = getelementptr inbounds nuw [256 x float], ptr %arg2.3, i64 0, i64 %index67
  %197 = getelementptr inbounds nuw i8, ptr %196, i64 16
  %wide.load73 = load <4 x float>, ptr %196, align 32, !invariant.load !1, !noalias !25
  %wide.load74 = load <4 x float>, ptr %197, align 16, !invariant.load !1, !noalias !25
  %198 = getelementptr inbounds nuw [256 x float], ptr %broadcast_divide_fusion, i64 0, i64 %index67
  %199 = getelementptr inbounds nuw i8, ptr %198, i64 16
  %wide.load75 = load <4 x float>, ptr %198, align 32, !alias.scope !18, !noalias !19
  %wide.load76 = load <4 x float>, ptr %199, align 16, !alias.scope !18, !noalias !19
  %200 = fmul <4 x float> %192, %wide.load75
  %201 = fmul <4 x float> %193, %wide.load76
  %202 = fsub <4 x float> %wide.load73, %200
  %203 = fsub <4 x float> %wide.load74, %201
  %204 = fadd <4 x float> %194, %202
  %205 = fadd <4 x float> %195, %203
  %206 = getelementptr inbounds nuw [0 x [256 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 %index67
  %207 = getelementptr inbounds nuw i8, ptr %206, i64 16
  store <4 x float> %204, ptr %206, align 32, !alias.scope !26, !noalias !27
  store <4 x float> %205, ptr %207, align 16, !alias.scope !26, !noalias !27
  %index.next77 = add nuw i64 %index67, 8
  %208 = icmp eq i64 %index.next77, 256
  br i1 %208, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1, label %vector.body66, !llvm.loop !28

broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1: ; preds = %vector.body66
  %invar.inc10 = add nuw nsw i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, 1
  %exitcond41.not = icmp eq i64 %invar.inc10, %bdim_value
  br i1 %exitcond41.not, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0, label %vector.ph65, !llvm.loop !29

broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1, %vector.ph81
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
!3 = !{i64 1024}
!4 = !{i64 16384}
!5 = !{i64 2048}
!6 = !{!7, !9, !10, !11}
!7 = !{!"buffer: {index:0, offset:0, size:4}", !8}
!8 = !{!"XLA global AA domain"}
!9 = !{!"buffer: {index:0, offset:0, size:16384}", !8}
!10 = !{!"buffer: {index:11, offset:0, size:1024}", !8}
!11 = !{!"buffer: {index:11, offset:1024, size:1024}", !8}
!12 = distinct !{!12, !13, !14}
!13 = !{!"llvm.loop.isvectorized", i32 1}
!14 = !{!"llvm.loop.unroll.runtime.disable"}
!15 = distinct !{!15, !16}
!16 = !{!"llvm.loop.unroll.disable"}
!17 = distinct !{!17, !13}
!18 = !{!10}
!19 = !{!7, !9, !11}
!20 = !{!11}
!21 = !{!7, !9, !10}
!22 = distinct !{!22, !13, !14}
!23 = distinct !{!23, !16}
!24 = distinct !{!24, !13}
!25 = !{!9, !10, !11}
!26 = !{!9}
!27 = !{!10, !11}
!28 = distinct !{!28, !13, !14}
!29 = distinct !{!29, !16}
