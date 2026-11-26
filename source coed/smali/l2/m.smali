###### Class l2.m (l2.m)
.class public final Ll2/m;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final t:Ljava/lang/String;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Ljava/lang/String;

.field public c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ll2/d;",
            ">;"
        }
    .end annotation
.end field

.field public d:Landroidx/work/WorkerParameters$a;

.field public e:Lt2/p;

.field public f:Landroidx/work/ListenableWorker;

.field public g:Lw2/b;

.field public h:Landroidx/work/ListenableWorker$a;

.field public i:Landroidx/work/a;

.field public j:Ll2/c;

.field public k:Landroidx/work/impl/WorkDatabase;

.field public l:Lt2/q;

.field public m:Lo7/k;

.field public n:Lo7/k;

.field public o:Ljava/util/ArrayList;

.field public p:Ljava/lang/String;

.field public q:Lv2/c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv2/c<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public r:Lt9/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lt9/a<",
            "Landroidx/work/ListenableWorker$a;",
            ">;"
        }
    .end annotation
.end field

.field public volatile s:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "WorkerWrapper"

    invoke-static {v0}, Lk2/k;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sput-object v0, Ll2/m;->t:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a(Landroidx/work/ListenableWorker$a;)V
    .registers 16

    instance-of v0, p1, Landroidx/work/ListenableWorker$a$c;

    const/4 v1, 0x0

    sget-object v2, Ll2/m;->t:Ljava/lang/String;

    if-eqz v0, :cond_e3

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    iget-object v0, p0, Ll2/m;->p:Ljava/lang/String;

    const-string v3, "Worker result SUCCESS for "

    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v3, v1, [Ljava/lang/Throwable;

    invoke-virtual {p1, v2, v0, v3}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    iget-object p1, p0, Ll2/m;->e:Lt2/p;

    invoke-virtual {p1}, Lt2/p;->c()Z

    move-result p1

    if-eqz p1, :cond_24

    invoke-virtual {p0}, Ll2/m;->e()V

    return-void

    :cond_24
    iget-object p1, p0, Ll2/m;->m:Lo7/k;

    iget-object v0, p0, Ll2/m;->b:Ljava/lang/String;

    iget-object v3, p0, Ll2/m;->l:Lt2/q;

    iget-object v4, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v4}, Lv1/g;->c()V

    :try_start_2f
    sget-object v5, Lk2/p;->c:Lk2/p;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v6

    move-object v7, v3

    check-cast v7, Lt2/z;

    invoke-virtual {v7, v5, v6}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    iget-object v5, p0, Ll2/m;->h:Landroidx/work/ListenableWorker$a;

    check-cast v5, Landroidx/work/ListenableWorker$a$c;

    iget-object v5, v5, Landroidx/work/ListenableWorker$a$c;->a:Landroidx/work/b;

    move-object v6, v3

    check-cast v6, Lt2/z;

    invoke-virtual {v6, v0, v5}, Lt2/z;->m(Ljava/lang/String;Landroidx/work/b;)V

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v5

    invoke-virtual {p1, v0}, Lo7/k;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :cond_54
    :goto_54
    if-ge v8, v7, :cond_d2

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Ljava/lang/String;

    move-object v10, v3

    check-cast v10, Lt2/z;

    invoke-virtual {v10, v9}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v10

    sget-object v11, Lk2/p;->e:Lk2/p;

    if-ne v10, v11, :cond_54

    iget-object v10, p1, Lo7/k;->a:Ljava/lang/Object;

    check-cast v10, Landroidx/work/impl/WorkDatabase_Impl;

    const-string v11, "SELECT COUNT(*)=0 FROM dependency WHERE work_spec_id=? AND prerequisite_id IN (SELECT id FROM workspec WHERE state!=2)"

    const/4 v12, 0x1

    invoke-static {v12, v11}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v11

    if-nez v9, :cond_7a

    invoke-virtual {v11, v12}, Lv1/i;->i(I)V

    goto :goto_7d

    :cond_7a
    invoke-virtual {v11, v12, v9}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_7d
    invoke-virtual {v10}, Lv1/g;->b()V

    invoke-virtual {v10, v11}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v10
    :try_end_84
    .catchall {:try_start_2f .. :try_end_84} :catchall_c9

    :try_start_84
    invoke-interface {v10}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v13

    if-eqz v13, :cond_93

    invoke-interface {v10, v1}, Landroid/database/Cursor;->getInt(I)I

    move-result v13
    :try_end_8e
    .catchall {:try_start_84 .. :try_end_8e} :catchall_91

    if-eqz v13, :cond_93

    goto :goto_94

    :catchall_91
    move-exception p1

    goto :goto_cb

    :cond_93
    const/4 v12, 0x0

    :goto_94
    :try_start_94
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    invoke-virtual {v11}, Lv1/i;->l()V

    if-eqz v12, :cond_54

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v10

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    const-string v12, "Setting status to enqueued for "

    invoke-virtual {v11, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    new-array v12, v1, [Ljava/lang/Throwable;

    invoke-virtual {v10, v2, v11, v12}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    sget-object v10, Lk2/p;->a:Lk2/p;

    filled-new-array {v9}, [Ljava/lang/String;

    move-result-object v11

    move-object v12, v3

    check-cast v12, Lt2/z;

    invoke-virtual {v12, v10, v11}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    move-object v10, v3

    check-cast v10, Lt2/z;

    invoke-virtual {v10, v5, v6, v9}, Lt2/z;->n(JLjava/lang/String;)V

    goto :goto_54

    :catchall_c9
    move-exception p1

    goto :goto_dc

    :goto_cb
    invoke-interface {v10}, Landroid/database/Cursor;->close()V

    invoke-virtual {v11}, Lv1/i;->l()V

    throw p1

    :cond_d2
    invoke-virtual {v4}, Lv1/g;->h()V
    :try_end_d5
    .catchall {:try_start_94 .. :try_end_d5} :catchall_c9

    invoke-virtual {v4}, Lv1/g;->f()V

    invoke-virtual {p0, v1}, Ll2/m;->f(Z)V

    return-void

    :goto_dc
    invoke-virtual {v4}, Lv1/g;->f()V

    invoke-virtual {p0, v1}, Ll2/m;->f(Z)V

    throw p1

    :cond_e3
    instance-of p1, p1, Landroidx/work/ListenableWorker$a$b;

    if-eqz p1, :cond_fc

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    iget-object v0, p0, Ll2/m;->p:Ljava/lang/String;

    const-string v3, "Worker result RETRY for "

    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {p1, v2, v0, v1}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {p0}, Ll2/m;->d()V

    return-void

    :cond_fc
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object p1

    iget-object v0, p0, Ll2/m;->p:Ljava/lang/String;

    const-string v3, "Worker result FAILURE for "

    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-array v1, v1, [Ljava/lang/Throwable;

    invoke-virtual {p1, v2, v0, v1}, Lk2/k;->d(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    iget-object p1, p0, Ll2/m;->e:Lt2/p;

    invoke-virtual {p1}, Lt2/p;->c()Z

    move-result p1

    if-eqz p1, :cond_119

    invoke-virtual {p0}, Ll2/m;->e()V

    return-void

    :cond_119
    invoke-virtual {p0}, Ll2/m;->h()V

    return-void
.end method

.method public final b(Ljava/lang/String;)V
    .registers 7

    iget-object v0, p0, Ll2/m;->l:Lt2/q;

    new-instance v1, Ljava/util/LinkedList;

    invoke-direct {v1}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :goto_a
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_34

    invoke-virtual {v1}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    move-object v2, v0

    check-cast v2, Lt2/z;

    invoke-virtual {v2, p1}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v3

    sget-object v4, Lk2/p;->f:Lk2/p;

    if-eq v3, v4, :cond_2a

    sget-object v3, Lk2/p;->d:Lk2/p;

    filled-new-array {p1}, [Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v3, v4}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    :cond_2a
    iget-object v2, p0, Ll2/m;->m:Lo7/k;

    invoke-virtual {v2, p1}, Lo7/k;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    goto :goto_a

    :cond_34
    return-void
.end method

.method public final c()V
    .registers 9

    iget-object v0, p0, Ll2/m;->c:Ljava/util/List;

    iget-object v1, p0, Ll2/m;->b:Ljava/lang/String;

    iget-object v2, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {p0}, Ll2/m;->i()Z

    move-result v3

    if-nez v3, :cond_6e

    invoke-virtual {v2}, Lv1/g;->c()V

    :try_start_f
    iget-object v3, p0, Ll2/m;->l:Lt2/q;

    check-cast v3, Lt2/z;

    invoke-virtual {v3, v1}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v3

    invoke-virtual {v2}, Landroidx/work/impl/WorkDatabase;->m()Lt2/o;

    move-result-object v4

    iget-object v5, v4, Lt2/o;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v5}, Lv1/g;->b()V

    iget-object v4, v4, Lt2/o;->c:Lt2/m;

    invoke-virtual {v4}, Lv1/k;->a()La2/e;

    move-result-object v6

    const/4 v7, 0x1

    if-nez v1, :cond_2d

    invoke-virtual {v6, v7}, La2/d;->d(I)V

    goto :goto_30

    :cond_2d
    invoke-virtual {v6, v7, v1}, La2/d;->h(ILjava/lang/String;)V

    :goto_30
    invoke-virtual {v5}, Lv1/g;->c()V
    :try_end_33
    .catchall {:try_start_f .. :try_end_33} :catchall_46

    :try_start_33
    invoke-virtual {v6}, La2/e;->i()V

    invoke-virtual {v5}, Lv1/g;->h()V
    :try_end_39
    .catchall {:try_start_33 .. :try_end_39} :catchall_62

    :try_start_39
    invoke-virtual {v5}, Lv1/g;->f()V

    invoke-virtual {v4, v6}, Lv1/k;->c(La2/e;)V

    if-nez v3, :cond_48

    const/4 v3, 0x0

    invoke-virtual {p0, v3}, Ll2/m;->f(Z)V

    goto :goto_5b

    :catchall_46
    move-exception v0

    goto :goto_6a

    :cond_48
    sget-object v4, Lk2/p;->b:Lk2/p;

    if-ne v3, v4, :cond_52

    iget-object v3, p0, Ll2/m;->h:Landroidx/work/ListenableWorker$a;

    invoke-virtual {p0, v3}, Ll2/m;->a(Landroidx/work/ListenableWorker$a;)V

    goto :goto_5b

    :cond_52
    invoke-virtual {v3}, Lk2/p;->k()Z

    move-result v3

    if-nez v3, :cond_5b

    invoke-virtual {p0}, Ll2/m;->d()V

    :cond_5b
    :goto_5b
    invoke-virtual {v2}, Lv1/g;->h()V
    :try_end_5e
    .catchall {:try_start_39 .. :try_end_5e} :catchall_46

    invoke-virtual {v2}, Lv1/g;->f()V

    goto :goto_6e

    :catchall_62
    move-exception v0

    :try_start_63
    invoke-virtual {v5}, Lv1/g;->f()V

    invoke-virtual {v4, v6}, Lv1/k;->c(La2/e;)V

    throw v0
    :try_end_6a
    .catchall {:try_start_63 .. :try_end_6a} :catchall_46

    :goto_6a
    invoke-virtual {v2}, Lv1/g;->f()V

    throw v0

    :cond_6e
    :goto_6e
    if-eqz v0, :cond_89

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_74
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_84

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ll2/d;

    invoke-interface {v4, v1}, Ll2/d;->a(Ljava/lang/String;)V

    goto :goto_74

    :cond_84
    iget-object v1, p0, Ll2/m;->i:Landroidx/work/a;

    invoke-static {v1, v2, v0}, Ll2/e;->a(Landroidx/work/a;Landroidx/work/impl/WorkDatabase;Ljava/util/List;)V

    :cond_89
    return-void
.end method

.method public final d()V
    .registers 8

    iget-object v0, p0, Ll2/m;->b:Ljava/lang/String;

    iget-object v1, p0, Ll2/m;->l:Lt2/q;

    iget-object v2, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v2}, Lv1/g;->c()V

    const/4 v3, 0x1

    :try_start_a
    sget-object v4, Lk2/p;->a:Lk2/p;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    move-object v6, v1

    check-cast v6, Lt2/z;

    invoke-virtual {v6, v4, v5}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object v6, v1

    check-cast v6, Lt2/z;

    invoke-virtual {v6, v4, v5, v0}, Lt2/z;->n(JLjava/lang/String;)V

    check-cast v1, Lt2/z;

    const-wide/16 v4, -0x1

    invoke-virtual {v1, v4, v5, v0}, Lt2/z;->k(JLjava/lang/String;)I

    invoke-virtual {v2}, Lv1/g;->h()V
    :try_end_2a
    .catchall {:try_start_a .. :try_end_2a} :catchall_31

    invoke-virtual {v2}, Lv1/g;->f()V

    invoke-virtual {p0, v3}, Ll2/m;->f(Z)V

    return-void

    :catchall_31
    move-exception v0

    invoke-virtual {v2}, Lv1/g;->f()V

    invoke-virtual {p0, v3}, Ll2/m;->f(Z)V

    throw v0
.end method

.method public final e()V
    .registers 8

    iget-object v0, p0, Ll2/m;->b:Ljava/lang/String;

    iget-object v1, p0, Ll2/m;->l:Lt2/q;

    iget-object v2, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v2}, Lv1/g;->c()V

    const/4 v3, 0x0

    :try_start_a
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    move-object v6, v1

    check-cast v6, Lt2/z;

    invoke-virtual {v6, v4, v5, v0}, Lt2/z;->n(JLjava/lang/String;)V

    sget-object v4, Lk2/p;->a:Lk2/p;

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v5

    move-object v6, v1

    check-cast v6, Lt2/z;

    invoke-virtual {v6, v4, v5}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    move-object v4, v1

    check-cast v4, Lt2/z;

    invoke-virtual {v4, v0}, Lt2/z;->l(Ljava/lang/String;)I

    check-cast v1, Lt2/z;

    const-wide/16 v4, -0x1

    invoke-virtual {v1, v4, v5, v0}, Lt2/z;->k(JLjava/lang/String;)I

    invoke-virtual {v2}, Lv1/g;->h()V
    :try_end_30
    .catchall {:try_start_a .. :try_end_30} :catchall_37

    invoke-virtual {v2}, Lv1/g;->f()V

    invoke-virtual {p0, v3}, Ll2/m;->f(Z)V

    return-void

    :catchall_37
    move-exception v0

    invoke-virtual {v2}, Lv1/g;->f()V

    invoke-virtual {p0, v3}, Ll2/m;->f(Z)V

    throw v0
.end method

.method public final f(Z)V
    .registers 6

    iget-object v0, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Lv1/g;->c()V

    :try_start_5
    iget-object v0, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v0

    check-cast v0, Lt2/z;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v1, "SELECT COUNT(*) > 0 FROM workspec WHERE state NOT IN (2, 3, 5) LIMIT 1"

    const/4 v2, 0x0

    invoke-static {v2, v1}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v1

    iget-object v0, v0, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    invoke-virtual {v0}, Lv1/g;->b()V

    invoke-virtual {v0, v1}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v0
    :try_end_20
    .catchall {:try_start_5 .. :try_end_20} :catchall_41

    :try_start_20
    invoke-interface {v0}, Landroid/database/Cursor;->moveToFirst()Z

    move-result v3

    if-eqz v3, :cond_30

    invoke-interface {v0, v2}, Landroid/database/Cursor;->getInt(I)I

    move-result v3
    :try_end_2a
    .catchall {:try_start_20 .. :try_end_2a} :catchall_2e

    if-eqz v3, :cond_30

    const/4 v3, 0x1

    goto :goto_31

    :catchall_2e
    move-exception p1

    goto :goto_95

    :cond_30
    const/4 v3, 0x0

    :goto_31
    :try_start_31
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    if-nez v3, :cond_43

    iget-object v0, p0, Ll2/m;->a:Landroid/content/Context;

    const-class v1, Landroidx/work/impl/background/systemalarm/RescheduleReceiver;

    invoke-static {v0, v1, v2}, Lu2/f;->a(Landroid/content/Context;Ljava/lang/Class;Z)V

    goto :goto_43

    :catchall_41
    move-exception p1

    goto :goto_9c

    :cond_43
    :goto_43
    if-eqz p1, :cond_5f

    iget-object v0, p0, Ll2/m;->l:Lt2/q;

    sget-object v1, Lk2/p;->a:Lk2/p;

    iget-object v2, p0, Ll2/m;->b:Ljava/lang/String;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v2

    check-cast v0, Lt2/z;

    invoke-virtual {v0, v1, v2}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    iget-object v0, p0, Ll2/m;->l:Lt2/q;

    iget-object v1, p0, Ll2/m;->b:Ljava/lang/String;

    check-cast v0, Lt2/z;

    const-wide/16 v2, -0x1

    invoke-virtual {v0, v2, v3, v1}, Lt2/z;->k(JLjava/lang/String;)I

    :cond_5f
    iget-object v0, p0, Ll2/m;->e:Lt2/p;

    if-eqz v0, :cond_81

    iget-object v0, p0, Ll2/m;->f:Landroidx/work/ListenableWorker;

    if-eqz v0, :cond_81

    invoke-virtual {v0}, Landroidx/work/ListenableWorker;->isRunInForeground()Z

    move-result v0

    if-eqz v0, :cond_81

    iget-object v0, p0, Ll2/m;->j:Ll2/c;

    iget-object v1, p0, Ll2/m;->b:Ljava/lang/String;

    iget-object v2, v0, Ll2/c;->k:Ljava/lang/Object;

    monitor-enter v2
    :try_end_74
    .catchall {:try_start_31 .. :try_end_74} :catchall_41

    :try_start_74
    iget-object v3, v0, Ll2/c;->f:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v0}, Ll2/c;->i()V

    monitor-exit v2

    goto :goto_81

    :catchall_7e
    move-exception p1

    monitor-exit v2
    :try_end_80
    .catchall {:try_start_74 .. :try_end_80} :catchall_7e

    :try_start_80
    throw p1

    :cond_81
    :goto_81
    iget-object v0, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Lv1/g;->h()V
    :try_end_86
    .catchall {:try_start_80 .. :try_end_86} :catchall_41

    iget-object v0, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Lv1/g;->f()V

    iget-object v0, p0, Ll2/m;->q:Lv2/c;

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    invoke-virtual {v0, p1}, Lv2/c;->i(Ljava/lang/Object;)Z

    return-void

    :goto_95
    :try_start_95
    invoke-interface {v0}, Landroid/database/Cursor;->close()V

    invoke-virtual {v1}, Lv1/i;->l()V

    throw p1
    :try_end_9c
    .catchall {:try_start_95 .. :try_end_9c} :catchall_41

    :goto_9c
    iget-object v0, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Lv1/g;->f()V

    throw p1
.end method

.method public final g()V
    .registers 4

    iget-object v0, p0, Ll2/m;->l:Lt2/q;

    iget-object v1, p0, Ll2/m;->b:Ljava/lang/String;

    check-cast v0, Lt2/z;

    invoke-virtual {v0, v1}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v0

    sget-object v1, Lk2/p;->b:Lk2/p;

    const/4 v2, 0x0

    if-ne v0, v1, :cond_1d

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v1, v2, [Ljava/lang/Throwable;

    invoke-virtual {v0, v1}, Lk2/k;->a([Ljava/lang/Throwable;)V

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Ll2/m;->f(Z)V

    return-void

    :cond_1d
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    invoke-static {v0}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    new-array v0, v2, [Ljava/lang/Throwable;

    invoke-virtual {v1, v0}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {p0, v2}, Ll2/m;->f(Z)V

    return-void
.end method

.method public final h()V
    .registers 6

    iget-object v0, p0, Ll2/m;->b:Ljava/lang/String;

    iget-object v1, p0, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v1}, Lv1/g;->c()V

    const/4 v2, 0x0

    :try_start_8
    invoke-virtual {p0, v0}, Ll2/m;->b(Ljava/lang/String;)V

    iget-object v3, p0, Ll2/m;->h:Landroidx/work/ListenableWorker$a;

    check-cast v3, Landroidx/work/ListenableWorker$a$a;

    iget-object v3, v3, Landroidx/work/ListenableWorker$a$a;->a:Landroidx/work/b;

    iget-object v4, p0, Ll2/m;->l:Lt2/q;

    check-cast v4, Lt2/z;

    invoke-virtual {v4, v0, v3}, Lt2/z;->m(Ljava/lang/String;Landroidx/work/b;)V

    invoke-virtual {v1}, Lv1/g;->h()V
    :try_end_1b
    .catchall {:try_start_8 .. :try_end_1b} :catchall_22

    invoke-virtual {v1}, Lv1/g;->f()V

    invoke-virtual {p0, v2}, Ll2/m;->f(Z)V

    return-void

    :catchall_22
    move-exception v0

    invoke-virtual {v1}, Lv1/g;->f()V

    invoke-virtual {p0, v2}, Ll2/m;->f(Z)V

    throw v0
.end method

.method public final i()Z
    .registers 4

    iget-boolean v0, p0, Ll2/m;->s:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_28

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    new-array v2, v1, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v0, p0, Ll2/m;->l:Lt2/q;

    iget-object v2, p0, Ll2/m;->b:Ljava/lang/String;

    check-cast v0, Lt2/z;

    invoke-virtual {v0, v2}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v0

    const/4 v2, 0x1

    if-nez v0, :cond_1f

    invoke-virtual {p0, v1}, Ll2/m;->f(Z)V

    return v2

    :cond_1f
    invoke-virtual {v0}, Lk2/p;->k()Z

    move-result v0

    xor-int/2addr v0, v2

    invoke-virtual {p0, v0}, Ll2/m;->f(Z)V

    return v2

    :cond_28
    return v1
.end method

.method public final run()V
    .registers 25

    move-object/from16 v1, p0

    iget-object v0, v1, Ll2/m;->n:Lo7/k;

    iget-object v2, v1, Ll2/m;->b:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lo7/k;->c(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v0

    iput-object v0, v1, Ll2/m;->o:Ljava/util/ArrayList;

    const-string v3, "Work [ id="

    const-string v4, ", tags={ "

    invoke-static {v3, v2, v4}, Landroidx/appcompat/app/r;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v3

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x1

    const/4 v7, 0x1

    const/4 v8, 0x0

    :goto_1c
    if-ge v8, v4, :cond_33

    invoke-virtual {v0, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Ljava/lang/String;

    if-eqz v7, :cond_2a

    const/4 v7, 0x0

    goto :goto_2f

    :cond_2a
    const-string v10, ", "

    invoke-virtual {v3, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_2f
    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1c

    :cond_33
    const-string v0, " } ]"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v1, Ll2/m;->p:Ljava/lang/String;

    iget-object v3, v1, Ll2/m;->i:Landroidx/work/a;

    iget-object v4, v1, Ll2/m;->l:Lt2/q;

    iget-object v7, v1, Ll2/m;->g:Lw2/b;

    iget-object v8, v1, Ll2/m;->k:Landroidx/work/impl/WorkDatabase;

    const-string v0, "Didn\'t find WorkSpec for id "

    invoke-virtual {v1}, Ll2/m;->i()Z

    move-result v9

    if-eqz v9, :cond_50

    goto/16 :goto_295

    :cond_50
    invoke-virtual {v8}, Lv1/g;->c()V

    :try_start_53
    move-object v9, v4

    check-cast v9, Lt2/z;

    invoke-virtual {v9, v2}, Lt2/z;->h(Ljava/lang/String;)Lt2/p;

    move-result-object v9

    iput-object v9, v1, Ll2/m;->e:Lt2/p;
    :try_end_5c
    .catchall {:try_start_53 .. :try_end_5c} :catchall_7f

    sget-object v10, Ll2/m;->t:Ljava/lang/String;

    if-nez v9, :cond_82

    :try_start_60
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    new-array v2, v5, [Ljava/lang/Throwable;

    invoke-virtual {v3, v10, v0, v2}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {v1, v5}, Ll2/m;->f(Z)V

    invoke-virtual {v8}, Lv1/g;->h()V
    :try_end_7b
    .catchall {:try_start_60 .. :try_end_7b} :catchall_7f

    invoke-virtual {v8}, Lv1/g;->f()V

    return-void

    :catchall_7f
    move-exception v0

    goto/16 :goto_2a1

    :cond_82
    :try_start_82
    iget-object v0, v9, Lt2/p;->b:Lk2/p;
    :try_end_84
    .catchall {:try_start_82 .. :try_end_84} :catchall_7f

    sget-object v11, Lk2/p;->a:Lk2/p;

    if-eq v0, v11, :cond_9f

    :try_start_88
    invoke-virtual {v1}, Ll2/m;->g()V

    invoke-virtual {v8}, Lv1/g;->h()V

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    iget-object v2, v1, Ll2/m;->e:Lt2/p;

    iget-object v2, v2, Lt2/p;->c:Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V
    :try_end_9b
    .catchall {:try_start_88 .. :try_end_9b} :catchall_7f

    invoke-virtual {v8}, Lv1/g;->f()V

    return-void

    :cond_9f
    :try_start_9f
    invoke-virtual {v9}, Lt2/p;->c()Z

    move-result v0

    if-nez v0, :cond_b4

    iget-object v0, v1, Ll2/m;->e:Lt2/p;

    iget-object v9, v0, Lt2/p;->b:Lk2/p;

    if-ne v9, v11, :cond_b1

    iget v0, v0, Lt2/p;->k:I

    if-lez v0, :cond_b1

    const/4 v0, 0x1

    goto :goto_b2

    :cond_b1
    const/4 v0, 0x0

    :goto_b2
    if-eqz v0, :cond_e2

    :cond_b4
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v12

    iget-object v0, v1, Ll2/m;->e:Lt2/p;

    iget-wide v14, v0, Lt2/p;->n:J

    const-wide/16 v16, 0x0

    cmp-long v9, v14, v16

    if-nez v9, :cond_c3

    goto :goto_e2

    :cond_c3
    invoke-virtual {v0}, Lt2/p;->a()J

    move-result-wide v14

    cmp-long v0, v12, v14

    if-gez v0, :cond_e2

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    iget-object v2, v1, Ll2/m;->e:Lt2/p;

    iget-object v2, v2, Lt2/p;->c:Ljava/lang/String;

    new-array v2, v5, [Ljava/lang/Throwable;

    invoke-virtual {v0, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v1, v6}, Ll2/m;->f(Z)V

    invoke-virtual {v8}, Lv1/g;->h()V
    :try_end_de
    .catchall {:try_start_9f .. :try_end_de} :catchall_7f

    invoke-virtual {v8}, Lv1/g;->f()V

    return-void

    :cond_e2
    :goto_e2
    :try_start_e2
    invoke-virtual {v8}, Lv1/g;->h()V
    :try_end_e5
    .catchall {:try_start_e2 .. :try_end_e5} :catchall_7f

    invoke-virtual {v8}, Lv1/g;->f()V

    iget-object v0, v1, Ll2/m;->e:Lt2/p;

    invoke-virtual {v0}, Lt2/p;->c()Z

    move-result v0

    if-eqz v0, :cond_f6

    iget-object v0, v1, Ll2/m;->e:Lt2/p;

    iget-object v0, v0, Lt2/p;->e:Landroidx/work/b;

    goto/16 :goto_18d

    :cond_f6
    iget-object v0, v3, Landroidx/work/a;->d:Lzc/g0;

    iget-object v9, v1, Ll2/m;->e:Lt2/p;

    iget-object v9, v9, Lt2/p;->d:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lk2/h;->a:Ljava/lang/String;

    :try_start_101
    invoke-static {v9}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk2/h;
    :try_end_10b
    .catch Ljava/lang/Exception; {:try_start_101 .. :try_end_10b} :catch_10c

    goto :goto_121

    :catch_10c
    move-exception v0

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v12

    sget-object v13, Lk2/h;->a:Ljava/lang/String;

    const-string v14, "Trouble instantiating + "

    invoke-static {v14, v9}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-array v14, v6, [Ljava/lang/Throwable;

    aput-object v0, v14, v5

    invoke-virtual {v12, v13, v9, v14}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    const/4 v0, 0x0

    :goto_121
    if-nez v0, :cond_13b

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    iget-object v2, v1, Ll2/m;->e:Lt2/p;

    iget-object v2, v2, Lt2/p;->d:Ljava/lang/String;

    const-string v3, "Could not create Input Merger "

    invoke-static {v3, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-array v3, v5, [Ljava/lang/Throwable;

    invoke-virtual {v0, v10, v2, v3}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Ll2/m;->h()V

    goto/16 :goto_295

    :cond_13b
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    iget-object v12, v1, Ll2/m;->e:Lt2/p;

    iget-object v12, v12, Lt2/p;->e:Landroidx/work/b;

    invoke-virtual {v9, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v12, v4

    check-cast v12, Lt2/z;

    iget-object v12, v12, Lt2/z;->a:Landroidx/work/impl/WorkDatabase_Impl;

    const-string v13, "SELECT output FROM workspec WHERE id IN (SELECT prerequisite_id FROM dependency WHERE work_spec_id=?)"

    invoke-static {v6, v13}, Lv1/i;->d(ILjava/lang/String;)Lv1/i;

    move-result-object v13

    if-nez v2, :cond_158

    invoke-virtual {v13, v6}, Lv1/i;->i(I)V

    goto :goto_15b

    :cond_158
    invoke-virtual {v13, v6, v2}, Lv1/i;->k(ILjava/lang/String;)V

    :goto_15b
    invoke-virtual {v12}, Lv1/g;->b()V

    invoke-virtual {v12, v13}, Lv1/g;->g(Lz1/c;)Landroid/database/Cursor;

    move-result-object v12

    :try_start_162
    new-instance v14, Ljava/util/ArrayList;

    invoke-interface {v12}, Landroid/database/Cursor;->getCount()I

    move-result v15

    invoke-direct {v14, v15}, Ljava/util/ArrayList;-><init>(I)V

    :goto_16b
    invoke-interface {v12}, Landroid/database/Cursor;->moveToNext()Z

    move-result v15

    if-eqz v15, :cond_180

    invoke-interface {v12, v5}, Landroid/database/Cursor;->getBlob(I)[B

    move-result-object v15

    invoke-static {v15}, Landroidx/work/b;->a([B)Landroidx/work/b;

    move-result-object v15

    invoke-virtual {v14, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_17c
    .catchall {:try_start_162 .. :try_end_17c} :catchall_17d

    goto :goto_16b

    :catchall_17d
    move-exception v0

    goto/16 :goto_29a

    :cond_180
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lv1/i;->l()V

    invoke-virtual {v9, v14}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v0, v9}, Lk2/h;->a(Ljava/util/ArrayList;)Landroidx/work/b;

    move-result-object v0

    :goto_18d
    new-instance v9, Landroidx/work/WorkerParameters;

    invoke-static {v2}, Ljava/util/UUID;->fromString(Ljava/lang/String;)Ljava/util/UUID;

    move-result-object v12

    iget-object v13, v1, Ll2/m;->o:Ljava/util/ArrayList;

    iget-object v14, v1, Ll2/m;->d:Landroidx/work/WorkerParameters$a;

    iget-object v15, v1, Ll2/m;->e:Lt2/p;

    iget v15, v15, Lt2/p;->k:I

    iget-object v6, v3, Landroidx/work/a;->a:Ljava/util/concurrent/ExecutorService;

    iget-object v3, v3, Landroidx/work/a;->c:Lk2/s;

    new-instance v5, Lu2/q;

    invoke-direct {v5, v8, v7}, Lu2/q;-><init>(Landroidx/work/impl/WorkDatabase;Lw2/b;)V

    move-object/from16 v18, v4

    new-instance v4, Lu2/o;

    move-object/from16 v19, v11

    iget-object v11, v1, Ll2/m;->j:Ll2/c;

    invoke-direct {v4, v8, v11, v7}, Lu2/o;-><init>(Landroidx/work/impl/WorkDatabase;Ll2/c;Lw2/b;)V

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iput-object v12, v9, Landroidx/work/WorkerParameters;->a:Ljava/util/UUID;

    iput-object v0, v9, Landroidx/work/WorkerParameters;->b:Landroidx/work/b;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v13}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    iput-object v0, v9, Landroidx/work/WorkerParameters;->c:Ljava/util/HashSet;

    iput-object v14, v9, Landroidx/work/WorkerParameters;->d:Landroidx/work/WorkerParameters$a;

    iput v15, v9, Landroidx/work/WorkerParameters;->e:I

    iput-object v6, v9, Landroidx/work/WorkerParameters;->f:Ljava/util/concurrent/ExecutorService;

    iput-object v7, v9, Landroidx/work/WorkerParameters;->g:Lw2/b;

    iput-object v3, v9, Landroidx/work/WorkerParameters;->h:Lk2/s;

    iput-object v5, v9, Landroidx/work/WorkerParameters;->i:Lu2/q;

    iput-object v4, v9, Landroidx/work/WorkerParameters;->j:Lu2/o;

    iget-object v0, v1, Ll2/m;->f:Landroidx/work/ListenableWorker;

    if-nez v0, :cond_1db

    iget-object v0, v1, Ll2/m;->a:Landroid/content/Context;

    iget-object v5, v1, Ll2/m;->e:Lt2/p;

    iget-object v5, v5, Lt2/p;->c:Ljava/lang/String;

    invoke-virtual {v3, v0, v5, v9}, Lk2/t;->a(Landroid/content/Context;Ljava/lang/String;Landroidx/work/WorkerParameters;)Landroidx/work/ListenableWorker;

    move-result-object v0

    iput-object v0, v1, Ll2/m;->f:Landroidx/work/ListenableWorker;

    :cond_1db
    iget-object v0, v1, Ll2/m;->f:Landroidx/work/ListenableWorker;

    if-nez v0, :cond_1f8

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    iget-object v2, v1, Ll2/m;->e:Lt2/p;

    iget-object v2, v2, Lt2/p;->c:Ljava/lang/String;

    const-string v3, "Could not create Worker "

    invoke-static {v3, v2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Throwable;

    invoke-virtual {v0, v10, v2, v3}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Ll2/m;->h()V

    goto/16 :goto_295

    :cond_1f8
    invoke-virtual {v0}, Landroidx/work/ListenableWorker;->isUsed()Z

    move-result v0

    if-eqz v0, :cond_219

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v0

    iget-object v2, v1, Ll2/m;->e:Lt2/p;

    iget-object v2, v2, Lt2/p;->c:Ljava/lang/String;

    const-string v3, "Received an already-used Worker "

    const-string v4, "; WorkerFactory should return new instances"

    invoke-static {v3, v2, v4}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    new-array v3, v3, [Ljava/lang/Throwable;

    invoke-virtual {v0, v10, v2, v3}, Lk2/k;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Throwable;)V

    invoke-virtual {v1}, Ll2/m;->h()V

    goto/16 :goto_295

    :cond_219
    const/4 v3, 0x0

    iget-object v0, v1, Ll2/m;->f:Landroidx/work/ListenableWorker;

    invoke-virtual {v0}, Landroidx/work/ListenableWorker;->setUsed()V

    invoke-virtual {v8}, Lv1/g;->c()V

    :try_start_222
    move-object/from16 v0, v18

    check-cast v0, Lt2/z;

    invoke-virtual {v0, v2}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v0

    move-object/from16 v5, v19

    if-ne v0, v5, :cond_246

    sget-object v0, Lk2/p;->b:Lk2/p;

    filled-new-array {v2}, [Ljava/lang/String;

    move-result-object v3

    move-object/from16 v5, v18

    check-cast v5, Lt2/z;

    invoke-virtual {v5, v0, v3}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    move-object/from16 v0, v18

    check-cast v0, Lt2/z;

    invoke-virtual {v0, v2}, Lt2/z;->j(Ljava/lang/String;)I

    const/4 v5, 0x1

    goto :goto_247

    :catchall_244
    move-exception v0

    goto :goto_296

    :cond_246
    const/4 v5, 0x0

    :goto_247
    invoke-virtual {v8}, Lv1/g;->h()V
    :try_end_24a
    .catchall {:try_start_222 .. :try_end_24a} :catchall_244

    invoke-virtual {v8}, Lv1/g;->f()V

    if-eqz v5, :cond_292

    invoke-virtual {v1}, Ll2/m;->i()Z

    move-result v0

    if-eqz v0, :cond_256

    goto :goto_295

    :cond_256
    new-instance v0, Lv2/c;

    invoke-direct {v0}, Lv2/a;-><init>()V

    new-instance v18, Lu2/m;

    iget-object v2, v1, Ll2/m;->a:Landroid/content/Context;

    iget-object v3, v1, Ll2/m;->e:Lt2/p;

    iget-object v5, v1, Ll2/m;->f:Landroidx/work/ListenableWorker;

    iget-object v6, v1, Ll2/m;->g:Lw2/b;

    move-object/from16 v19, v2

    move-object/from16 v20, v3

    move-object/from16 v22, v4

    move-object/from16 v21, v5

    move-object/from16 v23, v6

    invoke-direct/range {v18 .. v23}, Lu2/m;-><init>(Landroid/content/Context;Lt2/p;Landroidx/work/ListenableWorker;Lu2/o;Lw2/b;)V

    move-object/from16 v2, v18

    iget-object v3, v7, Lw2/b;->c:Lw2/b$a;

    invoke-virtual {v3, v2}, Lw2/b$a;->execute(Ljava/lang/Runnable;)V

    new-instance v3, Ll2/k;

    iget-object v2, v2, Lu2/m;->a:Lv2/c;

    invoke-direct {v3, v1, v2, v0}, Ll2/k;-><init>(Ll2/m;Lv2/c;Lv2/c;)V

    iget-object v4, v7, Lw2/b;->c:Lw2/b$a;

    invoke-virtual {v2, v3, v4}, Lv2/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    iget-object v2, v1, Ll2/m;->p:Ljava/lang/String;

    new-instance v3, Ll2/l;

    invoke-direct {v3, v1, v0, v2}, Ll2/l;-><init>(Ll2/m;Lv2/c;Ljava/lang/String;)V

    iget-object v2, v7, Lw2/b;->a:Lu2/i;

    invoke-virtual {v0, v3, v2}, Lv2/a;->a(Ljava/lang/Runnable;Ljava/util/concurrent/Executor;)V

    goto :goto_295

    :cond_292
    invoke-virtual {v1}, Ll2/m;->g()V

    :goto_295
    return-void

    :goto_296
    invoke-virtual {v8}, Lv1/g;->f()V

    throw v0

    :goto_29a
    invoke-interface {v12}, Landroid/database/Cursor;->close()V

    invoke-virtual {v13}, Lv1/i;->l()V

    throw v0

    :goto_2a1
    invoke-virtual {v8}, Lv1/g;->f()V

    throw v0
.end method
