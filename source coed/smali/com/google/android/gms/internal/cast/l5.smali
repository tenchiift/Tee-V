###### Class com.google.android.gms.internal.cast.l5 (com.google.android.gms.internal.cast.l5)
.class public final Lcom/google/android/gms/internal/cast/l5;
.super Lcom/google/android/gms/internal/cast/e5;


# virtual methods
.method public final h()Z
    .registers 4

    sget-object v0, Lcom/google/android/gms/internal/cast/k5;->f:Lcom/google/android/gms/internal/cast/x4;

    const/4 v1, 0x0

    sget-object v2, Lcom/google/android/gms/internal/cast/k5;->g:Ljava/lang/Object;

    invoke-virtual {v0, p0, v1, v2}, Lcom/google/android/gms/internal/cast/x4;->d(Lcom/google/android/gms/internal/cast/k5;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_10

    invoke-static {p0}, Lcom/google/android/gms/internal/cast/k5;->d(Lcom/google/android/gms/internal/cast/k5;)V

    const/4 v0, 0x1

    return v0

    :cond_10
    const/4 v0, 0x0

    return v0
.end method
