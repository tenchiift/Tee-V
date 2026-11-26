###### Class n2.e (n2.e)
.class public final Ln2/e;
.super Ljava/lang/Object;

# interfaces
.implements Ll2/a;


# static fields
.field public static final k:Ljava/lang/String;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Lw2/a;

.field public final c:Lu2/r;

.field public final d:Ll2/c;

.field public final e:Ll2/j;

.field public final f:Ln2/b;

.field public final g:Landroid/os/Handler;

.field public final h:Ljava/util/ArrayList;

.field public i:Landroid/content/Intent;

.field public j:Landroidx/work/impl/background/systemalarm/SystemAlarmService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "SystemAlarmDispatcher"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ln2/e;->k:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroidx/work/impl/background/systemalarm/SystemAlarmService;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    iput-object v0, p0, Ln2/e;->a:Landroid/content/Context;

    new-instance v1, Ln2/b;

    invoke-direct {v1, v0}, Ln2/b;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Ln2/e;->f:Ln2/b;

    new-instance v0, Lu2/r;

    invoke-direct {v0}, Lu2/r;-><init>()V

    iput-object v0, p0, Ln2/e;->c:Lu2/r;

    invoke-static {p1}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object p1

    iput-object p1, p0, Ln2/e;->e:Ll2/j;

    iget-object v0, p1, Ll2/j;->f:Ll2/c;

    iput-object v0, p0, Ln2/e;->d:Ll2/c;

    iget-object p1, p1, Ll2/j;->d:Lw2/b;

    iput-object p1, p0, Ln2/e;->b:Lw2/a;

    invoke-virtual {v0, p0}, Ll2/c;->a(Ll2/a;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ln2/e;->h:Ljava/util/ArrayList;

    const/4 p1, 0x0

    iput-object p1, p0, Ln2/e;->i:Landroid/content/Intent;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-direct {p1, v0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Ln2/e;->g:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a(ILandroid/content/Intent;)V
    .registers 10

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    sget-object v1, Ln2/e;->k:Ljava/lang/String;

    const-string v2, "Adding command %s (%s)"

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x2

    new-array v4, v4, [Ljava/lang/Object;

    const/4 v5, 0x0

    aput-object p2, v4, v5

    const/4 v6, 0x1

    aput-object v3, v4, v6

    invoke-static {v2, v4}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Ln2/e;->b()V

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_36

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    const-string p2, "Unknown command. Ignoring"

    new-array v0, v5, [Ljava/lang/Throwable;

    invoke-virtual {p1, v1, p2, v0}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :cond_36
    const-string v1, "ACTION_CONSTRAINTS_CHANGED"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_45

    invoke-virtual {p0}, Ln2/e;->c()Z

    move-result v0

    if-eqz v0, :cond_45

    return-void

    :cond_45
    const-string v0, "KEY_START_ID"

    invoke-virtual {p2, v0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    iget-object p1, p0, Ln2/e;->h:Ljava/util/ArrayList;

    monitor-enter p1

    :try_start_4d
    iget-object v0, p0, Ln2/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    iget-object v1, p0, Ln2/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v1, p2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    if-eqz v0, :cond_60

    invoke-virtual {p0}, Ln2/e;->g()V

    goto :goto_60

    :catchall_5e
    move-exception p2

    goto :goto_62

    :cond_60
    :goto_60
    monitor-exit p1

    return-void

    :goto_62
    monitor-exit p1
    :try_end_63
    .catchall {:try_start_4d .. :try_end_63} :catchall_5e

    throw p2
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Ln2/e;->g:Landroid/os/Handler;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Looper;->getThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v1

    if-ne v0, v1, :cond_11

    return-void

    :cond_11
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Needs to be invoked on the main thread."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final c()Z
    .registers 8

    const-string v0, "ACTION_CONSTRAINTS_CHANGED"

    invoke-virtual {p0}, Ln2/e;->b()V

    iget-object v1, p0, Ln2/e;->h:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_8
    iget-object v2, p0, Ln2/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :cond_10
    if-ge v5, v3, :cond_29

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Landroid/content/Intent;

    invoke-virtual {v6}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_10

    const/4 v0, 0x1

    monitor-exit v1

    return v0

    :catchall_27
    move-exception v0

    goto :goto_2b

    :cond_29
    monitor-exit v1

    return v4

    :goto_2b
    monitor-exit v1
    :try_end_2c
    .catchall {:try_start_8 .. :try_end_2c} :catchall_27

    throw v0
.end method

.method public final d(Ljava/lang/String;Z)V
    .registers 7

    new-instance v0, Ln2/e$b;

    sget-object v1, Ln2/b;->d:Ljava/lang/String;

    new-instance v1, Landroid/content/Intent;

    const-class v2, Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    iget-object v3, p0, Ln2/e;->a:Landroid/content/Context;

    invoke-direct {v1, v3, v2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v2, "ACTION_EXECUTION_COMPLETED"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "KEY_WORKSPEC_ID"

    invoke-virtual {v1, v2, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string p1, "KEY_NEEDS_RESCHEDULE"

    invoke-virtual {v1, p1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    const/4 p1, 0x0

    invoke-direct {v0, p1, v1, p0}, Ln2/e$b;-><init>(ILandroid/content/Intent;Ln2/e;)V

    invoke-virtual {p0, v0}, Ln2/e;->f(Ljava/lang/Runnable;)V

    return-void
.end method

.method public final e()V
    .registers 3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    const/4 v1, 0x0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Ln2/e;->d:Ll2/c;

    invoke-virtual {v0, p0}, Ll2/c;->f(Ll2/a;)V

    iget-object v0, p0, Ln2/e;->c:Lu2/r;

    iget-object v0, v0, Lu2/r;->a:Ljava/util/concurrent/ScheduledExecutorService;

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->isShutdown()Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-interface {v0}, Ljava/util/concurrent/ExecutorService;->shutdownNow()Ljava/util/List;

    :cond_1c
    const/4 v0, 0x0

    iput-object v0, p0, Ln2/e;->j:Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    return-void
.end method

.method public final f(Ljava/lang/Runnable;)V
    .registers 3

    iget-object v0, p0, Ln2/e;->g:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final g()V
    .registers 4

    invoke-virtual {p0}, Ln2/e;->b()V

    iget-object v0, p0, Ln2/e;->a:Landroid/content/Context;

    const-string v1, "ProcessCommand"

    invoke-static {v0, v1}, Lu2/l;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    :try_start_b
    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    iget-object v1, p0, Ln2/e;->e:Ll2/j;

    iget-object v1, v1, Ll2/j;->d:Lw2/b;

    new-instance v2, Ln2/e$a;

    invoke-direct {v2, p0}, Ln2/e$a;-><init>(Ln2/e;)V

    invoke-virtual {v1, v2}, Lw2/b;->a(Ljava/lang/Runnable;)V
    :try_end_1a
    .catchall {:try_start_b .. :try_end_1a} :catchall_1e

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    return-void

    :catchall_1e
    move-exception v1

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    throw v1
.end method

###### Class n2.e.a (n2.e$a)
.class public final Ln2/e$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ln2/e;


# direct methods
.method public constructor <init>(Ln2/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/e$a;->a:Ln2/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 9

    iget-object v0, p0, Ln2/e$a;->a:Ln2/e;

    iget-object v0, v0, Ln2/e;->h:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_5
    iget-object v1, p0, Ln2/e$a;->a:Ln2/e;

    iget-object v2, v1, Ln2/e;->h:Ljava/util/ArrayList;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/content/Intent;

    iput-object v2, v1, Ln2/e;->i:Landroid/content/Intent;

    monitor-exit v0
    :try_end_13
    .catchall {:try_start_5 .. :try_end_13} :catchall_df

    iget-object v0, p0, Ln2/e$a;->a:Ln2/e;

    iget-object v0, v0, Ln2/e;->i:Landroid/content/Intent;

    if-eqz v0, :cond_de

    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Ln2/e$a;->a:Ln2/e;

    iget-object v1, v1, Ln2/e;->i:Landroid/content/Intent;

    const-string v2, "KEY_START_ID"

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v1

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    sget-object v4, Ln2/e;->k:Ljava/lang/String;

    const-string v4, "Processing command %s, %s"

    iget-object v5, p0, Ln2/e$a;->a:Ln2/e;

    iget-object v5, v5, Ln2/e;->i:Landroid/content/Intent;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/4 v7, 0x2

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v3

    const/4 v5, 0x1

    aput-object v6, v7, v5

    invoke-static {v4, v7}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v4, v3, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v2, p0, Ln2/e$a;->a:Ln2/e;

    iget-object v2, v2, Ln2/e;->a:Landroid/content/Context;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " ("

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")"

    invoke-virtual {v4, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lu2/l;->a(Landroid/content/Context;Ljava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    :try_start_68
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    new-array v4, v3, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->acquire()V

    iget-object v2, p0, Ln2/e$a;->a:Ln2/e;

    iget-object v4, v2, Ln2/e;->f:Ln2/b;

    iget-object v6, v2, Ln2/e;->i:Landroid/content/Intent;

    invoke-virtual {v4, v1, v6, v2}, Ln2/b;->e(ILandroid/content/Intent;Ln2/e;)V
    :try_end_80
    .catchall {:try_start_68 .. :try_end_80} :catchall_9a

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    iget-object v0, p0, Ln2/e$a;->a:Ln2/e;

    new-instance v1, Ln2/e$c;

    invoke-direct {v1, v0}, Ln2/e$c;-><init>(Ln2/e;)V

    :goto_96
    invoke-virtual {v0, v1}, Ln2/e;->f(Ljava/lang/Runnable;)V

    return-void

    :catchall_9a
    move-exception v1

    :try_start_9b
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    sget-object v4, Ln2/e;->k:Ljava/lang/String;

    const-string v6, "Unexpected error in onHandleIntent"

    new-array v5, v5, [Ljava/lang/Throwable;

    aput-object v1, v5, v3

    invoke-virtual {v2, v4, v6, v5}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V
    :try_end_aa
    .catchall {:try_start_9b .. :try_end_aa} :catchall_c1

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    new-array v2, v3, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    iget-object v0, p0, Ln2/e$a;->a:Ln2/e;

    new-instance v1, Ln2/e$c;

    invoke-direct {v1, v0}, Ln2/e$c;-><init>(Ln2/e;)V

    goto :goto_96

    :catchall_c1
    move-exception v1

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    sget-object v4, Ln2/e;->k:Ljava/lang/String;

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    new-array v3, v3, [Ljava/lang/Throwable;

    invoke-virtual {v2, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    iget-object v0, p0, Ln2/e$a;->a:Ln2/e;

    new-instance v2, Ln2/e$c;

    invoke-direct {v2, v0}, Ln2/e$c;-><init>(Ln2/e;)V

    invoke-virtual {v0, v2}, Ln2/e;->f(Ljava/lang/Runnable;)V

    throw v1

    :cond_de
    return-void

    :catchall_df
    move-exception v1

    :try_start_e0
    monitor-exit v0
    :try_end_e1
    .catchall {:try_start_e0 .. :try_end_e1} :catchall_df

    throw v1
.end method

###### Class n2.e.b (n2.e$b)
.class public final Ln2/e$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# instance fields
.field public final a:Ln2/e;

.field public final b:Landroid/content/Intent;

.field public final c:I


# direct methods
.method public constructor <init>(ILandroid/content/Intent;Ln2/e;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Ln2/e$b;->a:Ln2/e;

    iput-object p2, p0, Ln2/e$b;->b:Landroid/content/Intent;

    iput p1, p0, Ln2/e$b;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget-object v0, p0, Ln2/e$b;->b:Landroid/content/Intent;

    iget v1, p0, Ln2/e$b;->c:I

    iget-object v2, p0, Ln2/e$b;->a:Ln2/e;

    invoke-virtual {v2, v1, v0}, Ln2/e;->a(ILandroid/content/Intent;)V

    return-void
.end method

###### Class n2.e.c (n2.e$c)
.class public final Ln2/e$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field public final a:Ln2/e;


# direct methods
.method public constructor <init>(Ln2/e;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln2/e$c;->a:Ln2/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Ln2/e$c;->a:Ln2/e;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    sget-object v2, Ln2/e;->k:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Throwable;

    invoke-virtual {v1, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v0}, Ln2/e;->b()V

    iget-object v1, v0, Ln2/e;->h:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_14
    iget-object v3, v0, Ln2/e;->i:Landroid/content/Intent;

    if-eqz v3, :cond_4b

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    const-string v4, "Removing command %s"

    iget-object v5, v0, Ln2/e;->i:Landroid/content/Intent;

    const/4 v6, 0x1

    new-array v6, v6, [Ljava/lang/Object;

    aput-object v5, v6, v2

    invoke-static {v4, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v4, v2, [Ljava/lang/Throwable;

    invoke-virtual {v3, v4}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v3, v0, Ln2/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v3, v2}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/content/Intent;

    iget-object v4, v0, Ln2/e;->i:Landroid/content/Intent;

    invoke-virtual {v3, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_43

    const/4 v3, 0x0

    iput-object v3, v0, Ln2/e;->i:Landroid/content/Intent;

    goto :goto_4b

    :catchall_41
    move-exception v0

    goto :goto_85

    :cond_43
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v2, "Dequeue-d command is not the first."

    invoke-direct {v0, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4b
    :goto_4b
    iget-object v3, v0, Ln2/e;->b:Lw2/a;

    check-cast v3, Lw2/b;

    iget-object v3, v3, Lw2/b;->a:Lu2/i;

    iget-object v4, v0, Ln2/e;->f:Ln2/b;

    invoke-virtual {v4}, Ln2/b;->c()Z

    move-result v4

    if-nez v4, :cond_78

    iget-object v4, v0, Ln2/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_78

    invoke-virtual {v3}, Lu2/i;->a()Z

    move-result v3

    if-nez v3, :cond_78

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v3, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, v0, Ln2/e;->j:Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    if-eqz v0, :cond_83

    invoke-virtual {v0}, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->a()V

    goto :goto_83

    :cond_78
    iget-object v2, v0, Ln2/e;->h:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_83

    invoke-virtual {v0}, Ln2/e;->g()V

    :cond_83
    :goto_83
    monitor-exit v1

    return-void

    :goto_85
    monitor-exit v1
    :try_end_86
    .catchall {:try_start_14 .. :try_end_86} :catchall_41

    throw v0
.end method
