; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

@constant = private unnamed_addr constant [4 x i8] c"\10\00\00\00", align 4
@0 = private unnamed_addr constant [4 x i8] zeroinitializer
@1 = private unnamed_addr constant [4 x i8] zeroinitializer
@2 = private unnamed_addr constant [4 x i8] c"o\12\83:"

; Function Attrs: uwtable
define internal void @mlp_bot_layer_mlp_bot_hiddenlayer_3_batch_normalization_moments_mean-reduction.62(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %add.65 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %x.63 = load ptr, ptr %0, align 8, !dereferenceable !1, !align !1
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %y.64 = load ptr, ptr %1, align 8, !dereferenceable !1, !align !1
  %2 = load float, ptr %x.63, align 4, !alias.scope !2, !noalias !5
  %3 = load float, ptr %y.64, align 4, !alias.scope !7, !noalias !5
  %add.651 = fadd reassoc float %2, %3
  store float %add.651, ptr %add.65, align 4, !alias.scope !5
  %load_ret_value = load float, ptr %add.65, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: uwtable
define internal void @mlp_bot_layer_mlp_bot_hiddenlayer_3_batch_normalization_moments_variance-reduction.80(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %add.83 = alloca float, align 4
  %0 = getelementptr inbounds ptr, ptr %params, i64 0
  %x.81 = load ptr, ptr %0, align 8, !dereferenceable !1, !align !1
  %1 = getelementptr inbounds ptr, ptr %params, i64 1
  %y.82 = load ptr, ptr %1, align 8, !dereferenceable !1, !align !1
  %2 = load float, ptr %x.81, align 4, !alias.scope !9, !noalias !11
  %3 = load float, ptr %y.82, align 4, !alias.scope !13, !noalias !11
  %add.831 = fadd reassoc float %2, %3
  store float %add.831, ptr %add.83, align 4, !alias.scope !11
  %load_ret_value = load float, ptr %add.83, align 4
  store float %load_ret_value, ptr %retval, align 4
  br label %return

return:                                           ; preds = %entry
  ret void
}

; Function Attrs: uwtable
define void @cluster_2__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_0__XlaNumResourceArgs_0_.108(ptr %retval, ptr noalias %run_options, ptr noalias %params, ptr noalias %buffer_table, ptr noalias %status, ptr noalias %prof_counters) #0 {
entry:
  %concatenate.104.invar_address.concat.0 = alloca i64, align 8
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
  %1 = getelementptr inbounds ptr, ptr %buffer_table, i64 29
  %arg1.2 = load ptr, ptr %1, align 8, !invariant.load !15, !dereferenceable !16, !align !16
  %2 = getelementptr inbounds ptr, ptr %buffer_table, i64 28
  %arg2.3 = load ptr, ptr %2, align 8, !invariant.load !15, !dereferenceable !16, !align !16
  %3 = getelementptr inbounds ptr, ptr %buffer_table, i64 2
  %arg3.4 = load ptr, ptr %3, align 8, !invariant.load !15, !align !16
  %4 = getelementptr inbounds ptr, ptr %buffer_table, i64 3
  %arg4.5 = load ptr, ptr %4, align 8, !invariant.load !15, !align !16
  %5 = getelementptr inbounds ptr, ptr %buffer_table, i64 4
  %arg5.6 = load ptr, ptr %5, align 8, !invariant.load !15, !align !16
  %6 = getelementptr inbounds ptr, ptr %buffer_table, i64 5
  %arg6.7 = load ptr, ptr %6, align 8, !invariant.load !15, !align !16
  %7 = getelementptr inbounds ptr, ptr %buffer_table, i64 6
  %arg7.8 = load ptr, ptr %7, align 8, !invariant.load !15, !align !16
  %8 = getelementptr inbounds ptr, ptr %buffer_table, i64 7
  %arg8.9 = load ptr, ptr %8, align 8, !invariant.load !15, !align !16
  %9 = getelementptr inbounds ptr, ptr %buffer_table, i64 8
  %arg9.10 = load ptr, ptr %9, align 8, !invariant.load !15, !align !16
  %10 = getelementptr inbounds ptr, ptr %buffer_table, i64 9
  %arg10.11 = load ptr, ptr %10, align 8, !invariant.load !15, !align !16
  %11 = getelementptr inbounds ptr, ptr %buffer_table, i64 10
  %arg11.12 = load ptr, ptr %11, align 8, !invariant.load !15, !align !16
  %12 = getelementptr inbounds ptr, ptr %buffer_table, i64 11
  %arg12.13 = load ptr, ptr %12, align 8, !invariant.load !15, !align !16
  %13 = getelementptr inbounds ptr, ptr %buffer_table, i64 12
  %arg13.14 = load ptr, ptr %13, align 8, !invariant.load !15, !align !16
  %14 = getelementptr inbounds ptr, ptr %buffer_table, i64 13
  %arg14.15 = load ptr, ptr %14, align 8, !invariant.load !15, !align !16
  %15 = getelementptr inbounds ptr, ptr %buffer_table, i64 14
  %arg15.16 = load ptr, ptr %15, align 8, !invariant.load !15, !align !16
  %16 = getelementptr inbounds ptr, ptr %buffer_table, i64 15
  %arg16.17 = load ptr, ptr %16, align 8, !invariant.load !15, !align !16
  %17 = getelementptr inbounds ptr, ptr %buffer_table, i64 16
  %arg17.18 = load ptr, ptr %17, align 8, !invariant.load !15, !align !16
  %18 = getelementptr inbounds ptr, ptr %buffer_table, i64 17
  %arg18.19 = load ptr, ptr %18, align 8, !invariant.load !15, !align !16
  %19 = getelementptr inbounds ptr, ptr %buffer_table, i64 18
  %arg19.20 = load ptr, ptr %19, align 8, !invariant.load !15, !align !16
  %20 = getelementptr inbounds ptr, ptr %buffer_table, i64 19
  %arg20.21 = load ptr, ptr %20, align 8, !invariant.load !15, !align !16
  %21 = getelementptr inbounds ptr, ptr %buffer_table, i64 20
  %arg21.22 = load ptr, ptr %21, align 8, !invariant.load !15, !align !16
  %22 = getelementptr inbounds ptr, ptr %buffer_table, i64 21
  %arg22.23 = load ptr, ptr %22, align 8, !invariant.load !15, !align !16
  %23 = getelementptr inbounds ptr, ptr %buffer_table, i64 22
  %arg23.24 = load ptr, ptr %23, align 8, !invariant.load !15, !align !16
  %24 = getelementptr inbounds ptr, ptr %buffer_table, i64 23
  %arg24.25 = load ptr, ptr %24, align 8, !invariant.load !15, !align !16
  %25 = getelementptr inbounds ptr, ptr %buffer_table, i64 24
  %arg25.26 = load ptr, ptr %25, align 8, !invariant.load !15, !align !16
  %26 = getelementptr inbounds ptr, ptr %buffer_table, i64 25
  %arg26.27 = load ptr, ptr %26, align 8, !invariant.load !15, !align !16
  %27 = getelementptr inbounds ptr, ptr %buffer_table, i64 26
  %arg27.28 = load ptr, ptr %27, align 8, !invariant.load !15, !align !16
  %28 = getelementptr inbounds ptr, ptr %buffer_table, i64 27
  %arg28.29 = load ptr, ptr %28, align 8, !invariant.load !15, !align !16
  %29 = getelementptr inbounds ptr, ptr %buffer_table, i64 37
  %custom-call = load ptr, ptr %29, align 8, !invariant.load !15, !dereferenceable !17, !align !16
  store i64 %bdim_value, ptr %custom-call, align 4
  %30 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %broadcast_divide_fusion = load ptr, ptr %30, align 8, !invariant.load !15, !dereferenceable !18, !align !16
  store i64 0, ptr %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0

return:                                           ; preds = %concatenate.104.loop_exit.concat.0
  ret void

broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0: ; preds = %reduce.1.inner.loop_exit.reduction_dim.0, %entry
  %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %31 = icmp uge i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0, 16
  br i1 %31, label %broadcast_divide_fusion.kLoop_fusion.loop_exit.dim.0, label %broadcast_divide_fusion.kLoop_fusion.loop_body.dim.0

broadcast_divide_fusion.kLoop_fusion.loop_body.dim.0: ; preds = %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0
  %constant.4 = load float, ptr @0, align 4
  store float %constant.4, ptr %accumulator_0, align 4
  store i64 0, ptr %reduce.1.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.1.inner.loop_header.reduction_dim.0

reduce.1.inner.loop_header.reduction_dim.0:       ; preds = %reduce.1.inner.loop_body.reduction_dim.0, %broadcast_divide_fusion.kLoop_fusion.loop_body.dim.0
  %reduce.1.inner.indvar.reduction_dim.0 = load i64, ptr %reduce.1.inner.invar_address.reduction_dim.0, align 4
  %32 = icmp uge i64 %reduce.1.inner.indvar.reduction_dim.0, %bdim_value
  br i1 %32, label %reduce.1.inner.loop_exit.reduction_dim.0, label %reduce.1.inner.loop_body.reduction_dim.0

reduce.1.inner.loop_body.reduction_dim.0:         ; preds = %reduce.1.inner.loop_header.reduction_dim.0
  %33 = load float, ptr %accumulator_0, align 4
  %34 = getelementptr inbounds [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.1.inner.indvar.reduction_dim.0, i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0
  %35 = load float, ptr %34, align 4, !invariant.load !15, !noalias !19
  store float %33, ptr %arg_addr, align 4
  store float %35, ptr %arg_addr2, align 4
  %36 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 0
  store ptr %arg_addr, ptr %36, align 8
  %37 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses, i64 1
  store ptr %arg_addr2, ptr %37, align 8
  call void @mlp_bot_layer_mlp_bot_hiddenlayer_3_batch_normalization_moments_mean-reduction.62(ptr %reduce_function_return_value_addr, ptr %run_options, ptr %reduce_function_parameter_addresses, ptr null, ptr %status, ptr %prof_counters)
  %38 = load float, ptr %reduce_function_return_value_addr, align 4
  store float %38, ptr %accumulator_0, align 4
  %invar.inc1 = add nuw nsw i64 %reduce.1.inner.indvar.reduction_dim.0, 1
  store i64 %invar.inc1, ptr %reduce.1.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.1.inner.loop_header.reduction_dim.0

reduce.1.inner.loop_exit.reduction_dim.0:         ; preds = %reduce.1.inner.loop_header.reduction_dim.0
  %39 = load float, ptr %accumulator_0, align 4
  %40 = load i32, ptr %custom-call, align 4, !alias.scope !24, !noalias !25
  %41 = sitofp i32 %40 to float
  %divide.1 = fdiv float %39, %41
  %42 = getelementptr inbounds [16 x float], ptr %broadcast_divide_fusion, i64 0, i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0
  store float %divide.1, ptr %42, align 4, !alias.scope !27, !noalias !28
  %invar.inc = add nuw nsw i64 %broadcast_divide_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc, ptr %broadcast_divide_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0

broadcast_divide_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %broadcast_divide_fusion.kLoop_fusion.loop_header.dim.0
  %43 = getelementptr inbounds ptr, ptr %buffer_table, i64 37
  %44 = load ptr, ptr %43, align 8, !invariant.load !15, !dereferenceable !17, !align !16
  %add_rsqrt_fusion = getelementptr inbounds i8, ptr %44, i64 1024
  store i64 0, ptr %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0

add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0:  ; preds = %reduce.0.inner.loop_exit.reduction_dim.0, %broadcast_divide_fusion.kLoop_fusion.loop_exit.dim.0
  %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %45 = icmp uge i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0, 16
  br i1 %45, label %add_rsqrt_fusion.kLoop_fusion.loop_exit.dim.0, label %add_rsqrt_fusion.kLoop_fusion.loop_body.dim.0

add_rsqrt_fusion.kLoop_fusion.loop_body.dim.0:    ; preds = %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0
  %constant.3 = load float, ptr @2, align 4
  %constant.2 = load float, ptr @1, align 4
  store float %constant.2, ptr %accumulator_04, align 4
  store i64 0, ptr %reduce.0.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.0.inner.loop_header.reduction_dim.0

reduce.0.inner.loop_header.reduction_dim.0:       ; preds = %reduce.0.inner.loop_body.reduction_dim.0, %add_rsqrt_fusion.kLoop_fusion.loop_body.dim.0
  %reduce.0.inner.indvar.reduction_dim.0 = load i64, ptr %reduce.0.inner.invar_address.reduction_dim.0, align 4
  %46 = icmp uge i64 %reduce.0.inner.indvar.reduction_dim.0, %bdim_value
  br i1 %46, label %reduce.0.inner.loop_exit.reduction_dim.0, label %reduce.0.inner.loop_body.reduction_dim.0

reduce.0.inner.loop_body.reduction_dim.0:         ; preds = %reduce.0.inner.loop_header.reduction_dim.0
  %47 = load float, ptr %accumulator_04, align 4
  %48 = getelementptr inbounds [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %reduce.0.inner.indvar.reduction_dim.0, i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0
  %49 = load float, ptr %48, align 4, !invariant.load !15, !noalias !19
  %50 = getelementptr inbounds [16 x float], ptr %broadcast_divide_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0
  %51 = load float, ptr %50, align 4, !alias.scope !27, !noalias !28
  %subtract.1 = fsub float %49, %51
  %multiply.3 = fmul float %subtract.1, %subtract.1
  store float %47, ptr %arg_addr6, align 4
  store float %multiply.3, ptr %arg_addr7, align 4
  %52 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses9, i64 0
  store ptr %arg_addr6, ptr %52, align 8
  %53 = getelementptr inbounds ptr, ptr %reduce_function_parameter_addresses9, i64 1
  store ptr %arg_addr7, ptr %53, align 8
  call void @mlp_bot_layer_mlp_bot_hiddenlayer_3_batch_normalization_moments_variance-reduction.80(ptr %reduce_function_return_value_addr8, ptr %run_options, ptr %reduce_function_parameter_addresses9, ptr null, ptr %status, ptr %prof_counters)
  %54 = load float, ptr %reduce_function_return_value_addr8, align 4
  store float %54, ptr %accumulator_04, align 4
  %invar.inc5 = add nuw nsw i64 %reduce.0.inner.indvar.reduction_dim.0, 1
  store i64 %invar.inc5, ptr %reduce.0.inner.invar_address.reduction_dim.0, align 4
  br label %reduce.0.inner.loop_header.reduction_dim.0

reduce.0.inner.loop_exit.reduction_dim.0:         ; preds = %reduce.0.inner.loop_header.reduction_dim.0
  %55 = load float, ptr %accumulator_04, align 4
  %56 = load i32, ptr %custom-call, align 4, !alias.scope !24, !noalias !25
  %57 = sitofp i32 %56 to float
  %divide.0 = fdiv float %55, %57
  %add.1 = fadd float %constant.3, %divide.0
  %58 = call float @llvm.sqrt.f32(float %add.1)
  %59 = fdiv float 1.000000e+00, %58
  %60 = getelementptr inbounds [16 x float], ptr %add_rsqrt_fusion, i64 0, i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0
  store float %59, ptr %60, align 4, !alias.scope !29, !noalias !30
  %invar.inc3 = add nuw nsw i64 %add_rsqrt_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc3, ptr %add_rsqrt_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0

add_rsqrt_fusion.kLoop_fusion.loop_exit.dim.0:    ; preds = %add_rsqrt_fusion.kLoop_fusion.loop_header.dim.0
  %61 = getelementptr inbounds ptr, ptr %buffer_table, i64 37
  %broadcast_add_fusion = load ptr, ptr %61, align 8, !invariant.load !15, !align !16
  store i64 0, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0

broadcast_add_fusion.kLoop_fusion.loop_header.dim.0: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1, %add_rsqrt_fusion.kLoop_fusion.loop_exit.dim.0
  %broadcast_add_fusion.kLoop_fusion.indvar.dim.0 = load i64, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0, align 4
  %62 = icmp uge i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, %bdim_value
  br i1 %62, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0, label %broadcast_add_fusion.kLoop_fusion.loop_body.dim.0

broadcast_add_fusion.kLoop_fusion.loop_body.dim.0: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0
  store i64 0, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1

broadcast_add_fusion.kLoop_fusion.loop_header.dim.1: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_body.dim.1, %broadcast_add_fusion.kLoop_fusion.loop_body.dim.0
  %broadcast_add_fusion.kLoop_fusion.indvar.dim.1 = load i64, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.1, align 4
  %63 = icmp uge i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1, 16
  br i1 %63, label %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1, label %broadcast_add_fusion.kLoop_fusion.loop_body.dim.1

broadcast_add_fusion.kLoop_fusion.loop_body.dim.1: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1
  %64 = getelementptr inbounds [0 x [16 x float]], ptr %arg0.1, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %65 = load float, ptr %64, align 4, !invariant.load !15, !noalias !19
  %66 = getelementptr inbounds [16 x float], ptr %add_rsqrt_fusion, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %67 = load float, ptr %66, align 4, !alias.scope !29, !noalias !30
  %68 = getelementptr inbounds [16 x float], ptr %arg1.2, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %69 = load float, ptr %68, align 4, !invariant.load !15, !noalias !31
  %multiply.2 = fmul float %67, %69
  %multiply.1 = fmul float %65, %multiply.2
  %70 = getelementptr inbounds [16 x float], ptr %arg2.3, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %71 = load float, ptr %70, align 4, !invariant.load !15, !noalias !31
  %72 = getelementptr inbounds [16 x float], ptr %broadcast_divide_fusion, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  %73 = load float, ptr %72, align 4, !alias.scope !27, !noalias !28
  %multiply.0 = fmul float %multiply.2, %73
  %subtract.0 = fsub float %71, %multiply.0
  %add.0 = fadd float %multiply.1, %subtract.0
  %74 = getelementptr inbounds [0 x [16 x float]], ptr %broadcast_add_fusion, i64 0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1
  store float %add.0, ptr %74, align 4, !alias.scope !32, !noalias !33
  %invar.inc11 = add nuw nsw i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.1, 1
  store i64 %invar.inc11, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.1, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1

broadcast_add_fusion.kLoop_fusion.loop_exit.dim.1: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.1
  %invar.inc10 = add nuw nsw i64 %broadcast_add_fusion.kLoop_fusion.indvar.dim.0, 1
  store i64 %invar.inc10, ptr %broadcast_add_fusion.kLoop_fusion.invar_address.dim.0, align 4
  br label %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0, !llvm.loop !35

broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0: ; preds = %broadcast_add_fusion.kLoop_fusion.loop_header.dim.0
  %75 = getelementptr inbounds ptr, ptr %buffer_table, i64 0
  %concatenate.104 = load ptr, ptr %75, align 8, !invariant.load !15, !align !16
  store i64 0, ptr %concatenate.104.invar_address.concat.0, align 4
  br label %concatenate.104.loop_header.concat.0

concatenate.104.loop_header.concat.0:             ; preds = %concatenate.104.loop_body.concat.0, %broadcast_add_fusion.kLoop_fusion.loop_exit.dim.0
  %concatenate.104.indvar.concat.0 = load i64, ptr %concatenate.104.invar_address.concat.0, align 4
  %76 = icmp uge i64 %concatenate.104.indvar.concat.0, %bdim_value
  br i1 %76, label %concatenate.104.loop_exit.concat.0, label %concatenate.104.loop_body.concat.0

concatenate.104.loop_body.concat.0:               ; preds = %concatenate.104.loop_header.concat.0
  %target_region = getelementptr inbounds [0 x [432 x float]], ptr %concatenate.104, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %src_addr = getelementptr inbounds [0 x [16 x float]], ptr %broadcast_add_fusion, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %77 = getelementptr i8, ptr %target_region, i64 0
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %77, ptr align 4 %src_addr, i64 64, i1 false), !alias.scope !37
  %src_addr13 = getelementptr inbounds [0 x [16 x float]], ptr %arg3.4, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %78 = getelementptr i8, ptr %target_region, i64 64
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %78, ptr align 4 %src_addr13, i64 64, i1 false), !noalias !32
  %src_addr14 = getelementptr inbounds [0 x [16 x float]], ptr %arg4.5, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %79 = getelementptr i8, ptr %target_region, i64 128
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %79, ptr align 4 %src_addr14, i64 64, i1 false), !noalias !32
  %src_addr15 = getelementptr inbounds [0 x [16 x float]], ptr %arg5.6, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %80 = getelementptr i8, ptr %target_region, i64 192
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %80, ptr align 4 %src_addr15, i64 64, i1 false), !noalias !32
  %src_addr16 = getelementptr inbounds [0 x [16 x float]], ptr %arg6.7, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %81 = getelementptr i8, ptr %target_region, i64 256
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %81, ptr align 4 %src_addr16, i64 64, i1 false), !noalias !32
  %src_addr17 = getelementptr inbounds [0 x [16 x float]], ptr %arg7.8, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %82 = getelementptr i8, ptr %target_region, i64 320
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %82, ptr align 4 %src_addr17, i64 64, i1 false), !noalias !32
  %src_addr18 = getelementptr inbounds [0 x [16 x float]], ptr %arg8.9, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %83 = getelementptr i8, ptr %target_region, i64 384
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %83, ptr align 4 %src_addr18, i64 64, i1 false), !noalias !32
  %src_addr19 = getelementptr inbounds [0 x [16 x float]], ptr %arg9.10, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %84 = getelementptr i8, ptr %target_region, i64 448
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %84, ptr align 4 %src_addr19, i64 64, i1 false), !noalias !32
  %src_addr20 = getelementptr inbounds [0 x [16 x float]], ptr %arg10.11, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %85 = getelementptr i8, ptr %target_region, i64 512
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %85, ptr align 4 %src_addr20, i64 64, i1 false), !noalias !32
  %src_addr21 = getelementptr inbounds [0 x [16 x float]], ptr %arg11.12, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %86 = getelementptr i8, ptr %target_region, i64 576
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %86, ptr align 4 %src_addr21, i64 64, i1 false), !noalias !32
  %src_addr22 = getelementptr inbounds [0 x [16 x float]], ptr %arg12.13, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %87 = getelementptr i8, ptr %target_region, i64 640
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %87, ptr align 4 %src_addr22, i64 64, i1 false), !noalias !32
  %src_addr23 = getelementptr inbounds [0 x [16 x float]], ptr %arg13.14, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %88 = getelementptr i8, ptr %target_region, i64 704
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %88, ptr align 4 %src_addr23, i64 64, i1 false), !noalias !32
  %src_addr24 = getelementptr inbounds [0 x [16 x float]], ptr %arg14.15, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %89 = getelementptr i8, ptr %target_region, i64 768
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %89, ptr align 4 %src_addr24, i64 64, i1 false), !noalias !32
  %src_addr25 = getelementptr inbounds [0 x [16 x float]], ptr %arg15.16, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %90 = getelementptr i8, ptr %target_region, i64 832
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %90, ptr align 4 %src_addr25, i64 64, i1 false), !noalias !32
  %src_addr26 = getelementptr inbounds [0 x [16 x float]], ptr %arg16.17, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %91 = getelementptr i8, ptr %target_region, i64 896
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %91, ptr align 4 %src_addr26, i64 64, i1 false), !noalias !32
  %src_addr27 = getelementptr inbounds [0 x [16 x float]], ptr %arg17.18, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %92 = getelementptr i8, ptr %target_region, i64 960
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %92, ptr align 4 %src_addr27, i64 64, i1 false), !noalias !32
  %src_addr28 = getelementptr inbounds [0 x [16 x float]], ptr %arg18.19, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %93 = getelementptr i8, ptr %target_region, i64 1024
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %93, ptr align 4 %src_addr28, i64 64, i1 false), !noalias !32
  %src_addr29 = getelementptr inbounds [0 x [16 x float]], ptr %arg19.20, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %94 = getelementptr i8, ptr %target_region, i64 1088
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %94, ptr align 4 %src_addr29, i64 64, i1 false), !noalias !32
  %src_addr30 = getelementptr inbounds [0 x [16 x float]], ptr %arg20.21, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %95 = getelementptr i8, ptr %target_region, i64 1152
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %95, ptr align 4 %src_addr30, i64 64, i1 false), !noalias !32
  %src_addr31 = getelementptr inbounds [0 x [16 x float]], ptr %arg21.22, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %96 = getelementptr i8, ptr %target_region, i64 1216
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %96, ptr align 4 %src_addr31, i64 64, i1 false), !noalias !32
  %src_addr32 = getelementptr inbounds [0 x [16 x float]], ptr %arg22.23, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %97 = getelementptr i8, ptr %target_region, i64 1280
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %97, ptr align 4 %src_addr32, i64 64, i1 false), !noalias !32
  %src_addr33 = getelementptr inbounds [0 x [16 x float]], ptr %arg23.24, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %98 = getelementptr i8, ptr %target_region, i64 1344
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %98, ptr align 4 %src_addr33, i64 64, i1 false), !noalias !32
  %src_addr34 = getelementptr inbounds [0 x [16 x float]], ptr %arg24.25, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %99 = getelementptr i8, ptr %target_region, i64 1408
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %99, ptr align 4 %src_addr34, i64 64, i1 false), !noalias !32
  %src_addr35 = getelementptr inbounds [0 x [16 x float]], ptr %arg25.26, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %100 = getelementptr i8, ptr %target_region, i64 1472
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %100, ptr align 4 %src_addr35, i64 64, i1 false), !noalias !32
  %src_addr36 = getelementptr inbounds [0 x [16 x float]], ptr %arg26.27, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %101 = getelementptr i8, ptr %target_region, i64 1536
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %101, ptr align 4 %src_addr36, i64 64, i1 false), !noalias !32
  %src_addr37 = getelementptr inbounds [0 x [16 x float]], ptr %arg27.28, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %102 = getelementptr i8, ptr %target_region, i64 1600
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %102, ptr align 4 %src_addr37, i64 64, i1 false), !noalias !32
  %src_addr38 = getelementptr inbounds [0 x [16 x float]], ptr %arg28.29, i64 0, i64 %concatenate.104.indvar.concat.0, i64 0
  %103 = getelementptr i8, ptr %target_region, i64 1664
  call void @llvm.memcpy.p0.p0.i64(ptr align 4 %103, ptr align 4 %src_addr38, i64 64, i1 false), !noalias !32
  %invar.inc12 = add nuw nsw i64 %concatenate.104.indvar.concat.0, 1
  store i64 %invar.inc12, ptr %concatenate.104.invar_address.concat.0, align 4
  br label %concatenate.104.loop_header.concat.0

concatenate.104.loop_exit.concat.0:               ; preds = %concatenate.104.loop_header.concat.0
  br label %return
}

; Function Attrs: nocallback nofree nosync nounwind speculatable willreturn memory(none)
declare float @llvm.sqrt.f32(float) #1

; Function Attrs: nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #2

attributes #0 = { uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { nocallback nofree nosync nounwind speculatable willreturn memory(none) }
attributes #2 = { nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{i64 4}
!2 = !{!3}
!3 = !{!"buffer: {index:32, offset:0, size:4}", !4}
!4 = !{!"XLA global AA domain"}
!5 = !{!6}
!6 = !{!"buffer: {index:34, offset:0, size:4}", !4}
!7 = !{!8}
!8 = !{!"buffer: {index:33, offset:0, size:4}", !4}
!9 = !{!10}
!10 = !{!"buffer: {index:35, offset:0, size:4}", !4}
!11 = !{!12}
!12 = !{!"buffer: {index:31, offset:0, size:4}", !4}
!13 = !{!14}
!14 = !{!"buffer: {index:36, offset:0, size:4}", !4}
!15 = !{}
!16 = !{i64 64}
!17 = !{i64 1088}
!18 = !{i64 27648}
!19 = !{!20, !21, !22, !23}
!20 = !{!"buffer: {index:0, offset:0, size:64}", !4}
!21 = !{!"buffer: {index:37, offset:0, size:4}", !4}
!22 = !{!"buffer: {index:37, offset:0, size:1024}", !4}
!23 = !{!"buffer: {index:37, offset:1024, size:64}", !4}
!24 = !{!21}
!25 = !{!20, !26, !23}
!26 = !{!"buffer: {index:30, offset:0, size:4}", !4}
!27 = !{!20}
!28 = !{!21, !22, !23}
!29 = !{!23}
!30 = !{!20, !21, !22}
!31 = !{!20, !22, !23}
!32 = !{!22}
!33 = !{!20, !34, !23}
!34 = !{!"buffer: {index:0, offset:0, size:27648}", !4}
!35 = distinct !{!35, !36}
!36 = !{!"llvm.loop.unroll.disable"}
!37 = !{!22, !34}
