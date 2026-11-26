###### Class ad.a (ad.a)
.class public final Lad/a;
.super Ljava/lang/Object;

# interfaces
.implements Led/q;


# virtual methods
.method public final a()Lad/f;
    .registers 4

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    if-eqz v0, :cond_11

    new-instance v1, Lad/f;

    invoke-static {v0}, Lad/h;->a(Landroid/os/Looper;)Landroid/os/Handler;

    move-result-object v0

    const/4 v2, 0x0

    invoke-direct {v1, v0, v2}, Lad/f;-><init>(Landroid/os/Handler;Z)V

    return-object v1

    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "The main looper is not available"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
