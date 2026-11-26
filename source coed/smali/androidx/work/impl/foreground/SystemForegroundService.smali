###### Class androidx.work.impl.foreground.SystemForegroundService (androidx.work.impl.foreground.SystemForegroundService)
.class public Landroidx/work/impl/foreground/SystemForegroundService;
.super Landroidx/lifecycle/LifecycleService;


# static fields
.field public static final f:Ljava/lang/String;


# instance fields
.field public b:Landroid/os/Handler;

.field public c:Z

.field public d:Ls2/c;

.field public e:Landroid/app/NotificationManager;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "SystemFgService"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Landroidx/work/impl/foreground/SystemForegroundService;->f:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroidx/lifecycle/LifecycleService;-><init>()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Landroidx/work/impl/foreground/SystemForegroundService;->b:Landroid/os/Handler;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    const-string v1, "notification"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    iput-object v0, p0, Landroidx/work/impl/foreground/SystemForegroundService;->e:Landroid/app/NotificationManager;

    new-instance v0, Ls2/c;

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-direct {v0, v1}, Ls2/c;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Landroidx/work/impl/foreground/SystemForegroundService;->d:Ls2/c;

    iget-object v1, v0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    if-eqz v1, :cond_37

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    sget-object v1, Ls2/c;->j:Ljava/lang/String;

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    const-string v3, "A callback already exists."

    invoke-virtual {v0, v1, v3, v2}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :cond_37
    iput-object p0, v0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    return-void
.end method

.method public final onCreate()V
    .registers 1

    invoke-super {p0}, Landroidx/lifecycle/LifecycleService;->onCreate()V

    invoke-virtual {p0}, Landroidx/work/impl/foreground/SystemForegroundService;->a()V

    return-void
.end method

.method public final onDestroy()V
    .registers 2

    invoke-super {p0}, Landroidx/lifecycle/LifecycleService;->onDestroy()V

    iget-object v0, p0, Landroidx/work/impl/foreground/SystemForegroundService;->d:Ls2/c;

    invoke-virtual {v0}, Ls2/c;->g()V

    return-void
.end method

.method public final onStartCommand(Landroid/content/Intent;II)I
    .registers 10

    invoke-super {p0, p1, p2, p3}, Landroid/app/Service;->onStartCommand(Landroid/content/Intent;II)I

    iget-boolean p2, p0, Landroidx/work/impl/foreground/SystemForegroundService;->c:Z

    const/4 p3, 0x0

    if-eqz p2, :cond_1f

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    const-string v0, "Re-initializing SystemForegroundService after a request to shut-down."

    new-array v1, p3, [Ljava/lang/Throwable;

    sget-object v2, Landroidx/work/impl/foreground/SystemForegroundService;->f:Ljava/lang/String;

    invoke-virtual {p2, v2, v0, v1}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    iget-object p2, p0, Landroidx/work/impl/foreground/SystemForegroundService;->d:Ls2/c;

    invoke-virtual {p2}, Ls2/c;->g()V

    invoke-virtual {p0}, Landroidx/work/impl/foreground/SystemForegroundService;->a()V

    iput-boolean p3, p0, Landroidx/work/impl/foreground/SystemForegroundService;->c:Z

    :cond_1f
    if-eqz p1, :cond_d3

    iget-object p2, p0, Landroidx/work/impl/foreground/SystemForegroundService;->d:Ls2/c;

    iget-object v0, p2, Ls2/c;->a:Ll2/j;

    sget-object v1, Ls2/c;->j:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ACTION_START_FOREGROUND"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v4, 0x1

    const-string v5, "KEY_WORKSPEC_ID"

    if-eqz v3, :cond_60

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    new-array v3, v4, [Ljava/lang/Object;

    aput-object p1, v3, p3

    const-string v4, "Started foreground service %s"

    invoke-static {v4, v3}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    new-array p3, p3, [Ljava/lang/Throwable;

    invoke-virtual {v2, v1, v3, p3}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    iget-object v0, v0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    iget-object v1, p2, Ls2/c;->b:Lw2/a;

    new-instance v2, Ls2/b;

    invoke-direct {v2, p2, v0, p3}, Ls2/b;-><init>(Ls2/c;Landroidx/work/impl/WorkDatabase;Ljava/lang/String;)V

    check-cast v1, Lw2/b;

    invoke-virtual {v1, v2}, Lw2/b;->a(Ljava/lang/Runnable;)V

    invoke-virtual {p2, p1}, Ls2/c;->f(Landroid/content/Intent;)V

    goto/16 :goto_d3

    :cond_60
    const-string v3, "ACTION_NOTIFY"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_6c

    invoke-virtual {p2, p1}, Ls2/c;->f(Landroid/content/Intent;)V

    goto :goto_d3

    :cond_6c
    const-string v3, "ACTION_CANCEL_WORK"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_a5

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    new-array v2, v4, [Ljava/lang/Object;

    aput-object p1, v2, p3

    const-string v3, "Stopping foreground work for %s"

    invoke-static {v3, v2}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-array p3, p3, [Ljava/lang/Throwable;

    invoke-virtual {p2, v1, v2, p3}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {p1, v5}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_d3

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p2

    if-nez p2, :cond_d3

    invoke-static {p1}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Lu2/a;

    invoke-direct {p2, v0, p1}, Lu2/a;-><init>(Ll2/j;Ljava/util/UUID;)V

    iget-object p1, v0, Ll2/j;->d:Lw2/b;

    invoke-virtual {p1, p2}, Lw2/b;->a(Ljava/lang/Runnable;)V

    goto :goto_d3

    :cond_a5
    const-string p1, "ACTION_STOP_FOREGROUND"

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_d3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    const-string v0, "Stopping foreground service"

    new-array v2, p3, [Ljava/lang/Throwable;

    invoke-virtual {p1, v1, v0, v2}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    iget-object p1, p2, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    if-eqz p1, :cond_d3

    iput-boolean v4, p1, Landroidx/work/impl/foreground/SystemForegroundService;->c:Z

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p2

    new-array p3, p3, [Ljava/lang/Throwable;

    invoke-virtual {p2, p3}, Lk2/k;->a([Ljava/lang/Throwable;)V

    sget p2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 p3, 0x1a

    if-lt p2, p3, :cond_d0

    invoke-virtual {p1, v4}, Landroid/app/Service;->stopForeground(Z)V

    :cond_d0
    invoke-virtual {p1}, Landroid/app/Service;->stopSelf()V

    :cond_d3
    :goto_d3
    const/4 p1, 0x3

    return p1
.end method
