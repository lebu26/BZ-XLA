; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

@0 = private unnamed_addr constant [4 x i8] c"\00\00\80?"

; Function Attrs: uwtable
define void @cluster_280__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.7(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %add_divide_fusion.kLoop_fusion.invar_address.dim.1 = alloca i64, align 8
  %add_divide_fusion.kLoop_fusion.invar_address.dim.0 = alloca i64, align 8
  %bdim_ptr_i8 = getelementptr inbounds i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds ptr, ptr %buffer_table, i64 1
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %1 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %add_divide_fusion = load ptr, ptr %1, align 8, !invariant.load !1, !align !2
  store i64 0, ptr %add_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %add_divide_fusion.kLoop_fusion.loop_header.dim.0

return:                                           ; preds = %add_divide_fusion.kLoop_fusion.loop_exit.dim.0
  ret void

add_divide_fusion.kLoop_fusion.loop_header.dim.0: ; preds = %add_divide_fusion.kLoop_fusion.loop_exit.dim.1, %entry
  %add_divide_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %add_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %2 = icmp uge i64 %add_divide_fusion.kLoop_fusion.indvar.dim.0, %bdim_value
  br i1 %2, label %add_divide_fusion.kLoop_fusion.loop_exit.dim.0, label %add_divide_fusion.kLoop_fusion.loop_body.dim.0

add_divide_fusion.kLoop_fusion.loop_body.dim.0:   ; preds = %add_divide_fusion.kLoop_fusion.loop_header.dim.0
  store i64 0, ptr %add_divide_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %add_divide_fusion.kLoop_fusion.loop_header.dim.1

add_divide_fusion.kLoop_fusion.loop_header.dim.1: ; preds = %add_divide_fusion.kLoop_fusion.loop_body.dim.1, %add_divide_fusion.kLoop_fusion.loop_body.dim.0
  %add_divide_fusion.kLoop_fusion.indvar.dim.1 = load i64, ptr %add_divide_fusion.kLoop_fusion.invar_address.dim.1, align 4
  %3 = icmp uge i64 %add_divide_fusion.kLoop_fusion.indvar.dim.1, 1
  br i1 %3, label %add_divide_fusion.kLoop_fusion.loop_exit.dim.1, label %add_divide_fusion.kLoop_fusion.loop_body.dim.1

add_divide_fusion.kLoop_fusion.loop_body.dim.1:   ; preds = %add_divide_fusion.kLoop_fusion.loop_header.dim.1
  %constant.1 = load float, ptr @0, align 4
  %4 = getelementptr inbounds [0 x [1 x float]], ptr %arg0.1, i64 0, i64 %add_divide_fusion.kLoop_fusion.indvar.dim.0, i64 0
  %5 = load float, ptr %4, align 4, !invariant.load !1, !noalias !3
  %6 = fneg float %5
  %7 = call float @llvm.exp.f32(float %6)
  %add.1 = fadd float %constant.1, %7
  %divide.1 = fdiv float %constant.1, %add.1
  %8 = getelementptr inbounds [0 x [1 x float]], ptr %add_divide_fusion, i64 0, i64 %add_divide_fusion.kLoop_fusion.indvar.dim.0, i64 0
  store float %divide.1, ptr %8, align 4, !alias.scope !3
  %invar.inc1 = add nuw nsw i64 %add_divide_fusion.kLoop_fusion.indvar.dim.1, 1
  store i64 %invar.inc1, ptr %add_divide_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %add_divide_fusion.kLoop_fusion.loop_header.dim.1

add_divide_fusion.kLoop_fusion.loop_exit.dim.1:   ; preds = %add_divide_fusion.kLoop_fusion.loop_header.dim.1
  %invar.inc = add nuw nsw i64 %add_divide_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc, ptr %add_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %add_divide_fusion.kLoop_fusion.loop_header.dim.0, !llvm.loop !6

add_divide_fusion.kLoop_fusion.loop_exit.dim.0:   ; preds = %add_divide_fusion.kLoop_fusion.loop_header.dim.0
  br label %return
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.exp.f32(float) #1

attributes #0 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
!3 = !{!4}
!4 = !{!"buffer: {index:0, offset:0, size:64}", !5}
!5 = !{!"XLA global AA domain"}
!6 = distinct !{!6, !7}
!7 = !{!"llvm.loop.unroll.disable"}
