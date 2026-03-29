; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_280__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.7(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %add_divide_fusion = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !align !2
  %.not2.not = icmp eq i64 %bdim_value, 0
  br i1 %.not2.not, label %add_divide_fusion.kLoop_fusion.loop_exit.dim.0, label %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader

add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader: ; preds = %entry
  %min.iters.check = icmp ult i64 %bdim_value, 4
  br i1 %min.iters.check, label %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader4, label %vector.ph

vector.ph:                                        ; preds = %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader
  %n.vec = and i64 %bdim_value, -4
  br label %vector.body

vector.body:                                      ; preds = %vector.body, %vector.ph
  %index = phi i64 [ 0, %vector.ph ], [ %index.next, %vector.body ]
  %1 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg0.1, i64 0, i64 %index, i64 0
  %wide.load = load <4 x float>, ptr %1, align 16, !invariant.load !1, !noalias !3
  %2 = fneg <4 x float> %wide.load
  %3 = fcmp uge <4 x float> %2, splat (float 0xC055F33340000000)
  %4 = select <4 x i1> %3, <4 x float> %2, <4 x float> splat (float 0xC055F33340000000)
  %5 = fcmp ule <4 x float> %4, splat (float 0x4056333340000000)
  %6 = select <4 x i1> %5, <4 x float> %4, <4 x float> splat (float 0x4056333340000000)
  %exp_f32.i5 = fmul <4 x float> %6, splat (float 0x3FF7154760000000)
  %exp_f321.i6 = fadd <4 x float> splat (float 5.000000e-01), %exp_f32.i5
  %7 = call <4 x float> @llvm.floor.v4f32(<4 x float> %exp_f321.i6)
  %8 = fcmp uge <4 x float> %7, splat (float -1.270000e+02)
  %9 = select <4 x i1> %8, <4 x float> %7, <4 x float> splat (float -1.270000e+02)
  %10 = fcmp ule <4 x float> %9, splat (float 1.270000e+02)
  %11 = select <4 x i1> %10, <4 x float> %9, <4 x float> splat (float 1.270000e+02)
  %exp_f322.i7 = fmul <4 x float> splat (float 0x3FE6300000000000), %11
  %12 = fsub <4 x float> %6, %exp_f322.i7
  %exp_f323.i8 = fmul <4 x float> splat (float 0xBF2BD01060000000), %11
  %13 = fsub <4 x float> %12, %exp_f323.i8
  %exp_f324.i9 = fmul <4 x float> %13, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i10 = fadd <4 x float> splat (float 0x3F56E879C0000000), %exp_f324.i9
  %exp_f326.i11 = fmul <4 x float> %exp_f325.i10, %13
  %exp_f327.i12 = fadd <4 x float> splat (float 0x3F81112100000000), %exp_f326.i11
  %exp_f328.i13 = fmul <4 x float> %exp_f327.i12, %13
  %exp_f329.i14 = fadd <4 x float> splat (float 0x3FA5553820000000), %exp_f328.i13
  %exp_f3210.i15 = fmul <4 x float> %exp_f329.i14, %13
  %exp_f3211.i16 = fadd <4 x float> splat (float 0x3FC5555540000000), %exp_f3210.i15
  %exp_f3212.i17 = fmul <4 x float> %exp_f3211.i16, %13
  %exp_f3213.i18 = fadd <4 x float> splat (float 5.000000e-01), %exp_f3212.i17
  %exp_f3214.i19 = fmul <4 x float> %13, %13
  %exp_f3215.i20 = fmul <4 x float> %exp_f3213.i18, %exp_f3214.i19
  %exp_f3216.i21 = fadd <4 x float> %13, %exp_f3215.i20
  %exp_f3217.i22 = fadd <4 x float> splat (float 1.000000e+00), %exp_f3216.i21
  %14 = fptosi <4 x float> %11 to <4 x i32>
  %15 = add <4 x i32> %14, splat (i32 127)
  %16 = shl <4 x i32> %15, splat (i32 23)
  %17 = bitcast <4 x i32> %16 to <4 x float>
  %exp_f3218.i23 = fmul <4 x float> %exp_f3217.i22, %17
  %18 = fadd <4 x float> %exp_f3218.i23, splat (float 1.000000e+00)
  %19 = fdiv <4 x float> splat (float 1.000000e+00), %18
  %20 = getelementptr inbounds nuw [0 x [1 x float]], ptr %add_divide_fusion, i64 0, i64 %index, i64 0
  store <4 x float> %19, ptr %20, align 16, !alias.scope !3
  %index.next = add nuw i64 %index, 4
  %21 = icmp eq i64 %index.next, %n.vec
  br i1 %21, label %middle.block, label %vector.body, !llvm.loop !6

middle.block:                                     ; preds = %vector.body
  %cmp.n = icmp eq i64 %bdim_value, %n.vec
  br i1 %cmp.n, label %add_divide_fusion.kLoop_fusion.loop_exit.dim.0, label %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader4

add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader4: ; preds = %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader, %middle.block
  %add_divide_fusion.kLoop_fusion.invar_address.dim.0.03.ph = phi i64 [ 0, %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader ], [ %n.vec, %middle.block ]
  br label %add_divide_fusion.kLoop_fusion.loop_body.dim.1

add_divide_fusion.kLoop_fusion.loop_body.dim.1:   ; preds = %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader4, %add_divide_fusion.kLoop_fusion.loop_body.dim.1
  %add_divide_fusion.kLoop_fusion.invar_address.dim.0.03 = phi i64 [ %invar.inc, %add_divide_fusion.kLoop_fusion.loop_body.dim.1 ], [ %add_divide_fusion.kLoop_fusion.invar_address.dim.0.03.ph, %add_divide_fusion.kLoop_fusion.loop_body.dim.1.preheader4 ]
  %22 = getelementptr inbounds nuw [0 x [1 x float]], ptr %arg0.1, i64 0, i64 %add_divide_fusion.kLoop_fusion.invar_address.dim.0.03, i64 0
  %23 = load float, ptr %22, align 4, !invariant.load !1, !noalias !3
  %24 = fneg float %23
  %25 = insertelement <1 x float> undef, float %24, i64 0
  %26 = fcmp uge <1 x float> %25, splat (float 0xC055F33340000000)
  %27 = select <1 x i1> %26, <1 x float> %25, <1 x float> splat (float 0xC055F33340000000)
  %28 = fcmp ule <1 x float> %27, splat (float 0x4056333340000000)
  %29 = select <1 x i1> %28, <1 x float> %27, <1 x float> splat (float 0x4056333340000000)
  %exp_f32.i = fmul <1 x float> %29, splat (float 0x3FF7154760000000)
  %exp_f321.i = fadd <1 x float> splat (float 5.000000e-01), %exp_f32.i
  %30 = call <1 x float> @llvm.floor.v1f32(<1 x float> %exp_f321.i)
  %31 = fcmp uge <1 x float> %30, splat (float -1.270000e+02)
  %32 = select <1 x i1> %31, <1 x float> %30, <1 x float> splat (float -1.270000e+02)
  %33 = fcmp ule <1 x float> %32, splat (float 1.270000e+02)
  %34 = select <1 x i1> %33, <1 x float> %32, <1 x float> splat (float 1.270000e+02)
  %exp_f322.i = fmul <1 x float> splat (float 0x3FE6300000000000), %34
  %35 = fsub <1 x float> %29, %exp_f322.i
  %exp_f323.i = fmul <1 x float> splat (float 0xBF2BD01060000000), %34
  %36 = fsub <1 x float> %35, %exp_f323.i
  %exp_f324.i = fmul <1 x float> %36, splat (float 0x3F2A0D2CE0000000)
  %exp_f325.i = fadd <1 x float> splat (float 0x3F56E879C0000000), %exp_f324.i
  %exp_f326.i = fmul <1 x float> %exp_f325.i, %36
  %exp_f327.i = fadd <1 x float> splat (float 0x3F81112100000000), %exp_f326.i
  %exp_f328.i = fmul <1 x float> %exp_f327.i, %36
  %exp_f329.i = fadd <1 x float> splat (float 0x3FA5553820000000), %exp_f328.i
  %exp_f3210.i = fmul <1 x float> %exp_f329.i, %36
  %exp_f3211.i = fadd <1 x float> splat (float 0x3FC5555540000000), %exp_f3210.i
  %exp_f3212.i = fmul <1 x float> %exp_f3211.i, %36
  %exp_f3213.i = fadd <1 x float> splat (float 5.000000e-01), %exp_f3212.i
  %exp_f3214.i = fmul <1 x float> %36, %36
  %exp_f3215.i = fmul <1 x float> %exp_f3213.i, %exp_f3214.i
  %exp_f3216.i = fadd <1 x float> %36, %exp_f3215.i
  %exp_f3217.i = fadd <1 x float> splat (float 1.000000e+00), %exp_f3216.i
  %37 = fptosi <1 x float> %34 to <1 x i32>
  %38 = add <1 x i32> %37, splat (i32 127)
  %39 = shl <1 x i32> %38, splat (i32 23)
  %40 = bitcast <1 x i32> %39 to <1 x float>
  %exp_f3218.i = fmul <1 x float> %exp_f3217.i, %40
  %41 = extractelement <1 x float> %exp_f3218.i, i64 0
  %add.1 = fadd float %41, 1.000000e+00
  %divide.1 = fdiv float 1.000000e+00, %add.1
  %42 = getelementptr inbounds nuw [0 x [1 x float]], ptr %add_divide_fusion, i64 0, i64 %add_divide_fusion.kLoop_fusion.invar_address.dim.0.03, i64 0
  store float %divide.1, ptr %42, align 4, !alias.scope !3
  %invar.inc = add nuw nsw i64 %add_divide_fusion.kLoop_fusion.invar_address.dim.0.03, 1
  %exitcond.not = icmp eq i64 %invar.inc, %bdim_value
  br i1 %exitcond.not, label %add_divide_fusion.kLoop_fusion.loop_exit.dim.0, label %add_divide_fusion.kLoop_fusion.loop_body.dim.1, !llvm.loop !10

add_divide_fusion.kLoop_fusion.loop_exit.dim.0:   ; preds = %add_divide_fusion.kLoop_fusion.loop_body.dim.1, %middle.block, %entry
  ret void
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <1 x float> @llvm.floor.v1f32(<1 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <4 x float> @llvm.floor.v4f32(<4 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <8 x float> @llvm.floor.v8f32(<8 x float>) #1

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare <16 x float> @llvm.floor.v16f32(<16 x float>) #1

attributes #0 = { nofree norecurse nosync nounwind memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:0, offset:0, size:64}", !5}
!5 = !{!"XLA global AA domain"}
!6 = distinct !{!6, !7, !8, !9}
!7 = !{!"llvm.loop.unroll.disable"}
!8 = !{!"llvm.loop.isvectorized", i32 1}
!9 = !{!"llvm.loop.unroll.runtime.disable"}
!10 = distinct !{!10, !7, !8}
