###### Class a5.p (a5.p)
.class public final La5/p;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/concurrent/ExecutorService;

.field public b:La5/p$b;

.field public c:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget v0, Lb5/r;->a:I

    new-instance v0, Lb5/q;

    invoke-direct {v0, p1}, Lb5/q;-><init>(Ljava/lang/String;)V

    invoke-static {v0}, Ljava/util/concurrent/Executors;->newSingleThreadExecutor(Ljava/util/concurrent/ThreadFactory;)Ljava/util/concurrent/ExecutorService;

    move-result-object p1

    iput-object p1, p0, La5/p;->a:Ljava/util/concurrent/ExecutorService;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-boolean v0, p0, La5/p;->c:Z

    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, La5/p;->b:La5/p$b;

    iget-object v1, v0, La5/p$b;->a:La5/p$c;

    invoke-interface {v1}, La5/p$c;->b()V

    iget-object v1, v0, La5/p$b;->c:Ljava/lang/Thread;

    if-eqz v1, :cond_15

    iget-object v0, v0, La5/p$b;->c:Ljava/lang/Thread;

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V

    :cond_15
    return-void
.end method

.method public final b(Li4/g$a;)V
    .registers 3

    iget-boolean v0, p0, La5/p;->c:Z

    if-eqz v0, :cond_7

    invoke-virtual {p0}, La5/p;->a()V

    :cond_7
    iget-object v0, p0, La5/p;->a:Ljava/util/concurrent/ExecutorService;

    if-eqz p1, :cond_e

    invoke-interface {v0, p1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    :cond_e
    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdown()V

    return-void
.end method

.method public final c(La5/p$c;La5/p$a;)V
    .registers 6

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    const/4 v1, 0x1

    if-eqz v0, :cond_9

    const/4 v2, 0x1

    goto :goto_a

    :cond_9
    const/4 v2, 0x0

    :goto_a
    invoke-static {v2}, La1/h;->f(Z)V

    iget-boolean v2, p0, La5/p;->c:Z

    xor-int/2addr v2, v1

    invoke-static {v2}, La1/h;->f(Z)V

    iput-boolean v1, p0, La5/p;->c:Z

    new-instance v1, La5/p$b;

    invoke-direct {v1, p0, v0, p1, p2}, La5/p$b;-><init>(La5/p;Landroid/os/Looper;La5/p$c;La5/p$a;)V

    iput-object v1, p0, La5/p;->b:La5/p$b;

    iget-object p1, p0, La5/p;->a:Ljava/util/concurrent/ExecutorService;

    invoke-interface {p1, v1}, Ljava/util/concurrent/ExecutorService;->submit(Ljava/lang/Runnable;)Ljava/util/concurrent/Future;

    return-void
.end method

###### Class a5.p.a (a5.p$a)
.class public interface abstract La5/p$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract i(La5/p$c;)V
.end method

.method public abstract l(La5/p$c;Ljava/io/IOException;)V
.end method

.method public abstract r(La5/p$c;)V
.end method

###### Class a5.p.b (a5.p$b)
.class public final La5/p$b;
.super Landroid/os/Handler;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = La5/p;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final a:La5/p$c;

.field public final b:La5/p$a;

.field public volatile c:Ljava/lang/Thread;

.field public final synthetic d:La5/p;


# direct methods
.method public constructor <init>(La5/p;Landroid/os/Looper;La5/p$c;La5/p$a;)V
    .registers 5

    iput-object p1, p0, La5/p$b;->d:La5/p;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p3, p0, La5/p$b;->a:La5/p$c;

    iput-object p4, p0, La5/p$b;->b:La5/p$a;

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 6

    iget v0, p1, Landroid/os/Message;->what:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2f

    const/4 v0, 0x0

    iget-object v1, p0, La5/p$b;->d:La5/p;

    iput-boolean v0, v1, La5/p;->c:Z

    const/4 v0, 0x0

    iput-object v0, v1, La5/p;->b:La5/p$b;

    iget-object v0, p0, La5/p$b;->a:La5/p$c;

    invoke-interface {v0}, La5/p$c;->c()Z

    move-result v1

    iget-object v2, p0, La5/p$b;->b:La5/p$a;

    if-eqz v1, :cond_1b

    invoke-interface {v2, v0}, La5/p$a;->i(La5/p$c;)V

    return-void

    :cond_1b
    iget v1, p1, Landroid/os/Message;->what:I

    if-eqz v1, :cond_2b

    const/4 v3, 0x1

    if-eq v1, v3, :cond_23

    return-void

    :cond_23
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/io/IOException;

    invoke-interface {v2, v0, p1}, La5/p$a;->l(La5/p$c;Ljava/io/IOException;)V

    return-void

    :cond_2b
    invoke-interface {v2, v0}, La5/p$a;->r(La5/p$c;)V

    return-void

    :cond_2f
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/lang/Error;

    throw p1
.end method

.method public final run()V
    .registers 6

    const-string v0, "LoadTask"

    const/4 v1, 0x1

    const/4 v2, 0x0

    :try_start_4
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    iput-object v3, p0, La5/p$b;->c:Ljava/lang/Thread;

    iget-object v3, p0, La5/p$b;->a:La5/p$c;

    invoke-interface {v3}, La5/p$c;->c()Z

    move-result v3

    if-nez v3, :cond_23

    iget-object v3, p0, La5/p$b;->a:La5/p$c;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, p0, La5/p$b;->a:La5/p$c;

    invoke-interface {v3}, La5/p$c;->a()V

    goto :goto_23

    :catch_1d
    move-exception v1

    goto :goto_27

    :catch_1f
    move-exception v2

    goto :goto_35

    :catch_21
    move-exception v0

    goto :goto_76

    :cond_23
    :goto_23
    invoke-virtual {p0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z
    :try_end_26
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_26} :catch_21
    .catch Ljava/lang/InterruptedException; {:try_start_4 .. :try_end_26} :catch_69
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_26} :catch_1f
    .catch Ljava/lang/Error; {:try_start_4 .. :try_end_26} :catch_1d

    return-void

    :goto_27
    const-string v2, "Unexpected error loading stream"

    invoke-static {v0, v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    const/4 v0, 0x2

    invoke-virtual {p0, v0, v1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    throw v1

    :goto_35
    const-string v3, "Unexpected exception loading stream"

    invoke-static {v0, v3, v2}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    new-instance v0, La5/p$d;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Unexpected "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v3, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_7d

    :catch_69
    iget-object v0, p0, La5/p$b;->a:La5/p$c;

    invoke-interface {v0}, La5/p$c;->c()Z

    move-result v0

    invoke-static {v0}, La1/h;->f(Z)V

    invoke-virtual {p0, v2}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    goto :goto_7d

    :goto_76
    invoke-virtual {p0, v1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :goto_7d
    return-void
.end method

###### Class a5.p.c (a5.p$c)
.class public interface abstract La5/p$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation


# virtual methods
.method public abstract a()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation
.end method

.method public abstract b()V
.end method

.method public abstract c()Z
.end method

###### Class a5.p.d (a5.p$d)
.class public final La5/p$d;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation
