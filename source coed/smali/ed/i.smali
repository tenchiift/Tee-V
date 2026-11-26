###### Class ed.i (ed.i)
.class public final Led/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;

.field public static final b:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "UNDEFINED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Led/i;->a:Led/z;

    new-instance v0, Led/z;

    const-string v1, "REUSABLE_CLAIMED"

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Led/i;->b:Led/z;

    return-void
.end method

.method public static final a(Lgc/d;Ljava/lang/Object;)V
    .registers 11

    instance-of v0, p0, Led/h;

    if-eqz v0, :cond_b5

    check-cast p0, Led/h;

    iget-object v0, p0, Led/h;->d:Lzc/y;

    iget-object v1, p0, Led/h;->e:Lic/c;

    invoke-static {p1}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_12

    move-object v3, p1

    goto :goto_18

    :cond_12
    new-instance v3, Lzc/s;

    const/4 v4, 0x0

    invoke-direct {v3, v2, v4}, Lzc/s;-><init>(Ljava/lang/Throwable;Z)V

    :goto_18
    invoke-interface {v1}, Lgc/d;->getContext()Lgc/f;

    invoke-virtual {v0}, Lzc/y;->R()Z

    move-result v2

    const/4 v4, 0x1

    if-eqz v2, :cond_2e

    iput-object v3, p0, Led/h;->f:Ljava/lang/Object;

    iput v4, p0, Lzc/p0;->c:I

    invoke-interface {v1}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    invoke-virtual {v0, p1, p0}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void

    :cond_2e
    invoke-static {}, Lzc/c2;->a()Lzc/w0;

    move-result-object v0

    iget-wide v5, v0, Lzc/w0;->a:J

    const-wide v7, 0x100000000L

    cmp-long v2, v5, v7

    if-ltz v2, :cond_46

    iput-object v3, p0, Led/h;->f:Ljava/lang/Object;

    iput v4, p0, Lzc/p0;->c:I

    invoke-virtual {v0, p0}, Lzc/w0;->U(Lzc/p0;)V

    goto/16 :goto_af

    :cond_46
    invoke-virtual {v0, v4}, Lzc/w0;->V(Z)V

    const/4 v2, 0x0

    :try_start_4a
    invoke-interface {v1}, Lgc/d;->getContext()Lgc/f;

    move-result-object v5

    sget-object v6, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {v5, v6}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v5

    check-cast v5, Lzc/j1;

    if-eqz v5, :cond_70

    invoke-interface {v5}, Lzc/j1;->isActive()Z

    move-result v6

    if-nez v6, :cond_70

    invoke-interface {v5}, Lzc/j1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object p1

    invoke-virtual {p0, v3, p1}, Led/h;->a(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V

    new-instance v1, Lcc/k$a;

    invoke-direct {v1, p1}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1}, Led/h;->resumeWith(Ljava/lang/Object;)V

    goto :goto_94

    :catchall_6e
    move-exception p1

    goto :goto_ab

    :cond_70
    iget-object v3, p0, Led/h;->g:Ljava/lang/Object;

    invoke-interface {v1}, Lgc/d;->getContext()Lgc/f;

    move-result-object v5

    invoke-static {v5, v3}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v6, Led/b0;->a:Led/z;

    if-eq v3, v6, :cond_83

    invoke-static {v1, v5, v3}, Lzc/w;->c(Lgc/d;Lgc/f;Ljava/lang/Object;)Lzc/i2;

    move-result-object v6
    :try_end_82
    .catchall {:try_start_4a .. :try_end_82} :catchall_6e

    goto :goto_84

    :cond_83
    move-object v6, v2

    :goto_84
    :try_start_84
    invoke-interface {v1, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_89
    .catchall {:try_start_84 .. :try_end_89} :catchall_9e

    if-eqz v6, :cond_91

    :try_start_8b
    invoke-virtual {v6}, Lzc/i2;->m0()Z

    move-result p1

    if-eqz p1, :cond_94

    :cond_91
    invoke-static {v5, v3}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    :cond_94
    :goto_94
    invoke-virtual {v0}, Lzc/w0;->X()Z

    move-result p1
    :try_end_98
    .catchall {:try_start_8b .. :try_end_98} :catchall_6e

    if-nez p1, :cond_94

    :goto_9a
    invoke-virtual {v0, v4}, Lzc/w0;->T(Z)V

    goto :goto_af

    :catchall_9e
    move-exception p1

    if-eqz v6, :cond_a7

    :try_start_a1
    invoke-virtual {v6}, Lzc/i2;->m0()Z

    move-result v1

    if-eqz v1, :cond_aa

    :cond_a7
    invoke-static {v5, v3}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    :cond_aa
    throw p1
    :try_end_ab
    .catchall {:try_start_a1 .. :try_end_ab} :catchall_6e

    :goto_ab
    :try_start_ab
    invoke-virtual {p0, p1, v2}, Lzc/p0;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_b0

    goto :goto_9a

    :goto_af
    return-void

    :catchall_b0
    move-exception p0

    invoke-virtual {v0, v4}, Lzc/w0;->T(Z)V

    throw p0

    :cond_b5
    invoke-interface {p0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    return-void
.end method
