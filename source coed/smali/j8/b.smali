###### Class j8.b (j8.b)
.class public final synthetic Lj8/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lj8/b;->a:I

    iput-object p2, p0, Lj8/b;->b:Ljava/lang/Object;

    iput-object p3, p0, Lj8/b;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lj8/b;->a:I

    packed-switch v0, :pswitch_data_44

    iget-object v0, p0, Lj8/b;->b:Ljava/lang/Object;

    check-cast v0, Lzc/i;

    :try_start_9
    iget-object v1, p0, Lj8/b;->c:Ljava/lang/Object;

    check-cast v1, Lt9/a;

    invoke-interface {v1}, Ljava/util/concurrent/Future;->get()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V
    :try_end_14
    .catchall {:try_start_9 .. :try_end_14} :catchall_15

    goto :goto_2d

    :catchall_15
    move-exception v1

    invoke-virtual {v1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v2

    if-nez v2, :cond_1d

    move-object v2, v1

    :cond_1d
    instance-of v1, v1, Ljava/util/concurrent/CancellationException;

    if-eqz v1, :cond_25

    invoke-virtual {v0, v2}, Lzc/i;->m(Ljava/lang/Throwable;)Z

    goto :goto_2d

    :cond_25
    new-instance v1, Lcc/k$a;

    invoke-direct {v1, v2}, Lcc/k$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lzc/i;->resumeWith(Ljava/lang/Object;)V

    :goto_2d
    return-void

    :pswitch_2e
    iget-object v0, p0, Lj8/b;->b:Ljava/lang/Object;

    check-cast v0, Landroid/content/Context;

    iget-object v1, p0, Lj8/b;->c:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/gms/tasks/TaskCompletionSource;

    :try_start_36
    invoke-static {v0}, Lj8/a;->c(Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {v1, v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setResult(Ljava/lang/Object;)V
    :try_end_3d
    .catch Ljava/lang/Exception; {:try_start_36 .. :try_end_3d} :catch_3e

    goto :goto_42

    :catch_3e
    move-exception v0

    invoke-virtual {v1, v0}, Lcom/google/android/gms/tasks/TaskCompletionSource;->setException(Ljava/lang/Exception;)V

    :goto_42
    return-void

    nop

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_2e
    .end packed-switch
.end method
