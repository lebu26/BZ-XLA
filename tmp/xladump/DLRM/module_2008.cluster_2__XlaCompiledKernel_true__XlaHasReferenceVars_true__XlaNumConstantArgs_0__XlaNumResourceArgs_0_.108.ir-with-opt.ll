; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_2__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.108(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 232
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !1, !dereferenceable !2, !align !2
  %2 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 224
  %arg2.3 = load ptr, ptr %2, align 8, !invariant.load !1, !dereferenceable !2, !align !2
  %3 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 16
  %arg3.4 = load ptr, ptr %3, align 8, !invariant.load !1, !align !2
  %4 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 24
  %arg4.5 = load ptr, ptr %4, align 8, !invariant.load !1, !align !2
  %5 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 32
  %arg5.6 = load ptr, ptr %5, align 8, !invariant.load !1, !align !2
  %6 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 40
  %arg6.7 = load ptr, ptr %6, align 8, !invariant.load !1, !align !2
  %7 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 48
  %arg7.8 = load ptr, ptr %7, align 8, !invariant.load !1, !align !2
  %8 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 56
  %arg8.9 = load ptr, ptr %8, align 8, !invariant.load !1, !align !2
  %9 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 64
  %arg9.10 = load ptr, ptr %9, align 8, !invariant.load !1, !align !2
  %10 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 72
  %arg10.11 = load ptr, ptr %10, align 8, !invariant.load !1, !align !2
  %11 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 80
  %arg11.12 = load ptr, ptr %11, align 8, !invariant.load !1, !align !2
  %12 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 88
  %arg12.13 = load ptr, ptr %12, align 8, !invariant.load !1, !align !2
  %13 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 96
  %arg13.14 = load ptr, ptr %13, align 8, !invariant.load !1, !align !2
  %14 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 104
  %arg14.15 = load ptr, ptr %14, align 8, !invariant.load !1, !align !2
  %15 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 112
  %arg15.16 = load ptr, ptr %15, align 8, !invariant.load !1, !align !2
  %16 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 120
  %arg16.17 = load ptr, ptr %16, align 8, !invariant.load !1, !align !2
  %17 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 128
  %arg17.18 = load ptr, ptr %17, align 8, !invariant.load !1, !align !2
  %18 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 136
  %arg18.19 = load ptr, ptr %18, align 8, !invariant.load !1, !align !2
  %19 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 144
  %arg19.20 = load ptr, ptr %19, align 8, !invariant.load !1, !align !2
  %20 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 152
  %arg20.21 = load ptr, ptr %20, align 8, !invariant.load !1, !align !2
  %21 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 160
  %arg21.22 = load ptr, ptr %21, align 8, !invariant.load !1, !align !2
  %22 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 168
  %arg22.23 = load ptr, ptr %22, align 8, !invariant.load !1, !align !2
  %23 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 176
  %arg23.24 = load ptr, ptr %23, align 8, !invariant.load !1, !align !2
  %24 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 184
  %arg24.25 = load ptr, ptr %24, align 8, !invariant.load !1, !align !2
  %25 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 192
  %arg25.26 = load ptr, ptr %25, align 8, !invariant.load !1, !align !2
  %26 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 200
  %arg26.27 = load ptr, ptr %26, align 8, !invariant.load !1, !align !2
  %27 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 208
  %arg27.28 = load ptr, ptr %27, align 8, !invariant.load !1, !align !2
  %28 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 216
  %arg28.29 = load ptr, ptr %28, align 8, !invariant.load !1, !align !2
  %29 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 296
  %custom-call = load ptr, ptr %29, align 8, !invariant.load !1, !dereferenceable !3, !align !2
  store i64 %bdim_value, ptr %custom-call, align 64
  %broadcast_divide_fusion = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !dereferenceable !4, !align !2
  %.not48.not = icmp eq i64 %bdim_value, 0
  %30 = trunc i64 %bdim_value to i32
  %31 = sitofp i32 %30 to float
  br i1 %.not48.not, label %concatenate.104.loop_header.concat.0.preheader.thread, label %reduce.1.inner.loop_body.reduction_dim.0.us.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.preheader: ; preds = %entry
  %min.iters.check = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check, label %reduce.1.inner.loop_body.reduction_dim.0.us.preheader365, label %vector.ph

vector.ph:                                        ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.preheader
  %n.vec = and i64 %bdim_value, -8
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %vec.phi = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph ], [ %63, %vector.body ]
  %vec.phi77 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph ], [ %64, %vector.body ]
  %32 = or disjoint i64 %index, 1
  %33 = or disjoint i64 %index, 2
  %34 = or disjoint i64 %index, 3
  %35 = or disjoint i64 %index, 4
  %36 = or disjoint i64 %index, 5
  %37 = or disjoint i64 %index, 6
  %38 = or disjoint i64 %index, 7
  %39 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index, i64 0
  %40 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %32, i64 0
  %41 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %33, i64 0
  %42 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %34, i64 0
  %43 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %35, i64 0
  %44 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %36, i64 0
  %45 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %37, i64 0
  %46 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %38, i64 0
  %47 = load float, ptr %39, align 64, !invariant.load !1, !noalias !5
  %48 = load float, ptr %40, align 64, !invariant.load !1, !noalias !5
  %49 = load float, ptr %41, align 64, !invariant.load !1, !noalias !5
  %50 = load float, ptr %42, align 64, !invariant.load !1, !noalias !5
  %51 = insertelement <4 x float> poison, float %47, i64 0
  %52 = insertelement <4 x float> %51, float %48, i64 1
  %53 = insertelement <4 x float> %52, float %49, i64 2
  %54 = insertelement <4 x float> %53, float %50, i64 3
  %55 = load float, ptr %43, align 64, !invariant.load !1, !noalias !5
  %56 = load float, ptr %44, align 64, !invariant.load !1, !noalias !5
  %57 = load float, ptr %45, align 64, !invariant.load !1, !noalias !5
  %58 = load float, ptr %46, align 64, !invariant.load !1, !noalias !5
  %59 = insertelement <4 x float> poison, float %55, i64 0
  %60 = insertelement <4 x float> %59, float %56, i64 1
  %61 = insertelement <4 x float> %60, float %57, i64 2
  %62 = insertelement <4 x float> %61, float %58, i64 3
  %63 = fadd reassoc <4 x float> %vec.phi, %54
  %64 = fadd reassoc <4 x float> %vec.phi77, %62
  %index.next = add nuw i64 %index, 8
  %65 = icmp eq i64 %index.next, %n.vec
  br i1 %65, label %middle.block, label %vector.body, !llvm.loop !11

middle.block:                                     ; preds = %vector.body
  %bin.rdx = fadd reassoc <4 x float> %64, %63
  %66 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx)
  %cmp.n = icmp eq i64 %bdim_value, %n.vec
  br i1 %cmp.n, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us.preheader365

reduce.1.inner.loop_body.reduction_dim.0.us.preheader365: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.preheader, %middle.block
  %accumulator_0.050.us.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %66, %middle.block ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.ph = phi i64 [ 0, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader ], [ %n.vec, %middle.block ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us

reduce.1.inner.loop_body.reduction_dim.0.us:      ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.preheader365, %reduce.1.inner.loop_body.reduction_dim.0.us
  %accumulator_0.050.us = phi float [ %add.651.i.us, %reduce.1.inner.loop_body.reduction_dim.0.us ], [ %accumulator_0.050.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader365 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us = phi i64 [ %invar.inc1.us, %reduce.1.inner.loop_body.reduction_dim.0.us ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.preheader365 ]
  %67 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us, i64 0
  %68 = load float, ptr %67, align 64, !invariant.load !1, !noalias !5
  %add.651.i.us = fadd reassoc float %accumulator_0.050.us, %68
  %invar.inc1.us = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us, 1
  %exitcond.not = icmp eq i64 %invar.inc1.us, %bdim_value
  br i1 %exitcond.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.1.inner.loop_body.reduction_dim.0.us, !llvm.loop !14

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us, %middle.block
  %add.651.i.us.lcssa = phi float [ %66, %middle.block ], [ %add.651.i.us, %reduce.1.inner.loop_body.reduction_dim.0.us ]
  %divide.1.us = fdiv float %add.651.i.us.lcssa, %31
  store float %divide.1.us, ptr %broadcast_divide_fusion, align 64, !alias.scope !15, !noalias !16
  %min.iters.check79 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check79, label %reduce.1.inner.loop_body.reduction_dim.0.us.1.preheader, label %vector.ph80

vector.ph80:                                      ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us
  %n.vec82 = and i64 %bdim_value, -8
  br label %vector.body83

vector.body83:                                    ; preds = %vector.body83, %vector.ph80
  %index84 = phi i64 [ 0, %vector.ph80 ], [ %index.next87, %vector.body83 ]
  %vec.phi85 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph80 ], [ %100, %vector.body83 ]
  %vec.phi86 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph80 ], [ %101, %vector.body83 ]
  %69 = or disjoint i64 %index84, 1
  %70 = or disjoint i64 %index84, 2
  %71 = or disjoint i64 %index84, 3
  %72 = or disjoint i64 %index84, 4
  %73 = or disjoint i64 %index84, 5
  %74 = or disjoint i64 %index84, 6
  %75 = or disjoint i64 %index84, 7
  %76 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index84, i64 1
  %77 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %69, i64 1
  %78 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %70, i64 1
  %79 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %71, i64 1
  %80 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %72, i64 1
  %81 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %73, i64 1
  %82 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %74, i64 1
  %83 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %75, i64 1
  %84 = load float, ptr %76, align 4, !invariant.load !1, !noalias !5
  %85 = load float, ptr %77, align 4, !invariant.load !1, !noalias !5
  %86 = load float, ptr %78, align 4, !invariant.load !1, !noalias !5
  %87 = load float, ptr %79, align 4, !invariant.load !1, !noalias !5
  %88 = insertelement <4 x float> poison, float %84, i64 0
  %89 = insertelement <4 x float> %88, float %85, i64 1
  %90 = insertelement <4 x float> %89, float %86, i64 2
  %91 = insertelement <4 x float> %90, float %87, i64 3
  %92 = load float, ptr %80, align 4, !invariant.load !1, !noalias !5
  %93 = load float, ptr %81, align 4, !invariant.load !1, !noalias !5
  %94 = load float, ptr %82, align 4, !invariant.load !1, !noalias !5
  %95 = load float, ptr %83, align 4, !invariant.load !1, !noalias !5
  %96 = insertelement <4 x float> poison, float %92, i64 0
  %97 = insertelement <4 x float> %96, float %93, i64 1
  %98 = insertelement <4 x float> %97, float %94, i64 2
  %99 = insertelement <4 x float> %98, float %95, i64 3
  %100 = fadd reassoc <4 x float> %vec.phi85, %91
  %101 = fadd reassoc <4 x float> %vec.phi86, %99
  %index.next87 = add nuw i64 %index84, 8
  %102 = icmp eq i64 %index.next87, %n.vec82
  br i1 %102, label %middle.block88, label %vector.body83, !llvm.loop !17

middle.block88:                                   ; preds = %vector.body83
  %bin.rdx89 = fadd reassoc <4 x float> %101, %100
  %103 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx89)
  %cmp.n90 = icmp eq i64 %bdim_value, %n.vec82
  br i1 %cmp.n90, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.1, label %reduce.1.inner.loop_body.reduction_dim.0.us.1.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.1.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us, %middle.block88
  %accumulator_0.050.us.1.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us ], [ %103, %middle.block88 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.1.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us ], [ %n.vec82, %middle.block88 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.1

reduce.1.inner.loop_body.reduction_dim.0.us.1:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.1.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.1
  %accumulator_0.050.us.1 = phi float [ %add.651.i.us.1, %reduce.1.inner.loop_body.reduction_dim.0.us.1 ], [ %accumulator_0.050.us.1.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.1.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.1 = phi i64 [ %invar.inc1.us.1, %reduce.1.inner.loop_body.reduction_dim.0.us.1 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.1.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.1.preheader ]
  %104 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.1, i64 1
  %105 = load float, ptr %104, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.1 = fadd reassoc float %accumulator_0.050.us.1, %105
  %invar.inc1.us.1 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.1, 1
  %exitcond.1.not = icmp eq i64 %invar.inc1.us.1, %bdim_value
  br i1 %exitcond.1.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.1, label %reduce.1.inner.loop_body.reduction_dim.0.us.1, !llvm.loop !18

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.1: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.1, %middle.block88
  %add.651.i.us.1.lcssa = phi float [ %103, %middle.block88 ], [ %add.651.i.us.1, %reduce.1.inner.loop_body.reduction_dim.0.us.1 ]
  %divide.1.us.1 = fdiv float %add.651.i.us.1.lcssa, %31
  %106 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4
  store float %divide.1.us.1, ptr %106, align 4, !alias.scope !15, !noalias !16
  %min.iters.check94 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check94, label %reduce.1.inner.loop_body.reduction_dim.0.us.2.preheader, label %vector.ph95

vector.ph95:                                      ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.1
  %n.vec97 = and i64 %bdim_value, -8
  br label %vector.body98

vector.body98:                                    ; preds = %vector.body98, %vector.ph95
  %index99 = phi i64 [ 0, %vector.ph95 ], [ %index.next102, %vector.body98 ]
  %vec.phi100 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph95 ], [ %138, %vector.body98 ]
  %vec.phi101 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph95 ], [ %139, %vector.body98 ]
  %107 = or disjoint i64 %index99, 1
  %108 = or disjoint i64 %index99, 2
  %109 = or disjoint i64 %index99, 3
  %110 = or disjoint i64 %index99, 4
  %111 = or disjoint i64 %index99, 5
  %112 = or disjoint i64 %index99, 6
  %113 = or disjoint i64 %index99, 7
  %114 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index99, i64 2
  %115 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %107, i64 2
  %116 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %108, i64 2
  %117 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %109, i64 2
  %118 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %110, i64 2
  %119 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %111, i64 2
  %120 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %112, i64 2
  %121 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %113, i64 2
  %122 = load float, ptr %114, align 8, !invariant.load !1, !noalias !5
  %123 = load float, ptr %115, align 8, !invariant.load !1, !noalias !5
  %124 = load float, ptr %116, align 8, !invariant.load !1, !noalias !5
  %125 = load float, ptr %117, align 8, !invariant.load !1, !noalias !5
  %126 = insertelement <4 x float> poison, float %122, i64 0
  %127 = insertelement <4 x float> %126, float %123, i64 1
  %128 = insertelement <4 x float> %127, float %124, i64 2
  %129 = insertelement <4 x float> %128, float %125, i64 3
  %130 = load float, ptr %118, align 8, !invariant.load !1, !noalias !5
  %131 = load float, ptr %119, align 8, !invariant.load !1, !noalias !5
  %132 = load float, ptr %120, align 8, !invariant.load !1, !noalias !5
  %133 = load float, ptr %121, align 8, !invariant.load !1, !noalias !5
  %134 = insertelement <4 x float> poison, float %130, i64 0
  %135 = insertelement <4 x float> %134, float %131, i64 1
  %136 = insertelement <4 x float> %135, float %132, i64 2
  %137 = insertelement <4 x float> %136, float %133, i64 3
  %138 = fadd reassoc <4 x float> %vec.phi100, %129
  %139 = fadd reassoc <4 x float> %vec.phi101, %137
  %index.next102 = add nuw i64 %index99, 8
  %140 = icmp eq i64 %index.next102, %n.vec97
  br i1 %140, label %middle.block103, label %vector.body98, !llvm.loop !19

middle.block103:                                  ; preds = %vector.body98
  %bin.rdx104 = fadd reassoc <4 x float> %139, %138
  %141 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx104)
  %cmp.n105 = icmp eq i64 %bdim_value, %n.vec97
  br i1 %cmp.n105, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.2, label %reduce.1.inner.loop_body.reduction_dim.0.us.2.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.2.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.1, %middle.block103
  %accumulator_0.050.us.2.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.1 ], [ %141, %middle.block103 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.2.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.1 ], [ %n.vec97, %middle.block103 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.2

reduce.1.inner.loop_body.reduction_dim.0.us.2:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.2.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.2
  %accumulator_0.050.us.2 = phi float [ %add.651.i.us.2, %reduce.1.inner.loop_body.reduction_dim.0.us.2 ], [ %accumulator_0.050.us.2.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.2.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.2 = phi i64 [ %invar.inc1.us.2, %reduce.1.inner.loop_body.reduction_dim.0.us.2 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.2.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.2.preheader ]
  %142 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.2, i64 2
  %143 = load float, ptr %142, align 8, !invariant.load !1, !noalias !5
  %add.651.i.us.2 = fadd reassoc float %accumulator_0.050.us.2, %143
  %invar.inc1.us.2 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.2, 1
  %exitcond.2.not = icmp eq i64 %invar.inc1.us.2, %bdim_value
  br i1 %exitcond.2.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.2, label %reduce.1.inner.loop_body.reduction_dim.0.us.2, !llvm.loop !20

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.2: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.2, %middle.block103
  %add.651.i.us.2.lcssa = phi float [ %141, %middle.block103 ], [ %add.651.i.us.2, %reduce.1.inner.loop_body.reduction_dim.0.us.2 ]
  %divide.1.us.2 = fdiv float %add.651.i.us.2.lcssa, %31
  %144 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 8
  store float %divide.1.us.2, ptr %144, align 8, !alias.scope !15, !noalias !16
  %min.iters.check109 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check109, label %reduce.1.inner.loop_body.reduction_dim.0.us.3.preheader, label %vector.ph110

vector.ph110:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.2
  %n.vec112 = and i64 %bdim_value, -8
  br label %vector.body113

vector.body113:                                   ; preds = %vector.body113, %vector.ph110
  %index114 = phi i64 [ 0, %vector.ph110 ], [ %index.next117, %vector.body113 ]
  %vec.phi115 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph110 ], [ %176, %vector.body113 ]
  %vec.phi116 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph110 ], [ %177, %vector.body113 ]
  %145 = or disjoint i64 %index114, 1
  %146 = or disjoint i64 %index114, 2
  %147 = or disjoint i64 %index114, 3
  %148 = or disjoint i64 %index114, 4
  %149 = or disjoint i64 %index114, 5
  %150 = or disjoint i64 %index114, 6
  %151 = or disjoint i64 %index114, 7
  %152 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index114, i64 3
  %153 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %145, i64 3
  %154 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %146, i64 3
  %155 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %147, i64 3
  %156 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %148, i64 3
  %157 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %149, i64 3
  %158 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %150, i64 3
  %159 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %151, i64 3
  %160 = load float, ptr %152, align 4, !invariant.load !1, !noalias !5
  %161 = load float, ptr %153, align 4, !invariant.load !1, !noalias !5
  %162 = load float, ptr %154, align 4, !invariant.load !1, !noalias !5
  %163 = load float, ptr %155, align 4, !invariant.load !1, !noalias !5
  %164 = insertelement <4 x float> poison, float %160, i64 0
  %165 = insertelement <4 x float> %164, float %161, i64 1
  %166 = insertelement <4 x float> %165, float %162, i64 2
  %167 = insertelement <4 x float> %166, float %163, i64 3
  %168 = load float, ptr %156, align 4, !invariant.load !1, !noalias !5
  %169 = load float, ptr %157, align 4, !invariant.load !1, !noalias !5
  %170 = load float, ptr %158, align 4, !invariant.load !1, !noalias !5
  %171 = load float, ptr %159, align 4, !invariant.load !1, !noalias !5
  %172 = insertelement <4 x float> poison, float %168, i64 0
  %173 = insertelement <4 x float> %172, float %169, i64 1
  %174 = insertelement <4 x float> %173, float %170, i64 2
  %175 = insertelement <4 x float> %174, float %171, i64 3
  %176 = fadd reassoc <4 x float> %vec.phi115, %167
  %177 = fadd reassoc <4 x float> %vec.phi116, %175
  %index.next117 = add nuw i64 %index114, 8
  %178 = icmp eq i64 %index.next117, %n.vec112
  br i1 %178, label %middle.block118, label %vector.body113, !llvm.loop !21

middle.block118:                                  ; preds = %vector.body113
  %bin.rdx119 = fadd reassoc <4 x float> %177, %176
  %179 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx119)
  %cmp.n120 = icmp eq i64 %bdim_value, %n.vec112
  br i1 %cmp.n120, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.3, label %reduce.1.inner.loop_body.reduction_dim.0.us.3.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.3.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.2, %middle.block118
  %accumulator_0.050.us.3.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.2 ], [ %179, %middle.block118 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.3.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.2 ], [ %n.vec112, %middle.block118 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.3

reduce.1.inner.loop_body.reduction_dim.0.us.3:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.3.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.3
  %accumulator_0.050.us.3 = phi float [ %add.651.i.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us.3 ], [ %accumulator_0.050.us.3.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.3.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.3 = phi i64 [ %invar.inc1.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us.3 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.3.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.3.preheader ]
  %180 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.3, i64 3
  %181 = load float, ptr %180, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.3 = fadd reassoc float %accumulator_0.050.us.3, %181
  %invar.inc1.us.3 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.3, 1
  %exitcond.3.not = icmp eq i64 %invar.inc1.us.3, %bdim_value
  br i1 %exitcond.3.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.3, label %reduce.1.inner.loop_body.reduction_dim.0.us.3, !llvm.loop !22

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.3: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.3, %middle.block118
  %add.651.i.us.3.lcssa = phi float [ %179, %middle.block118 ], [ %add.651.i.us.3, %reduce.1.inner.loop_body.reduction_dim.0.us.3 ]
  %divide.1.us.3 = fdiv float %add.651.i.us.3.lcssa, %31
  %182 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 12
  store float %divide.1.us.3, ptr %182, align 4, !alias.scope !15, !noalias !16
  %min.iters.check124 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check124, label %reduce.1.inner.loop_body.reduction_dim.0.us.4.preheader, label %vector.ph125

vector.ph125:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.3
  %n.vec127 = and i64 %bdim_value, -8
  br label %vector.body128

vector.body128:                                   ; preds = %vector.body128, %vector.ph125
  %index129 = phi i64 [ 0, %vector.ph125 ], [ %index.next132, %vector.body128 ]
  %vec.phi130 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph125 ], [ %214, %vector.body128 ]
  %vec.phi131 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph125 ], [ %215, %vector.body128 ]
  %183 = or disjoint i64 %index129, 1
  %184 = or disjoint i64 %index129, 2
  %185 = or disjoint i64 %index129, 3
  %186 = or disjoint i64 %index129, 4
  %187 = or disjoint i64 %index129, 5
  %188 = or disjoint i64 %index129, 6
  %189 = or disjoint i64 %index129, 7
  %190 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index129, i64 4
  %191 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %183, i64 4
  %192 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %184, i64 4
  %193 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %185, i64 4
  %194 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %186, i64 4
  %195 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %187, i64 4
  %196 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %188, i64 4
  %197 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %189, i64 4
  %198 = load float, ptr %190, align 16, !invariant.load !1, !noalias !5
  %199 = load float, ptr %191, align 16, !invariant.load !1, !noalias !5
  %200 = load float, ptr %192, align 16, !invariant.load !1, !noalias !5
  %201 = load float, ptr %193, align 16, !invariant.load !1, !noalias !5
  %202 = insertelement <4 x float> poison, float %198, i64 0
  %203 = insertelement <4 x float> %202, float %199, i64 1
  %204 = insertelement <4 x float> %203, float %200, i64 2
  %205 = insertelement <4 x float> %204, float %201, i64 3
  %206 = load float, ptr %194, align 16, !invariant.load !1, !noalias !5
  %207 = load float, ptr %195, align 16, !invariant.load !1, !noalias !5
  %208 = load float, ptr %196, align 16, !invariant.load !1, !noalias !5
  %209 = load float, ptr %197, align 16, !invariant.load !1, !noalias !5
  %210 = insertelement <4 x float> poison, float %206, i64 0
  %211 = insertelement <4 x float> %210, float %207, i64 1
  %212 = insertelement <4 x float> %211, float %208, i64 2
  %213 = insertelement <4 x float> %212, float %209, i64 3
  %214 = fadd reassoc <4 x float> %vec.phi130, %205
  %215 = fadd reassoc <4 x float> %vec.phi131, %213
  %index.next132 = add nuw i64 %index129, 8
  %216 = icmp eq i64 %index.next132, %n.vec127
  br i1 %216, label %middle.block133, label %vector.body128, !llvm.loop !23

middle.block133:                                  ; preds = %vector.body128
  %bin.rdx134 = fadd reassoc <4 x float> %215, %214
  %217 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx134)
  %cmp.n135 = icmp eq i64 %bdim_value, %n.vec127
  br i1 %cmp.n135, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.4, label %reduce.1.inner.loop_body.reduction_dim.0.us.4.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.4.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.3, %middle.block133
  %accumulator_0.050.us.4.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.3 ], [ %217, %middle.block133 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.4.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.3 ], [ %n.vec127, %middle.block133 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.4

reduce.1.inner.loop_body.reduction_dim.0.us.4:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.4.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.4
  %accumulator_0.050.us.4 = phi float [ %add.651.i.us.4, %reduce.1.inner.loop_body.reduction_dim.0.us.4 ], [ %accumulator_0.050.us.4.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.4.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.4 = phi i64 [ %invar.inc1.us.4, %reduce.1.inner.loop_body.reduction_dim.0.us.4 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.4.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.4.preheader ]
  %218 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.4, i64 4
  %219 = load float, ptr %218, align 16, !invariant.load !1, !noalias !5
  %add.651.i.us.4 = fadd reassoc float %accumulator_0.050.us.4, %219
  %invar.inc1.us.4 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.4, 1
  %exitcond.4.not = icmp eq i64 %invar.inc1.us.4, %bdim_value
  br i1 %exitcond.4.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.4, label %reduce.1.inner.loop_body.reduction_dim.0.us.4, !llvm.loop !24

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.4: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.4, %middle.block133
  %add.651.i.us.4.lcssa = phi float [ %217, %middle.block133 ], [ %add.651.i.us.4, %reduce.1.inner.loop_body.reduction_dim.0.us.4 ]
  %divide.1.us.4 = fdiv float %add.651.i.us.4.lcssa, %31
  %220 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 16
  store float %divide.1.us.4, ptr %220, align 16, !alias.scope !15, !noalias !16
  %min.iters.check139 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check139, label %reduce.1.inner.loop_body.reduction_dim.0.us.5.preheader, label %vector.ph140

vector.ph140:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.4
  %n.vec142 = and i64 %bdim_value, -8
  br label %vector.body143

vector.body143:                                   ; preds = %vector.body143, %vector.ph140
  %index144 = phi i64 [ 0, %vector.ph140 ], [ %index.next147, %vector.body143 ]
  %vec.phi145 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph140 ], [ %252, %vector.body143 ]
  %vec.phi146 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph140 ], [ %253, %vector.body143 ]
  %221 = or disjoint i64 %index144, 1
  %222 = or disjoint i64 %index144, 2
  %223 = or disjoint i64 %index144, 3
  %224 = or disjoint i64 %index144, 4
  %225 = or disjoint i64 %index144, 5
  %226 = or disjoint i64 %index144, 6
  %227 = or disjoint i64 %index144, 7
  %228 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index144, i64 5
  %229 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %221, i64 5
  %230 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %222, i64 5
  %231 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %223, i64 5
  %232 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %224, i64 5
  %233 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %225, i64 5
  %234 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %226, i64 5
  %235 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %227, i64 5
  %236 = load float, ptr %228, align 4, !invariant.load !1, !noalias !5
  %237 = load float, ptr %229, align 4, !invariant.load !1, !noalias !5
  %238 = load float, ptr %230, align 4, !invariant.load !1, !noalias !5
  %239 = load float, ptr %231, align 4, !invariant.load !1, !noalias !5
  %240 = insertelement <4 x float> poison, float %236, i64 0
  %241 = insertelement <4 x float> %240, float %237, i64 1
  %242 = insertelement <4 x float> %241, float %238, i64 2
  %243 = insertelement <4 x float> %242, float %239, i64 3
  %244 = load float, ptr %232, align 4, !invariant.load !1, !noalias !5
  %245 = load float, ptr %233, align 4, !invariant.load !1, !noalias !5
  %246 = load float, ptr %234, align 4, !invariant.load !1, !noalias !5
  %247 = load float, ptr %235, align 4, !invariant.load !1, !noalias !5
  %248 = insertelement <4 x float> poison, float %244, i64 0
  %249 = insertelement <4 x float> %248, float %245, i64 1
  %250 = insertelement <4 x float> %249, float %246, i64 2
  %251 = insertelement <4 x float> %250, float %247, i64 3
  %252 = fadd reassoc <4 x float> %vec.phi145, %243
  %253 = fadd reassoc <4 x float> %vec.phi146, %251
  %index.next147 = add nuw i64 %index144, 8
  %254 = icmp eq i64 %index.next147, %n.vec142
  br i1 %254, label %middle.block148, label %vector.body143, !llvm.loop !25

middle.block148:                                  ; preds = %vector.body143
  %bin.rdx149 = fadd reassoc <4 x float> %253, %252
  %255 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx149)
  %cmp.n150 = icmp eq i64 %bdim_value, %n.vec142
  br i1 %cmp.n150, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.5, label %reduce.1.inner.loop_body.reduction_dim.0.us.5.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.5.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.4, %middle.block148
  %accumulator_0.050.us.5.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.4 ], [ %255, %middle.block148 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.5.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.4 ], [ %n.vec142, %middle.block148 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.5

reduce.1.inner.loop_body.reduction_dim.0.us.5:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.5.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.5
  %accumulator_0.050.us.5 = phi float [ %add.651.i.us.5, %reduce.1.inner.loop_body.reduction_dim.0.us.5 ], [ %accumulator_0.050.us.5.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.5.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.5 = phi i64 [ %invar.inc1.us.5, %reduce.1.inner.loop_body.reduction_dim.0.us.5 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.5.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.5.preheader ]
  %256 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.5, i64 5
  %257 = load float, ptr %256, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.5 = fadd reassoc float %accumulator_0.050.us.5, %257
  %invar.inc1.us.5 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.5, 1
  %exitcond.5.not = icmp eq i64 %invar.inc1.us.5, %bdim_value
  br i1 %exitcond.5.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.5, label %reduce.1.inner.loop_body.reduction_dim.0.us.5, !llvm.loop !26

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.5: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.5, %middle.block148
  %add.651.i.us.5.lcssa = phi float [ %255, %middle.block148 ], [ %add.651.i.us.5, %reduce.1.inner.loop_body.reduction_dim.0.us.5 ]
  %divide.1.us.5 = fdiv float %add.651.i.us.5.lcssa, %31
  %258 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 20
  store float %divide.1.us.5, ptr %258, align 4, !alias.scope !15, !noalias !16
  %min.iters.check154 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check154, label %reduce.1.inner.loop_body.reduction_dim.0.us.6.preheader, label %vector.ph155

vector.ph155:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.5
  %n.vec157 = and i64 %bdim_value, -8
  br label %vector.body158

vector.body158:                                   ; preds = %vector.body158, %vector.ph155
  %index159 = phi i64 [ 0, %vector.ph155 ], [ %index.next162, %vector.body158 ]
  %vec.phi160 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph155 ], [ %290, %vector.body158 ]
  %vec.phi161 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph155 ], [ %291, %vector.body158 ]
  %259 = or disjoint i64 %index159, 1
  %260 = or disjoint i64 %index159, 2
  %261 = or disjoint i64 %index159, 3
  %262 = or disjoint i64 %index159, 4
  %263 = or disjoint i64 %index159, 5
  %264 = or disjoint i64 %index159, 6
  %265 = or disjoint i64 %index159, 7
  %266 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index159, i64 6
  %267 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %259, i64 6
  %268 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %260, i64 6
  %269 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %261, i64 6
  %270 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %262, i64 6
  %271 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %263, i64 6
  %272 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %264, i64 6
  %273 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %265, i64 6
  %274 = load float, ptr %266, align 8, !invariant.load !1, !noalias !5
  %275 = load float, ptr %267, align 8, !invariant.load !1, !noalias !5
  %276 = load float, ptr %268, align 8, !invariant.load !1, !noalias !5
  %277 = load float, ptr %269, align 8, !invariant.load !1, !noalias !5
  %278 = insertelement <4 x float> poison, float %274, i64 0
  %279 = insertelement <4 x float> %278, float %275, i64 1
  %280 = insertelement <4 x float> %279, float %276, i64 2
  %281 = insertelement <4 x float> %280, float %277, i64 3
  %282 = load float, ptr %270, align 8, !invariant.load !1, !noalias !5
  %283 = load float, ptr %271, align 8, !invariant.load !1, !noalias !5
  %284 = load float, ptr %272, align 8, !invariant.load !1, !noalias !5
  %285 = load float, ptr %273, align 8, !invariant.load !1, !noalias !5
  %286 = insertelement <4 x float> poison, float %282, i64 0
  %287 = insertelement <4 x float> %286, float %283, i64 1
  %288 = insertelement <4 x float> %287, float %284, i64 2
  %289 = insertelement <4 x float> %288, float %285, i64 3
  %290 = fadd reassoc <4 x float> %vec.phi160, %281
  %291 = fadd reassoc <4 x float> %vec.phi161, %289
  %index.next162 = add nuw i64 %index159, 8
  %292 = icmp eq i64 %index.next162, %n.vec157
  br i1 %292, label %middle.block163, label %vector.body158, !llvm.loop !27

middle.block163:                                  ; preds = %vector.body158
  %bin.rdx164 = fadd reassoc <4 x float> %291, %290
  %293 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx164)
  %cmp.n165 = icmp eq i64 %bdim_value, %n.vec157
  br i1 %cmp.n165, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.6, label %reduce.1.inner.loop_body.reduction_dim.0.us.6.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.6.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.5, %middle.block163
  %accumulator_0.050.us.6.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.5 ], [ %293, %middle.block163 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.6.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.5 ], [ %n.vec157, %middle.block163 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.6

reduce.1.inner.loop_body.reduction_dim.0.us.6:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.6.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.6
  %accumulator_0.050.us.6 = phi float [ %add.651.i.us.6, %reduce.1.inner.loop_body.reduction_dim.0.us.6 ], [ %accumulator_0.050.us.6.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.6.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.6 = phi i64 [ %invar.inc1.us.6, %reduce.1.inner.loop_body.reduction_dim.0.us.6 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.6.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.6.preheader ]
  %294 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.6, i64 6
  %295 = load float, ptr %294, align 8, !invariant.load !1, !noalias !5
  %add.651.i.us.6 = fadd reassoc float %accumulator_0.050.us.6, %295
  %invar.inc1.us.6 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.6, 1
  %exitcond.6.not = icmp eq i64 %invar.inc1.us.6, %bdim_value
  br i1 %exitcond.6.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.6, label %reduce.1.inner.loop_body.reduction_dim.0.us.6, !llvm.loop !28

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.6: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.6, %middle.block163
  %add.651.i.us.6.lcssa = phi float [ %293, %middle.block163 ], [ %add.651.i.us.6, %reduce.1.inner.loop_body.reduction_dim.0.us.6 ]
  %divide.1.us.6 = fdiv float %add.651.i.us.6.lcssa, %31
  %296 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 24
  store float %divide.1.us.6, ptr %296, align 8, !alias.scope !15, !noalias !16
  %min.iters.check169 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check169, label %reduce.1.inner.loop_body.reduction_dim.0.us.7.preheader, label %vector.ph170

vector.ph170:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.6
  %n.vec172 = and i64 %bdim_value, -8
  br label %vector.body173

vector.body173:                                   ; preds = %vector.body173, %vector.ph170
  %index174 = phi i64 [ 0, %vector.ph170 ], [ %index.next177, %vector.body173 ]
  %vec.phi175 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph170 ], [ %328, %vector.body173 ]
  %vec.phi176 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph170 ], [ %329, %vector.body173 ]
  %297 = or disjoint i64 %index174, 1
  %298 = or disjoint i64 %index174, 2
  %299 = or disjoint i64 %index174, 3
  %300 = or disjoint i64 %index174, 4
  %301 = or disjoint i64 %index174, 5
  %302 = or disjoint i64 %index174, 6
  %303 = or disjoint i64 %index174, 7
  %304 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index174, i64 7
  %305 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %297, i64 7
  %306 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %298, i64 7
  %307 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %299, i64 7
  %308 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %300, i64 7
  %309 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %301, i64 7
  %310 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %302, i64 7
  %311 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %303, i64 7
  %312 = load float, ptr %304, align 4, !invariant.load !1, !noalias !5
  %313 = load float, ptr %305, align 4, !invariant.load !1, !noalias !5
  %314 = load float, ptr %306, align 4, !invariant.load !1, !noalias !5
  %315 = load float, ptr %307, align 4, !invariant.load !1, !noalias !5
  %316 = insertelement <4 x float> poison, float %312, i64 0
  %317 = insertelement <4 x float> %316, float %313, i64 1
  %318 = insertelement <4 x float> %317, float %314, i64 2
  %319 = insertelement <4 x float> %318, float %315, i64 3
  %320 = load float, ptr %308, align 4, !invariant.load !1, !noalias !5
  %321 = load float, ptr %309, align 4, !invariant.load !1, !noalias !5
  %322 = load float, ptr %310, align 4, !invariant.load !1, !noalias !5
  %323 = load float, ptr %311, align 4, !invariant.load !1, !noalias !5
  %324 = insertelement <4 x float> poison, float %320, i64 0
  %325 = insertelement <4 x float> %324, float %321, i64 1
  %326 = insertelement <4 x float> %325, float %322, i64 2
  %327 = insertelement <4 x float> %326, float %323, i64 3
  %328 = fadd reassoc <4 x float> %vec.phi175, %319
  %329 = fadd reassoc <4 x float> %vec.phi176, %327
  %index.next177 = add nuw i64 %index174, 8
  %330 = icmp eq i64 %index.next177, %n.vec172
  br i1 %330, label %middle.block178, label %vector.body173, !llvm.loop !29

middle.block178:                                  ; preds = %vector.body173
  %bin.rdx179 = fadd reassoc <4 x float> %329, %328
  %331 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx179)
  %cmp.n180 = icmp eq i64 %bdim_value, %n.vec172
  br i1 %cmp.n180, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.7, label %reduce.1.inner.loop_body.reduction_dim.0.us.7.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.7.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.6, %middle.block178
  %accumulator_0.050.us.7.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.6 ], [ %331, %middle.block178 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.7.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.6 ], [ %n.vec172, %middle.block178 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.7

reduce.1.inner.loop_body.reduction_dim.0.us.7:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.7.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.7
  %accumulator_0.050.us.7 = phi float [ %add.651.i.us.7, %reduce.1.inner.loop_body.reduction_dim.0.us.7 ], [ %accumulator_0.050.us.7.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.7.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.7 = phi i64 [ %invar.inc1.us.7, %reduce.1.inner.loop_body.reduction_dim.0.us.7 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.7.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.7.preheader ]
  %332 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.7, i64 7
  %333 = load float, ptr %332, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.7 = fadd reassoc float %accumulator_0.050.us.7, %333
  %invar.inc1.us.7 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.7, 1
  %exitcond.7.not = icmp eq i64 %invar.inc1.us.7, %bdim_value
  br i1 %exitcond.7.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.7, label %reduce.1.inner.loop_body.reduction_dim.0.us.7, !llvm.loop !30

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.7: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.7, %middle.block178
  %add.651.i.us.7.lcssa = phi float [ %331, %middle.block178 ], [ %add.651.i.us.7, %reduce.1.inner.loop_body.reduction_dim.0.us.7 ]
  %divide.1.us.7 = fdiv float %add.651.i.us.7.lcssa, %31
  %334 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 28
  store float %divide.1.us.7, ptr %334, align 4, !alias.scope !15, !noalias !16
  %min.iters.check184 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check184, label %reduce.1.inner.loop_body.reduction_dim.0.us.8.preheader, label %vector.ph185

vector.ph185:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.7
  %n.vec187 = and i64 %bdim_value, -8
  br label %vector.body188

vector.body188:                                   ; preds = %vector.body188, %vector.ph185
  %index189 = phi i64 [ 0, %vector.ph185 ], [ %index.next192, %vector.body188 ]
  %vec.phi190 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph185 ], [ %366, %vector.body188 ]
  %vec.phi191 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph185 ], [ %367, %vector.body188 ]
  %335 = or disjoint i64 %index189, 1
  %336 = or disjoint i64 %index189, 2
  %337 = or disjoint i64 %index189, 3
  %338 = or disjoint i64 %index189, 4
  %339 = or disjoint i64 %index189, 5
  %340 = or disjoint i64 %index189, 6
  %341 = or disjoint i64 %index189, 7
  %342 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index189, i64 8
  %343 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %335, i64 8
  %344 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %336, i64 8
  %345 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %337, i64 8
  %346 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %338, i64 8
  %347 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %339, i64 8
  %348 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %340, i64 8
  %349 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %341, i64 8
  %350 = load float, ptr %342, align 32, !invariant.load !1, !noalias !5
  %351 = load float, ptr %343, align 32, !invariant.load !1, !noalias !5
  %352 = load float, ptr %344, align 32, !invariant.load !1, !noalias !5
  %353 = load float, ptr %345, align 32, !invariant.load !1, !noalias !5
  %354 = insertelement <4 x float> poison, float %350, i64 0
  %355 = insertelement <4 x float> %354, float %351, i64 1
  %356 = insertelement <4 x float> %355, float %352, i64 2
  %357 = insertelement <4 x float> %356, float %353, i64 3
  %358 = load float, ptr %346, align 32, !invariant.load !1, !noalias !5
  %359 = load float, ptr %347, align 32, !invariant.load !1, !noalias !5
  %360 = load float, ptr %348, align 32, !invariant.load !1, !noalias !5
  %361 = load float, ptr %349, align 32, !invariant.load !1, !noalias !5
  %362 = insertelement <4 x float> poison, float %358, i64 0
  %363 = insertelement <4 x float> %362, float %359, i64 1
  %364 = insertelement <4 x float> %363, float %360, i64 2
  %365 = insertelement <4 x float> %364, float %361, i64 3
  %366 = fadd reassoc <4 x float> %vec.phi190, %357
  %367 = fadd reassoc <4 x float> %vec.phi191, %365
  %index.next192 = add nuw i64 %index189, 8
  %368 = icmp eq i64 %index.next192, %n.vec187
  br i1 %368, label %middle.block193, label %vector.body188, !llvm.loop !31

middle.block193:                                  ; preds = %vector.body188
  %bin.rdx194 = fadd reassoc <4 x float> %367, %366
  %369 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx194)
  %cmp.n195 = icmp eq i64 %bdim_value, %n.vec187
  br i1 %cmp.n195, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.8, label %reduce.1.inner.loop_body.reduction_dim.0.us.8.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.8.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.7, %middle.block193
  %accumulator_0.050.us.8.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.7 ], [ %369, %middle.block193 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.8.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.7 ], [ %n.vec187, %middle.block193 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.8

reduce.1.inner.loop_body.reduction_dim.0.us.8:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.8.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.8
  %accumulator_0.050.us.8 = phi float [ %add.651.i.us.8, %reduce.1.inner.loop_body.reduction_dim.0.us.8 ], [ %accumulator_0.050.us.8.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.8.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.8 = phi i64 [ %invar.inc1.us.8, %reduce.1.inner.loop_body.reduction_dim.0.us.8 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.8.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.8.preheader ]
  %370 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.8, i64 8
  %371 = load float, ptr %370, align 32, !invariant.load !1, !noalias !5
  %add.651.i.us.8 = fadd reassoc float %accumulator_0.050.us.8, %371
  %invar.inc1.us.8 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.8, 1
  %exitcond.8.not = icmp eq i64 %invar.inc1.us.8, %bdim_value
  br i1 %exitcond.8.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.8, label %reduce.1.inner.loop_body.reduction_dim.0.us.8, !llvm.loop !32

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.8: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.8, %middle.block193
  %add.651.i.us.8.lcssa = phi float [ %369, %middle.block193 ], [ %add.651.i.us.8, %reduce.1.inner.loop_body.reduction_dim.0.us.8 ]
  %divide.1.us.8 = fdiv float %add.651.i.us.8.lcssa, %31
  %372 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 32
  store float %divide.1.us.8, ptr %372, align 32, !alias.scope !15, !noalias !16
  %min.iters.check199 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check199, label %reduce.1.inner.loop_body.reduction_dim.0.us.9.preheader, label %vector.ph200

vector.ph200:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.8
  %n.vec202 = and i64 %bdim_value, -8
  br label %vector.body203

vector.body203:                                   ; preds = %vector.body203, %vector.ph200
  %index204 = phi i64 [ 0, %vector.ph200 ], [ %index.next207, %vector.body203 ]
  %vec.phi205 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph200 ], [ %404, %vector.body203 ]
  %vec.phi206 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph200 ], [ %405, %vector.body203 ]
  %373 = or disjoint i64 %index204, 1
  %374 = or disjoint i64 %index204, 2
  %375 = or disjoint i64 %index204, 3
  %376 = or disjoint i64 %index204, 4
  %377 = or disjoint i64 %index204, 5
  %378 = or disjoint i64 %index204, 6
  %379 = or disjoint i64 %index204, 7
  %380 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index204, i64 9
  %381 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %373, i64 9
  %382 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %374, i64 9
  %383 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %375, i64 9
  %384 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %376, i64 9
  %385 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %377, i64 9
  %386 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %378, i64 9
  %387 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %379, i64 9
  %388 = load float, ptr %380, align 4, !invariant.load !1, !noalias !5
  %389 = load float, ptr %381, align 4, !invariant.load !1, !noalias !5
  %390 = load float, ptr %382, align 4, !invariant.load !1, !noalias !5
  %391 = load float, ptr %383, align 4, !invariant.load !1, !noalias !5
  %392 = insertelement <4 x float> poison, float %388, i64 0
  %393 = insertelement <4 x float> %392, float %389, i64 1
  %394 = insertelement <4 x float> %393, float %390, i64 2
  %395 = insertelement <4 x float> %394, float %391, i64 3
  %396 = load float, ptr %384, align 4, !invariant.load !1, !noalias !5
  %397 = load float, ptr %385, align 4, !invariant.load !1, !noalias !5
  %398 = load float, ptr %386, align 4, !invariant.load !1, !noalias !5
  %399 = load float, ptr %387, align 4, !invariant.load !1, !noalias !5
  %400 = insertelement <4 x float> poison, float %396, i64 0
  %401 = insertelement <4 x float> %400, float %397, i64 1
  %402 = insertelement <4 x float> %401, float %398, i64 2
  %403 = insertelement <4 x float> %402, float %399, i64 3
  %404 = fadd reassoc <4 x float> %vec.phi205, %395
  %405 = fadd reassoc <4 x float> %vec.phi206, %403
  %index.next207 = add nuw i64 %index204, 8
  %406 = icmp eq i64 %index.next207, %n.vec202
  br i1 %406, label %middle.block208, label %vector.body203, !llvm.loop !33

middle.block208:                                  ; preds = %vector.body203
  %bin.rdx209 = fadd reassoc <4 x float> %405, %404
  %407 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx209)
  %cmp.n210 = icmp eq i64 %bdim_value, %n.vec202
  br i1 %cmp.n210, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.9, label %reduce.1.inner.loop_body.reduction_dim.0.us.9.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.9.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.8, %middle.block208
  %accumulator_0.050.us.9.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.8 ], [ %407, %middle.block208 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.9.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.8 ], [ %n.vec202, %middle.block208 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.9

reduce.1.inner.loop_body.reduction_dim.0.us.9:    ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.9.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.9
  %accumulator_0.050.us.9 = phi float [ %add.651.i.us.9, %reduce.1.inner.loop_body.reduction_dim.0.us.9 ], [ %accumulator_0.050.us.9.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.9.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.9 = phi i64 [ %invar.inc1.us.9, %reduce.1.inner.loop_body.reduction_dim.0.us.9 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.9.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.9.preheader ]
  %408 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.9, i64 9
  %409 = load float, ptr %408, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.9 = fadd reassoc float %accumulator_0.050.us.9, %409
  %invar.inc1.us.9 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.9, 1
  %exitcond.9.not = icmp eq i64 %invar.inc1.us.9, %bdim_value
  br i1 %exitcond.9.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.9, label %reduce.1.inner.loop_body.reduction_dim.0.us.9, !llvm.loop !34

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.9: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.9, %middle.block208
  %add.651.i.us.9.lcssa = phi float [ %407, %middle.block208 ], [ %add.651.i.us.9, %reduce.1.inner.loop_body.reduction_dim.0.us.9 ]
  %divide.1.us.9 = fdiv float %add.651.i.us.9.lcssa, %31
  %410 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 36
  store float %divide.1.us.9, ptr %410, align 4, !alias.scope !15, !noalias !16
  %min.iters.check214 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check214, label %reduce.1.inner.loop_body.reduction_dim.0.us.10.preheader, label %vector.ph215

vector.ph215:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.9
  %n.vec217 = and i64 %bdim_value, -8
  br label %vector.body218

vector.body218:                                   ; preds = %vector.body218, %vector.ph215
  %index219 = phi i64 [ 0, %vector.ph215 ], [ %index.next222, %vector.body218 ]
  %vec.phi220 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph215 ], [ %442, %vector.body218 ]
  %vec.phi221 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph215 ], [ %443, %vector.body218 ]
  %411 = or disjoint i64 %index219, 1
  %412 = or disjoint i64 %index219, 2
  %413 = or disjoint i64 %index219, 3
  %414 = or disjoint i64 %index219, 4
  %415 = or disjoint i64 %index219, 5
  %416 = or disjoint i64 %index219, 6
  %417 = or disjoint i64 %index219, 7
  %418 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index219, i64 10
  %419 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %411, i64 10
  %420 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %412, i64 10
  %421 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %413, i64 10
  %422 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %414, i64 10
  %423 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %415, i64 10
  %424 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %416, i64 10
  %425 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %417, i64 10
  %426 = load float, ptr %418, align 8, !invariant.load !1, !noalias !5
  %427 = load float, ptr %419, align 8, !invariant.load !1, !noalias !5
  %428 = load float, ptr %420, align 8, !invariant.load !1, !noalias !5
  %429 = load float, ptr %421, align 8, !invariant.load !1, !noalias !5
  %430 = insertelement <4 x float> poison, float %426, i64 0
  %431 = insertelement <4 x float> %430, float %427, i64 1
  %432 = insertelement <4 x float> %431, float %428, i64 2
  %433 = insertelement <4 x float> %432, float %429, i64 3
  %434 = load float, ptr %422, align 8, !invariant.load !1, !noalias !5
  %435 = load float, ptr %423, align 8, !invariant.load !1, !noalias !5
  %436 = load float, ptr %424, align 8, !invariant.load !1, !noalias !5
  %437 = load float, ptr %425, align 8, !invariant.load !1, !noalias !5
  %438 = insertelement <4 x float> poison, float %434, i64 0
  %439 = insertelement <4 x float> %438, float %435, i64 1
  %440 = insertelement <4 x float> %439, float %436, i64 2
  %441 = insertelement <4 x float> %440, float %437, i64 3
  %442 = fadd reassoc <4 x float> %vec.phi220, %433
  %443 = fadd reassoc <4 x float> %vec.phi221, %441
  %index.next222 = add nuw i64 %index219, 8
  %444 = icmp eq i64 %index.next222, %n.vec217
  br i1 %444, label %middle.block223, label %vector.body218, !llvm.loop !35

middle.block223:                                  ; preds = %vector.body218
  %bin.rdx224 = fadd reassoc <4 x float> %443, %442
  %445 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx224)
  %cmp.n225 = icmp eq i64 %bdim_value, %n.vec217
  br i1 %cmp.n225, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.10, label %reduce.1.inner.loop_body.reduction_dim.0.us.10.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.10.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.9, %middle.block223
  %accumulator_0.050.us.10.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.9 ], [ %445, %middle.block223 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.10.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.9 ], [ %n.vec217, %middle.block223 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.10

reduce.1.inner.loop_body.reduction_dim.0.us.10:   ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.10.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.10
  %accumulator_0.050.us.10 = phi float [ %add.651.i.us.10, %reduce.1.inner.loop_body.reduction_dim.0.us.10 ], [ %accumulator_0.050.us.10.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.10.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.10 = phi i64 [ %invar.inc1.us.10, %reduce.1.inner.loop_body.reduction_dim.0.us.10 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.10.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.10.preheader ]
  %446 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.10, i64 10
  %447 = load float, ptr %446, align 8, !invariant.load !1, !noalias !5
  %add.651.i.us.10 = fadd reassoc float %accumulator_0.050.us.10, %447
  %invar.inc1.us.10 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.10, 1
  %exitcond.10.not = icmp eq i64 %invar.inc1.us.10, %bdim_value
  br i1 %exitcond.10.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.10, label %reduce.1.inner.loop_body.reduction_dim.0.us.10, !llvm.loop !36

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.10: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.10, %middle.block223
  %add.651.i.us.10.lcssa = phi float [ %445, %middle.block223 ], [ %add.651.i.us.10, %reduce.1.inner.loop_body.reduction_dim.0.us.10 ]
  %divide.1.us.10 = fdiv float %add.651.i.us.10.lcssa, %31
  %448 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 40
  store float %divide.1.us.10, ptr %448, align 8, !alias.scope !15, !noalias !16
  %min.iters.check229 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check229, label %reduce.1.inner.loop_body.reduction_dim.0.us.11.preheader, label %vector.ph230

vector.ph230:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.10
  %n.vec232 = and i64 %bdim_value, -8
  br label %vector.body233

vector.body233:                                   ; preds = %vector.body233, %vector.ph230
  %index234 = phi i64 [ 0, %vector.ph230 ], [ %index.next237, %vector.body233 ]
  %vec.phi235 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph230 ], [ %480, %vector.body233 ]
  %vec.phi236 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph230 ], [ %481, %vector.body233 ]
  %449 = or disjoint i64 %index234, 1
  %450 = or disjoint i64 %index234, 2
  %451 = or disjoint i64 %index234, 3
  %452 = or disjoint i64 %index234, 4
  %453 = or disjoint i64 %index234, 5
  %454 = or disjoint i64 %index234, 6
  %455 = or disjoint i64 %index234, 7
  %456 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index234, i64 11
  %457 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %449, i64 11
  %458 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %450, i64 11
  %459 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %451, i64 11
  %460 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %452, i64 11
  %461 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %453, i64 11
  %462 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %454, i64 11
  %463 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %455, i64 11
  %464 = load float, ptr %456, align 4, !invariant.load !1, !noalias !5
  %465 = load float, ptr %457, align 4, !invariant.load !1, !noalias !5
  %466 = load float, ptr %458, align 4, !invariant.load !1, !noalias !5
  %467 = load float, ptr %459, align 4, !invariant.load !1, !noalias !5
  %468 = insertelement <4 x float> poison, float %464, i64 0
  %469 = insertelement <4 x float> %468, float %465, i64 1
  %470 = insertelement <4 x float> %469, float %466, i64 2
  %471 = insertelement <4 x float> %470, float %467, i64 3
  %472 = load float, ptr %460, align 4, !invariant.load !1, !noalias !5
  %473 = load float, ptr %461, align 4, !invariant.load !1, !noalias !5
  %474 = load float, ptr %462, align 4, !invariant.load !1, !noalias !5
  %475 = load float, ptr %463, align 4, !invariant.load !1, !noalias !5
  %476 = insertelement <4 x float> poison, float %472, i64 0
  %477 = insertelement <4 x float> %476, float %473, i64 1
  %478 = insertelement <4 x float> %477, float %474, i64 2
  %479 = insertelement <4 x float> %478, float %475, i64 3
  %480 = fadd reassoc <4 x float> %vec.phi235, %471
  %481 = fadd reassoc <4 x float> %vec.phi236, %479
  %index.next237 = add nuw i64 %index234, 8
  %482 = icmp eq i64 %index.next237, %n.vec232
  br i1 %482, label %middle.block238, label %vector.body233, !llvm.loop !37

middle.block238:                                  ; preds = %vector.body233
  %bin.rdx239 = fadd reassoc <4 x float> %481, %480
  %483 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx239)
  %cmp.n240 = icmp eq i64 %bdim_value, %n.vec232
  br i1 %cmp.n240, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.11, label %reduce.1.inner.loop_body.reduction_dim.0.us.11.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.11.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.10, %middle.block238
  %accumulator_0.050.us.11.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.10 ], [ %483, %middle.block238 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.11.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.10 ], [ %n.vec232, %middle.block238 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.11

reduce.1.inner.loop_body.reduction_dim.0.us.11:   ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.11.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.11
  %accumulator_0.050.us.11 = phi float [ %add.651.i.us.11, %reduce.1.inner.loop_body.reduction_dim.0.us.11 ], [ %accumulator_0.050.us.11.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.11.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.11 = phi i64 [ %invar.inc1.us.11, %reduce.1.inner.loop_body.reduction_dim.0.us.11 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.11.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.11.preheader ]
  %484 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.11, i64 11
  %485 = load float, ptr %484, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.11 = fadd reassoc float %accumulator_0.050.us.11, %485
  %invar.inc1.us.11 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.11, 1
  %exitcond.11.not = icmp eq i64 %invar.inc1.us.11, %bdim_value
  br i1 %exitcond.11.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.11, label %reduce.1.inner.loop_body.reduction_dim.0.us.11, !llvm.loop !38

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.11: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.11, %middle.block238
  %add.651.i.us.11.lcssa = phi float [ %483, %middle.block238 ], [ %add.651.i.us.11, %reduce.1.inner.loop_body.reduction_dim.0.us.11 ]
  %divide.1.us.11 = fdiv float %add.651.i.us.11.lcssa, %31
  %486 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 44
  store float %divide.1.us.11, ptr %486, align 4, !alias.scope !15, !noalias !16
  %min.iters.check244 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check244, label %reduce.1.inner.loop_body.reduction_dim.0.us.12.preheader, label %vector.ph245

vector.ph245:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.11
  %n.vec247 = and i64 %bdim_value, -8
  br label %vector.body248

vector.body248:                                   ; preds = %vector.body248, %vector.ph245
  %index249 = phi i64 [ 0, %vector.ph245 ], [ %index.next252, %vector.body248 ]
  %vec.phi250 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph245 ], [ %518, %vector.body248 ]
  %vec.phi251 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph245 ], [ %519, %vector.body248 ]
  %487 = or disjoint i64 %index249, 1
  %488 = or disjoint i64 %index249, 2
  %489 = or disjoint i64 %index249, 3
  %490 = or disjoint i64 %index249, 4
  %491 = or disjoint i64 %index249, 5
  %492 = or disjoint i64 %index249, 6
  %493 = or disjoint i64 %index249, 7
  %494 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index249, i64 12
  %495 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %487, i64 12
  %496 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %488, i64 12
  %497 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %489, i64 12
  %498 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %490, i64 12
  %499 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %491, i64 12
  %500 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %492, i64 12
  %501 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %493, i64 12
  %502 = load float, ptr %494, align 16, !invariant.load !1, !noalias !5
  %503 = load float, ptr %495, align 16, !invariant.load !1, !noalias !5
  %504 = load float, ptr %496, align 16, !invariant.load !1, !noalias !5
  %505 = load float, ptr %497, align 16, !invariant.load !1, !noalias !5
  %506 = insertelement <4 x float> poison, float %502, i64 0
  %507 = insertelement <4 x float> %506, float %503, i64 1
  %508 = insertelement <4 x float> %507, float %504, i64 2
  %509 = insertelement <4 x float> %508, float %505, i64 3
  %510 = load float, ptr %498, align 16, !invariant.load !1, !noalias !5
  %511 = load float, ptr %499, align 16, !invariant.load !1, !noalias !5
  %512 = load float, ptr %500, align 16, !invariant.load !1, !noalias !5
  %513 = load float, ptr %501, align 16, !invariant.load !1, !noalias !5
  %514 = insertelement <4 x float> poison, float %510, i64 0
  %515 = insertelement <4 x float> %514, float %511, i64 1
  %516 = insertelement <4 x float> %515, float %512, i64 2
  %517 = insertelement <4 x float> %516, float %513, i64 3
  %518 = fadd reassoc <4 x float> %vec.phi250, %509
  %519 = fadd reassoc <4 x float> %vec.phi251, %517
  %index.next252 = add nuw i64 %index249, 8
  %520 = icmp eq i64 %index.next252, %n.vec247
  br i1 %520, label %middle.block253, label %vector.body248, !llvm.loop !39

middle.block253:                                  ; preds = %vector.body248
  %bin.rdx254 = fadd reassoc <4 x float> %519, %518
  %521 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx254)
  %cmp.n255 = icmp eq i64 %bdim_value, %n.vec247
  br i1 %cmp.n255, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.12, label %reduce.1.inner.loop_body.reduction_dim.0.us.12.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.12.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.11, %middle.block253
  %accumulator_0.050.us.12.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.11 ], [ %521, %middle.block253 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.12.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.11 ], [ %n.vec247, %middle.block253 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.12

reduce.1.inner.loop_body.reduction_dim.0.us.12:   ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.12.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.12
  %accumulator_0.050.us.12 = phi float [ %add.651.i.us.12, %reduce.1.inner.loop_body.reduction_dim.0.us.12 ], [ %accumulator_0.050.us.12.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.12.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.12 = phi i64 [ %invar.inc1.us.12, %reduce.1.inner.loop_body.reduction_dim.0.us.12 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.12.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.12.preheader ]
  %522 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.12, i64 12
  %523 = load float, ptr %522, align 16, !invariant.load !1, !noalias !5
  %add.651.i.us.12 = fadd reassoc float %accumulator_0.050.us.12, %523
  %invar.inc1.us.12 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.12, 1
  %exitcond.12.not = icmp eq i64 %invar.inc1.us.12, %bdim_value
  br i1 %exitcond.12.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.12, label %reduce.1.inner.loop_body.reduction_dim.0.us.12, !llvm.loop !40

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.12: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.12, %middle.block253
  %add.651.i.us.12.lcssa = phi float [ %521, %middle.block253 ], [ %add.651.i.us.12, %reduce.1.inner.loop_body.reduction_dim.0.us.12 ]
  %divide.1.us.12 = fdiv float %add.651.i.us.12.lcssa, %31
  %524 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 48
  store float %divide.1.us.12, ptr %524, align 16, !alias.scope !15, !noalias !16
  %min.iters.check259 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check259, label %reduce.1.inner.loop_body.reduction_dim.0.us.13.preheader, label %vector.ph260

vector.ph260:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.12
  %n.vec262 = and i64 %bdim_value, -8
  br label %vector.body263

vector.body263:                                   ; preds = %vector.body263, %vector.ph260
  %index264 = phi i64 [ 0, %vector.ph260 ], [ %index.next267, %vector.body263 ]
  %vec.phi265 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph260 ], [ %556, %vector.body263 ]
  %vec.phi266 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph260 ], [ %557, %vector.body263 ]
  %525 = or disjoint i64 %index264, 1
  %526 = or disjoint i64 %index264, 2
  %527 = or disjoint i64 %index264, 3
  %528 = or disjoint i64 %index264, 4
  %529 = or disjoint i64 %index264, 5
  %530 = or disjoint i64 %index264, 6
  %531 = or disjoint i64 %index264, 7
  %532 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index264, i64 13
  %533 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %525, i64 13
  %534 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %526, i64 13
  %535 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %527, i64 13
  %536 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %528, i64 13
  %537 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %529, i64 13
  %538 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %530, i64 13
  %539 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %531, i64 13
  %540 = load float, ptr %532, align 4, !invariant.load !1, !noalias !5
  %541 = load float, ptr %533, align 4, !invariant.load !1, !noalias !5
  %542 = load float, ptr %534, align 4, !invariant.load !1, !noalias !5
  %543 = load float, ptr %535, align 4, !invariant.load !1, !noalias !5
  %544 = insertelement <4 x float> poison, float %540, i64 0
  %545 = insertelement <4 x float> %544, float %541, i64 1
  %546 = insertelement <4 x float> %545, float %542, i64 2
  %547 = insertelement <4 x float> %546, float %543, i64 3
  %548 = load float, ptr %536, align 4, !invariant.load !1, !noalias !5
  %549 = load float, ptr %537, align 4, !invariant.load !1, !noalias !5
  %550 = load float, ptr %538, align 4, !invariant.load !1, !noalias !5
  %551 = load float, ptr %539, align 4, !invariant.load !1, !noalias !5
  %552 = insertelement <4 x float> poison, float %548, i64 0
  %553 = insertelement <4 x float> %552, float %549, i64 1
  %554 = insertelement <4 x float> %553, float %550, i64 2
  %555 = insertelement <4 x float> %554, float %551, i64 3
  %556 = fadd reassoc <4 x float> %vec.phi265, %547
  %557 = fadd reassoc <4 x float> %vec.phi266, %555
  %index.next267 = add nuw i64 %index264, 8
  %558 = icmp eq i64 %index.next267, %n.vec262
  br i1 %558, label %middle.block268, label %vector.body263, !llvm.loop !41

middle.block268:                                  ; preds = %vector.body263
  %bin.rdx269 = fadd reassoc <4 x float> %557, %556
  %559 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx269)
  %cmp.n270 = icmp eq i64 %bdim_value, %n.vec262
  br i1 %cmp.n270, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.13, label %reduce.1.inner.loop_body.reduction_dim.0.us.13.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.13.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.12, %middle.block268
  %accumulator_0.050.us.13.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.12 ], [ %559, %middle.block268 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.13.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.12 ], [ %n.vec262, %middle.block268 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.13

reduce.1.inner.loop_body.reduction_dim.0.us.13:   ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.13.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.13
  %accumulator_0.050.us.13 = phi float [ %add.651.i.us.13, %reduce.1.inner.loop_body.reduction_dim.0.us.13 ], [ %accumulator_0.050.us.13.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.13.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.13 = phi i64 [ %invar.inc1.us.13, %reduce.1.inner.loop_body.reduction_dim.0.us.13 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.13.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.13.preheader ]
  %560 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.13, i64 13
  %561 = load float, ptr %560, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.13 = fadd reassoc float %accumulator_0.050.us.13, %561
  %invar.inc1.us.13 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.13, 1
  %exitcond.13.not = icmp eq i64 %invar.inc1.us.13, %bdim_value
  br i1 %exitcond.13.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.13, label %reduce.1.inner.loop_body.reduction_dim.0.us.13, !llvm.loop !42

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.13: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.13, %middle.block268
  %add.651.i.us.13.lcssa = phi float [ %559, %middle.block268 ], [ %add.651.i.us.13, %reduce.1.inner.loop_body.reduction_dim.0.us.13 ]
  %divide.1.us.13 = fdiv float %add.651.i.us.13.lcssa, %31
  %562 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 52
  store float %divide.1.us.13, ptr %562, align 4, !alias.scope !15, !noalias !16
  %min.iters.check274 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check274, label %reduce.1.inner.loop_body.reduction_dim.0.us.14.preheader, label %vector.ph275

vector.ph275:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.13
  %n.vec277 = and i64 %bdim_value, -8
  br label %vector.body278

vector.body278:                                   ; preds = %vector.body278, %vector.ph275
  %index279 = phi i64 [ 0, %vector.ph275 ], [ %index.next282, %vector.body278 ]
  %vec.phi280 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph275 ], [ %594, %vector.body278 ]
  %vec.phi281 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph275 ], [ %595, %vector.body278 ]
  %563 = or disjoint i64 %index279, 1
  %564 = or disjoint i64 %index279, 2
  %565 = or disjoint i64 %index279, 3
  %566 = or disjoint i64 %index279, 4
  %567 = or disjoint i64 %index279, 5
  %568 = or disjoint i64 %index279, 6
  %569 = or disjoint i64 %index279, 7
  %570 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index279, i64 14
  %571 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %563, i64 14
  %572 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %564, i64 14
  %573 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %565, i64 14
  %574 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %566, i64 14
  %575 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %567, i64 14
  %576 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %568, i64 14
  %577 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %569, i64 14
  %578 = load float, ptr %570, align 8, !invariant.load !1, !noalias !5
  %579 = load float, ptr %571, align 8, !invariant.load !1, !noalias !5
  %580 = load float, ptr %572, align 8, !invariant.load !1, !noalias !5
  %581 = load float, ptr %573, align 8, !invariant.load !1, !noalias !5
  %582 = insertelement <4 x float> poison, float %578, i64 0
  %583 = insertelement <4 x float> %582, float %579, i64 1
  %584 = insertelement <4 x float> %583, float %580, i64 2
  %585 = insertelement <4 x float> %584, float %581, i64 3
  %586 = load float, ptr %574, align 8, !invariant.load !1, !noalias !5
  %587 = load float, ptr %575, align 8, !invariant.load !1, !noalias !5
  %588 = load float, ptr %576, align 8, !invariant.load !1, !noalias !5
  %589 = load float, ptr %577, align 8, !invariant.load !1, !noalias !5
  %590 = insertelement <4 x float> poison, float %586, i64 0
  %591 = insertelement <4 x float> %590, float %587, i64 1
  %592 = insertelement <4 x float> %591, float %588, i64 2
  %593 = insertelement <4 x float> %592, float %589, i64 3
  %594 = fadd reassoc <4 x float> %vec.phi280, %585
  %595 = fadd reassoc <4 x float> %vec.phi281, %593
  %index.next282 = add nuw i64 %index279, 8
  %596 = icmp eq i64 %index.next282, %n.vec277
  br i1 %596, label %middle.block283, label %vector.body278, !llvm.loop !43

middle.block283:                                  ; preds = %vector.body278
  %bin.rdx284 = fadd reassoc <4 x float> %595, %594
  %597 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx284)
  %cmp.n285 = icmp eq i64 %bdim_value, %n.vec277
  br i1 %cmp.n285, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.14, label %reduce.1.inner.loop_body.reduction_dim.0.us.14.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.14.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.13, %middle.block283
  %accumulator_0.050.us.14.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.13 ], [ %597, %middle.block283 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.14.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.13 ], [ %n.vec277, %middle.block283 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.14

reduce.1.inner.loop_body.reduction_dim.0.us.14:   ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.14.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.14
  %accumulator_0.050.us.14 = phi float [ %add.651.i.us.14, %reduce.1.inner.loop_body.reduction_dim.0.us.14 ], [ %accumulator_0.050.us.14.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.14.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.14 = phi i64 [ %invar.inc1.us.14, %reduce.1.inner.loop_body.reduction_dim.0.us.14 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.14.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.14.preheader ]
  %598 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.14, i64 14
  %599 = load float, ptr %598, align 8, !invariant.load !1, !noalias !5
  %add.651.i.us.14 = fadd reassoc float %accumulator_0.050.us.14, %599
  %invar.inc1.us.14 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.14, 1
  %exitcond.14.not = icmp eq i64 %invar.inc1.us.14, %bdim_value
  br i1 %exitcond.14.not, label %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.14, label %reduce.1.inner.loop_body.reduction_dim.0.us.14, !llvm.loop !44

reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.14: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.14, %middle.block283
  %add.651.i.us.14.lcssa = phi float [ %597, %middle.block283 ], [ %add.651.i.us.14, %reduce.1.inner.loop_body.reduction_dim.0.us.14 ]
  %divide.1.us.14 = fdiv float %add.651.i.us.14.lcssa, %31
  %600 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 56
  store float %divide.1.us.14, ptr %600, align 8, !alias.scope !15, !noalias !16
  %min.iters.check289 = icmp ult i64 %bdim_value, 8
  br i1 %min.iters.check289, label %reduce.1.inner.loop_body.reduction_dim.0.us.15.preheader, label %vector.ph290

vector.ph290:                                     ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.14
  %n.vec292 = and i64 %bdim_value, -8
  br label %vector.body293

vector.body293:                                   ; preds = %vector.body293, %vector.ph290
  %index294 = phi i64 [ 0, %vector.ph290 ], [ %index.next297, %vector.body293 ]
  %vec.phi295 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph290 ], [ %632, %vector.body293 ]
  %vec.phi296 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph290 ], [ %633, %vector.body293 ]
  %601 = or disjoint i64 %index294, 1
  %602 = or disjoint i64 %index294, 2
  %603 = or disjoint i64 %index294, 3
  %604 = or disjoint i64 %index294, 4
  %605 = or disjoint i64 %index294, 5
  %606 = or disjoint i64 %index294, 6
  %607 = or disjoint i64 %index294, 7
  %608 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index294, i64 15
  %609 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %601, i64 15
  %610 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %602, i64 15
  %611 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %603, i64 15
  %612 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %604, i64 15
  %613 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %605, i64 15
  %614 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %606, i64 15
  %615 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %607, i64 15
  %616 = load float, ptr %608, align 4, !invariant.load !1, !noalias !5
  %617 = load float, ptr %609, align 4, !invariant.load !1, !noalias !5
  %618 = load float, ptr %610, align 4, !invariant.load !1, !noalias !5
  %619 = load float, ptr %611, align 4, !invariant.load !1, !noalias !5
  %620 = insertelement <4 x float> poison, float %616, i64 0
  %621 = insertelement <4 x float> %620, float %617, i64 1
  %622 = insertelement <4 x float> %621, float %618, i64 2
  %623 = insertelement <4 x float> %622, float %619, i64 3
  %624 = load float, ptr %612, align 4, !invariant.load !1, !noalias !5
  %625 = load float, ptr %613, align 4, !invariant.load !1, !noalias !5
  %626 = load float, ptr %614, align 4, !invariant.load !1, !noalias !5
  %627 = load float, ptr %615, align 4, !invariant.load !1, !noalias !5
  %628 = insertelement <4 x float> poison, float %624, i64 0
  %629 = insertelement <4 x float> %628, float %625, i64 1
  %630 = insertelement <4 x float> %629, float %626, i64 2
  %631 = insertelement <4 x float> %630, float %627, i64 3
  %632 = fadd reassoc <4 x float> %vec.phi295, %623
  %633 = fadd reassoc <4 x float> %vec.phi296, %631
  %index.next297 = add nuw i64 %index294, 8
  %634 = icmp eq i64 %index.next297, %n.vec292
  br i1 %634, label %middle.block298, label %vector.body293, !llvm.loop !45

middle.block298:                                  ; preds = %vector.body293
  %bin.rdx299 = fadd reassoc <4 x float> %633, %632
  %635 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx299)
  %cmp.n300 = icmp eq i64 %bdim_value, %n.vec292
  br i1 %cmp.n300, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, label %reduce.1.inner.loop_body.reduction_dim.0.us.15.preheader

reduce.1.inner.loop_body.reduction_dim.0.us.15.preheader: ; preds = %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.14, %middle.block298
  %accumulator_0.050.us.15.ph = phi float [ 0.000000e+00, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.14 ], [ %635, %middle.block298 ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.15.ph = phi i64 [ 0, %reduce.1.inner.loop_header.reduction_dim.0.reduce.1.inner.loop_exit.reduction_dim.0_crit_edge.us.14 ], [ %n.vec292, %middle.block298 ]
  br label %reduce.1.inner.loop_body.reduction_dim.0.us.15

reduce.1.inner.loop_body.reduction_dim.0.us.15:   ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.15.preheader, %reduce.1.inner.loop_body.reduction_dim.0.us.15
  %accumulator_0.050.us.15 = phi float [ %add.651.i.us.15, %reduce.1.inner.loop_body.reduction_dim.0.us.15 ], [ %accumulator_0.050.us.15.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.15.preheader ]
  %reduce.1.inner.invar_address.reduction_dim.0.049.us.15 = phi i64 [ %invar.inc1.us.15, %reduce.1.inner.loop_body.reduction_dim.0.us.15 ], [ %reduce.1.inner.invar_address.reduction_dim.0.049.us.15.ph, %reduce.1.inner.loop_body.reduction_dim.0.us.15.preheader ]
  %636 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.15, i64 15
  %637 = load float, ptr %636, align 4, !invariant.load !1, !noalias !5
  %add.651.i.us.15 = fadd reassoc float %accumulator_0.050.us.15, %637
  %invar.inc1.us.15 = add nuw nsw i64 %reduce.1.inner.invar_address.reduction_dim.0.049.us.15, 1
  %exitcond.15.not = icmp eq i64 %invar.inc1.us.15, %bdim_value
  br i1 %exitcond.15.not, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, label %reduce.1.inner.loop_body.reduction_dim.0.us.15, !llvm.loop !46

reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader: ; preds = %reduce.1.inner.loop_body.reduction_dim.0.us.15, %middle.block298
  %add.651.i.us.15.lcssa = phi float [ %635, %middle.block298 ], [ %add.651.i.us.15, %reduce.1.inner.loop_body.reduction_dim.0.us.15 ]
  %divide.1.us.15 = fdiv float %add.651.i.us.15.lcssa, %31
  %638 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 60
  store float %divide.1.us.15, ptr %638, align 4, !alias.scope !15, !noalias !16
  %add_rsqrt_fusion = getelementptr inbounds nuw i8, ptr %custom-call, i64 1024
  %min.iters.check304 = icmp ult i64 %bdim_value, 8
  %n.vec307 = and i64 %bdim_value, -8
  %cmp.n315 = icmp eq i64 %bdim_value, %n.vec307
  br label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

reduce.0.inner.loop_header.reduction_dim.0.preheader.us: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us
  %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us = phi i64 [ %invar.inc3.us, %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us ], [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us.preheader ]
  %639 = getelementptr inbounds nuw [16 x float], ptr %broadcast_divide_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %640 = load float, ptr %639, align 4, !alias.scope !15, !noalias !16
  br i1 %min.iters.check304, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, label %vector.ph305

vector.ph305:                                     ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us
  %broadcast.splatinsert = insertelement <4 x float> poison, float %640, i64 0
  %broadcast.splat = shufflevector <4 x float> %broadcast.splatinsert, <4 x float> poison, <4 x i32> zeroinitializer
  br label %vector.body308

vector.body308:                                   ; preds = %vector.body308, %vector.ph305
  %index309 = phi i64 [ 0, %vector.ph305 ], [ %index.next312, %vector.body308 ]
  %vec.phi310 = phi <4 x float> [ <float 0.000000e+00, float -0.000000e+00, float -0.000000e+00, float -0.000000e+00>, %vector.ph305 ], [ %676, %vector.body308 ]
  %vec.phi311 = phi <4 x float> [ splat (float -0.000000e+00), %vector.ph305 ], [ %677, %vector.body308 ]
  %641 = or disjoint i64 %index309, 1
  %642 = or disjoint i64 %index309, 2
  %643 = or disjoint i64 %index309, 3
  %644 = or disjoint i64 %index309, 4
  %645 = or disjoint i64 %index309, 5
  %646 = or disjoint i64 %index309, 6
  %647 = or disjoint i64 %index309, 7
  %648 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %index309, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %649 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %641, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %650 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %642, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %651 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %643, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %652 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %644, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %653 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %645, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %654 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %646, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %655 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %647, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %656 = load float, ptr %648, align 4, !invariant.load !1, !noalias !5
  %657 = load float, ptr %649, align 4, !invariant.load !1, !noalias !5
  %658 = load float, ptr %650, align 4, !invariant.load !1, !noalias !5
  %659 = load float, ptr %651, align 4, !invariant.load !1, !noalias !5
  %660 = insertelement <4 x float> poison, float %656, i64 0
  %661 = insertelement <4 x float> %660, float %657, i64 1
  %662 = insertelement <4 x float> %661, float %658, i64 2
  %663 = insertelement <4 x float> %662, float %659, i64 3
  %664 = load float, ptr %652, align 4, !invariant.load !1, !noalias !5
  %665 = load float, ptr %653, align 4, !invariant.load !1, !noalias !5
  %666 = load float, ptr %654, align 4, !invariant.load !1, !noalias !5
  %667 = load float, ptr %655, align 4, !invariant.load !1, !noalias !5
  %668 = insertelement <4 x float> poison, float %664, i64 0
  %669 = insertelement <4 x float> %668, float %665, i64 1
  %670 = insertelement <4 x float> %669, float %666, i64 2
  %671 = insertelement <4 x float> %670, float %667, i64 3
  %672 = fsub <4 x float> %663, %broadcast.splat
  %673 = fsub <4 x float> %671, %broadcast.splat
  %674 = fmul <4 x float> %672, %672
  %675 = fmul <4 x float> %673, %673
  %676 = fadd reassoc <4 x float> %vec.phi310, %674
  %677 = fadd reassoc <4 x float> %vec.phi311, %675
  %index.next312 = add nuw i64 %index309, 8
  %678 = icmp eq i64 %index.next312, %n.vec307
  br i1 %678, label %middle.block313, label %vector.body308, !llvm.loop !47

middle.block313:                                  ; preds = %vector.body308
  %bin.rdx314 = fadd reassoc <4 x float> %677, %676
  %679 = tail call reassoc float @llvm.vector.reduce.fadd.v4f32(float -0.000000e+00, <4 x float> %bin.rdx314)
  br i1 %cmp.n315, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us.preheader

reduce.0.inner.loop_body.reduction_dim.0.us.preheader: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.preheader.us, %middle.block313
  %accumulator_04.054.us.ph = phi float [ 0.000000e+00, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %679, %middle.block313 ]
  %reduce.0.inner.invar_address.reduction_dim.0.053.us.ph = phi i64 [ 0, %reduce.0.inner.loop_header.reduction_dim.0.preheader.us ], [ %n.vec307, %middle.block313 ]
  br label %reduce.0.inner.loop_body.reduction_dim.0.us

reduce.0.inner.loop_body.reduction_dim.0.us:      ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us.preheader, %reduce.0.inner.loop_body.reduction_dim.0.us
  %accumulator_04.054.us = phi float [ %add.831.i.us, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %accumulator_04.054.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %reduce.0.inner.invar_address.reduction_dim.0.053.us = phi i64 [ %invar.inc5.us, %reduce.0.inner.loop_body.reduction_dim.0.us ], [ %reduce.0.inner.invar_address.reduction_dim.0.053.us.ph, %reduce.0.inner.loop_body.reduction_dim.0.us.preheader ]
  %680 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.invar_address.reduction_dim.0.053.us, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  %681 = load float, ptr %680, align 4, !invariant.load !1, !noalias !5
  %subtract.1.us = fsub float %681, %640
  %multiply.3.us = fmul float %subtract.1.us, %subtract.1.us
  %add.831.i.us = fadd reassoc float %accumulator_04.054.us, %multiply.3.us
  %invar.inc5.us = add nuw nsw i64 %reduce.0.inner.invar_address.reduction_dim.0.053.us, 1
  %exitcond67.not = icmp eq i64 %invar.inc5.us, %bdim_value
  br i1 %exitcond67.not, label %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us, label %reduce.0.inner.loop_body.reduction_dim.0.us, !llvm.loop !48

reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us: ; preds = %reduce.0.inner.loop_body.reduction_dim.0.us, %middle.block313
  %add.831.i.us.lcssa = phi float [ %679, %middle.block313 ], [ %add.831.i.us, %reduce.0.inner.loop_body.reduction_dim.0.us ]
  %divide.0.us = fdiv float %add.831.i.us.lcssa, %31
  %add.1.us = fadd float %divide.0.us, 0x3F50624DE0000000
  %682 = tail call float @llvm.sqrt.f32(float %add.1.us)
  %683 = fdiv float 1.000000e+00, %682
  %684 = getelementptr inbounds nuw [16 x float], ptr %add_rsqrt_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us
  store float %683, ptr %684, align 4, !alias.scope !49, !noalias !50
  %invar.inc3.us = add nuw nsw i64 %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0.055.us, 1
  %exitcond68 = icmp eq i64 %invar.inc3.us, 16
  br i1 %exitcond68, label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader.preheader, label %reduce.0.inner.loop_header.reduction_dim.0.preheader.us

concatenate.104.loop_header.concat.0.preheader.thread: ; preds = %entry
  %divide.1 = fdiv float 0.000000e+00, %31
  store float %divide.1, ptr %broadcast_divide_fusion, align 64, !alias.scope !15, !noalias !16
  %685 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4
  store float %divide.1, ptr %685, align 4, !alias.scope !15, !noalias !16
  %686 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 8
  store float %divide.1, ptr %686, align 8, !alias.scope !15, !noalias !16
  %687 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 12
  store float %divide.1, ptr %687, align 4, !alias.scope !15, !noalias !16
  %688 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 16
  store float %divide.1, ptr %688, align 16, !alias.scope !15, !noalias !16
  %689 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 20
  store float %divide.1, ptr %689, align 4, !alias.scope !15, !noalias !16
  %690 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 24
  store float %divide.1, ptr %690, align 8, !alias.scope !15, !noalias !16
  %691 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 28
  store float %divide.1, ptr %691, align 4, !alias.scope !15, !noalias !16
  %692 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 32
  store float %divide.1, ptr %692, align 32, !alias.scope !15, !noalias !16
  %693 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 36
  store float %divide.1, ptr %693, align 4, !alias.scope !15, !noalias !16
  %694 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 40
  store float %divide.1, ptr %694, align 8, !alias.scope !15, !noalias !16
  %695 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 44
  store float %divide.1, ptr %695, align 4, !alias.scope !15, !noalias !16
  %696 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 48
  store float %divide.1, ptr %696, align 16, !alias.scope !15, !noalias !16
  %697 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 52
  store float %divide.1, ptr %697, align 4, !alias.scope !15, !noalias !16
  %698 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 56
  store float %divide.1, ptr %698, align 8, !alias.scope !15, !noalias !16
  %699 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 60
  store float %divide.1, ptr %699, align 4, !alias.scope !15, !noalias !16
  %add_rsqrt_fusion73 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1024
  %divide.0 = fdiv float 0.000000e+00, %31
  %add.1 = fadd float %divide.0, 0x3F50624DE0000000
  %700 = tail call float @llvm.sqrt.f32(float %add.1)
  %701 = fdiv float 1.000000e+00, %700
  store float %701, ptr %add_rsqrt_fusion73, align 64, !alias.scope !49, !noalias !50
  %702 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1028
  store float %701, ptr %702, align 4, !alias.scope !49, !noalias !50
  %703 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1032
  store float %701, ptr %703, align 8, !alias.scope !49, !noalias !50
  %704 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1036
  store float %701, ptr %704, align 4, !alias.scope !49, !noalias !50
  %705 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1040
  store float %701, ptr %705, align 16, !alias.scope !49, !noalias !50
  %706 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1044
  store float %701, ptr %706, align 4, !alias.scope !49, !noalias !50
  %707 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1048
  store float %701, ptr %707, align 8, !alias.scope !49, !noalias !50
  %708 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1052
  store float %701, ptr %708, align 4, !alias.scope !49, !noalias !50
  %709 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1056
  store float %701, ptr %709, align 32, !alias.scope !49, !noalias !50
  %710 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1060
  store float %701, ptr %710, align 4, !alias.scope !49, !noalias !50
  %711 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1064
  store float %701, ptr %711, align 8, !alias.scope !49, !noalias !50
  %712 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1068
  store float %701, ptr %712, align 4, !alias.scope !49, !noalias !50
  %713 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1072
  store float %701, ptr %713, align 16, !alias.scope !49, !noalias !50
  %714 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1076
  store float %701, ptr %714, align 4, !alias.scope !49, !noalias !50
  %715 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1080
  store float %701, ptr %715, align 8, !alias.scope !49, !noalias !50
  %716 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1084
  store float %701, ptr %716, align 4, !alias.scope !49, !noalias !50
  br label %concatenate.104.loop_exit.concat.0

broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader.preheader: ; preds = %reduce.0.inner.loop_header.reduction_dim.0.reduce.0.inner.loop_exit.reduction_dim.0_crit_edge.us
  %717 = load float, ptr %add_rsqrt_fusion, align 64, !alias.scope !49, !noalias !50
  %718 = load float, ptr %arg1.2, align 64, !invariant.load !1, !noalias !51
  %multiply.2 = fmul float %717, %718
  %719 = load float, ptr %arg2.3, align 64, !invariant.load !1, !noalias !51
  %720 = load float, ptr %broadcast_divide_fusion, align 64, !alias.scope !15, !noalias !16
  %multiply.0 = fmul float %multiply.2, %720
  %subtract.0 = fsub float %719, %multiply.0
  %721 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1028
  %722 = load float, ptr %721, align 4, !alias.scope !49, !noalias !50
  %723 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 4
  %724 = load float, ptr %723, align 4, !invariant.load !1, !noalias !51
  %multiply.2.1 = fmul float %722, %724
  %725 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 4
  %726 = load float, ptr %725, align 4, !invariant.load !1, !noalias !51
  %727 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 4
  %728 = load float, ptr %727, align 4, !alias.scope !15, !noalias !16
  %multiply.0.1 = fmul float %multiply.2.1, %728
  %subtract.0.1 = fsub float %726, %multiply.0.1
  %729 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1032
  %730 = load float, ptr %729, align 8, !alias.scope !49, !noalias !50
  %731 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 8
  %732 = load float, ptr %731, align 8, !invariant.load !1, !noalias !51
  %multiply.2.2 = fmul float %730, %732
  %733 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 8
  %734 = load float, ptr %733, align 8, !invariant.load !1, !noalias !51
  %735 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 8
  %736 = load float, ptr %735, align 8, !alias.scope !15, !noalias !16
  %multiply.0.2 = fmul float %multiply.2.2, %736
  %subtract.0.2 = fsub float %734, %multiply.0.2
  %737 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1036
  %738 = load float, ptr %737, align 4, !alias.scope !49, !noalias !50
  %739 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 12
  %740 = load float, ptr %739, align 4, !invariant.load !1, !noalias !51
  %multiply.2.3 = fmul float %738, %740
  %741 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 12
  %742 = load float, ptr %741, align 4, !invariant.load !1, !noalias !51
  %743 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 12
  %744 = load float, ptr %743, align 4, !alias.scope !15, !noalias !16
  %multiply.0.3 = fmul float %multiply.2.3, %744
  %subtract.0.3 = fsub float %742, %multiply.0.3
  %745 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1040
  %746 = load float, ptr %745, align 16, !alias.scope !49, !noalias !50
  %747 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 16
  %748 = load float, ptr %747, align 16, !invariant.load !1, !noalias !51
  %multiply.2.4 = fmul float %746, %748
  %749 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 16
  %750 = load float, ptr %749, align 16, !invariant.load !1, !noalias !51
  %751 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 16
  %752 = load float, ptr %751, align 16, !alias.scope !15, !noalias !16
  %multiply.0.4 = fmul float %multiply.2.4, %752
  %subtract.0.4 = fsub float %750, %multiply.0.4
  %753 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1044
  %754 = load float, ptr %753, align 4, !alias.scope !49, !noalias !50
  %755 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 20
  %756 = load float, ptr %755, align 4, !invariant.load !1, !noalias !51
  %multiply.2.5 = fmul float %754, %756
  %757 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 20
  %758 = load float, ptr %757, align 4, !invariant.load !1, !noalias !51
  %759 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 20
  %760 = load float, ptr %759, align 4, !alias.scope !15, !noalias !16
  %multiply.0.5 = fmul float %multiply.2.5, %760
  %subtract.0.5 = fsub float %758, %multiply.0.5
  %761 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1048
  %762 = load float, ptr %761, align 8, !alias.scope !49, !noalias !50
  %763 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 24
  %764 = load float, ptr %763, align 8, !invariant.load !1, !noalias !51
  %multiply.2.6 = fmul float %762, %764
  %765 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 24
  %766 = load float, ptr %765, align 8, !invariant.load !1, !noalias !51
  %767 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 24
  %768 = load float, ptr %767, align 8, !alias.scope !15, !noalias !16
  %multiply.0.6 = fmul float %multiply.2.6, %768
  %subtract.0.6 = fsub float %766, %multiply.0.6
  %769 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1052
  %770 = load float, ptr %769, align 4, !alias.scope !49, !noalias !50
  %771 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 28
  %772 = load float, ptr %771, align 4, !invariant.load !1, !noalias !51
  %multiply.2.7 = fmul float %770, %772
  %773 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 28
  %774 = load float, ptr %773, align 4, !invariant.load !1, !noalias !51
  %775 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 28
  %776 = load float, ptr %775, align 4, !alias.scope !15, !noalias !16
  %multiply.0.7 = fmul float %multiply.2.7, %776
  %subtract.0.7 = fsub float %774, %multiply.0.7
  %777 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1056
  %778 = load float, ptr %777, align 32, !alias.scope !49, !noalias !50
  %779 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 32
  %780 = load float, ptr %779, align 32, !invariant.load !1, !noalias !51
  %multiply.2.8 = fmul float %778, %780
  %781 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 32
  %782 = load float, ptr %781, align 32, !invariant.load !1, !noalias !51
  %783 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 32
  %784 = load float, ptr %783, align 32, !alias.scope !15, !noalias !16
  %multiply.0.8 = fmul float %multiply.2.8, %784
  %subtract.0.8 = fsub float %782, %multiply.0.8
  %785 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1060
  %786 = load float, ptr %785, align 4, !alias.scope !49, !noalias !50
  %787 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 36
  %788 = load float, ptr %787, align 4, !invariant.load !1, !noalias !51
  %multiply.2.9 = fmul float %786, %788
  %789 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 36
  %790 = load float, ptr %789, align 4, !invariant.load !1, !noalias !51
  %791 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 36
  %792 = load float, ptr %791, align 4, !alias.scope !15, !noalias !16
  %multiply.0.9 = fmul float %multiply.2.9, %792
  %subtract.0.9 = fsub float %790, %multiply.0.9
  %793 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1064
  %794 = load float, ptr %793, align 8, !alias.scope !49, !noalias !50
  %795 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 40
  %796 = load float, ptr %795, align 8, !invariant.load !1, !noalias !51
  %multiply.2.10 = fmul float %794, %796
  %797 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 40
  %798 = load float, ptr %797, align 8, !invariant.load !1, !noalias !51
  %799 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 40
  %800 = load float, ptr %799, align 8, !alias.scope !15, !noalias !16
  %multiply.0.10 = fmul float %multiply.2.10, %800
  %subtract.0.10 = fsub float %798, %multiply.0.10
  %801 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1068
  %802 = load float, ptr %801, align 4, !alias.scope !49, !noalias !50
  %803 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 44
  %804 = load float, ptr %803, align 4, !invariant.load !1, !noalias !51
  %multiply.2.11 = fmul float %802, %804
  %805 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 44
  %806 = load float, ptr %805, align 4, !invariant.load !1, !noalias !51
  %807 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 44
  %808 = load float, ptr %807, align 4, !alias.scope !15, !noalias !16
  %multiply.0.11 = fmul float %multiply.2.11, %808
  %subtract.0.11 = fsub float %806, %multiply.0.11
  %809 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1072
  %810 = load float, ptr %809, align 16, !alias.scope !49, !noalias !50
  %811 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 48
  %812 = load float, ptr %811, align 16, !invariant.load !1, !noalias !51
  %multiply.2.12 = fmul float %810, %812
  %813 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 48
  %814 = load float, ptr %813, align 16, !invariant.load !1, !noalias !51
  %815 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 48
  %816 = load float, ptr %815, align 16, !alias.scope !15, !noalias !16
  %multiply.0.12 = fmul float %multiply.2.12, %816
  %subtract.0.12 = fsub float %814, %multiply.0.12
  %817 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1076
  %818 = load float, ptr %817, align 4, !alias.scope !49, !noalias !50
  %819 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 52
  %820 = load float, ptr %819, align 4, !invariant.load !1, !noalias !51
  %multiply.2.13 = fmul float %818, %820
  %821 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 52
  %822 = load float, ptr %821, align 4, !invariant.load !1, !noalias !51
  %823 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 52
  %824 = load float, ptr %823, align 4, !alias.scope !15, !noalias !16
  %multiply.0.13 = fmul float %multiply.2.13, %824
  %subtract.0.13 = fsub float %822, %multiply.0.13
  %825 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1080
  %826 = load float, ptr %825, align 8, !alias.scope !49, !noalias !50
  %827 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 56
  %828 = load float, ptr %827, align 8, !invariant.load !1, !noalias !51
  %multiply.2.14 = fmul float %826, %828
  %829 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 56
  %830 = load float, ptr %829, align 8, !invariant.load !1, !noalias !51
  %831 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 56
  %832 = load float, ptr %831, align 8, !alias.scope !15, !noalias !16
  %multiply.0.14 = fmul float %multiply.2.14, %832
  %subtract.0.14 = fsub float %830, %multiply.0.14
  %833 = getelementptr inbounds nuw i8, ptr %custom-call, i64 1084
  %834 = load float, ptr %833, align 4, !alias.scope !49, !noalias !50
  %835 = getelementptr inbounds nuw i8, ptr %arg1.2, i64 60
  %836 = load float, ptr %835, align 4, !invariant.load !1, !noalias !51
  %multiply.2.15 = fmul float %834, %836
  %837 = getelementptr inbounds nuw i8, ptr %arg2.3, i64 60
  %838 = load float, ptr %837, align 4, !invariant.load !1, !noalias !51
  %839 = getelementptr inbounds nuw i8, ptr %broadcast_divide_fusion, i64 60
  %840 = load float, ptr %839, align 4, !alias.scope !15, !noalias !16
  %multiply.0.15 = fmul float %multiply.2.15, %840
  %subtract.0.15 = fsub float %838, %multiply.0.15
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader

broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader.preheader, %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader
  %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060 = phi i64 [ %invar.inc10, %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader ], [ 0, %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader.preheader ]
  %841 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 0
  %842 = load float, ptr %841, align 64, !invariant.load !1, !noalias !5
  %multiply.1 = fmul float %842, %multiply.2
  %add.0 = fadd float %multiply.1, %subtract.0
  %843 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 0
  store float %add.0, ptr %843, align 64, !alias.scope !52, !noalias !53
  %844 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 1
  %845 = load float, ptr %844, align 4, !invariant.load !1, !noalias !5
  %multiply.1.1 = fmul float %845, %multiply.2.1
  %add.0.1 = fadd float %multiply.1.1, %subtract.0.1
  %846 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 1
  store float %add.0.1, ptr %846, align 4, !alias.scope !52, !noalias !53
  %847 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 2
  %848 = load float, ptr %847, align 8, !invariant.load !1, !noalias !5
  %multiply.1.2 = fmul float %848, %multiply.2.2
  %add.0.2 = fadd float %multiply.1.2, %subtract.0.2
  %849 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 2
  store float %add.0.2, ptr %849, align 8, !alias.scope !52, !noalias !53
  %850 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 3
  %851 = load float, ptr %850, align 4, !invariant.load !1, !noalias !5
  %multiply.1.3 = fmul float %851, %multiply.2.3
  %add.0.3 = fadd float %multiply.1.3, %subtract.0.3
  %852 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 3
  store float %add.0.3, ptr %852, align 4, !alias.scope !52, !noalias !53
  %853 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 4
  %854 = load float, ptr %853, align 16, !invariant.load !1, !noalias !5
  %multiply.1.4 = fmul float %854, %multiply.2.4
  %add.0.4 = fadd float %multiply.1.4, %subtract.0.4
  %855 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 4
  store float %add.0.4, ptr %855, align 16, !alias.scope !52, !noalias !53
  %856 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 5
  %857 = load float, ptr %856, align 4, !invariant.load !1, !noalias !5
  %multiply.1.5 = fmul float %857, %multiply.2.5
  %add.0.5 = fadd float %multiply.1.5, %subtract.0.5
  %858 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 5
  store float %add.0.5, ptr %858, align 4, !alias.scope !52, !noalias !53
  %859 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 6
  %860 = load float, ptr %859, align 8, !invariant.load !1, !noalias !5
  %multiply.1.6 = fmul float %860, %multiply.2.6
  %add.0.6 = fadd float %multiply.1.6, %subtract.0.6
  %861 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 6
  store float %add.0.6, ptr %861, align 8, !alias.scope !52, !noalias !53
  %862 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 7
  %863 = load float, ptr %862, align 4, !invariant.load !1, !noalias !5
  %multiply.1.7 = fmul float %863, %multiply.2.7
  %add.0.7 = fadd float %multiply.1.7, %subtract.0.7
  %864 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 7
  store float %add.0.7, ptr %864, align 4, !alias.scope !52, !noalias !53
  %865 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 8
  %866 = load float, ptr %865, align 32, !invariant.load !1, !noalias !5
  %multiply.1.8 = fmul float %866, %multiply.2.8
  %add.0.8 = fadd float %multiply.1.8, %subtract.0.8
  %867 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 8
  store float %add.0.8, ptr %867, align 32, !alias.scope !52, !noalias !53
  %868 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 9
  %869 = load float, ptr %868, align 4, !invariant.load !1, !noalias !5
  %multiply.1.9 = fmul float %869, %multiply.2.9
  %add.0.9 = fadd float %multiply.1.9, %subtract.0.9
  %870 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 9
  store float %add.0.9, ptr %870, align 4, !alias.scope !52, !noalias !53
  %871 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 10
  %872 = load float, ptr %871, align 8, !invariant.load !1, !noalias !5
  %multiply.1.10 = fmul float %872, %multiply.2.10
  %add.0.10 = fadd float %multiply.1.10, %subtract.0.10
  %873 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 10
  store float %add.0.10, ptr %873, align 8, !alias.scope !52, !noalias !53
  %874 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 11
  %875 = load float, ptr %874, align 4, !invariant.load !1, !noalias !5
  %multiply.1.11 = fmul float %875, %multiply.2.11
  %add.0.11 = fadd float %multiply.1.11, %subtract.0.11
  %876 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 11
  store float %add.0.11, ptr %876, align 4, !alias.scope !52, !noalias !53
  %877 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 12
  %878 = load float, ptr %877, align 16, !invariant.load !1, !noalias !5
  %multiply.1.12 = fmul float %878, %multiply.2.12
  %add.0.12 = fadd float %multiply.1.12, %subtract.0.12
  %879 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 12
  store float %add.0.12, ptr %879, align 16, !alias.scope !52, !noalias !53
  %880 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 13
  %881 = load float, ptr %880, align 4, !invariant.load !1, !noalias !5
  %multiply.1.13 = fmul float %881, %multiply.2.13
  %add.0.13 = fadd float %multiply.1.13, %subtract.0.13
  %882 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 13
  store float %add.0.13, ptr %882, align 4, !alias.scope !52, !noalias !53
  %883 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 14
  %884 = load float, ptr %883, align 8, !invariant.load !1, !noalias !5
  %multiply.1.14 = fmul float %884, %multiply.2.14
  %add.0.14 = fadd float %multiply.1.14, %subtract.0.14
  %885 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 14
  store float %add.0.14, ptr %885, align 8, !alias.scope !52, !noalias !53
  %886 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 15
  %887 = load float, ptr %886, align 4, !invariant.load !1, !noalias !5
  %multiply.1.15 = fmul float %887, %multiply.2.15
  %add.0.15 = fadd float %multiply.1.15, %subtract.0.15
  %888 = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, i64 15
  store float %add.0.15, ptr %888, align 4, !alias.scope !52, !noalias !53
  %invar.inc10 = add nuw nsw i64 %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0.060, 1
  %exitcond71.not = icmp eq i64 %invar.inc10, %bdim_value
  br i1 %exitcond71.not, label %concatenate.104.loop_body.concat.0, label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader, !llvm.loop !55

concatenate.104.loop_body.concat.0:               ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader, %concatenate.104.loop_body.concat.0
  %concatenate.104.invar_address.concat.0.062 = phi i64 [ %invar.inc12, %concatenate.104.loop_body.concat.0 ], [ 0, %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1.preheader ]
  %target_region = getelementptr inbounds nuw [0 x [432 x float]], ptr %broadcast_divide_fusion, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %src_addr = getelementptr inbounds nuw [0 x [16 x float]], ptr %custom-call, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %target_region, ptr noundef nonnull align 64 dereferenceable(64) %src_addr, i64 64, i1 false), !alias.scope !57
  %src_addr13 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg3.4, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %889 = getelementptr i8, ptr %target_region, i64 64
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %889, ptr noundef nonnull align 64 dereferenceable(64) %src_addr13, i64 64, i1 false), !noalias !52
  %src_addr14 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg4.5, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %890 = getelementptr i8, ptr %target_region, i64 128
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %890, ptr noundef nonnull align 64 dereferenceable(64) %src_addr14, i64 64, i1 false), !noalias !52
  %src_addr15 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg5.6, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %891 = getelementptr i8, ptr %target_region, i64 192
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %891, ptr noundef nonnull align 64 dereferenceable(64) %src_addr15, i64 64, i1 false), !noalias !52
  %src_addr16 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg6.7, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %892 = getelementptr i8, ptr %target_region, i64 256
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %892, ptr noundef nonnull align 64 dereferenceable(64) %src_addr16, i64 64, i1 false), !noalias !52
  %src_addr17 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg7.8, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %893 = getelementptr i8, ptr %target_region, i64 320
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %893, ptr noundef nonnull align 64 dereferenceable(64) %src_addr17, i64 64, i1 false), !noalias !52
  %src_addr18 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg8.9, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %894 = getelementptr i8, ptr %target_region, i64 384
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %894, ptr noundef nonnull align 64 dereferenceable(64) %src_addr18, i64 64, i1 false), !noalias !52
  %src_addr19 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg9.10, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %895 = getelementptr i8, ptr %target_region, i64 448
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %895, ptr noundef nonnull align 64 dereferenceable(64) %src_addr19, i64 64, i1 false), !noalias !52
  %src_addr20 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg10.11, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %896 = getelementptr i8, ptr %target_region, i64 512
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %896, ptr noundef nonnull align 64 dereferenceable(64) %src_addr20, i64 64, i1 false), !noalias !52
  %src_addr21 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg11.12, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %897 = getelementptr i8, ptr %target_region, i64 576
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %897, ptr noundef nonnull align 64 dereferenceable(64) %src_addr21, i64 64, i1 false), !noalias !52
  %src_addr22 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg12.13, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %898 = getelementptr i8, ptr %target_region, i64 640
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %898, ptr noundef nonnull align 64 dereferenceable(64) %src_addr22, i64 64, i1 false), !noalias !52
  %src_addr23 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg13.14, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %899 = getelementptr i8, ptr %target_region, i64 704
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %899, ptr noundef nonnull align 64 dereferenceable(64) %src_addr23, i64 64, i1 false), !noalias !52
  %src_addr24 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg14.15, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %900 = getelementptr i8, ptr %target_region, i64 768
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %900, ptr noundef nonnull align 64 dereferenceable(64) %src_addr24, i64 64, i1 false), !noalias !52
  %src_addr25 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg15.16, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %901 = getelementptr i8, ptr %target_region, i64 832
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %901, ptr noundef nonnull align 64 dereferenceable(64) %src_addr25, i64 64, i1 false), !noalias !52
  %src_addr26 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg16.17, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %902 = getelementptr i8, ptr %target_region, i64 896
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %902, ptr noundef nonnull align 64 dereferenceable(64) %src_addr26, i64 64, i1 false), !noalias !52
  %src_addr27 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg17.18, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %903 = getelementptr i8, ptr %target_region, i64 960
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %903, ptr noundef nonnull align 64 dereferenceable(64) %src_addr27, i64 64, i1 false), !noalias !52
  %src_addr28 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg18.19, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %904 = getelementptr i8, ptr %target_region, i64 1024
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %904, ptr noundef nonnull align 64 dereferenceable(64) %src_addr28, i64 64, i1 false), !noalias !52
  %src_addr29 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg19.20, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %905 = getelementptr i8, ptr %target_region, i64 1088
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %905, ptr noundef nonnull align 64 dereferenceable(64) %src_addr29, i64 64, i1 false), !noalias !52
  %src_addr30 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg20.21, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %906 = getelementptr i8, ptr %target_region, i64 1152
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %906, ptr noundef nonnull align 64 dereferenceable(64) %src_addr30, i64 64, i1 false), !noalias !52
  %src_addr31 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg21.22, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %907 = getelementptr i8, ptr %target_region, i64 1216
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %907, ptr noundef nonnull align 64 dereferenceable(64) %src_addr31, i64 64, i1 false), !noalias !52
  %src_addr32 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg22.23, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %908 = getelementptr i8, ptr %target_region, i64 1280
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %908, ptr noundef nonnull align 64 dereferenceable(64) %src_addr32, i64 64, i1 false), !noalias !52
  %src_addr33 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg23.24, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %909 = getelementptr i8, ptr %target_region, i64 1344
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %909, ptr noundef nonnull align 64 dereferenceable(64) %src_addr33, i64 64, i1 false), !noalias !52
  %src_addr34 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg24.25, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %910 = getelementptr i8, ptr %target_region, i64 1408
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %910, ptr noundef nonnull align 64 dereferenceable(64) %src_addr34, i64 64, i1 false), !noalias !52
  %src_addr35 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg25.26, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %911 = getelementptr i8, ptr %target_region, i64 1472
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %911, ptr noundef nonnull align 64 dereferenceable(64) %src_addr35, i64 64, i1 false), !noalias !52
  %src_addr36 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg26.27, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %912 = getelementptr i8, ptr %target_region, i64 1536
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %912, ptr noundef nonnull align 64 dereferenceable(64) %src_addr36, i64 64, i1 false), !noalias !52
  %src_addr37 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg27.28, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %913 = getelementptr i8, ptr %target_region, i64 1600
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %913, ptr noundef nonnull align 64 dereferenceable(64) %src_addr37, i64 64, i1 false), !noalias !52
  %src_addr38 = getelementptr inbounds nuw [0 x [16 x float]], ptr %arg28.29, i64 0, i64 %concatenate.104.invar_address.concat.0.062, i64 0
  %914 = getelementptr i8, ptr %target_region, i64 1664
  tail call void @llvm.memcpy.p0.p0.i64(ptr noundef nonnull align 64 dereferenceable(64) %914, ptr noundef nonnull align 64 dereferenceable(64) %src_addr38, i64 64, i1 false), !noalias !52
  %invar.inc12 = add nuw nsw i64 %concatenate.104.invar_address.concat.0.062, 1
  %exitcond72.not = icmp eq i64 %invar.inc12, %bdim_value
  br i1 %exitcond72.not, label %concatenate.104.loop_exit.concat.0, label %concatenate.104.loop_body.concat.0

concatenate.104.loop_exit.concat.0:               ; preds = %concatenate.104.loop_body.concat.0, %concatenate.104.loop_header.concat.0.preheader.thread
  ret void
}

; Function Attrs: mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #1

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.vector.reduce.fadd.v4f32(float, <4 x float>) #3

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { mustprogress nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }
attributes #3 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{i64 1088}
!4 = !{i64 27648}
!5 = !{!6, !8, !9, !10}
!6 = !{!"buffer: {index:0, offset:0, size:64}", !7}
!7 = !{!"XLA global AA domain"}
!8 = !{!"buffer: {index:37, offset:0, size:4}", !7}
!9 = !{!"buffer: {index:37, offset:0, size:1024}", !7}
!10 = !{!"buffer: {index:37, offset:1024, size:64}", !7}
!11 = distinct !{!11, !12, !13}
!12 = !{!"llvm.loop.isvectorized", i32 1}
!13 = !{!"llvm.loop.unroll.runtime.disable"}
!14 = distinct !{!14, !13, !12}
!15 = !{!6}
!16 = !{!8, !9, !10}
!17 = distinct !{!17, !12, !13}
!18 = distinct !{!18, !13, !12}
!19 = distinct !{!19, !12, !13}
!20 = distinct !{!20, !13, !12}
!21 = distinct !{!21, !12, !13}
!22 = distinct !{!22, !13, !12}
!23 = distinct !{!23, !12, !13}
!24 = distinct !{!24, !13, !12}
!25 = distinct !{!25, !12, !13}
!26 = distinct !{!26, !13, !12}
!27 = distinct !{!27, !12, !13}
!28 = distinct !{!28, !13, !12}
!29 = distinct !{!29, !12, !13}
!30 = distinct !{!30, !13, !12}
!31 = distinct !{!31, !12, !13}
!32 = distinct !{!32, !13, !12}
!33 = distinct !{!33, !12, !13}
!34 = distinct !{!34, !13, !12}
!35 = distinct !{!35, !12, !13}
!36 = distinct !{!36, !13, !12}
!37 = distinct !{!37, !12, !13}
!38 = distinct !{!38, !13, !12}
!39 = distinct !{!39, !12, !13}
!40 = distinct !{!40, !13, !12}
!41 = distinct !{!41, !12, !13}
!42 = distinct !{!42, !13, !12}
!43 = distinct !{!43, !12, !13}
!44 = distinct !{!44, !13, !12}
!45 = distinct !{!45, !12, !13}
!46 = distinct !{!46, !13, !12}
!47 = distinct !{!47, !12, !13}
!48 = distinct !{!48, !13, !12}
!49 = !{!10}
!50 = !{!6, !8, !9}
!51 = !{!6, !9, !10}
!52 = !{!9}
!53 = !{!6, !54, !10}
!54 = !{!"buffer: {index:0, offset:0, size:27648}", !7}
!55 = distinct !{!55, !56}
!56 = !{!"llvm.loop.unroll.disable"}
!57 = !{!9, !54}
