###### Class zc.p0 (zc.p0)
.class public abstract Lzc/p0;
.super Lgd/g;


# instance fields
.field public c:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Lgd/g;-><init>()V

    iput p1, p0, Lzc/p0;->c:I

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V
    .registers 3

    return-void
.end method

.method public abstract c()Lgc/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/d<",
            "TT;>;"
        }
    .end annotation
.end method

.method public d(Ljava/lang/Object;)Ljava/lang/Throwable;
    .registers 4

    instance-of v0, p1, Lzc/s;

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    check-cast p1, Lzc/s;

    goto :goto_9

    :cond_8
    move-object p1, v1

    :goto_9
    if-eqz p1, :cond_e

    iget-object p1, p1, Lzc/s;->a:Ljava/lang/Throwable;

    return-object p1

    :cond_e
    return-object v1
.end method

.method public e(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/lang/Object;",
            ")TT;"
        }
    .end annotation

    return-object p1
.end method

.method public final f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V
    .registers 5

    if-nez p1, :cond_5

    if-nez p2, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_c

    if-eqz p2, :cond_c

    invoke-static {p1, p2}, La1/h;->b(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :cond_c
    if-nez p1, :cond_f

    move-object p1, p2

    :cond_f
    new-instance p2, Lzc/f0;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fatal exception in coroutines machinery for "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ". Please read KDoc to \'handleFatalException\' method and report this incident to maintainers"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p2, v0, p1}, Ljava/lang/Error;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Lzc/p0;->c()Lgc/d;

    move-result-object p1

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    invoke-static {p1, p2}, Lzc/a0;->a(Lgc/f;Ljava/lang/Throwable;)V

    return-void
.end method

.method public abstract g()Ljava/lang/Object;
.end method

.method public final run()V
    .registers 13

    iget-object v0, p0, Lgd/g;->b:Lcom/unity3d/scar/adapter/common/a;

    :try_start_2
    invoke-virtual {p0}, Lzc/p0;->c()Lgc/d;

    move-result-object v1

    check-cast v1, Led/h;

    iget-object v2, v1, Led/h;->e:Lic/c;

    iget-object v1, v1, Led/h;->g:Ljava/lang/Object;

    invoke-interface {v2}, Lgc/d;->getContext()Lgc/f;

    move-result-object v3

    invoke-static {v3, v1}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v4, Led/b0;->a:Led/z;

    const/4 v5, 0x0

    if-eq v1, v4, :cond_21

    invoke-static {v2, v3, v1}, Lzc/w;->c(Lgc/d;Lgc/f;Ljava/lang/Object;)Lzc/i2;

    move-result-object v4
    :try_end_1d
    .catchall {:try_start_2 .. :try_end_1d} :catchall_1e

    goto :goto_22

    :catchall_1e
    move-exception v1

    goto/16 :goto_a0

    :cond_21
    move-object v4, v5

    :goto_22
    :try_start_22
    invoke-interface {v2}, Lgc/d;->getContext()Lgc/f;

    move-result-object v6

    invoke-virtual {p0}, Lzc/p0;->g()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {p0, v7}, Lzc/p0;->d(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v8

    if-nez v8, :cond_47

    iget v9, p0, Lzc/p0;->c:I

    const/4 v10, 0x1

    if-eq v9, v10, :cond_3a

    const/4 v11, 0x2

    if-ne v9, v11, :cond_39

    goto :goto_3a

    :cond_39
    const/4 v10, 0x0

    :cond_3a
    :goto_3a
    if-eqz v10, :cond_47

    sget-object v9, Lzc/j1$a;->a:Lzc/j1$a;

    invoke-interface {v6, v9}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v6

    check-cast v6, Lzc/j1;

    goto :goto_48

    :catchall_45
    move-exception v2

    goto :goto_94

    :cond_47
    move-object v6, v5

    :goto_48
    if-eqz v6, :cond_60

    invoke-interface {v6}, Lzc/j1;->isActive()Z

    move-result v9

    if-nez v9, :cond_60

    invoke-interface {v6}, Lzc/j1;->q()Ljava/util/concurrent/CancellationException;

    move-result-object v6

    invoke-virtual {p0, v7, v6}, Lzc/p0;->a(Ljava/lang/Object;Ljava/util/concurrent/CancellationException;)V

    new-instance v7, Lcc/k$a;

    invoke-direct {v7, v6}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v2, v7}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    goto :goto_72

    :cond_60
    if-eqz v8, :cond_6b

    new-instance v6, Lcc/k$a;

    invoke-direct {v6, v8}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-interface {v2, v6}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    goto :goto_72

    :cond_6b
    invoke-virtual {p0, v7}, Lzc/p0;->e(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v2, v6}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    :goto_72
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_74
    .catchall {:try_start_22 .. :try_end_74} :catchall_45

    if-eqz v4, :cond_7c

    :try_start_76
    invoke-virtual {v4}, Lzc/i2;->m0()Z

    move-result v2

    if-eqz v2, :cond_7f

    :cond_7c
    invoke-static {v3, v1}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V
    :try_end_7f
    .catchall {:try_start_76 .. :try_end_7f} :catchall_1e

    :cond_7f
    :try_start_7f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_84
    .catchall {:try_start_7f .. :try_end_84} :catchall_85

    goto :goto_8c

    :catchall_85
    move-exception v0

    new-instance v1, Lcc/k$a;

    invoke-direct {v1, v0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v1

    :goto_8c
    invoke-static {v0}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {p0, v5, v0}, Lzc/p0;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    goto :goto_b4

    :goto_94
    if-eqz v4, :cond_9c

    :try_start_96
    invoke-virtual {v4}, Lzc/i2;->m0()Z

    move-result v4

    if-eqz v4, :cond_9f

    :cond_9c
    invoke-static {v3, v1}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    :cond_9f
    throw v2
    :try_end_a0
    .catchall {:try_start_96 .. :try_end_a0} :catchall_1e

    :goto_a0
    :try_start_a0
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_a5
    .catchall {:try_start_a0 .. :try_end_a5} :catchall_a6

    goto :goto_ad

    :catchall_a6
    move-exception v0

    new-instance v2, Lcc/k$a;

    invoke-direct {v2, v0}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    move-object v0, v2

    :goto_ad
    invoke-static {v0}, Lcc/k;->a(Ljava/lang/Object;)Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {p0, v1, v0}, Lzc/p0;->f(Ljava/lang/Throwable;Ljava/lang/Throwable;)V

    :goto_b4
    return-void
.end method
