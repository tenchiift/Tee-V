###### Class com.google.android.gms.internal.cast.f5 (com.google.android.gms.internal.cast.f5)
.class public final synthetic Lcom/google/android/gms/internal/cast/f5;
.super Ljava/lang/Object;


# direct methods
.method public static synthetic a(Lsun/misc/Unsafe;Lcom/google/android/gms/internal/cast/k5;JLcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)Z
    .registers 7

    :cond_0
    invoke-virtual/range {p0 .. p5}, Lsun/misc/Unsafe;->compareAndSwapObject(Ljava/lang/Object;JLjava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p0, 0x1

    return p0

    :cond_8
    invoke-virtual {p0, p1, p2, p3}, Lsun/misc/Unsafe;->getObject(Ljava/lang/Object;J)Ljava/lang/Object;

    move-result-object v0

    if-eq v0, p4, :cond_0

    const/4 p0, 0x0

    return p0
.end method
