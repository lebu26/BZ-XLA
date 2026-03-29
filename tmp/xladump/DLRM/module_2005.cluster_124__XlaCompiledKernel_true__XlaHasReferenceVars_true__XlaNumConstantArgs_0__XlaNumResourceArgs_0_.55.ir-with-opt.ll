; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_124__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.55(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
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
  %7 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %index, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %8 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %6, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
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
  %15 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us.prol, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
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
  %19 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %20 = load float, ptr %19, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us = fadd reassoc float %accumulator_0.022.us, %20
  %invar.inc1.us = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 1
  %21 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %22 = load float, ptr %21, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.1 = fadd reassoc float %add.131.i.us, %22
  %invar.inc1.us.1 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 2
  %23 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us.1, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %24 = load float, ptr %23, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.2 = fadd reassoc float %add.131.i.us.1, %24
  %invar.inc1.us.2 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 3
  %25 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %invar.inc1.us.2, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  %26 = load float, ptr %25, align 4, !invariant.load !1, !noalias !6
  %add.131.i.us.3 = fadd reassoc float %add.131.i.us.2, %26
  %invar.inc1.us.3 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.021.us, 4
  %exitcond.not.3 = icmp eq i64 %invar.inc1.us.3, %bdim_value
  br i1 %exitcond.not.3, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us, !llvm.loop !17

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.1.inner.loop_body.reduction_dim.0.us, %middle.block
  %add.131.i.us.lcssa = phi float [ %bin.rdx, %middle.block ], [ %add.131.i.us.lcssa101.unr, %reduce.1.inner.loop_body.reduction_dim.0.us.prol.loopexit ], [ %add.131.i.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us ]
  %divide.1.us = fdiv float %add.131.i.us.lcssa, %5
  %27 = getelementptr inbounds nuw [512 x float], ptr %broadcast_divide_fusion, i64 0, i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us
  store float %divide.1.us, ptr %27, align 4, !alias.scope !18, !noalias !19
  %invar.inc.us = add nuw nsw i64 %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0.023.us, 1
  %exitcond35 = icmp eq i64 %invar.inc.us, 512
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
  %91 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1024
  %92 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1040
  store <4 x float> %broadcast.splat, ptr %91, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %92, align 16, !alias.scope !18, !noalias !19
  %93 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1056
  %94 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1072
  store <4 x float> %broadcast.splat, ptr %93, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %94, align 16, !alias.scope !18, !noalias !19
  %95 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1088
  %96 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1104
  store <4 x float> %broadcast.splat, ptr %95, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %96, align 16, !alias.scope !18, !noalias !19
  %97 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1120
  %98 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1136
  store <4 x float> %broadcast.splat, ptr %97, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %98, align 16, !alias.scope !18, !noalias !19
  %99 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1152
  %100 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1168
  store <4 x float> %broadcast.splat, ptr %99, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %100, align 16, !alias.scope !18, !noalias !19
  %101 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1184
  %102 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1200
  store <4 x float> %broadcast.splat, ptr %101, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %102, align 16, !alias.scope !18, !noalias !19
  %103 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1216
  %104 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1232
  store <4 x float> %broadcast.splat, ptr %103, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %104, align 16, !alias.scope !18, !noalias !19
  %105 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1248
  %106 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1264
  store <4 x float> %broadcast.splat, ptr %105, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %106, align 16, !alias.scope !18, !noalias !19
  %107 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1280
  %108 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1296
  store <4 x float> %broadcast.splat, ptr %107, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %108, align 16, !alias.scope !18, !noalias !19
  %109 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1312
  %110 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1328
  store <4 x float> %broadcast.splat, ptr %109, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %110, align 16, !alias.scope !18, !noalias !19
  %111 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1344
  %112 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1360
  store <4 x float> %broadcast.splat, ptr %111, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %112, align 16, !alias.scope !18, !noalias !19
  %113 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1376
  %114 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1392
  store <4 x float> %broadcast.splat, ptr %113, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %114, align 16, !alias.scope !18, !noalias !19
  %115 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1408
  %116 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1424
  store <4 x float> %broadcast.splat, ptr %115, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %116, align 16, !alias.scope !18, !noalias !19
  %117 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1440
  %118 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1456
  store <4 x float> %broadcast.splat, ptr %117, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %118, align 16, !alias.scope !18, !noalias !19
  %119 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1472
  %120 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1488
  store <4 x float> %broadcast.splat, ptr %119, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %120, align 16, !alias.scope !18, !noalias !19
  %121 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1504
  %122 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1520
  store <4 x float> %broadcast.splat, ptr %121, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %122, align 16, !alias.scope !18, !noalias !19
  %123 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1536
  %124 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1552
  store <4 x float> %broadcast.splat, ptr %123, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %124, align 16, !alias.scope !18, !noalias !19
  %125 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1568
  %126 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1584
  store <4 x float> %broadcast.splat, ptr %125, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %126, align 16, !alias.scope !18, !noalias !19
  %127 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1600
  %128 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1616
  store <4 x float> %broadcast.splat, ptr %127, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %128, align 16, !alias.scope !18, !noalias !19
  %129 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1632
  %130 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1648
  store <4 x float> %broadcast.splat, ptr %129, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %130, align 16, !alias.scope !18, !noalias !19
  %131 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1664
  %132 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1680
  store <4 x float> %broadcast.splat, ptr %131, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %132, align 16, !alias.scope !18, !noalias !19
  %133 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1696
  %134 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1712
  store <4 x float> %broadcast.splat, ptr %133, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %134, align 16, !alias.scope !18, !noalias !19
  %135 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1728
  %136 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1744
  store <4 x float> %broadcast.splat, ptr %135, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %136, align 16, !alias.scope !18, !noalias !19
  %137 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1760
  %138 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1776
  store <4 x float> %broadcast.splat, ptr %137, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %138, align 16, !alias.scope !18, !noalias !19
  %139 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1792
  %140 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1808
  store <4 x float> %broadcast.splat, ptr %139, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %140, align 16, !alias.scope !18, !noalias !19
  %141 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1824
  %142 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1840
  store <4 x float> %broadcast.splat, ptr %141, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %142, align 16, !alias.scope !18, !noalias !19
  %143 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1856
  %144 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1872
  store <4 x float> %broadcast.splat, ptr %143, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %144, align 16, !alias.scope !18, !noalias !19
  %145 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1888
  %146 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1904
  store <4 x float> %broadcast.splat, ptr %145, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %146, align 16, !alias.scope !18, !noalias !19
  %147 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1920
  %148 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1936
  store <4 x float> %broadcast.splat, ptr %147, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %148, align 16, !alias.scope !18, !noalias !19
  %149 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1952
  %150 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1968
  store <4 x float> %broadcast.splat, ptr %149, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %150, align 16, !alias.scope !18, !noalias !19
  %151 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 1984
  %152 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2000
  store <4 x float> %broadcast.splat, ptr %151, align 64, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %152, align 16, !alias.scope !18, !noalias !19
  %153 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2016
  %154 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2032
  store <4 x float> %broadcast.splat, ptr %153, align 32, !alias.scope !18, !noalias !19
  store <4 x float> %broadcast.splat, ptr %154, align 16, !alias.scope !18, !noalias !19
  %divide.0 = fdiv float 0.000000e+00, %5
  %add.1 = fadd float %divide.0, 0x3F50624DE0000000
  %155 = tail call float @llvm.sqrt.f32(float %add.1)
  %156 = fdiv float 1.000000e+00, %155
  %broadcast.splatinsert89 = insertelement <4 x float> poison, float %156, i64 0
  %broadcast.splat90 = shufflevector <4 x float> %broadcast.splatinsert89, <4 x float> poison, <4 x i32> zeroinitializer
  %add_rsqrt_fusion42 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2048
  %157 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2064
  store <4 x float> %broadcast.splat90, ptr %add_rsqrt_fusion42, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %157, align 16, !alias.scope !20, !noalias !21
  %158 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2080
  %159 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2096
  store <4 x float> %broadcast.splat90, ptr %158, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %159, align 16, !alias.scope !20, !noalias !21
  %160 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2112
  %161 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2128
  store <4 x float> %broadcast.splat90, ptr %160, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %161, align 16, !alias.scope !20, !noalias !21
  %162 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2144
  %163 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2160
  store <4 x float> %broadcast.splat90, ptr %162, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %163, align 16, !alias.scope !20, !noalias !21
  %164 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2176
  %165 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2192
  store <4 x float> %broadcast.splat90, ptr %164, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %165, align 16, !alias.scope !20, !noalias !21
  %166 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2208
  %167 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2224
  store <4 x float> %broadcast.splat90, ptr %166, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %167, align 16, !alias.scope !20, !noalias !21
  %168 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2240
  %169 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2256
  store <4 x float> %broadcast.splat90, ptr %168, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %169, align 16, !alias.scope !20, !noalias !21
  %170 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2272
  %171 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2288
  store <4 x float> %broadcast.splat90, ptr %170, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %171, align 16, !alias.scope !20, !noalias !21
  %172 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2304
  %173 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2320
  store <4 x float> %broadcast.splat90, ptr %172, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %173, align 16, !alias.scope !20, !noalias !21
  %174 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2336
  %175 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2352
  store <4 x float> %broadcast.splat90, ptr %174, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %175, align 16, !alias.scope !20, !noalias !21
  %176 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2368
  %177 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2384
  store <4 x float> %broadcast.splat90, ptr %176, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %177, align 16, !alias.scope !20, !noalias !21
  %178 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2400
  %179 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2416
  store <4 x float> %broadcast.splat90, ptr %178, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %179, align 16, !alias.scope !20, !noalias !21
  %180 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2432
  %181 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2448
  store <4 x float> %broadcast.splat90, ptr %180, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %181, align 16, !alias.scope !20, !noalias !21
  %182 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2464
  %183 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2480
  store <4 x float> %broadcast.splat90, ptr %182, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %183, align 16, !alias.scope !20, !noalias !21
  %184 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2496
  %185 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2512
  store <4 x float> %broadcast.splat90, ptr %184, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %185, align 16, !alias.scope !20, !noalias !21
  %186 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2528
  %187 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2544
  store <4 x float> %broadcast.splat90, ptr %186, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %187, align 16, !alias.scope !20, !noalias !21
  %188 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2560
  %189 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2576
  store <4 x float> %broadcast.splat90, ptr %188, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %189, align 16, !alias.scope !20, !noalias !21
  %190 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2592
  %191 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2608
  store <4 x float> %broadcast.splat90, ptr %190, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %191, align 16, !alias.scope !20, !noalias !21
  %192 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2624
  %193 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2640
  store <4 x float> %broadcast.splat90, ptr %192, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %193, align 16, !alias.scope !20, !noalias !21
  %194 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2656
  %195 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2672
  store <4 x float> %broadcast.splat90, ptr %194, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %195, align 16, !alias.scope !20, !noalias !21
  %196 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2688
  %197 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2704
  store <4 x float> %broadcast.splat90, ptr %196, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %197, align 16, !alias.scope !20, !noalias !21
  %198 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2720
  %199 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2736
  store <4 x float> %broadcast.splat90, ptr %198, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %199, align 16, !alias.scope !20, !noalias !21
  %200 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2752
  %201 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2768
  store <4 x float> %broadcast.splat90, ptr %200, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %201, align 16, !alias.scope !20, !noalias !21
  %202 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2784
  %203 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2800
  store <4 x float> %broadcast.splat90, ptr %202, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %203, align 16, !alias.scope !20, !noalias !21
  %204 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2816
  %205 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2832
  store <4 x float> %broadcast.splat90, ptr %204, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %205, align 16, !alias.scope !20, !noalias !21
  %206 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2848
  %207 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2864
  store <4 x float> %broadcast.splat90, ptr %206, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %207, align 16, !alias.scope !20, !noalias !21
  %208 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2880
  %209 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2896
  store <4 x float> %broadcast.splat90, ptr %208, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %209, align 16, !alias.scope !20, !noalias !21
  %210 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2912
  %211 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2928
  store <4 x float> %broadcast.splat90, ptr %210, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %211, align 16, !alias.scope !20, !noalias !21
  %212 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2944
  %213 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2960
  store <4 x float> %broadcast.splat90, ptr %212, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %213, align 16, !alias.scope !20, !noalias !21
  %214 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2976
  %215 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2992
  store <4 x float> %broadcast.splat90, ptr %214, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %215, align 16, !alias.scope !20, !noalias !21
  %216 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3008
  %217 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3024
  store <4 x float> %broadcast.splat90, ptr %216, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %217, align 16, !alias.scope !20, !noalias !21
  %218 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3040
  %219 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3056
  store <4 x float> %broadcast.splat90, ptr %218, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %219, align 16, !alias.scope !20, !noalias !21
  %220 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3072
  %221 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3088
  store <4 x float> %broadcast.splat90, ptr %220, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %221, align 16, !alias.scope !20, !noalias !21
  %222 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3104
  %223 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3120
  store <4 x float> %broadcast.splat90, ptr %222, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %223, align 16, !alias.scope !20, !noalias !21
  %224 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3136
  %225 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3152
  store <4 x float> %broadcast.splat90, ptr %224, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %225, align 16, !alias.scope !20, !noalias !21
  %226 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3168
  %227 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3184
  store <4 x float> %broadcast.splat90, ptr %226, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %227, align 16, !alias.scope !20, !noalias !21
  %228 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3200
  %229 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3216
  store <4 x float> %broadcast.splat90, ptr %228, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %229, align 16, !alias.scope !20, !noalias !21
  %230 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3232
  %231 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3248
  store <4 x float> %broadcast.splat90, ptr %230, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %231, align 16, !alias.scope !20, !noalias !21
  %232 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3264
  %233 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3280
  store <4 x float> %broadcast.splat90, ptr %232, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %233, align 16, !alias.scope !20, !noalias !21
  %234 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3296
  %235 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3312
  store <4 x float> %broadcast.splat90, ptr %234, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %235, align 16, !alias.scope !20, !noalias !21
  %236 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3328
  %237 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3344
  store <4 x float> %broadcast.splat90, ptr %236, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %237, align 16, !alias.scope !20, !noalias !21
  %238 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3360
  %239 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3376
  store <4 x float> %broadcast.splat90, ptr %238, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %239, align 16, !alias.scope !20, !noalias !21
  %240 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3392
  %241 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3408
  store <4 x float> %broadcast.splat90, ptr %240, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %241, align 16, !alias.scope !20, !noalias !21
  %242 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3424
  %243 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3440
  store <4 x float> %broadcast.splat90, ptr %242, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %243, align 16, !alias.scope !20, !noalias !21
  %244 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3456
  %245 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3472
  store <4 x float> %broadcast.splat90, ptr %244, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %245, align 16, !alias.scope !20, !noalias !21
  %246 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3488
  %247 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3504
  store <4 x float> %broadcast.splat90, ptr %246, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %247, align 16, !alias.scope !20, !noalias !21
  %248 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3520
  %249 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3536
  store <4 x float> %broadcast.splat90, ptr %248, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %249, align 16, !alias.scope !20, !noalias !21
  %250 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3552
  %251 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3568
  store <4 x float> %broadcast.splat90, ptr %250, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %251, align 16, !alias.scope !20, !noalias !21
  %252 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3584
  %253 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3600
  store <4 x float> %broadcast.splat90, ptr %252, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %253, align 16, !alias.scope !20, !noalias !21
  %254 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3616
  %255 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3632
  store <4 x float> %broadcast.splat90, ptr %254, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %255, align 16, !alias.scope !20, !noalias !21
  %256 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3648
  %257 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3664
  store <4 x float> %broadcast.splat90, ptr %256, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %257, align 16, !alias.scope !20, !noalias !21
  %258 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3680
  %259 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3696
  store <4 x float> %broadcast.splat90, ptr %258, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %259, align 16, !alias.scope !20, !noalias !21
  %260 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3712
  %261 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3728
  store <4 x float> %broadcast.splat90, ptr %260, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %261, align 16, !alias.scope !20, !noalias !21
  %262 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3744
  %263 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3760
  store <4 x float> %broadcast.splat90, ptr %262, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %263, align 16, !alias.scope !20, !noalias !21
  %264 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3776
  %265 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3792
  store <4 x float> %broadcast.splat90, ptr %264, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %265, align 16, !alias.scope !20, !noalias !21
  %266 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3808
  %267 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3824
  store <4 x float> %broadcast.splat90, ptr %266, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %267, align 16, !alias.scope !20, !noalias !21
  %268 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3840
  %269 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3856
  store <4 x float> %broadcast.splat90, ptr %268, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %269, align 16, !alias.scope !20, !noalias !21
  %270 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3872
  %271 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3888
  store <4 x float> %broadcast.splat90, ptr %270, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %271, align 16, !alias.scope !20, !noalias !21
  %272 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3904
  %273 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3920
  store <4 x float> %broadcast.splat90, ptr %272, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %273, align 16, !alias.scope !20, !noalias !21
  %274 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3936
  %275 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3952
  store <4 x float> %broadcast.splat90, ptr %274, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %275, align 16, !alias.scope !20, !noalias !21
  %276 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3968
  %277 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 3984
  store <4 x float> %broadcast.splat90, ptr %276, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %277, align 16, !alias.scope !20, !noalias !21
  %278 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4000
  %279 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4016
  store <4 x float> %broadcast.splat90, ptr %278, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %279, align 16, !alias.scope !20, !noalias !21
  %280 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4032
  %281 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4048
  store <4 x float> %broadcast.splat90, ptr %280, align 64, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %281, align 16, !alias.scope !20, !noalias !21
  %282 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4064
  %283 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4080
  store <4 x float> %broadcast.splat90, ptr %282, align 32, !alias.scope !20, !noalias !21
  store <4 x float> %broadcast.splat90, ptr %283, align 16, !alias.scope !20, !noalias !21
  br label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0

reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us
  %add_rsqrt_fusion = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 2048
  %min.iters.check50 = icmp eq i64 %bdim_value, 1
  %n.vec53 = and i64 %bdim_value, -2
  %cmp.n61 = icmp eq i64 %bdim_value, %n.vec53
  br label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

reduce.0.inner.loop_header.reduction_dim.0.preheader.us: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us
  %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us = phi i64 [ %invar.inc3.us, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader ]
  %284 = getelementptr inbounds nuw [512 x float], ptr %broadcast_divide_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %285 = load float, ptr %284, align 4, !alias.scope !18, !noalias !19
  br i1 %min.iters.check50, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, label %vector.body54

vector.body54:                                    ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us, %vector.body54
  %index55 = phi i64 [ %index.next58, %vector.body54 ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi56 = phi float [ %295, %vector.body54 ], [ 0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %vec.phi57 = phi float [ %296, %vector.body54 ], [ -0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ]
  %286 = or disjoint i64 %index55, 1
  %287 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %index55, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %288 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %286, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %289 = load float, ptr %287, align 4, !invariant.load !1, !noalias !6
  %290 = load float, ptr %288, align 4, !invariant.load !1, !noalias !6
  %291 = fsub float %289, %285
  %292 = fsub float %290, %285
  %293 = fmul float %291, %291
  %294 = fmul float %292, %292
  %295 = fadd reassoc float %vec.phi56, %293
  %296 = fadd reassoc float %vec.phi57, %294
  %index.next58 = add nuw i64 %index55, 2
  %297 = icmp eq i64 %index.next58, %n.vec53
  br i1 %297, label %middle.block59, label %vector.body54, !llvm.loop !22

middle.block59:                                   ; preds = %vector.body54
  %bin.rdx60 = fadd reassoc float %296, %295
  br i1 %cmp.n61, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader

reduce.0.inner.loop_body.reduction_dim.0.us.preheader: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us, %middle.block59
  %accumulator_04.026.us.ph = phi float [ 0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %bin.rdx60, %middle.block59 ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph = phi i64 [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %n.vec53, %middle.block59 ]
  %298 = sub i64 %bdim_value, %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph
  %xtraiter102 = and i64 %298, 3
  %lcmp.mod103.not = icmp eq i64 %xtraiter102, 0
  br i1 %lcmp.mod103.not, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, label %reduce.0.inner.loop_body.reduction_dim.0.us.prol

reduce.0.inner.loop_body.reduction_dim.0.us.prol: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, %reduce.0.inner.loop_body.reduction_dim.0.us.prol
  %accumulator_04.026.us.prol = phi float [ %add.311.i.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ %accumulator_04.026.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol = phi i64 [ %invar.inc5.us.prol, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %prol.iter104 = phi i64 [ %prol.iter104.next, %reduce.0.inner.loop_body.reduction_dim.0.us.prol ], [ 0, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %299 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.prol, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %300 = load float, ptr %299, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.prol = fsub float %300, %285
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
  %301 = sub i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us.ph, %bdim_value
  %302 = icmp ugt i64 %301, -4
  br i1 %302, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us

reduce.0.inner.loop_body.reduction_dim.0.us:      ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.0.inner.loop_body.reduction_dim.0.us
  %accumulator_04.026.us = phi float [ %add.311.i.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %accumulator_04.026.us.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %reduce.0.inner.invar_address.reduction_dim.0.025.us = phi i64 [ %invar.inc5.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %reduce.0.inner.invar_address.reduction_dim.0.025.us.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ]
  %303 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %304 = load float, ptr %303, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us = fsub float %304, %285
  %multiply.3.us = fmul float %subtract.1.us, %subtract.1.us
  %add.311.i.us = fadd reassoc float %accumulator_04.026.us, %multiply.3.us
  %invar.inc5.us = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 1
  %305 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %306 = load float, ptr %305, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.1 = fsub float %306, %285
  %multiply.3.us.1 = fmul float %subtract.1.us.1, %subtract.1.us.1
  %add.311.i.us.1 = fadd reassoc float %add.311.i.us, %multiply.3.us.1
  %invar.inc5.us.1 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 2
  %307 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us.1, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %308 = load float, ptr %307, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.2 = fsub float %308, %285
  %multiply.3.us.2 = fmul float %subtract.1.us.2, %subtract.1.us.2
  %add.311.i.us.2 = fadd reassoc float %add.311.i.us.1, %multiply.3.us.2
  %invar.inc5.us.2 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 3
  %309 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %invar.inc5.us.2, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  %310 = load float, ptr %309, align 4, !invariant.load !1, !noalias !6
  %subtract.1.us.3 = fsub float %310, %285
  %multiply.3.us.3 = fmul float %subtract.1.us.3, %subtract.1.us.3
  %add.311.i.us.3 = fadd reassoc float %add.311.i.us.2, %multiply.3.us.3
  %invar.inc5.us.3 = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.025.us, 4
  %exitcond37.not.3 = icmp eq i64 %invar.inc5.us.3, %bdim_value
  br i1 %exitcond37.not.3, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us, !llvm.loop !24

reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit, %reduce.0.inner.loop_body.reduction_dim.0.us, %middle.block59
  %add.311.i.us.lcssa = phi float [ %bin.rdx60, %middle.block59 ], [ %add.311.i.us.lcssa98.unr, %reduce.0.inner.loop_body.reduction_dim.0.us.prol.loopexit ], [ %add.311.i.us.3, %reduce.0.inner.loop_body.reduction_dim.0.us ]
  %divide.0.us = fdiv float %add.311.i.us.lcssa, %5
  %add.1.us = fadd float %divide.0.us, 0x3F50624DE0000000
  %311 = tail call float @llvm.sqrt.f32(float %add.1.us)
  %312 = fdiv float 1.000000e+00, %311
  %313 = getelementptr inbounds nuw [512 x float], ptr %add_rsqrt_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us
  store float %312, ptr %313, align 4, !alias.scope !20, !noalias !21
  %invar.inc3.us = add nuw nsw i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.027.us, 1
  %exitcond38 = icmp eq i64 %invar.inc3.us, 512
  br i1 %exitcond38, label %vector.ph65, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

vector.ph65:                                      ; preds = %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1
  %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032 = phi i64 [ %invar.inc10, %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1 ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us ]
  br label %vector.body66

vector.body66:                                    ; preds = %vector.body66, %vector.ph65
  %index67 = phi i64 [ 0, %vector.ph65 ], [ %index.next77, %vector.body66 ]
  %314 = getelementptr inbounds nuw [0 x [512 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 %index67
  %315 = getelementptr inbounds nuw i8, ptr %314, i64 16
  %wide.load = load <4 x float>, ptr %314, align 32, !invariant.load !1, !noalias !6
  %wide.load68 = load <4 x float>, ptr %315, align 16, !invariant.load !1, !noalias !6
  %316 = getelementptr inbounds nuw [512 x float], ptr %add_rsqrt_fusion, i64 0, i64 %index67
  %317 = getelementptr inbounds nuw i8, ptr %316, i64 16
  %wide.load69 = load <4 x float>, ptr %316, align 32, !alias.scope !20, !noalias !21
  %wide.load70 = load <4 x float>, ptr %317, align 16, !alias.scope !20, !noalias !21
  %318 = getelementptr inbounds nuw [512 x float], ptr %arg1.2, i64 0, i64 %index67
  %319 = getelementptr inbounds nuw i8, ptr %318, i64 16
  %wide.load71 = load <4 x float>, ptr %318, align 32, !invariant.load !1, !noalias !25
  %wide.load72 = load <4 x float>, ptr %319, align 16, !invariant.load !1, !noalias !25
  %320 = fmul <4 x float> %wide.load69, %wide.load71
  %321 = fmul <4 x float> %wide.load70, %wide.load72
  %322 = fmul <4 x float> %wide.load, %320
  %323 = fmul <4 x float> %wide.load68, %321
  %324 = getelementptr inbounds nuw [512 x float], ptr %arg2.3, i64 0, i64 %index67
  %325 = getelementptr inbounds nuw i8, ptr %324, i64 16
  %wide.load73 = load <4 x float>, ptr %324, align 32, !invariant.load !1, !noalias !25
  %wide.load74 = load <4 x float>, ptr %325, align 16, !invariant.load !1, !noalias !25
  %326 = getelementptr inbounds nuw [512 x float], ptr %broadcast_divide_fusion, i64 0, i64 %index67
  %327 = getelementptr inbounds nuw i8, ptr %326, i64 16
  %wide.load75 = load <4 x float>, ptr %326, align 32, !alias.scope !18, !noalias !19
  %wide.load76 = load <4 x float>, ptr %327, align 16, !alias.scope !18, !noalias !19
  %328 = fmul <4 x float> %320, %wide.load75
  %329 = fmul <4 x float> %321, %wide.load76
  %330 = fsub <4 x float> %wide.load73, %328
  %331 = fsub <4 x float> %wide.load74, %329
  %332 = fadd <4 x float> %322, %330
  %333 = fadd <4 x float> %323, %331
  %334 = getelementptr inbounds nuw [0 x [512 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.032, i64 %index67
  %335 = getelementptr inbounds nuw i8, ptr %334, i64 16
  store <4 x float> %332, ptr %334, align 32, !alias.scope !26, !noalias !27
  store <4 x float> %333, ptr %335, align 16, !alias.scope !26, !noalias !27
  %index.next77 = add nuw i64 %index67, 8
  %336 = icmp eq i64 %index.next77, 512
  br i1 %336, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1, label %vector.body66, !llvm.loop !28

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
!3 = !{i64 2048}
!4 = !{i64 32768}
!5 = !{i64 4096}
!6 = !{!7, !9, !10, !11}
!7 = !{!"buffer: {index:0, offset:0, size:4}", !8}
!8 = !{!"XLA global AA domain"}
!9 = !{!"buffer: {index:0, offset:0, size:32768}", !8}
!10 = !{!"buffer: {index:11, offset:0, size:2048}", !8}
!11 = !{!"buffer: {index:11, offset:2048, size:2048}", !8}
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
