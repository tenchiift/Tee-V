###### Class o.a (o.a)
.class public final synthetic Lo/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Executor;


# virtual methods
.method public final execute(Ljava/lang/Runnable;)V
    .registers 3

    invoke-static {}, Lo/b;->s()Lo/b;

    move-result-object v0

    iget-object v0, v0, Lo/b;->a:Lo/c;

    iget-object v0, v0, Lo/c;->b:Ljava/util/concurrent/ExecutorService;

    invoke-interface {v0, p1}, Ljava/util/concurrent/Executor;->execute(Ljava/lang/Runnable;)V

    return-void
.end method
