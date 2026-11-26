###### Class d7.d0 (d7.d0)
.class public final Ld7/d0;
.super Ljava/lang/Object;

# interfaces
.implements Ld7/b;


# virtual methods
.method public final a()J
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    return-wide v0
.end method

.method public final b(Landroid/os/Looper;Landroid/os/Handler$Callback;)Ld7/e0;
    .registers 5

    new-instance v0, Ld7/e0;

    new-instance v1, Landroid/os/Handler;

    invoke-direct {v1, p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    invoke-direct {v0, v1}, Ld7/e0;-><init>(Landroid/os/Handler;)V

    return-object v0
.end method

.method public final c()J
    .registers 3

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    return-wide v0
.end method
