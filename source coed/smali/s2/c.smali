###### Class s2.c (s2.c)
.class public final Ls2/c;
.super Ljava/lang/Object;

# interfaces
.implements Lp2/c;
.implements Ll2/a;


# static fields
.field public static final j:Ljava/lang/String;


# instance fields
.field public final a:Ll2/j;

.field public final b:Lw2/a;

.field public final c:Ljava/lang/Object;

.field public d:Ljava/lang/String;

.field public final e:Ljava/util/LinkedHashMap;

.field public final f:Ljava/util/HashMap;

.field public final g:Ljava/util/HashSet;

.field public final h:Lp2/d;

.field public i:Landroidx/work/impl/foreground/SystemForegroundService;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "SystemFgDispatcher"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ls2/c;->j:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Ls2/c;->c:Ljava/lang/Object;

    invoke-static {p1}, Ll2/j;->c(Landroid/content/Context;)Ll2/j;

    move-result-object v0

    iput-object v0, p0, Ls2/c;->a:Ll2/j;

    iget-object v1, v0, Ll2/j;->d:Lw2/b;

    iput-object v1, p0, Ls2/c;->b:Lw2/a;

    const/4 v2, 0x0

    iput-object v2, p0, Ls2/c;->d:Ljava/lang/String;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v2, p0, Ls2/c;->e:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    iput-object v2, p0, Ls2/c;->g:Ljava/util/HashSet;

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    iput-object v2, p0, Ls2/c;->f:Ljava/util/HashMap;

    new-instance v2, Lp2/d;

    invoke-direct {v2, p1, v1, p0}, Lp2/d;-><init>(Landroid/content/Context;Lw2/a;Lp2/c;)V

    iput-object v2, p0, Ls2/c;->h:Lp2/d;

    iget-object p1, v0, Ll2/j;->f:Ll2/c;

    invoke-virtual {p1, p0}, Ll2/c;->a(Ll2/a;)V

    return-void
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;Lk2/g;)Landroid/content/Intent;
    .registers 5

    new-instance v0, Landroid/content/Intent;

    const-class v1, Landroidx/work/impl/foreground/SystemForegroundService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p0, "ACTION_NOTIFY"

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "KEY_NOTIFICATION_ID"

    iget v1, p2, Lk2/g;->a:I

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p0, "KEY_FOREGROUND_SERVICE_TYPE"

    iget v1, p2, Lk2/g;->b:I

    invoke-virtual {v0, p0, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string p0, "KEY_NOTIFICATION"

    iget-object p2, p2, Lk2/g;->c:Landroid/app/Notification;

    invoke-virtual {v0, p0, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const-string p0, "KEY_WORKSPEC_ID"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method

.method public static c(Landroid/content/Context;Ljava/lang/String;Lk2/g;)Landroid/content/Intent;
    .registers 6

    new-instance v0, Landroid/content/Intent;

    const-class v1, Landroidx/work/impl/foreground/SystemForegroundService;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p0, "ACTION_START_FOREGROUND"

    invoke-virtual {v0, p0}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string p0, "KEY_WORKSPEC_ID"

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "KEY_NOTIFICATION_ID"

    iget v2, p2, Lk2/g;->a:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_FOREGROUND_SERVICE_TYPE"

    iget v2, p2, Lk2/g;->b:I

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v1, "KEY_NOTIFICATION"

    iget-object p2, p2, Lk2/g;->c:Landroid/app/Notification;

    invoke-virtual {v0, v1, p2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    invoke-virtual {v0, p0, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    return-object v0
.end method


# virtual methods
.method public final b(Ljava/util/List;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_2e

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_a
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v1, p0, Ls2/c;->a:Ll2/j;

    iget-object v2, v1, Ll2/j;->d:Lw2/b;

    new-instance v3, Lu2/k;

    const/4 v4, 0x1

    invoke-direct {v3, v1, v0, v4}, Lu2/k;-><init>(Ll2/j;Ljava/lang/String;Z)V

    invoke-virtual {v2, v3}, Lw2/b;->a(Ljava/lang/Runnable;)V

    goto :goto_a

    :cond_2e
    return-void
.end method

.method public final d(Ljava/lang/String;Z)V
    .registers 10

    iget-object p2, p0, Ls2/c;->c:Ljava/lang/Object;

    monitor-enter p2

    :try_start_3
    iget-object v0, p0, Ls2/c;->f:Ljava/util/HashMap;

    invoke-virtual {v0, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt2/p;

    const/4 v1, 0x0

    if-eqz v0, :cond_18

    iget-object v2, p0, Ls2/c;->g:Ljava/util/HashSet;

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    move-result v0

    goto :goto_19

    :catchall_15
    move-exception p1

    goto/16 :goto_a6

    :cond_18
    const/4 v0, 0x0

    :goto_19
    if-eqz v0, :cond_22

    iget-object v0, p0, Ls2/c;->h:Lp2/d;

    iget-object v2, p0, Ls2/c;->g:Ljava/util/HashSet;

    invoke-virtual {v0, v2}, Lp2/d;->c(Ljava/util/Collection;)V

    :cond_22
    monitor-exit p2
    :try_end_23
    .catchall {:try_start_3 .. :try_end_23} :catchall_15

    iget-object p2, p0, Ls2/c;->e:Ljava/util/LinkedHashMap;

    invoke-interface {p2, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lk2/g;

    iget-object v0, p0, Ls2/c;->d:Ljava/lang/String;

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_8a

    iget-object p1, p0, Ls2/c;->e:Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result p1

    if-lez p1, :cond_8a

    iget-object p1, p0, Ls2/c;->e:Ljava/util/LinkedHashMap;

    invoke-virtual {p1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    :goto_4b
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_58

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    goto :goto_4b

    :cond_58
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    iput-object p1, p0, Ls2/c;->d:Ljava/lang/String;

    iget-object p1, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    if-eqz p1, :cond_8a

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lk2/g;

    iget-object v0, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    iget v2, p1, Lk2/g;->a:I

    iget v3, p1, Lk2/g;->b:I

    iget-object v4, p1, Lk2/g;->c:Landroid/app/Notification;

    iget-object v5, v0, Landroidx/work/impl/foreground/SystemForegroundService;->b:Landroid/os/Handler;

    new-instance v6, Ls2/d;

    invoke-direct {v6, v0, v2, v4, v3}, Ls2/d;-><init>(Landroidx/work/impl/foreground/SystemForegroundService;ILandroid/app/Notification;I)V

    invoke-virtual {v5, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    iget-object v0, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    iget p1, p1, Lk2/g;->a:I

    iget-object v2, v0, Landroidx/work/impl/foreground/SystemForegroundService;->b:Landroid/os/Handler;

    new-instance v3, Ls2/f;

    invoke-direct {v3, v0, p1}, Ls2/f;-><init>(Landroidx/work/impl/foreground/SystemForegroundService;I)V

    invoke-virtual {v2, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_8a
    iget-object p1, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    if-eqz p2, :cond_a5

    if-eqz p1, :cond_a5

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget p2, p2, Lk2/g;->a:I

    iget-object v0, p1, Landroidx/work/impl/foreground/SystemForegroundService;->b:Landroid/os/Handler;

    new-instance v1, Ls2/f;

    invoke-direct {v1, p1, p2}, Ls2/f;-><init>(Landroidx/work/impl/foreground/SystemForegroundService;I)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_a5
    return-void

    :goto_a6
    :try_start_a6
    monitor-exit p2
    :try_end_a7
    .catchall {:try_start_a6 .. :try_end_a7} :catchall_15

    throw p1
.end method

.method public final e(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    return-void
.end method

.method public final f(Landroid/content/Intent;)V
    .registers 9

    const-string v0, "KEY_NOTIFICATION_ID"

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v0

    const-string v2, "KEY_FOREGROUND_SERVICE_TYPE"

    invoke-virtual {p1, v2, v1}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result v2

    const-string v3, "KEY_WORKSPEC_ID"

    invoke-virtual {p1, v3}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "KEY_NOTIFICATION"

    invoke-virtual {p1, v4}, Landroid/content/Intent;->getParcelableExtra(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object p1

    check-cast p1, Landroid/app/Notification;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Throwable;

    invoke-virtual {v4, v5}, Lk2/k;->a([Ljava/lang/Throwable;)V

    if-eqz p1, :cond_97

    iget-object v4, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    if-eqz v4, :cond_97

    new-instance v4, Lk2/g;

    invoke-direct {v4, v0, p1, v2}, Lk2/g;-><init>(ILandroid/app/Notification;I)V

    iget-object v5, p0, Ls2/c;->e:Ljava/util/LinkedHashMap;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v4, p0, Ls2/c;->d:Ljava/lang/String;

    invoke-static {v4}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_4b

    iput-object v3, p0, Ls2/c;->d:Ljava/lang/String;

    iget-object v1, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    iget-object v3, v1, Landroidx/work/impl/foreground/SystemForegroundService;->b:Landroid/os/Handler;

    new-instance v4, Ls2/d;

    invoke-direct {v4, v1, v0, p1, v2}, Ls2/d;-><init>(Landroidx/work/impl/foreground/SystemForegroundService;ILandroid/app/Notification;I)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_4b
    iget-object v3, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    iget-object v4, v3, Landroidx/work/impl/foreground/SystemForegroundService;->b:Landroid/os/Handler;

    new-instance v6, Ls2/e;

    invoke-direct {v6, v3, v0, p1}, Ls2/e;-><init>(Landroidx/work/impl/foreground/SystemForegroundService;ILandroid/app/Notification;)V

    invoke-virtual {v4, v6}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-eqz v2, :cond_97

    sget p1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v0, 0x1d

    if-lt p1, v0, :cond_97

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_67
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk2/g;

    iget v0, v0, Lk2/g;->b:I

    or-int/2addr v1, v0

    goto :goto_67

    :cond_7d
    iget-object p1, p0, Ls2/c;->d:Ljava/lang/String;

    invoke-virtual {v5, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lk2/g;

    if-eqz p1, :cond_97

    iget-object v0, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    iget v2, p1, Lk2/g;->a:I

    iget-object p1, p1, Lk2/g;->c:Landroid/app/Notification;

    iget-object v3, v0, Landroidx/work/impl/foreground/SystemForegroundService;->b:Landroid/os/Handler;

    new-instance v4, Ls2/d;

    invoke-direct {v4, v0, v2, p1, v1}, Ls2/d;-><init>(Landroidx/work/impl/foreground/SystemForegroundService;ILandroid/app/Notification;I)V

    invoke-virtual {v3, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_97
    return-void
.end method

.method public final g()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Ls2/c;->i:Landroidx/work/impl/foreground/SystemForegroundService;

    iget-object v0, p0, Ls2/c;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_6
    iget-object v1, p0, Ls2/c;->h:Lp2/d;

    invoke-virtual {v1}, Lp2/d;->d()V

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_6 .. :try_end_c} :catchall_14

    iget-object v0, p0, Ls2/c;->a:Ll2/j;

    iget-object v0, v0, Ll2/j;->f:Ll2/c;

    invoke-virtual {v0, p0}, Ll2/c;->f(Ll2/a;)V

    return-void

    :catchall_14
    move-exception v1

    :try_start_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_15 .. :try_end_16} :catchall_14

    throw v1
.end method
