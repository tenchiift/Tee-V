###### Class m2.b (m2.b)
.class public final Lm2/b;
.super Ljava/lang/Object;

# interfaces
.implements Ll2/d;
.implements Lp2/c;
.implements Ll2/a;


# static fields
.field public static final i:Ljava/lang/String;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ll2/j;

.field public final c:Lp2/d;

.field public final d:Ljava/util/HashSet;

.field public final e:Lm2/a;

.field public f:Z

.field public final g:Ljava/lang/Object;

.field public h:Ljava/lang/Boolean;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "GreedyScheduler"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lm2/b;->i:Ljava/lang/String;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroidx/work/a;Lw2/b;Ll2/j;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lm2/b;->d:Ljava/util/HashSet;

    iput-object p1, p0, Lm2/b;->a:Landroid/content/Context;

    iput-object p4, p0, Lm2/b;->b:Ll2/j;

    new-instance p4, Lp2/d;

    invoke-direct {p4, p1, p3, p0}, Lp2/d;-><init>(Landroid/content/Context;Lw2/a;Lp2/c;)V

    iput-object p4, p0, Lm2/b;->c:Lp2/d;

    new-instance p1, Lm2/a;

    iget-object p2, p2, Landroidx/work/a;->e:Le8/m;

    invoke-direct {p1, p0, p2}, Lm2/a;-><init>(Lm2/b;Le8/m;)V

    iput-object p1, p0, Lm2/b;->e:Lm2/a;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lm2/b;->g:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)V
    .registers 5

    iget-object v0, p0, Lm2/b;->h:Ljava/lang/Boolean;

    iget-object v1, p0, Lm2/b;->b:Ll2/j;

    if-nez v0, :cond_14

    iget-object v0, v1, Ll2/j;->b:Landroidx/work/a;

    iget-object v2, p0, Lm2/b;->a:Landroid/content/Context;

    invoke-static {v2, v0}, Lu2/h;->a(Landroid/content/Context;Landroidx/work/a;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lm2/b;->h:Ljava/lang/Boolean;

    :cond_14
    iget-object v0, p0, Lm2/b;->h:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v2, 0x0

    if-nez v0, :cond_2b

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    const-string v0, "Ignoring schedule request in non-main process"

    new-array v1, v2, [Ljava/lang/Throwable;

    sget-object v2, Lm2/b;->i:Ljava/lang/String;

    invoke-virtual {p1, v2, v0, v1}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :cond_2b
    iget-boolean v0, p0, Lm2/b;->f:Z

    if-nez v0, :cond_37

    iget-object v0, v1, Ll2/j;->f:Ll2/c;

    invoke-virtual {v0, p0}, Ll2/c;->a(Ll2/a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lm2/b;->f:Z

    :cond_37
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Lm2/b;->e:Lm2/a;

    if-eqz v0, :cond_57

    iget-object v2, v0, Lm2/a;->c:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Runnable;

    if-eqz v2, :cond_57

    iget-object v0, v0, Lm2/a;->b:Le8/m;

    iget-object v0, v0, Le8/m;->a:Ljava/lang/Object;

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_57
    invoke-virtual {v1, p1}, Ll2/j;->h(Ljava/lang/String;)V

    return-void
.end method

.method public final b(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_20

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    const/4 v2, 0x0

    new-array v2, v2, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v1, p0, Lm2/b;->b:Ll2/j;

    invoke-virtual {v1, v0}, Ll2/j;->h(Ljava/lang/String;)V

    goto :goto_4

    :cond_20
    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final d(Ljava/lang/String;Z)V
    .registers 6

    iget-object p2, p0, Lm2/b;->g:Ljava/lang/Object;

    monitor-enter p2

    :try_start_3
    iget-object v0, p0, Lm2/b;->d:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lt2/p;

    iget-object v2, v1, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Throwable;

    invoke-virtual {p1, v0}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object p1, p0, Lm2/b;->d:Ljava/util/HashSet;

    invoke-virtual {p1, v1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object p1, p0, Lm2/b;->c:Lp2/d;

    iget-object v0, p0, Lm2/b;->d:Ljava/util/HashSet;

    invoke-virtual {p1, v0}, Lp2/d;->c(Ljava/util/Collection;)V

    goto :goto_36

    :catchall_34
    move-exception p1

    goto :goto_38

    :cond_36
    :goto_36
    monitor-exit p2

    return-void

    :goto_38
    monitor-exit p2
    :try_end_39
    .catchall {:try_start_3 .. :try_end_39} :catchall_34

    throw p1
.end method

.method public final e(Ljava/util/List;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_8
    if-ge v2, v0, :cond_22

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Ljava/lang/String;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v4

    new-array v5, v1, [Ljava/lang/Throwable;

    invoke-virtual {v4, v5}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v4, p0, Lm2/b;->b:Ll2/j;

    const/4 v5, 0x0

    invoke-virtual {v4, v3, v5}, Ll2/j;->g(Ljava/lang/String;Landroidx/work/WorkerParameters$a;)V

    goto :goto_8

    :cond_22
    return-void
.end method

.method public final varargs f([Lt2/p;)V
    .registers 14

    iget-object v0, p0, Lm2/b;->h:Ljava/lang/Boolean;

    if-nez v0, :cond_14

    iget-object v0, p0, Lm2/b;->b:Ll2/j;

    iget-object v0, v0, Ll2/j;->b:Landroidx/work/a;

    iget-object v1, p0, Lm2/b;->a:Landroid/content/Context;

    invoke-static {v1, v0}, Lu2/h;->a(Landroid/content/Context;Landroidx/work/a;)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p0, Lm2/b;->h:Ljava/lang/Boolean;

    :cond_14
    iget-object v0, p0, Lm2/b;->h:Ljava/lang/Boolean;

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_2b

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    sget-object v0, Lm2/b;->i:Ljava/lang/String;

    const-string v2, "Ignoring schedule request in a secondary process"

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {p1, v0, v2, v1}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    return-void

    :cond_2b
    iget-boolean v0, p0, Lm2/b;->f:Z

    if-nez v0, :cond_39

    iget-object v0, p0, Lm2/b;->b:Ll2/j;

    iget-object v0, v0, Ll2/j;->f:Ll2/c;

    invoke-virtual {v0, p0}, Ll2/c;->a(Ll2/a;)V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lm2/b;->f:Z

    :cond_39
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    new-instance v2, Ljava/util/HashSet;

    invoke-direct {v2}, Ljava/util/HashSet;-><init>()V

    array-length v3, p1

    const/4 v4, 0x0

    :goto_45
    if-ge v4, v3, :cond_e9

    aget-object v5, p1, v4

    invoke-virtual {v5}, Lt2/p;->a()J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    iget-object v10, v5, Lt2/p;->b:Lk2/p;

    sget-object v11, Lk2/p;->a:Lk2/p;

    if-ne v10, v11, :cond_e5

    cmp-long v10, v8, v6

    if-gez v10, :cond_8f

    iget-object v6, p0, Lm2/b;->e:Lm2/a;

    if-eqz v6, :cond_e5

    iget-object v7, v6, Lm2/a;->b:Le8/m;

    iget-object v8, v6, Lm2/a;->c:Ljava/util/HashMap;

    iget-object v9, v5, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v8, v9}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Runnable;

    if-eqz v9, :cond_74

    iget-object v10, v7, Le8/m;->a:Ljava/lang/Object;

    check-cast v10, Landroid/os/Handler;

    invoke-virtual {v10, v9}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_74
    new-instance v9, Lha/c0;

    invoke-direct {v9, v6, v5}, Lha/c0;-><init>(Lm2/a;Lt2/p;)V

    iget-object v6, v5, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v8, v6, v9}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v10

    invoke-virtual {v5}, Lt2/p;->a()J

    move-result-wide v5

    sub-long/2addr v5, v10

    iget-object v7, v7, Le8/m;->a:Ljava/lang/Object;

    check-cast v7, Landroid/os/Handler;

    invoke-virtual {v7, v9, v5, v6}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    goto :goto_e5

    :cond_8f
    invoke-virtual {v5}, Lt2/p;->b()Z

    move-result v6

    if-eqz v6, :cond_d4

    sget v6, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x17

    if-lt v6, v7, :cond_ae

    iget-object v7, v5, Lt2/p;->j:Lk2/c;

    iget-boolean v7, v7, Lk2/c;->c:Z

    if-eqz v7, :cond_ae

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v6

    invoke-virtual {v5}, Lt2/p;->toString()Ljava/lang/String;

    new-array v5, v1, [Ljava/lang/Throwable;

    invoke-virtual {v6, v5}, Lk2/k;->a([Ljava/lang/Throwable;)V

    goto :goto_e5

    :cond_ae
    const/16 v7, 0x18

    if-lt v6, v7, :cond_cb

    iget-object v6, v5, Lt2/p;->j:Lk2/c;

    iget-object v6, v6, Lk2/c;->h:Lk2/d;

    iget-object v6, v6, Lk2/d;->a:Ljava/util/HashSet;

    invoke-virtual {v6}, Ljava/util/HashSet;->size()I

    move-result v6

    if-lez v6, :cond_cb

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v6

    invoke-virtual {v5}, Lt2/p;->toString()Ljava/lang/String;

    new-array v5, v1, [Ljava/lang/Throwable;

    invoke-virtual {v6, v5}, Lk2/k;->a([Ljava/lang/Throwable;)V

    goto :goto_e5

    :cond_cb
    invoke-virtual {v0, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v5, v5, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v2, v5}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_e5

    :cond_d4
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v6

    new-array v7, v1, [Ljava/lang/Throwable;

    invoke-virtual {v6, v7}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v6, p0, Lm2/b;->b:Ll2/j;

    iget-object v5, v5, Lt2/p;->a:Ljava/lang/String;

    const/4 v7, 0x0

    invoke-virtual {v6, v5, v7}, Ll2/j;->g(Ljava/lang/String;Landroidx/work/WorkerParameters$a;)V

    :cond_e5
    :goto_e5
    add-int/lit8 v4, v4, 0x1

    goto/16 :goto_45

    :cond_e9
    iget-object p1, p0, Lm2/b;->g:Ljava/lang/Object;

    monitor-enter p1

    :try_start_ec
    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_10f

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    const-string v4, ","

    invoke-static {v4, v2}, Landroid/text/TextUtils;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {v3, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v1, p0, Lm2/b;->d:Ljava/util/HashSet;

    invoke-interface {v1, v0}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v0, p0, Lm2/b;->c:Lp2/d;

    iget-object v1, p0, Lm2/b;->d:Ljava/util/HashSet;

    invoke-virtual {v0, v1}, Lp2/d;->c(Ljava/util/Collection;)V

    goto :goto_10f

    :catchall_10d
    move-exception v0

    goto :goto_111

    :cond_10f
    :goto_10f
    monitor-exit p1

    return-void

    :goto_111
    monitor-exit p1
    :try_end_112
    .catchall {:try_start_ec .. :try_end_112} :catchall_10d

    throw v0
.end method
