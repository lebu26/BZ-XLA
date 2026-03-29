; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

@constant = private unnamed_addr constant [4 x i8] c"\10\00\00\00", align 4
@0 = private unnamed_addr constant [4 x i8] zeroinitializer
@1 = private unnamed_addr constant [4 x i8] zeroinitializer
@2 = private unnamed_addr constant [4 x i8] c"o\12\83:"

; Function Attrs: uwtable
define internal void @mlp_bot_layer_mlp_bot_hiddenlayer_1_batch_normalization_moments_mean-reduction.10(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %add.13 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %x.11 = load ptr, ptr %0, align 8, !dereferenceable !1, !align !1
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %y.12 = load ptr, ptr %1, align 8, !dereferenceable !1, !align !1
  %2 = load float, ptr %x.11, align 4, !alias.scope !2, !noalias !5
  %3 = load float, ptr %y.12, align 4, !alias.scope !7, !noalias !5
  %add.131 = fadd reassoc float %2, %3
  store float %add.131, ptr %add.13, align 4, !alias.scope !5
  %load_ret_value = load float, ptr %add.13, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: uwtable
define internal void @mlp_bot_layer_mlp_bot_hiddenlayer_1_batch_normalization_moments_variance-reduction.28(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %add.31 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %x.29 = load ptr, ptr %0, align 8, !dereferenceable !1, !align !1
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %y.30 = load ptr, ptr %1, align 8, !dereferenceable !1, !align !1
  %2 = load float, ptr %x.29, align 4, !alias.scope !9, !noalias !11
  %3 = load float, ptr %y.30, align 4, !alias.scope !13, !noalias !11
  %add.311 = fadd reassoc float %2, %3
  store float %add.311, ptr %add.31, align 4, !alias.scope !11
  %load_ret_value = load float, ptr %add.31, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: uwtable
define void @cluster_253__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.55(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %broadcast_add_fusion.kLoop_fusion.invar_address.dim.1 = alloca i64, align 8
  %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0 = alloca i64, align 8
  %reduce_function_parameter_addresses9 = alloca ptr, i32 2, align 8
  %reduce_function_return_value_addr8 = alloca float, align 4
  %arg_addr7 = alloca float, align 4
  %arg_addr6 = alloca float, align 4
  %reduce.0.inner.invar_address.reduction_dim.0 = alloca i64, align 8
  %accumulator_04 = alloca float, align 4
  %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0 = alloca i64, align 8
  %reduce_function_parameter_addresses = alloca ptr, i32 2, align 8
  %reduce_function_return_value_addr = alloca float, align 4
  %arg_addr2 = alloca float, align 4
  %arg_addr = alloca float, align 4
  %reduce.1.inner.invar_address.reduction_dim.0 = alloca i64, align 8
  %accumulator_0 = alloca float, align 4
  %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0 = alloca i64, align 8
  %bdim_ptr_i8 = getelementptr inbounds i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds ptr, ptr %buffer_table, i64 1
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !15, !align !16
  %1 = getelementptr inbounds ptr, ptr %buffer_table, i64 3
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !15, !dereferenceable !17, !align !16
  %2 = getelementptr inbounds ptr, ptr %buffer_table, i64 2
  %arg2.3 = load ptr, ptr %2, align 8, !invariant.load !15, !dereferenceable !17, !align !16
  %3 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %custom-call = load ptr, ptr %3, align 8, !invariant.load !15, !dereferenceable !18, !align !16
  store i64 %bdim_value, ptr %custom-call, align 4
  %4 = getelementptr inbounds ptr, ptr %buffer_table, i64 11
  %broadcast_divide_fusion = load ptr, ptr %4, align 8, !invariant.load !15, !dereferenceable !19, !align !16
  store i64 0, ptr %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0

return:                                           ; preds = %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0
  ret void

broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0: ; preds = %reduce.1.inner.loop_exit.reduction_dim.0, %entry
  %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %5 = icmp uge i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0, 256
  br i1 %5, label %broadcast_divide_fusion.kLoop_fusion.loop_exit.dim.0, label %broadcast_divide_fusion.kLoop_fusion.loop_body.dim.0

broadcast_divide_fusion.kLoop_fusion.loop_body.dim.0: ; preds = %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0
  %constant.4 = load float, ptr @0, align 4
  store float %constant.4, ptr %accumulator_0, align 4
  store i64 0, ptr %reduce.1.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.1.inner.loop_header.reduction_dim.0

reduce.1.inner.loop_header.reduction_dim.0:       ; preds = %reduce.1.inner.loop_body.reduction_dim.0, %broadcast_divide_fusion.kLoop_fusion.loop_body.dim.0
  %reduce.1.inner.indvar.reduction_dim.0 = load i64, ptr %reduce.1.inner.invar_address.reduction_dim.0, align 4
  %6 = icmp uge i64 %reduce.1.inner.indvar.reduction_dim.0, %bdim_value
  br i1 %6, label %reduce.1.inner.loop_exit.reduction_dim.0, label %reduce.1.inner.loop_body.reduction_dim.0

reduce.1.inner.loop_body.reduction_dim.0:         ; preds = %reduce.1.inner.loop_header.reduction_dim.0
  %7 = load float, ptr %accumulator_0, align 4
  %8 = getelementptr inbounds [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.indvar.reduction_dim.0, i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0
  %9 = load float, ptr %8, align 4, !invariant.load !15, !noalias !20
  store float %7, ptr %arg_addr, align 4
  store float %9, ptr %arg_addr2, align 4
  %10 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 0
  store ptr %arg_addr, ptr %10, align 8
  %11 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 1
  store ptr %arg_addr2, ptr %11, align 8
  call void @mlp_bot_layer_mlp_bot_hiddenlayer_1_batch_normalization_moments_mean-reduction.10(ptr %reduce_function_return_value_addr, ptr %run_options, ptr %reduce_function_parameter_addresses, ptr null, ptr %status, ptr %prof_counters)
  %12 = load float, ptr %reduce_function_return_value_addr, align 4
  store float %12, ptr %accumulator_0, align 4
  %invar.inc1 = add nuw nsw i64 %reduce.1.inner.indvar.reduction_dim.0, 1
  store i64 %invar.inc1, ptr %reduce.1.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.1.inner.loop_header.reduction_dim.0

reduce.1.inner.loop_exit.reduction_dim.0:         ; preds = %reduce.1.inner.loop_header.reduction_dim.0
  %13 = load float, ptr %accumulator_0, align 4
  %14 = load i32, ptr %custom-call, align 4, !alias.scope !25, !noalias !26
  %15 = sitofp i32 %14 to float
  %divide.1 = fdiv float %13, %15
  %16 = getelementptr inbounds [256 x float], ptr %broadcast_divide_fusion, i64 0, i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0
  store float %divide.1, ptr %16, align 4, !alias.scope !28, !noalias !29
  %invar.inc = add nuw nsw i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc, ptr %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0

broadcast_divide_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0
  %17 = getelementptr inbounds ptr, ptr %buffer_table, i64 11
  %18 = load ptr, ptr %17, align 8, !invariant.load !15, !dereferenceable !19, !align !16
  %add_rsqrt_fusion = getelementptr inbounds i8, ptr %18, i64 1024
  store i64 0, ptr %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0

add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0:  ; preds = %reduce.0.inner.loop_exit.reduction_dim.0, %broadcast_divide_fusion.kLoop_fusion.loop_exit.dim.0
  %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %19 = icmp uge i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0, 256
  br i1 %19, label %add_rsqrt_fusion.kLoop_fusion.loop_exit.dim.0, label %add_rsqrt_fusion.kLoop_fusion.loop_body.dim.0

add_rsqrt_fusion.kLoop_fusion.loop_body.dim.0:    ; preds = %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0
  %constant.3 = load float, ptr @2, align 4
  %constant.2 = load float, ptr @1, align 4
  store float %constant.2, ptr %accumulator_04, align 4
  store i64 0, ptr %reduce.0.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.0.inner.loop_header.reduction_dim.0

reduce.0.inner.loop_header.reduction_dim.0:       ; preds = %reduce.0.inner.loop_body.reduction_dim.0, %add_rsqrt_fusion.kLoop_fusion.loop_body.dim.0
  %reduce.0.inner.indvar.reduction_dim.0 = load i64, ptr %reduce.0.inner.invar_address.reduction_dim.0, align 4
  %20 = icmp uge i64 %reduce.0.inner.indvar.reduction_dim.0, %bdim_value
  br i1 %20, label %reduce.0.inner.loop_exit.reduction_dim.0, label %reduce.0.inner.loop_body.reduction_dim.0

reduce.0.inner.loop_body.reduction_dim.0:         ; preds = %reduce.0.inner.loop_header.reduction_dim.0
  %21 = load float, ptr %accumulator_04, align 4
  %22 = getelementptr inbounds [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.indvar.reduction_dim.0, i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0
  %23 = load float, ptr %22, align 4, !invariant.load !15, !noalias !20
  %24 = getelementptr inbounds [256 x float], ptr %broadcast_divide_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0
  %25 = load float, ptr %24, align 4, !alias.scope !28, !noalias !29
  %subtract.1 = fsub float %23, %25
  %multiply.3 = fmul float %subtract.1, %subtract.1
  store float %21, ptr %arg_addr6, align 4
  store float %multiply.3, ptr %arg_addr7, align 4
  %26 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses9, i64 0
  store ptr %arg_addr6, ptr %26, align 8
  %27 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses9, i64 1
  store ptr %arg_addr7, ptr %27, align 8
  call void @mlp_bot_layer_mlp_bot_hiddenlayer_1_batch_normalization_moments_variance-reduction.28(ptr %reduce_function_return_value_addr8, ptr %run_options, ptr %reduce_function_parameter_addresses9, ptr null, ptr %status, ptr %prof_counters)
  %28 = load float, ptr %reduce_function_return_value_addr8, align 4
  store float %28, ptr %accumulator_04, align 4
  %invar.inc5 = add nuw nsw i64 %reduce.0.inner.indvar.reduction_dim.0, 1
  store i64 %invar.inc5, ptr %reduce.0.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.0.inner.loop_header.reduction_dim.0

reduce.0.inner.loop_exit.reduction_dim.0:         ; preds = %reduce.0.inner.loop_header.reduction_dim.0
  %29 = load float, ptr %accumulator_04, align 4
  %30 = load i32, ptr %custom-call, align 4, !alias.scope !25, !noalias !26
  %31 = sitofp i32 %30 to float
  %divide.0 = fdiv float %29, %31
  %add.1 = fadd float %constant.3, %divide.0
  %32 = call float @llvm.sqrt.f32(float %add.1)
  %33 = fdiv float 1.000000e+00, %32
  %34 = getelementptr inbounds [256 x float], ptr %add_rsqrt_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0
  store float %33, ptr %34, align 4, !alias.scope !30, !noalias !31
  %invar.inc3 = add nuw nsw i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc3, ptr %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0

add_rsqrt_fusion.kLoop_fusion.loop_exit.dim.0:    ; preds = %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0
  %35 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %broadcast_add_fusion = load ptr, ptr %35, align 8, !invariant.load !15, !align !16
  store i64 0, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0

broadcast_add_fusion.kLoop_fusion.loop_header.dim.0: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1, %add_rsqrt_fusion.kLoop_fusion.loop_exit.dim.0
  %broadcast_add_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %36 = icmp uge i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, %bdim_value
  br i1 %36, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0, label %broadcast_add_fusion.kLoop_fusion.loop_body.dim.0

broadcast_add_fusion.kLoop_fusion.loop_body.dim.0: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0
  store i64 0, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1

broadcast_add_fusion.kLoop_fusion.loop_header.dim.1: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_body.dim.1, %broadcast_add_fusion.kLoop_fusion.loop_body.dim.0
  %broadcast_add_fusion.kLoop_fusion.indvar.dim.1 = load i64, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.1, align 4
  %37 = icmp uge i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1, 256
  br i1 %37, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1, label %broadcast_add_fusion.kLoop_fusion.loop_body.dim.1

broadcast_add_fusion.kLoop_fusion.loop_body.dim.1: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1
  %38 = getelementptr inbounds [0 x [256 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %39 = load float, ptr %38, align 4, !invariant.load !15, !noalias !20
  %40 = getelementptr inbounds [256 x float], ptr %add_rsqrt_fusion, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %41 = load float, ptr %40, align 4, !alias.scope !30, !noalias !31
  %42 = getelementptr inbounds [256 x float], ptr %arg1.2, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %43 = load float, ptr %42, align 4, !invariant.load !15, !noalias !32
  %multiply.2 = fmul float %41, %43
  %multiply.1 = fmul float %39, %multiply.2
  %44 = getelementptr inbounds [256 x float], ptr %arg2.3, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %45 = load float, ptr %44, align 4, !invariant.load !15, !noalias !32
  %46 = getelementptr inbounds [256 x float], ptr %broadcast_divide_fusion, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %47 = load float, ptr %46, align 4, !alias.scope !28, !noalias !29
  %multiply.0 = fmul float %multiply.2, %47
  %subtract.0 = fsub float %45, %multiply.0
  %add.0 = fadd float %multiply.1, %subtract.0
  %48 = getelementptr inbounds [0 x [256 x float]], ptr %broadcast_add_fusion, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  store float %add.0, ptr %48, align 4, !alias.scope !33, !noalias !34
  %invar.inc11 = add nuw nsw i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1, 1
  store i64 %invar.inc11, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1

broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1
  %invar.inc10 = add nuw nsw i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc10, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0, !llvm.loop !35

broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0
  br label %return
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #1

attributes #0 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{i64 4}
!2 = !{!3}
!3 = !{!"buffer: {index:6, offset:0, size:4}", !4}
!4 = !{!"XLA global AA domain"}
!5 = !{!6}
!6 = !{!"buffer: {index:8, offset:0, size:4}", !4}
!7 = !{!8}
!8 = !{!"buffer: {index:7, offset:0, size:4}", !4}
!9 = !{!10}
!10 = !{!"buffer: {index:9, offset:0, size:4}", !4}
!11 = !{!12}
!12 = !{!"buffer: {index:5, offset:0, size:4}", !4}
!13 = !{!14}
!14 = !{!"buffer: {index:10, offset:0, size:4}", !4}
!15 = !{}
!16 = !{i64 64}
!17 = !{i64 1024}
!18 = !{i64 16384}
!19 = !{i64 2048}
!20 = !{!21, !22, !23, !24}
!21 = !{!"buffer: {index:0, offset:0, size:4}", !4}
!22 = !{!"buffer: {index:0, offset:0, size:16384}", !4}
!23 = !{!"buffer: {index:11, offset:0, size:1024}", !4}
!24 = !{!"buffer: {index:11, offset:1024, size:1024}", !4}
!25 = !{!21}
!26 = !{!27, !23, !24}
!27 = !{!"buffer: {index:4, offset:0, size:4}", !4}
!28 = !{!23}
!29 = !{!21, !22, !24}
!30 = !{!24}
!31 = !{!21, !22, !23}
!32 = !{!22, !23, !24}
!33 = !{!22}
!34 = !{!23, !24}
!35 = distinct !{!35, !36}
!36 = !{!"llvm.loop.unroll.disable"}
