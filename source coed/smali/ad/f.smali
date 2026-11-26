###### Class ad.f (ad.f)
.class public final Lad/f;
.super Lad/g;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Z

.field public final c:Lad/f;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Z)V
    .registers 4

    invoke-direct {p0}, Lad/g;-><init>()V

    iput-object p1, p0, Lad/f;->a:Landroid/os/Handler;

    iput-boolean p2, p0, Lad/f;->b:Z

    if-eqz p2, :cond_b

    move-object p2, p0

    goto :goto_11

    :cond_b
    new-instance p2, Lad/f;

    const/4 v0, 0x1

    invoke-direct {p2, p1, v0}, Lad/f;-><init>(Landroid/os/Handler;Z)V

    :goto_11
    iput-object p2, p0, Lad/f;->c:Lad/f;

    return-void
.end method


# virtual methods
.method public final D(JLzc/i;)V
    .registers 8

    new-instance v0, Lad/d;

    invoke-direct {v0, p3, p0}, Lad/d;-><init>(Lzc/i;Lad/f;)V

    const-wide v1, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v3, p1, v1

    if-lez v3, :cond_f

    move-wide p1, v1

    :cond_f
    iget-object v1, p0, Lad/f;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    if-eqz p1, :cond_20

    new-instance p1, Lad/e;

    invoke-direct {p1, p0, v0}, Lad/e;-><init>(Lad/f;Lad/d;)V

    invoke-virtual {p3, p1}, Lzc/i;->u(Lpc/l;)V

    return-void

    :cond_20
    iget-object p1, p3, Lzc/i;->e:Lgc/f;

    invoke-virtual {p0, p1, v0}, Lad/f;->U(Lgc/f;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final F(JLzc/f2;Lgc/f;)Lzc/s0;
    .registers 8

    const-wide v0, 0x3fffffffffffffffL    # 1.9999999999999998

    cmp-long v2, p1, v0

    if-lez v2, :cond_a

    move-wide p1, v0

    :cond_a
    iget-object v0, p0, Lad/f;->a:Landroid/os/Handler;

    invoke-virtual {v0, p3, p1, p2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    move-result p1

    if-eqz p1, :cond_18

    new-instance p1, Lad/c;

    invoke-direct {p1, p0, p3}, Lad/c;-><init>(Lad/f;Lzc/f2;)V

    return-object p1

    :cond_18
    invoke-virtual {p0, p4, p3}, Lad/f;->U(Lgc/f;Ljava/lang/Runnable;)V

    sget-object p1, Lzc/u1;->a:Lzc/u1;

    return-object p1
.end method

.method public final P(Lgc/f;Ljava/lang/Runnable;)V
    .registers 4

    iget-object v0, p0, Lad/f;->a:Landroid/os/Handler;

    invoke-virtual {v0, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0, p1, p2}, Lad/f;->U(Lgc/f;Ljava/lang/Runnable;)V

    :cond_b
    return-void
.end method

.method public final R()Z
    .registers 3

    iget-boolean v0, p0, Lad/f;->b:Z

    if-eqz v0, :cond_17

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lad/f;->a:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15

    goto :goto_17

    :cond_15
    const/4 v0, 0x0

    return v0

    :cond_17
    :goto_17
    const/4 v0, 0x1

    return v0
.end method

.method public final T()Lad/g;
    .registers 2

    iget-object v0, p0, Lad/f;->c:Lad/f;

    return-object v0
.end method

.method public final U(Lgc/f;Ljava/lang/Runnable;)V
    .registers 6

    new-instance v0, Ljava/util/concurrent/CancellationException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "The task was rejected, the handler underlying the dispatcher \'"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, "\' was closed"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/concurrent/CancellationException;-><init>(Ljava/lang/String;)V

    sget-object v1, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {p1, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    check-cast v1, Lzc/j1;

    if-eqz v1, :cond_25

    invoke-interface {v1, v0}, Lzc/j1;->a(Ljava/util/concurrent/CancellationException;)V

    :cond_25
    sget-object v0, Lzc/r0;->b:Lgd/b;

    invoke-virtual {v0, p1, p2}, Lgd/b;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    instance-of v0, p1, Lad/f;

    if-eqz v0, :cond_14

    check-cast p1, Lad/f;

    iget-object v0, p1, Lad/f;->a:Landroid/os/Handler;

    iget-object v1, p0, Lad/f;->a:Landroid/os/Handler;

    if-ne v0, v1, :cond_14

    iget-boolean p1, p1, Lad/f;->b:Z

    iget-boolean v0, p0, Lad/f;->b:Z

    if-ne p1, v0, :cond_14

    const/4 p1, 0x1

    return p1

    :cond_14
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lad/f;->a:Landroid/os/Handler;

    invoke-static {v0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v0

    iget-boolean v1, p0, Lad/f;->b:Z

    if-eqz v1, :cond_d

    const/16 v1, 0x4cf

    goto :goto_f

    :cond_d
    const/16 v1, 0x4d5

    :goto_f
    xor-int/2addr v0, v1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    sget-object v0, Lzc/r0;->a:Lgd/c;

    sget-object v0, Led/r;->a:Lad/g;

    if-ne p0, v0, :cond_9

    const-string v0, "Dispatchers.Main"

    goto :goto_17

    :cond_9
    const/4 v1, 0x0

    :try_start_a
    invoke-virtual {v0}, Lad/g;->T()Lad/g;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_a .. :try_end_e} :catch_f

    goto :goto_11

    :catch_f
    nop

    move-object v0, v1

    :goto_11
    if-ne p0, v0, :cond_16

    const-string v0, "Dispatchers.Main.immediate"

    goto :goto_17

    :cond_16
    move-object v0, v1

    :goto_17
    if-nez v0, :cond_29

    iget-object v0, p0, Lad/f;->a:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->toString()Ljava/lang/String;

    move-result-object v0

    iget-boolean v1, p0, Lad/f;->b:Z

    if-eqz v1, :cond_29

    const-string v1, ".immediate"

    invoke-static {v0, v1}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :cond_29
    return-object v0
.end method

###### Class ad.c (ad.c)
.class public final synthetic Lad/c;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/s0;


# instance fields
.field public final synthetic a:Lad/f;

.field public final synthetic b:Lzc/f2;


# direct methods
.method public synthetic constructor <init>(Lad/f;Lzc/f2;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lad/c;->a:Lad/f;

    iput-object p2, p0, Lad/c;->b:Lzc/f2;

    return-void
.end method


# virtual methods
.method public final d()V
    .registers 3

    iget-object v0, p0, Lad/c;->b:Lzc/f2;

    iget-object v1, p0, Lad/c;->a:Lad/f;

    iget-object v1, v1, Lad/f;->a:Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    return-void
.end method
