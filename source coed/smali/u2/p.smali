###### Class u2.p (u2.p)
.class public final Lu2/p;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/util/UUID;

.field public final synthetic b:Landroidx/work/b;

.field public final synthetic c:Lv2/c;

.field public final synthetic d:Lu2/q;


# direct methods
.method public constructor <init>(Lu2/q;Ljava/util/UUID;Landroidx/work/b;Lv2/c;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu2/p;->d:Lu2/q;

    iput-object p2, p0, Lu2/p;->a:Ljava/util/UUID;

    iput-object p3, p0, Lu2/p;->b:Landroidx/work/b;

    iput-object p4, p0, Lu2/p;->c:Lv2/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lu2/p;->c:Lv2/c;

    const-string v1, "Ignoring setProgressAsync(...). WorkSpec ("

    iget-object v2, p0, Lu2/p;->a:Ljava/util/UUID;

    invoke-virtual {v2}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    sget-object v5, Lu2/q;->c:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->toString()Ljava/lang/String;

    iget-object v2, p0, Lu2/p;->b:Landroidx/work/b;

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    const/4 v6, 0x0

    new-array v7, v6, [Ljava/lang/Throwable;

    invoke-virtual {v4, v7}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v4, p0, Lu2/p;->d:Lu2/q;

    iget-object v7, v4, Lu2/q;->a:Landroidx/work/impl/WorkDatabase;

    iget-object v4, v4, Lu2/q;->a:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v7}, Lv1/g;->c()V

    :try_start_27
    invoke-virtual {v4}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v7

    check-cast v7, Lt2/z;

    invoke-virtual {v7, v3}, Lt2/z;->h(Ljava/lang/String;)Lt2/p;

    move-result-object v7

    if-eqz v7, :cond_82

    iget-object v7, v7, Lt2/p;->b:Lk2/p;

    sget-object v8, Lk2/p;->b:Lk2/p;

    if-ne v7, v8, :cond_5d

    new-instance v1, Lt2/k;

    invoke-direct {v1, v3, v2}, Lt2/k;-><init>(Ljava/lang/String;Landroidx/work/b;)V

    invoke-virtual {v4}, Landroidx/work/impl/WorkDatabase;->m()Lt2/o;

    move-result-object v2

    iget-object v3, v2, Lt2/o;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v3}, Lv1/g;->b()V

    invoke-virtual {v3}, Lv1/g;->c()V
    :try_end_4a
    .catchall {:try_start_27 .. :try_end_4a} :catchall_5b

    :try_start_4a
    iget-object v2, v2, Lt2/o;->b:Lt2/l;

    invoke-virtual {v2, v1}, Lv1/b;->e(Ljava/lang/Object;)V

    invoke-virtual {v3}, Lv1/g;->h()V
    :try_end_52
    .catchall {:try_start_4a .. :try_end_52} :catchall_56

    :try_start_52
    invoke-virtual {v3}, Lv1/g;->f()V

    goto :goto_77

    :catchall_56
    move-exception v1

    invoke-virtual {v3}, Lv1/g;->f()V

    throw v1

    :catchall_5b
    move-exception v1

    goto :goto_8a

    :cond_5d
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ") is not in a RUNNING state."

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-array v3, v6, [Ljava/lang/Throwable;

    invoke-virtual {v2, v5, v1, v3}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    :goto_77
    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lv2/c;->i(Ljava/lang/Object;)Z

    invoke-virtual {v4}, Lv1/g;->h()V
    :try_end_7e
    .catchall {:try_start_52 .. :try_end_7e} :catchall_5b

    invoke-virtual {v4}, Lv1/g;->f()V

    return-void

    :cond_82
    :try_start_82
    const-string v1, "Calls to setProgressAsync() must complete before a ListenableWorker signals completion of work by returning an instance of Result."

    new-instance v2, Ljava/lang/IllegalStateException;

    invoke-direct {v2, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_8a
    .catchall {:try_start_82 .. :try_end_8a} :catchall_5b

    :goto_8a
    :try_start_8a
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    sget-object v3, Lu2/q;->c:Ljava/lang/String;

    const-string v5, "Error updating Worker progress"

    const/4 v7, 0x1

    new-array v7, v7, [Ljava/lang/Throwable;

    aput-object v1, v7, v6

    invoke-virtual {v2, v3, v5, v7}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {v0, v1}, Lv2/c;->j(Ljava/lang/Throwable;)Z
    :try_end_9d
    .catchall {:try_start_8a .. :try_end_9d} :catchall_a1

    invoke-virtual {v4}, Lv1/g;->f()V

    return-void

    :catchall_a1
    move-exception v0

    invoke-virtual {v4}, Lv1/g;->f()V

    throw v0
.end method
