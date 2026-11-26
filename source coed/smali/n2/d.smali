###### Class n2.d (n2.d)
.class public final Ln2/d;
.super Ljava/lang/Object;

# interfaces
.implements Lp2/c;
.implements Ll2/a;
.implements Lu2/r$b;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:I

.field public final c:Ljava/lang/String;

.field public final d:Ln2/e;

.field public final e:Lp2/d;

.field public final f:Ljava/lang/Object;

.field public g:I

.field public h:Landroid/os/PowerManager$WakeLock;

.field public i:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "DelayMetCommandHandler"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;ILjava/lang/String;Ln2/e;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/d;->a:Landroid/content/Context;

    iput p2, p0, Ln2/d;->b:I

    iput-object p4, p0, Ln2/d;->d:Ln2/e;

    iput-object p3, p0, Ln2/d;->c:Ljava/lang/String;

    iget-object p2, p4, Ln2/e;->b:Lw2/a;

    new-instance p3, Lp2/d;

    invoke-direct {p3, p1, p2, p0}, Lp2/d;-><init>(Landroid/content/Context;Lw2/a;Lp2/c;)V

    iput-object p3, p0, Ln2/d;->e:Lp2/d;

    const/4 p1, 0x0

    iput-boolean p1, p0, Ln2/d;->i:Z

    iput p1, p0, Ln2/d;->g:I

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/d;->f:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Throwable;

    invoke-virtual {p1, v0}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Ln2/d;->g()V

    return-void
.end method

.method public final b(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0}, Ln2/d;->g()V

    return-void
.end method

.method public final c()V
    .registers 4

    iget-object v0, p0, Ln2/d;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Ln2/d;->e:Lp2/d;

    invoke-virtual {v1}, Lp2/d;->d()V

    iget-object v1, p0, Ln2/d;->d:Ln2/e;

    iget-object v1, v1, Ln2/e;->c:Lu2/r;

    iget-object v2, p0, Ln2/d;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Lu2/r;->b(Ljava/lang/String;)V

    iget-object v1, p0, Ln2/d;->h:Landroid/os/PowerManager$WakeLock;

    if-eqz v1, :cond_32

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v1

    if-eqz v1, :cond_32

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    iget-object v2, p0, Ln2/d;->h:Landroid/os/PowerManager$WakeLock;

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v1, p0, Ln2/d;->h:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v1}, Landroid/os/PowerManager$WakeLock;->release()V

    goto :goto_32

    :catchall_30
    move-exception v1

    goto :goto_34

    :cond_32
    :goto_32
    monitor-exit v0

    return-void

    :goto_34
    monitor-exit v0
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_30

    throw v1
.end method

.method public final d(Ljava/lang/String;Z)V
    .registers 6

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Throwable;

    invoke-virtual {p1, v0}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Ln2/d;->c()V

    iget p1, p0, Ln2/d;->b:I

    iget-object v0, p0, Ln2/d;->d:Ln2/e;

    iget-object v1, p0, Ln2/d;->a:Landroid/content/Context;

    if-eqz p2, :cond_23

    iget-object p2, p0, Ln2/d;->c:Ljava/lang/String;

    invoke-static {v1, p2}, Ln2/b;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p2

    new-instance v2, Ln2/e$b;

    invoke-direct {v2, p1, p2, v0}, Ln2/e$b;-><init>(ILandroid/content/Intent;Ln2/e;)V

    invoke-virtual {v0, v2}, Ln2/e;->f(Ljava/lang/Runnable;)V

    :cond_23
    iget-boolean p2, p0, Ln2/d;->i:Z

    if-eqz p2, :cond_3b

    new-instance p2, Landroid/content/Intent;

    const-class v2, Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    invoke-direct {p2, v1, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_CONSTRAINTS_CHANGED"

    invoke-virtual {p2, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    new-instance v1, Ln2/e$b;

    invoke-direct {v1, p1, p2, v0}, Ln2/e$b;-><init>(ILandroid/content/Intent;Ln2/e;)V

    invoke-virtual {v0, v1}, Ln2/e;->f(Ljava/lang/Runnable;)V

    :cond_3b
    return-void
.end method

.method public final e(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Ln2/d;->c:Ljava/lang/String;

    invoke-interface {p1, v0}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9

    return-void

    :cond_9
    iget-object p1, p0, Ln2/d;->f:Ljava/lang/Object;

    monitor-enter p1

    :try_start_c
    iget v0, p0, Ln2/d;->g:I

    const/4 v1, 0x0

    if-nez v0, :cond_3a

    const/4 v0, 0x1

    iput v0, p0, Ln2/d;->g:I

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Ln2/d;->d:Ln2/e;

    iget-object v0, v0, Ln2/e;->d:Ll2/c;

    iget-object v1, p0, Ln2/d;->c:Ljava/lang/String;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2}, Ll2/c;->h(Ljava/lang/String;Landroidx/work/WorkerParameters$a;)Z

    move-result v0

    if-eqz v0, :cond_36

    iget-object v0, p0, Ln2/d;->d:Ln2/e;

    iget-object v0, v0, Ln2/e;->c:Lu2/r;

    iget-object v1, p0, Ln2/d;->c:Ljava/lang/String;

    invoke-virtual {v0, v1, p0}, Lu2/r;->a(Ljava/lang/String;Ln2/d;)V

    goto :goto_43

    :catchall_34
    move-exception v0

    goto :goto_45

    :cond_36
    invoke-virtual {p0}, Ln2/d;->c()V

    goto :goto_43

    :cond_3a
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    :goto_43
    monitor-exit p1

    return-void

    :goto_45
    monitor-exit p1
    :try_end_46
    .catchall {:try_start_c .. :try_end_46} :catchall_34

    throw v0
.end method

.method public final f()V
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Ln2/d;->c:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, " ("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p0, Ln2/d;->b:I

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Ln2/d;->a:Landroid/content/Context;

    invoke-static {v2, v0}, Lu2/l;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Ln2/d;->h:Landroid/os/PowerManager$WakeLock;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    iget-object v2, p0, Ln2/d;->h:Landroid/os/PowerManager$WakeLock;

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Ln2/d;->h:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    iget-object v0, p0, Ln2/d;->d:Ln2/e;

    iget-object v0, v0, Ln2/e;->e:Ll2/j;

    iget-object v0, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v0

    check-cast v0, Lt2/z;

    invoke-virtual {v0, v1}, Lt2/z;->h(Ljava/lang/String;)Lt2/p;

    move-result-object v0

    if-nez v0, :cond_4f

    invoke-virtual {p0}, Ln2/d;->g()V

    return-void

    :cond_4f
    invoke-virtual {v0}, Lt2/p;->b()Z

    move-result v3

    iput-boolean v3, p0, Ln2/d;->i:Z

    if-nez v3, :cond_68

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-virtual {p0, v0}, Ln2/d;->e(Ljava/util/List;)V

    return-void

    :cond_68
    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p0, Ln2/d;->e:Lp2/d;

    invoke-virtual {v1, v0}, Lp2/d;->c(Ljava/util/Collection;)V

    return-void
.end method

.method public final g()V
    .registers 7

    iget-object v0, p0, Ln2/d;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Ln2/d;->g:I

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-ge v1, v2, :cond_6b

    iput v2, p0, Ln2/d;->g:I

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v1, p0, Ln2/d;->a:Landroid/content/Context;

    iget-object v2, p0, Ln2/d;->c:Ljava/lang/String;

    new-instance v4, Landroid/content/Intent;

    const-class v5, Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    invoke-direct {v4, v1, v5}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "ACTION_STOP_WORK"

    invoke-virtual {v4, v1}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "KEY_WORKSPEC_ID"

    invoke-virtual {v4, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    iget-object v1, p0, Ln2/d;->d:Ln2/e;

    new-instance v2, Ln2/e$b;

    iget v5, p0, Ln2/d;->b:I

    invoke-direct {v2, v5, v4, v1}, Ln2/e$b;-><init>(ILandroid/content/Intent;Ln2/e;)V

    invoke-virtual {v1, v2}, Ln2/e;->f(Ljava/lang/Runnable;)V

    iget-object v1, p0, Ln2/d;->d:Ln2/e;

    iget-object v1, v1, Ln2/e;->d:Ll2/c;

    iget-object v2, p0, Ln2/d;->c:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ll2/c;->e(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_61

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v1, p0, Ln2/d;->a:Landroid/content/Context;

    iget-object v2, p0, Ln2/d;->c:Ljava/lang/String;

    invoke-static {v1, v2}, Ln2/b;->b(Landroid/content/Context;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v1

    iget-object v2, p0, Ln2/d;->d:Ln2/e;

    new-instance v3, Ln2/e$b;

    iget v4, p0, Ln2/d;->b:I

    invoke-direct {v3, v4, v1, v2}, Ln2/e$b;-><init>(ILandroid/content/Intent;Ln2/e;)V

    invoke-virtual {v2, v3}, Ln2/e;->f(Ljava/lang/Runnable;)V

    goto :goto_74

    :catchall_5f
    move-exception v1

    goto :goto_76

    :cond_61
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    goto :goto_74

    :cond_6b
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    new-array v2, v3, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    :goto_74
    monitor-exit v0

    return-void

    :goto_76
    monitor-exit v0
    :try_end_77
    .catchall {:try_start_3 .. :try_end_77} :catchall_5f

    throw v1
.end method
