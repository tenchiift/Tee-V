###### Class gd.f (gd.f)
.class public Lgd/f;
.super Lzc/a1;


# instance fields
.field public a:Lgd/a;


# virtual methods
.method public final P(Lgc/f;Ljava/lang/Runnable;)V
    .registers 4

    iget-object p1, p0, Lgd/f;->a:Lgd/a;

    const/4 v0, 0x6

    invoke-static {p1, p2, v0}, Lgd/a;->d(Lgd/a;Ljava/lang/Runnable;I)V

    return-void
.end method

.method public final Q(Lgc/f;Ljava/lang/Runnable;)V
    .registers 4

    iget-object p1, p0, Lgd/f;->a:Lgd/a;

    const/4 v0, 0x2

    invoke-static {p1, p2, v0}, Lgd/a;->d(Lgd/a;Ljava/lang/Runnable;I)V

    return-void
.end method

.method public final T()Ljava/util/concurrent/Executor;
    .registers 2

    iget-object v0, p0, Lgd/f;->a:Lgd/a;

    return-object v0
.end method
