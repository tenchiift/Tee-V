###### Class androidx.work.impl.background.systemalarm.SystemAlarmService (androidx.work.impl.background.systemalarm.SystemAlarmService)
.class public Landroidx/work/impl/background/systemalarm/SystemAlarmService;
.super Landroidx/lifecycle/LifecycleService;


# static fields
.field public static final d:Ljava/lang/String;


# instance fields
.field public b:Ln2/e;

.field public c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "SystemAlarmService"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->d:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroidx/lifecycle/LifecycleService;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 9

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->c:Z

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    const/4 v2, 0x0

    new-array v3, v2, [Ljava/lang/Throwable;

    invoke-virtual {v1, v3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    sget-object v1, Lu2/l;->a:Ljava/lang/String;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v3, Lu2/l;->b:Ljava/util/WeakHashMap;

    monitor-enter v3

    :try_start_17
    invoke-virtual {v1, v3}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    monitor-exit v3
    :try_end_1b
    .catchall {:try_start_17 .. :try_end_1b} :catchall_55

    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_23
    :goto_23
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_51

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/os/PowerManager$WakeLock;

    if-eqz v4, :cond_23

    invoke-virtual {v4}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v5

    if-eqz v5, :cond_23

    const-string v5, "WakeLock held for %s"

    invoke-virtual {v1, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    new-array v6, v0, [Ljava/lang/Object;

    aput-object v4, v6, v2

    invoke-static {v5, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v4

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v5

    sget-object v6, Lu2/l;->a:Ljava/lang/String;

    new-array v7, v2, [Ljava/lang/Throwable;

    invoke-virtual {v5, v6, v4, v7}, Lk2/k;->f(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    goto :goto_23

    :cond_51
    invoke-virtual {p0}, Landroid/app/Service;->stopSelf()V

    return-void

    :catchall_55
    move-exception v0

    :try_start_56
    monitor-exit v3
    :try_end_57
    .catchall {:try_start_56 .. :try_end_57} :catchall_55

    throw v0
.end method

.method public final onCreate()V
    .registers 6

    invoke-super {p0}, Landroidx/lifecycle/LifecycleService;->onCreate()V

    new-instance v0, Ln2/e;

    invoke-direct {v0, p0}, Ln2/e;-><init>(Landroidx/work/impl/background/systemalarm/SystemAlarmService;)V

    iput-object v0, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->b:Ln2/e;

    iget-object v1, v0, Ln2/e;->j:Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    const/4 v2, 0x0

    if-eqz v1, :cond_1d

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    sget-object v1, Ln2/e;->k:Ljava/lang/String;

    const-string v3, "A completion listener for SystemAlarmDispatcher already exists."

    new-array v4, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1, v3, v4}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    goto :goto_1f

    :cond_1d
    iput-object p0, v0, Ln2/e;->j:Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    :goto_1f
    iput-boolean v2, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->c:Z

    return-void
.end method

.method public final onDestroy()V
    .registers 2

    invoke-super {p0}, Landroidx/lifecycle/LifecycleService;->onDestroy()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->c:Z

    iget-object v0, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->b:Ln2/e;

    invoke-virtual {v0}, Ln2/e;->e()V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .registers 8

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    iget-boolean p2, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->c:Z

    if-eqz p2, :cond_37

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    const-string v0, "Re-initializing SystemAlarmDispatcher after a request to shut-down."

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/Throwable;

    sget-object v3, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->d:Ljava/lang/String;

    invoke-virtual {p2, v3, v0, v2}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    iget-object p2, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->b:Ln2/e;

    invoke-virtual {p2}, Ln2/e;->e()V

    new-instance p2, Ln2/e;

    invoke-direct {p2, p0}, Ln2/e;-><init>(Landroidx/work/impl/background/systemalarm/SystemAlarmService;)V

    iput-object p2, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->b:Ln2/e;

    iget-object v0, p2, Ln2/e;->j:Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    if-eqz v0, :cond_33

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    sget-object v0, Ln2/e;->k:Ljava/lang/String;

    const-string v2, "A completion listener for SystemAlarmDispatcher already exists."

    new-array v3, v1, [Ljava/lang/Throwable;

    invoke-virtual {p2, v0, v2, v3}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    goto :goto_35

    :cond_33
    iput-object p0, p2, Ln2/e;->j:Landroidx/work/impl/background/systemalarm/SystemAlarmService;

    :goto_35
    iput-boolean v1, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->c:Z

    :cond_37
    if-eqz p1, :cond_3e

    iget-object p2, p0, Landroidx/work/impl/background/systemalarm/SystemAlarmService;->b:Ln2/e;

    invoke-virtual {p2, p3, p1}, Ln2/e;->a(ILandroid/content/Intent;)V

    :cond_3e
    const/4 p1, 0x3

    return p1
.end method
