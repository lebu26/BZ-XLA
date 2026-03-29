; ModuleID = '__compute_module'
source_filename = "__compute_module"
target datalayout = "e-m:e-p270:32:32-p271:32:32-p272:64:64-i8:8:32-i16:16:32-i64:64-i128:128-n32:64-S128-Fn32"
target triple = "aarch64-unknown-linux-gnu"

; Function Attrs: mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable
define void @cluster_260__XlaCompiledKernel_true__XlaHasReferenceVars_true__XlaNumConstantArgs_1__XlaNumResourceArgs_0_.17(ptr readnone captures(none) %retval, ptr noalias readonly captures(none) %run_options, ptr noalias readnone captures(none) %params, ptr noalias readonly captures(none) %buffer_table, ptr noalias readnone captures(none) %status, ptr noalias readnone captures(none) %prof_counters) local_unnamed_addr #0 {
entry:
  %bdim_ptr_i8 = getelementptr inbounds nuw i8, ptr %run_options, i64 64
  %bdim_value = load i64, ptr %bdim_ptr_i8, align 4
  %0 = getelementptr inbounds nuw i8, ptr %buffer_table, i64 8
  %arg0.1 = load ptr, ptr %0, align 8, !invariant.load !1, !align !2
  %copy = load ptr, ptr %buffer_table, align 8, !invariant.load !1, !align !2
  %memcopy_size = shl i64 %bdim_value, 6
  tail call void @llvm.memcpy.p0.p0.i64(ptr align 64 %copy, ptr align 64 %arg0.1, i64 %memcopy_size, i1 false)
  ret void
}

; Function Attrs: mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite)
declare void @llvm.memcpy.p0.p0.i64(ptr noalias writeonly captures(none), ptr noalias readonly captures(none), i64, i1 immarg) #1

attributes #0 = { mustprogress nofree norecurse nosync nounwind willreturn memory(readwrite, inaccessiblemem: none) uwtable "denormal-fp-math"="preserve-sign" "no-frame-pointer-elim"="false" }
attributes #1 = { mustprogress nocallback nofree nounwind willreturn memory(argmem: readwrite) }

!llvm.module.flags = !{!0}

!0 = !{i32 1, !"xla_dylib_index", i64 0}
!1 = !{}
!2 = !{i64 64}
