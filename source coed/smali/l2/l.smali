###### Class l2.l (l2.l)
.class public final Ll2/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lv2/c;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:Ll2/m;


# direct methods
.method public constructor <init>(Ll2/m;Lv2/c;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll2/l;->c:Ll2/m;

    iput-object p2, p0, Ll2/l;->a:Lv2/c;

    iput-object p3, p0, Ll2/l;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SyntheticAccessor"
        }
    .end annotation

    iget-object v0, p0, Ll2/l;->b:Ljava/lang/String;

    iget-object v1, p0, Ll2/l;->c:Ll2/m;

    const/4 v2, 0x1

    const/4 v3, 0x0

    :try_start_6
    iget-object v4, p0, Ll2/l;->a:Lv2/c;

    invoke-virtual {v4}, Lv2/a;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/work/ListenableWorker$a;

    if-nez v4, :cond_39

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    sget-object v5, Ll2/m;->t:Ljava/lang/String;

    iget-object v6, v1, Ll2/m;->e:Lt2/p;

    iget-object v6, v6, Lt2/p;->c:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v6, " returned a null result. Treating it as a failure."

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    new-array v7, v3, [Ljava/lang/Throwable;

    invoke-virtual {v4, v5, v6, v7}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    goto :goto_56

    :catchall_31
    move-exception v0

    goto :goto_9c

    :catch_33
    move-exception v4

    goto :goto_5a

    :catch_35
    move-exception v4

    goto :goto_5a

    :catch_37
    move-exception v4

    goto :goto_7c

    :cond_39
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v5

    sget-object v6, Ll2/m;->t:Ljava/lang/String;

    const-string v6, "%s returned a %s result."

    iget-object v7, v1, Ll2/m;->e:Lt2/p;

    iget-object v7, v7, Lt2/p;->c:Ljava/lang/String;

    const/4 v8, 0x2

    new-array v8, v8, [Ljava/lang/Object;

    aput-object v7, v8, v3

    aput-object v4, v8, v2

    invoke-static {v6, v8}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v6, v3, [Ljava/lang/Throwable;

    invoke-virtual {v5, v6}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iput-object v4, v1, Ll2/m;->h:Landroidx/work/ListenableWorker$a;
    :try_end_56
    .catch Ljava/util/concurrent/CancellationException; {:try_start_6 .. :try_end_56} :catch_37
    .catch Ljava/lang/InterruptedException; {:try_start_6 .. :try_end_56} :catch_35
    .catch Ljava/util/concurrent/ExecutionException; {:try_start_6 .. :try_end_56} :catch_33
    .catchall {:try_start_6 .. :try_end_56} :catchall_31

    :goto_56
    invoke-virtual {v1}, Ll2/m;->c()V

    return-void

    :goto_5a
    :try_start_5a
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v5

    sget-object v6, Ll2/m;->t:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " failed because it threw an exception/error"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Throwable;

    aput-object v4, v2, v3

    invoke-virtual {v5, v6, v0, v2}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    :try_end_78
    .catchall {:try_start_5a .. :try_end_78} :catchall_31

    :goto_78
    invoke-virtual {v1}, Ll2/m;->c()V

    goto :goto_9b

    :goto_7c
    :try_start_7c
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v5

    sget-object v6, Ll2/m;->t:Ljava/lang/String;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " was cancelled"

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Throwable;

    aput-object v4, v2, v3

    invoke-virtual {v5, v6, v0, v2}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    :try_end_9a
    .catchall {:try_start_7c .. :try_end_9a} :catchall_31

    goto :goto_78

    :goto_9b
    return-void

    :goto_9c
    invoke-virtual {v1}, Ll2/m;->c()V

    throw v0
.end method
