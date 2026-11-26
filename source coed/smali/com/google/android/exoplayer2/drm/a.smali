###### Class com.google.android.exoplayer2.drm.a (com.google.android.exoplayer2.drm.a)
.class public final Lcom/google/android/exoplayer2/drm/a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/google/android/exoplayer2/drm/c;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/drm/DrmInitData$SchemeData;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lcom/google/android/exoplayer2/drm/h;

.field public final c:Lcom/google/android/exoplayer2/drm/a$a;

.field public final d:Lcom/google/android/exoplayer2/drm/a$b;

.field public final e:Z

.field public final f:Z

.field public final g:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final h:Ld7/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ld7/f<",
            "Lcom/google/android/exoplayer2/drm/d$a;",
            ">;"
        }
    .end annotation
.end field

.field public final i:Lc7/w;

.field public final j:Lcom/google/android/exoplayer2/drm/l;

.field public final k:Ljava/util/UUID;

.field public final l:Lcom/google/android/exoplayer2/drm/a$e;

.field public m:I

.field public n:I

.field public o:Landroid/os/HandlerThread;

.field public p:Lcom/google/android/exoplayer2/drm/a$c;

.field public q:Lh5/i;

.field public r:Lcom/google/android/exoplayer2/drm/c$a;

.field public s:[B

.field public t:[B

.field public u:Lcom/google/android/exoplayer2/drm/h$a;

.field public v:Lcom/google/android/exoplayer2/drm/h$b;


# direct methods
.method public constructor <init>(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h;Lcom/google/android/exoplayer2/drm/a$a;Lcom/google/android/exoplayer2/drm/a$b;Ljava/util/List;ZZ[BLjava/util/HashMap;Lcom/google/android/exoplayer2/drm/l;Landroid/os/Looper;Lc7/s;)V
    .registers 13

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->k:Ljava/util/UUID;

    iput-object p3, p0, Lcom/google/android/exoplayer2/drm/a;->c:Lcom/google/android/exoplayer2/drm/a$a;

    iput-object p4, p0, Lcom/google/android/exoplayer2/drm/a;->d:Lcom/google/android/exoplayer2/drm/a$b;

    iput-object p2, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    iput-boolean p6, p0, Lcom/google/android/exoplayer2/drm/a;->e:Z

    iput-boolean p7, p0, Lcom/google/android/exoplayer2/drm/a;->f:Z

    if-eqz p8, :cond_17

    iput-object p8, p0, Lcom/google/android/exoplayer2/drm/a;->t:[B

    const/4 p1, 0x0

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->a:Ljava/util/List;

    goto :goto_22

    :cond_17
    invoke-virtual {p5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p5, Ljava/util/List;

    invoke-static {p5}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->a:Ljava/util/List;

    :goto_22
    iput-object p9, p0, Lcom/google/android/exoplayer2/drm/a;->g:Ljava/util/HashMap;

    iput-object p10, p0, Lcom/google/android/exoplayer2/drm/a;->j:Lcom/google/android/exoplayer2/drm/l;

    new-instance p1, Ld7/f;

    invoke-direct {p1}, Ld7/f;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    iput-object p12, p0, Lcom/google/android/exoplayer2/drm/a;->i:Lc7/w;

    const/4 p1, 0x2

    iput p1, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    new-instance p1, Lcom/google/android/exoplayer2/drm/a$e;

    invoke-direct {p1, p0, p11}, Lcom/google/android/exoplayer2/drm/a$e;-><init>(Lcom/google/android/exoplayer2/drm/a;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->l:Lcom/google/android/exoplayer2/drm/a$e;

    return-void
.end method


# virtual methods
.method public final a(Lcom/google/android/exoplayer2/drm/d$a;)V
    .registers 9

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    const/4 v1, 0x0

    if-gez v0, :cond_1c

    const-string v0, "DefaultDrmSession"

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Session refcount<0: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    iput v1, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    :cond_1c
    const/4 v0, 0x1

    if-eqz p1, :cond_67

    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    iget-object v3, v2, Ld7/f;->a:Ljava/lang/Object;

    monitor-enter v3

    :try_start_24
    new-instance v4, Ljava/util/ArrayList;

    iget-object v5, v2, Ld7/f;->d:Ljava/util/List;

    invoke-direct {v4, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v4}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v4

    iput-object v4, v2, Ld7/f;->d:Ljava/util/List;

    iget-object v4, v2, Ld7/f;->b:Ljava/util/HashMap;

    invoke-virtual {v4, p1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Integer;

    if-nez v4, :cond_51

    new-instance v5, Ljava/util/HashSet;

    iget-object v6, v2, Ld7/f;->c:Ljava/util/Set;

    invoke-direct {v5, v6}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v5, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-static {v5}, Lj$/util/DesugarCollections;->unmodifiableSet(Ljava/util/Set;)Ljava/util/Set;

    move-result-object v5

    iput-object v5, v2, Ld7/f;->c:Ljava/util/Set;

    goto :goto_51

    :catchall_4f
    move-exception p1

    goto :goto_65

    :cond_51
    :goto_51
    iget-object v2, v2, Ld7/f;->b:Ljava/util/HashMap;

    if-eqz v4, :cond_5b

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    add-int/2addr v4, v0

    goto :goto_5c

    :cond_5b
    const/4 v4, 0x1

    :goto_5c
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v2, p1, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit v3

    goto :goto_67

    :goto_65
    monitor-exit v3
    :try_end_66
    .catchall {:try_start_24 .. :try_end_66} :catchall_4f

    throw p1

    :cond_67
    :goto_67
    iget v2, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    add-int/2addr v2, v0

    iput v2, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    if-ne v2, v0, :cond_9a

    iget p1, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 v2, 0x2

    if-ne p1, v2, :cond_74

    const/4 v1, 0x1

    :cond_74
    invoke-static {v1}, Ld7/a;->d(Z)V

    new-instance p1, Landroid/os/HandlerThread;

    const-string v1, "ExoPlayer:DrmRequestHandler"

    invoke-direct {p1, v1}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->o:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance p1, Lcom/google/android/exoplayer2/drm/a$c;

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/a;->o:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {p1, p0, v1}, Lcom/google/android/exoplayer2/drm/a$c;-><init>(Lcom/google/android/exoplayer2/drm/a;Landroid/os/Looper;)V

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->p:Lcom/google/android/exoplayer2/drm/a$c;

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/drm/a;->j()Z

    move-result p1

    if-eqz p1, :cond_af

    invoke-virtual {p0, v0}, Lcom/google/android/exoplayer2/drm/a;->f(Z)V

    goto :goto_af

    :cond_9a
    if-eqz p1, :cond_af

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/drm/a;->g()Z

    move-result v1

    if-eqz v1, :cond_af

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    invoke-virtual {v1, p1}, Ld7/f;->a(Lcom/google/android/exoplayer2/drm/d$a;)I

    move-result v1

    if-ne v1, v0, :cond_af

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    invoke-virtual {p1, v0}, Lcom/google/android/exoplayer2/drm/d$a;->c(I)V

    :cond_af
    :goto_af
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->d:Lcom/google/android/exoplayer2/drm/a$b;

    check-cast p1, Lcom/google/android/exoplayer2/drm/b$f;

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/b$f;->a:Lcom/google/android/exoplayer2/drm/b;

    iget-wide v0, p1, Lcom/google/android/exoplayer2/drm/b;->l:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-eqz v4, :cond_cd

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->o:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/b;->u:Landroid/os/Handler;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1, p0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    :cond_cd
    return-void
.end method

.method public final b(Lcom/google/android/exoplayer2/drm/d$a;)V
    .registers 15

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    if-gtz v0, :cond_c

    const-string p1, "DefaultDrmSession"

    const-string v0, "release called on fully released session"

    invoke-static {p1, v0}, Ld7/p;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_c
    const/4 v1, 0x1

    sub-int/2addr v0, v1

    iput v0, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    if-nez v0, :cond_47

    iput v2, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->l:Lcom/google/android/exoplayer2/drm/a$e;

    sget v4, Ld7/j0;->a:I

    invoke-virtual {v0, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v4, p0, Lcom/google/android/exoplayer2/drm/a;->p:Lcom/google/android/exoplayer2/drm/a$c;

    monitor-enter v4

    :try_start_20
    invoke-virtual {v4, v3}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iput-boolean v1, v4, Lcom/google/android/exoplayer2/drm/a$c;->a:Z
    :try_end_25
    .catchall {:try_start_20 .. :try_end_25} :catchall_43

    monitor-exit v4

    iput-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->p:Lcom/google/android/exoplayer2/drm/a$c;

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->o:Landroid/os/HandlerThread;

    invoke-virtual {v0}, Landroid/os/HandlerThread;->quit()Z

    iput-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->o:Landroid/os/HandlerThread;

    iput-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->q:Lh5/i;

    iput-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->r:Lcom/google/android/exoplayer2/drm/c$a;

    iput-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->u:Lcom/google/android/exoplayer2/drm/h$a;

    iput-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->v:Lcom/google/android/exoplayer2/drm/h$b;

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->s:[B

    if-eqz v0, :cond_47

    iget-object v4, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {v4, v0}, Lcom/google/android/exoplayer2/drm/h;->i([B)V

    iput-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->s:[B

    goto :goto_47

    :catchall_43
    move-exception v0

    move-object p1, v0

    :try_start_45
    monitor-exit v4
    :try_end_46
    .catchall {:try_start_45 .. :try_end_46} :catchall_43

    throw p1

    :cond_47
    :goto_47
    if-eqz p1, :cond_59

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    invoke-virtual {v0, p1}, Ld7/f;->b(Lcom/google/android/exoplayer2/drm/d$a;)V

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    invoke-virtual {v0, p1}, Ld7/f;->a(Lcom/google/android/exoplayer2/drm/d$a;)I

    move-result v0

    if-nez v0, :cond_59

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/d$a;->e()V

    :cond_59
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->d:Lcom/google/android/exoplayer2/drm/a$b;

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->n:I

    check-cast p1, Lcom/google/android/exoplayer2/drm/b$f;

    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/b$f;->a:Lcom/google/android/exoplayer2/drm/b;

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-ne v0, v1, :cond_8d

    iget v1, p1, Lcom/google/android/exoplayer2/drm/b;->p:I

    if-lez v1, :cond_8d

    iget-wide v6, p1, Lcom/google/android/exoplayer2/drm/b;->l:J

    cmp-long v1, v6, v4

    if-eqz v1, :cond_8d

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->o:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->u:Landroid/os/Handler;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Lcom/applovin/impl/a9;

    const/4 v2, 0x4

    invoke-direct {v1, p0, v2}, Lcom/applovin/impl/a9;-><init>(Ljava/lang/Object;I)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    iget-wide v4, p1, Lcom/google/android/exoplayer2/drm/b;->l:J

    add-long/2addr v2, v4

    invoke-virtual {v0, v1, p0, v2, v3}, Landroid/os/Handler;->postAtTime(Ljava/lang/Runnable;Ljava/lang/Object;J)Z

    goto :goto_fb

    :cond_8d
    if-nez v0, :cond_fb

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->m:Ljava/util/ArrayList;

    invoke-virtual {v0, p0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->r:Lcom/google/android/exoplayer2/drm/a;

    if-ne v0, p0, :cond_9a

    iput-object v3, p1, Lcom/google/android/exoplayer2/drm/b;->r:Lcom/google/android/exoplayer2/drm/a;

    :cond_9a
    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->s:Lcom/google/android/exoplayer2/drm/a;

    if-ne v0, p0, :cond_a0

    iput-object v3, p1, Lcom/google/android/exoplayer2/drm/b;->s:Lcom/google/android/exoplayer2/drm/a;

    :cond_a0
    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->i:Lcom/google/android/exoplayer2/drm/b$e;

    iget-object v1, v0, Lcom/google/android/exoplayer2/drm/b$e;->a:Ljava/util/HashSet;

    invoke-virtual {v1, p0}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v6, v0, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    if-ne v6, p0, :cond_e8

    iput-object v3, v0, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    invoke-virtual {v1}, Ljava/util/HashSet;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_e8

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/a;

    iput-object v1, v0, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v0, v1, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/h;->d()Lcom/google/android/exoplayer2/drm/h$b;

    move-result-object v11

    iput-object v11, v1, Lcom/google/android/exoplayer2/drm/a;->v:Lcom/google/android/exoplayer2/drm/h$b;

    iget-object v0, v1, Lcom/google/android/exoplayer2/drm/a;->p:Lcom/google/android/exoplayer2/drm/a$c;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Lcom/google/android/exoplayer2/drm/a$d;

    sget-object v1, Lg6/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v9

    const/4 v12, 0x1

    invoke-direct/range {v6 .. v12}, Lcom/google/android/exoplayer2/drm/a$d;-><init>(JJLjava/lang/Object;Z)V

    invoke-virtual {v0, v2, v6}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_e8
    iget-wide v0, p1, Lcom/google/android/exoplayer2/drm/b;->l:J

    cmp-long v2, v0, v4

    if-eqz v2, :cond_fb

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->u:Landroid/os/Handler;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0, p0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/b;->o:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->remove(Ljava/lang/Object;)Z

    :cond_fb
    :goto_fb
    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/b;->k()V

    return-void
.end method

.method public final c()Ljava/util/UUID;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->k:Ljava/util/UUID;

    return-object v0
.end method

.method public final d()Z
    .registers 2

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/drm/a;->e:Z

    return v0
.end method

.method public final e()Lh5/i;
    .registers 2

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->q:Lh5/i;

    return-object v0
.end method

.method public final f(Z)V
    .registers 11
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/RequiresNonNull;
        value = {
            "sessionId"
        }
    .end annotation

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/drm/a;->f:Z

    if-eqz v0, :cond_6

    goto/16 :goto_c2

    :cond_6
    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->s:[B

    sget v1, Ld7/j0;->a:I

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/a;->t:[B

    const/4 v2, 0x1

    if-nez v1, :cond_13

    invoke-virtual {p0, v2, p1, v0}, Lcom/google/android/exoplayer2/drm/a;->k(IZ[B)V

    return-void

    :cond_13
    iget v3, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 v4, 0x4

    if-eq v3, v4, :cond_23

    :try_start_18
    iget-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {v3, v0, v1}, Lcom/google/android/exoplayer2/drm/h;->f([B[B)V
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_18 .. :try_end_1d} :catch_1e

    goto :goto_23

    :catch_1e
    move-exception p1

    invoke-virtual {p0, p1, v2}, Lcom/google/android/exoplayer2/drm/a;->h(Ljava/lang/Exception;I)V

    return-void

    :cond_23
    :goto_23
    sget-object v1, Lc5/f;->d:Ljava/util/UUID;

    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/a;->k:Ljava/util/UUID;

    invoke-virtual {v1, v2}, Ljava/util/UUID;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_33

    const-wide v1, 0x7fffffffffffffffL

    goto :goto_8a

    :cond_33
    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/a;->s:[B

    const/4 v2, 0x0

    if-nez v1, :cond_3a

    move-object v1, v2

    goto :goto_40

    :cond_3a
    iget-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {v3, v1}, Lcom/google/android/exoplayer2/drm/h;->b([B)Ljava/util/Map;

    move-result-object v1

    :goto_40
    if-nez v1, :cond_43

    goto :goto_73

    :cond_43
    new-instance v2, Landroid/util/Pair;

    const-string v3, "LicenseDurationRemaining"

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    :try_start_4c
    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_59

    invoke-static {v3}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v7
    :try_end_58
    .catch Ljava/lang/NumberFormatException; {:try_start_4c .. :try_end_58} :catch_59

    goto :goto_5a

    :catch_59
    :cond_59
    move-wide v7, v5

    :goto_5a
    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v3

    const-string v7, "PlaybackDurationRemaining"

    :try_start_60
    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_6c

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v5
    :try_end_6c
    .catch Ljava/lang/NumberFormatException; {:try_start_60 .. :try_end_6c} :catch_6c

    :catch_6c
    :cond_6c
    invoke-static {v5, v6}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_73
    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v5

    iget-object v1, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Long;

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    invoke-static {v5, v6, v1, v2}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    :goto_8a
    const-wide/16 v5, 0x3c

    const/4 v3, 0x2

    cmp-long v7, v1, v5

    if-gtz v7, :cond_95

    invoke-virtual {p0, v3, p1, v0}, Lcom/google/android/exoplayer2/drm/a;->k(IZ[B)V

    return-void

    :cond_95
    const-wide/16 v5, 0x0

    cmp-long p1, v1, v5

    if-gtz p1, :cond_a4

    new-instance p1, Lh5/l;

    invoke-direct {p1}, Ljava/lang/Exception;-><init>()V

    invoke-virtual {p0, p1, v3}, Lcom/google/android/exoplayer2/drm/a;->h(Ljava/lang/Exception;I)V

    return-void

    :cond_a4
    iput v4, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    iget-object v0, p1, Ld7/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_ab
    iget-object p1, p1, Ld7/f;->c:Ljava/util/Set;

    monitor-exit v0
    :try_end_ae
    .catchall {:try_start_ab .. :try_end_ae} :catchall_c3

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_b2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c2

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/drm/d$a;->b()V

    goto :goto_b2

    :cond_c2
    :goto_c2
    return-void

    :catchall_c3
    move-exception p1

    :try_start_c4
    monitor-exit v0
    :try_end_c5
    .catchall {:try_start_c4 .. :try_end_c5} :catchall_c3

    throw p1
.end method

.method public final g()Z
    .registers 3
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "sessionId"
        }
        result = true
    .end annotation

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 v1, 0x3

    if-eq v0, v1, :cond_b

    const/4 v1, 0x4

    if-ne v0, v1, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    return v0

    :cond_b
    :goto_b
    const/4 v0, 0x1

    return v0
.end method

.method public final getError()Lcom/google/android/exoplayer2/drm/c$a;
    .registers 3

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_8

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->r:Lcom/google/android/exoplayer2/drm/c$a;

    return-object v0

    :cond_8
    const/4 v0, 0x0

    return-object v0
.end method

.method public final getState()I
    .registers 2

    iget v0, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    return v0
.end method

.method public final h(Ljava/lang/Exception;I)V
    .registers 10

    new-instance v0, Lcom/google/android/exoplayer2/drm/c$a;

    sget v1, Ld7/j0;->a:I

    const/16 v2, 0x15

    const/4 v3, 0x1

    if-lt v1, v2, :cond_14

    invoke-static {p1}, Lh5/g;->a(Ljava/lang/Throwable;)Z

    move-result v2

    if-eqz v2, :cond_14

    invoke-static {p1}, Lh5/g;->b(Ljava/lang/Throwable;)I

    move-result p2

    goto :goto_5f

    :cond_14
    const/16 v2, 0x17

    const/16 v4, 0x1776

    if-lt v1, v2, :cond_23

    invoke-static {p1}, Lh5/h;->a(Ljava/lang/Throwable;)Z

    move-result v2

    if-eqz v2, :cond_23

    :goto_20
    const/16 p2, 0x1776

    goto :goto_5f

    :cond_23
    const/16 v2, 0x1772

    const/16 v5, 0x12

    if-lt v1, v5, :cond_32

    invoke-static {p1}, Lh5/f;->b(Ljava/lang/Throwable;)Z

    move-result v6

    if-eqz v6, :cond_32

    :goto_2f
    const/16 p2, 0x1772

    goto :goto_5f

    :cond_32
    if-lt v1, v5, :cond_3d

    invoke-static {p1}, Lh5/f;->a(Ljava/lang/Throwable;)Z

    move-result v1

    if-eqz v1, :cond_3d

    const/16 p2, 0x1777

    goto :goto_5f

    :cond_3d
    instance-of v1, p1, Lh5/n;

    if-eqz v1, :cond_44

    const/16 p2, 0x1771

    goto :goto_5f

    :cond_44
    instance-of v1, p1, Lcom/google/android/exoplayer2/drm/b$c;

    if-eqz v1, :cond_4b

    const/16 p2, 0x1773

    goto :goto_5f

    :cond_4b
    instance-of v1, p1, Lh5/l;

    if-eqz v1, :cond_52

    const/16 p2, 0x1778

    goto :goto_5f

    :cond_52
    if-ne p2, v3, :cond_55

    goto :goto_20

    :cond_55
    const/4 v1, 0x2

    if-ne p2, v1, :cond_5b

    const/16 p2, 0x1774

    goto :goto_5f

    :cond_5b
    const/4 v1, 0x3

    if-ne p2, v1, :cond_92

    goto :goto_2f

    :goto_5f
    invoke-direct {v0, p1, p2}, Lcom/google/android/exoplayer2/drm/c$a;-><init>(Ljava/lang/Exception;I)V

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->r:Lcom/google/android/exoplayer2/drm/c$a;

    const-string p2, "DefaultDrmSession"

    const-string v0, "DRM session error"

    invoke-static {p2, v0, p1}, Ld7/p;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    iget-object p2, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    iget-object v0, p2, Ld7/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_70
    iget-object p2, p2, Ld7/f;->c:Ljava/util/Set;

    monitor-exit v0
    :try_end_73
    .catchall {:try_start_70 .. :try_end_73} :catchall_8f

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :goto_77
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_87

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {v0, p1}, Lcom/google/android/exoplayer2/drm/d$a;->d(Ljava/lang/Exception;)V

    goto :goto_77

    :cond_87
    iget p1, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 p2, 0x4

    if-eq p1, p2, :cond_8e

    iput v3, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    :cond_8e
    return-void

    :catchall_8f
    move-exception p1

    :try_start_90
    monitor-exit v0
    :try_end_91
    .catchall {:try_start_90 .. :try_end_91} :catchall_8f

    throw p1

    :cond_92
    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-direct {p1}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw p1
.end method

.method public final i(Ljava/lang/Exception;Z)V
    .registers 10

    instance-of v0, p1, Landroid/media/NotProvisionedException;

    if-eqz v0, :cond_3f

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->c:Lcom/google/android/exoplayer2/drm/a$a;

    check-cast p1, Lcom/google/android/exoplayer2/drm/b$e;

    iget-object p2, p1, Lcom/google/android/exoplayer2/drm/b$e;->a:Ljava/util/HashSet;

    invoke-virtual {p2, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object p2, p1, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    if-eqz p2, :cond_12

    return-void

    :cond_12
    iput-object p0, p1, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {p1}, Lcom/google/android/exoplayer2/drm/h;->d()Lcom/google/android/exoplayer2/drm/h$b;

    move-result-object v5

    iput-object v5, p0, Lcom/google/android/exoplayer2/drm/a;->v:Lcom/google/android/exoplayer2/drm/h$b;

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->p:Lcom/google/android/exoplayer2/drm/a$c;

    sget p2, Ld7/j0;->a:I

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v0, Lcom/google/android/exoplayer2/drm/a$d;

    sget-object p2, Lg6/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v1

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v3

    const/4 v6, 0x1

    invoke-direct/range {v0 .. v6}, Lcom/google/android/exoplayer2/drm/a$d;-><init>(JJLjava/lang/Object;Z)V

    const/4 p2, 0x0

    invoke-virtual {p1, p2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :cond_3f
    if-eqz p2, :cond_43

    const/4 p2, 0x1

    goto :goto_44

    :cond_43
    const/4 p2, 0x2

    :goto_44
    invoke-virtual {p0, p1, p2}, Lcom/google/android/exoplayer2/drm/a;->h(Ljava/lang/Exception;I)V

    return-void
.end method

.method public final j()Z
    .registers 11
    .annotation runtime Lorg/checkerframework/checker/nullness/qual/EnsuresNonNullIf;
        expression = {
            "sessionId"
        }
        result = true
    .end annotation

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/drm/a;->g()Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    return v1

    :cond_8
    const/4 v2, 0x0

    :try_start_9
    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/h;->e()[B

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->s:[B

    iget-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {v3, v0}, Lcom/google/android/exoplayer2/drm/h;->c([B)Lh5/i;

    move-result-object v0

    iput-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->q:Lh5/i;

    const/4 v0, 0x3

    iput v0, p0, Lcom/google/android/exoplayer2/drm/a;->m:I

    iget-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    iget-object v4, v3, Ld7/f;->a:Ljava/lang/Object;

    monitor-enter v4
    :try_end_21
    .catch Landroid/media/NotProvisionedException; {:try_start_9 .. :try_end_21} :catch_40
    .catch Ljava/lang/Exception; {:try_start_9 .. :try_end_21} :catch_3e

    :try_start_21
    iget-object v3, v3, Ld7/f;->c:Ljava/util/Set;

    monitor-exit v4
    :try_end_24
    .catchall {:try_start_21 .. :try_end_24} :catchall_42

    :try_start_24
    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_38

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {v4, v0}, Lcom/google/android/exoplayer2/drm/d$a;->c(I)V

    goto :goto_28

    :cond_38
    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->s:[B

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_3d
    .catch Landroid/media/NotProvisionedException; {:try_start_24 .. :try_end_3d} :catch_40
    .catch Ljava/lang/Exception; {:try_start_24 .. :try_end_3d} :catch_3e

    return v1

    :catch_3e
    move-exception v0

    goto :goto_45

    :catch_40
    nop

    goto :goto_49

    :catchall_42
    move-exception v0

    :try_start_43
    monitor-exit v4
    :try_end_44
    .catchall {:try_start_43 .. :try_end_44} :catchall_42

    :try_start_44
    throw v0
    :try_end_45
    .catch Landroid/media/NotProvisionedException; {:try_start_44 .. :try_end_45} :catch_40
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_45} :catch_3e

    :goto_45
    invoke-virtual {p0, v0, v1}, Lcom/google/android/exoplayer2/drm/a;->h(Ljava/lang/Exception;I)V

    goto :goto_82

    :goto_49
    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->c:Lcom/google/android/exoplayer2/drm/a$a;

    check-cast v0, Lcom/google/android/exoplayer2/drm/b$e;

    iget-object v1, v0, Lcom/google/android/exoplayer2/drm/b$e;->a:Ljava/util/HashSet;

    invoke-virtual {v1, p0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v1, v0, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    if-eqz v1, :cond_57

    goto :goto_82

    :cond_57
    iput-object p0, v0, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    invoke-interface {v0}, Lcom/google/android/exoplayer2/drm/h;->d()Lcom/google/android/exoplayer2/drm/h$b;

    move-result-object v8

    iput-object v8, p0, Lcom/google/android/exoplayer2/drm/a;->v:Lcom/google/android/exoplayer2/drm/h$b;

    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->p:Lcom/google/android/exoplayer2/drm/a$c;

    sget v1, Ld7/j0;->a:I

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lcom/google/android/exoplayer2/drm/a$d;

    sget-object v1, Lg6/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {v1}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v4

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v6

    const/4 v9, 0x1

    invoke-direct/range {v3 .. v9}, Lcom/google/android/exoplayer2/drm/a$d;-><init>(JJLjava/lang/Object;Z)V

    invoke-virtual {v0, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :goto_82
    return v2
.end method

.method public final k(IZ[B)V
    .registers 15

    const/4 v1, 0x1

    :try_start_1
    iget-object v0, p0, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/a;->a:Ljava/util/List;

    iget-object v3, p0, Lcom/google/android/exoplayer2/drm/a;->g:Ljava/util/HashMap;

    invoke-interface {v0, p3, v2, p1, v3}, Lcom/google/android/exoplayer2/drm/h;->k([BLjava/util/List;ILjava/util/HashMap;)Lcom/google/android/exoplayer2/drm/h$a;

    move-result-object v9

    iput-object v9, p0, Lcom/google/android/exoplayer2/drm/a;->u:Lcom/google/android/exoplayer2/drm/h$a;

    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a;->p:Lcom/google/android/exoplayer2/drm/a$c;

    sget p3, Ld7/j0;->a:I

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Lcom/google/android/exoplayer2/drm/a$d;

    sget-object p3, Lg6/k;->a:Ljava/util/concurrent/atomic/AtomicLong;

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicLong;->getAndIncrement()J

    move-result-wide v5

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    move v10, p2

    invoke-direct/range {v4 .. v10}, Lcom/google/android/exoplayer2/drm/a$d;-><init>(JJLjava/lang/Object;Z)V

    invoke-virtual {p1, v1, v4}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V
    :try_end_2e
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_2e} :catch_2f

    return-void

    :catch_2f
    move-exception v0

    move-object p1, v0

    invoke-virtual {p0, p1, v1}, Lcom/google/android/exoplayer2/drm/a;->i(Ljava/lang/Exception;Z)V

    return-void
.end method

###### Class com.google.android.exoplayer2.drm.a.InterfaceC0082a (com.google.android.exoplayer2.drm.a$a)
.class public interface abstract Lcom/google/android/exoplayer2/drm/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation

###### Class com.google.android.exoplayer2.drm.a.b (com.google.android.exoplayer2.drm.a$b)
.class public interface abstract Lcom/google/android/exoplayer2/drm/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

###### Class com.google.android.exoplayer2.drm.a.c (com.google.android.exoplayer2.drm.a$c)
.class public final Lcom/google/android/exoplayer2/drm/a$c;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/exoplayer2/drm/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation


# instance fields
.field public a:Z

.field public final synthetic b:Lcom/google/android/exoplayer2/drm/a;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/a;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a$c;->b:Lcom/google/android/exoplayer2/drm/a;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Message;Lh5/m;)Z
    .registers 9

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/a$d;

    iget-boolean v1, v0, Lcom/google/android/exoplayer2/drm/a$d;->b:Z

    const/4 v2, 0x0

    if-nez v1, :cond_a

    goto :goto_6f

    :cond_a
    iget v1, v0, Lcom/google/android/exoplayer2/drm/a$d;->d:I

    const/4 v3, 0x1

    add-int/2addr v1, v3

    iput v1, v0, Lcom/google/android/exoplayer2/drm/a$d;->d:I

    iget-object v4, p0, Lcom/google/android/exoplayer2/drm/a$c;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v4, v4, Lcom/google/android/exoplayer2/drm/a;->i:Lc7/w;

    check-cast v4, Lc7/s;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v4, 0x3

    if-le v1, v4, :cond_1d

    goto :goto_6f

    :cond_1d
    new-instance v1, Lg6/k;

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v1

    instance-of v1, v1, Ljava/io/IOException;

    if-eqz v1, :cond_34

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    check-cast p2, Ljava/io/IOException;

    goto :goto_3e

    :cond_34
    new-instance v1, Lcom/google/android/exoplayer2/drm/a$f;

    invoke-virtual {p2}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p2

    invoke-direct {v1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/Throwable;)V

    move-object p2, v1

    :goto_3e
    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/a$c;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/a;->i:Lc7/w;

    iget v0, v0, Lcom/google/android/exoplayer2/drm/a$d;->d:I

    check-cast v1, Lc7/s;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    instance-of v1, p2, Lc5/c1;

    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    if-nez v1, :cond_6a

    instance-of v1, p2, Ljava/io/FileNotFoundException;

    if-nez v1, :cond_6a

    instance-of v1, p2, Lc7/u$a;

    if-nez v1, :cond_6a

    instance-of p2, p2, Lc7/x$g;

    if-eqz p2, :cond_5f

    goto :goto_6a

    :cond_5f
    sub-int/2addr v0, v3

    mul-int/lit16 v0, v0, 0x3e8

    const/16 p2, 0x1388

    invoke-static {v0, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    int-to-long v0, p2

    goto :goto_6b

    :cond_6a
    :goto_6a
    move-wide v0, v4

    :goto_6b
    cmp-long p2, v0, v4

    if-nez p2, :cond_70

    :goto_6f
    return v2

    :cond_70
    monitor-enter p0

    :try_start_71
    iget-boolean p2, p0, Lcom/google/android/exoplayer2/drm/a$c;->a:Z

    if-nez p2, :cond_80

    invoke-static {p1}, Landroid/os/Message;->obtain(Landroid/os/Message;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p0, p1, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    monitor-exit p0

    return v3

    :catchall_7e
    move-exception p1

    goto :goto_82

    :cond_80
    monitor-exit p0

    return v2

    :goto_82
    monitor-exit p0
    :try_end_83
    .catchall {:try_start_71 .. :try_end_83} :catchall_7e

    throw p1
.end method

.method public final handleMessage(Landroid/os/Message;)V
    .registers 7

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/exoplayer2/drm/a$d;

    :try_start_4
    iget v1, p1, Landroid/os/Message;->what:I

    if-eqz v1, :cond_24

    const/4 v2, 0x1

    if-ne v1, v2, :cond_1e

    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/a$c;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/drm/a;->j:Lcom/google/android/exoplayer2/drm/l;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/a;->k:Ljava/util/UUID;

    iget-object v3, v0, Lcom/google/android/exoplayer2/drm/a$d;->c:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/exoplayer2/drm/h$a;

    invoke-interface {v2, v1, v3}, Lcom/google/android/exoplayer2/drm/l;->b(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$a;)[B

    move-result-object v1

    goto :goto_42

    :catch_1a
    move-exception v1

    goto :goto_33

    :catch_1c
    move-exception v1

    goto :goto_3b

    :cond_1e
    new-instance v1, Ljava/lang/RuntimeException;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1

    :cond_24
    iget-object v1, p0, Lcom/google/android/exoplayer2/drm/a$c;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v2, v1, Lcom/google/android/exoplayer2/drm/a;->j:Lcom/google/android/exoplayer2/drm/l;

    iget-object v1, v1, Lcom/google/android/exoplayer2/drm/a;->k:Ljava/util/UUID;

    iget-object v3, v0, Lcom/google/android/exoplayer2/drm/a$d;->c:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/exoplayer2/drm/h$b;

    invoke-interface {v2, v1, v3}, Lcom/google/android/exoplayer2/drm/l;->a(Ljava/util/UUID;Lcom/google/android/exoplayer2/drm/h$b;)[B

    move-result-object v1
    :try_end_32
    .catch Lh5/m; {:try_start_4 .. :try_end_32} :catch_1c
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_32} :catch_1a

    goto :goto_42

    :goto_33
    const-string v2, "DefaultDrmSession"

    const-string v3, "Key/provisioning request produced an unexpected exception. Not retrying."

    invoke-static {v1, v2, v3}, Ld7/p;->e(Ljava/lang/Exception;Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_42

    :goto_3b
    invoke-virtual {p0, p1, v1}, Lcom/google/android/exoplayer2/drm/a$c;->a(Landroid/os/Message;Lh5/m;)Z

    move-result v2

    if-eqz v2, :cond_42

    goto :goto_67

    :cond_42
    :goto_42
    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/a$c;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v2, v2, Lcom/google/android/exoplayer2/drm/a;->i:Lc7/w;

    iget-wide v3, v0, Lcom/google/android/exoplayer2/drm/a$d;->a:J

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    monitor-enter p0

    :try_start_4c
    iget-boolean v2, p0, Lcom/google/android/exoplayer2/drm/a$c;->a:Z

    if-nez v2, :cond_66

    iget-object v2, p0, Lcom/google/android/exoplayer2/drm/a$c;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object v2, v2, Lcom/google/android/exoplayer2/drm/a;->l:Lcom/google/android/exoplayer2/drm/a$e;

    iget p1, p1, Landroid/os/Message;->what:I

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/a$d;->c:Ljava/lang/Object;

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    invoke-virtual {v2, p1, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_66

    :catchall_64
    move-exception p1

    goto :goto_68

    :cond_66
    :goto_66
    monitor-exit p0

    :goto_67
    return-void

    :goto_68
    monitor-exit p0
    :try_end_69
    .catchall {:try_start_4c .. :try_end_69} :catchall_64

    throw p1
.end method

###### Class com.google.android.exoplayer2.drm.a.d (com.google.android.exoplayer2.drm.a$d)
.class public final Lcom/google/android/exoplayer2/drm/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:J

.field public final b:Z

.field public final c:Ljava/lang/Object;

.field public d:I


# direct methods
.method public constructor <init>(JJLjava/lang/Object;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lcom/google/android/exoplayer2/drm/a$d;->a:J

    iput-boolean p6, p0, Lcom/google/android/exoplayer2/drm/a$d;->b:Z

    iput-object p5, p0, Lcom/google/android/exoplayer2/drm/a$d;->c:Ljava/lang/Object;

    return-void
.end method

###### Class com.google.android.exoplayer2.drm.a.e (com.google.android.exoplayer2.drm.a$e)
.class public final Lcom/google/android/exoplayer2/drm/a$e;
.super Landroid/os/Handler;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/google/android/exoplayer2/drm/a;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation


# instance fields
.field public final synthetic a:Lcom/google/android/exoplayer2/drm/a;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/drm/a;Landroid/os/Looper;)V
    .registers 3

    iput-object p1, p0, Lcom/google/android/exoplayer2/drm/a$e;->a:Lcom/google/android/exoplayer2/drm/a;

    invoke-direct {p0, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    return-void
.end method


# virtual methods
.method public final handleMessage(Landroid/os/Message;)V
    .registers 9

    iget-object v0, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast v0, Landroid/util/Pair;

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    iget p1, p1, Landroid/os/Message;->what:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz p1, :cond_72

    if-eq p1, v4, :cond_13

    goto/16 :goto_c8

    :cond_13
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a$e;->a:Lcom/google/android/exoplayer2/drm/a;

    iget-object v5, p1, Lcom/google/android/exoplayer2/drm/a;->u:Lcom/google/android/exoplayer2/drm/h$a;

    if-ne v1, v5, :cond_c8

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/a;->g()Z

    move-result v1

    if-nez v1, :cond_21

    goto/16 :goto_c8

    :cond_21
    iput-object v3, p1, Lcom/google/android/exoplayer2/drm/a;->u:Lcom/google/android/exoplayer2/drm/h$a;

    instance-of v1, v0, Ljava/lang/Exception;

    if-eqz v1, :cond_2e

    check-cast v0, Ljava/lang/Exception;

    invoke-virtual {p1, v0, v2}, Lcom/google/android/exoplayer2/drm/a;->i(Ljava/lang/Exception;Z)V

    goto/16 :goto_c8

    :cond_2e
    :try_start_2e
    check-cast v0, [B

    iget-object v1, p1, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    iget-object v2, p1, Lcom/google/android/exoplayer2/drm/a;->s:[B

    invoke-interface {v1, v2, v0}, Lcom/google/android/exoplayer2/drm/h;->j([B[B)[B

    move-result-object v0

    iget-object v1, p1, Lcom/google/android/exoplayer2/drm/a;->t:[B

    if-eqz v1, :cond_46

    if-eqz v0, :cond_46

    array-length v1, v0

    if-eqz v1, :cond_46

    iput-object v0, p1, Lcom/google/android/exoplayer2/drm/a;->t:[B

    goto :goto_46

    :catch_44
    move-exception v0

    goto :goto_6e

    :cond_46
    :goto_46
    const/4 v0, 0x4

    iput v0, p1, Lcom/google/android/exoplayer2/drm/a;->m:I

    new-instance v0, La0/a;

    const/4 v1, 0x6

    invoke-direct {v0, v1}, La0/a;-><init>(I)V

    iget-object v0, p1, Lcom/google/android/exoplayer2/drm/a;->h:Ld7/f;

    iget-object v1, v0, Ld7/f;->a:Ljava/lang/Object;

    monitor-enter v1
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_2e .. :try_end_54} :catch_44

    :try_start_54
    iget-object v0, v0, Ld7/f;->c:Ljava/util/Set;

    monitor-exit v1
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_6b

    :try_start_57
    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_5b
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_c8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {v1}, Lcom/google/android/exoplayer2/drm/d$a;->a()V
    :try_end_6a
    .catch Ljava/lang/Exception; {:try_start_57 .. :try_end_6a} :catch_44

    goto :goto_5b

    :catchall_6b
    move-exception v0

    :try_start_6c
    monitor-exit v1
    :try_end_6d
    .catchall {:try_start_6c .. :try_end_6d} :catchall_6b

    :try_start_6d
    throw v0
    :try_end_6e
    .catch Ljava/lang/Exception; {:try_start_6d .. :try_end_6e} :catch_44

    :goto_6e
    invoke-virtual {p1, v0, v4}, Lcom/google/android/exoplayer2/drm/a;->i(Ljava/lang/Exception;Z)V

    goto :goto_c8

    :cond_72
    iget-object p1, p0, Lcom/google/android/exoplayer2/drm/a$e;->a:Lcom/google/android/exoplayer2/drm/a;

    iget-object v5, p1, Lcom/google/android/exoplayer2/drm/a;->c:Lcom/google/android/exoplayer2/drm/a$a;

    iget-object v6, p1, Lcom/google/android/exoplayer2/drm/a;->v:Lcom/google/android/exoplayer2/drm/h$b;

    if-ne v1, v6, :cond_c8

    iget v1, p1, Lcom/google/android/exoplayer2/drm/a;->m:I

    const/4 v6, 0x2

    if-eq v1, v6, :cond_86

    invoke-virtual {p1}, Lcom/google/android/exoplayer2/drm/a;->g()Z

    move-result v1

    if-nez v1, :cond_86

    goto :goto_c8

    :cond_86
    iput-object v3, p1, Lcom/google/android/exoplayer2/drm/a;->v:Lcom/google/android/exoplayer2/drm/h$b;

    instance-of v1, v0, Ljava/lang/Exception;

    if-eqz v1, :cond_94

    check-cast v0, Ljava/lang/Exception;

    check-cast v5, Lcom/google/android/exoplayer2/drm/b$e;

    invoke-virtual {v5, v0, v2}, Lcom/google/android/exoplayer2/drm/b$e;->a(Ljava/lang/Exception;Z)V

    goto :goto_c8

    :cond_94
    :try_start_94
    iget-object p1, p1, Lcom/google/android/exoplayer2/drm/a;->b:Lcom/google/android/exoplayer2/drm/h;

    check-cast v0, [B

    invoke-interface {p1, v0}, Lcom/google/android/exoplayer2/drm/h;->g([B)V
    :try_end_9b
    .catch Ljava/lang/Exception; {:try_start_94 .. :try_end_9b} :catch_c2

    check-cast v5, Lcom/google/android/exoplayer2/drm/b$e;

    iput-object v3, v5, Lcom/google/android/exoplayer2/drm/b$e;->b:Lcom/google/android/exoplayer2/drm/a;

    iget-object p1, v5, Lcom/google/android/exoplayer2/drm/b$e;->a:Ljava/util/HashSet;

    invoke-static {p1}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v0

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    invoke-virtual {v0, v2}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object p1

    :cond_ac
    :goto_ac
    invoke-virtual {p1}, Lq9/a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c8

    invoke-virtual {p1}, Lq9/a;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/drm/a;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/drm/a;->j()Z

    move-result v1

    if-eqz v1, :cond_ac

    invoke-virtual {v0, v4}, Lcom/google/android/exoplayer2/drm/a;->f(Z)V

    goto :goto_ac

    :catch_c2
    move-exception p1

    check-cast v5, Lcom/google/android/exoplayer2/drm/b$e;

    invoke-virtual {v5, p1, v4}, Lcom/google/android/exoplayer2/drm/b$e;->a(Ljava/lang/Exception;Z)V

    :cond_c8
    :goto_c8
    return-void
.end method

###### Class com.google.android.exoplayer2.drm.a.f (com.google.android.exoplayer2.drm.a$f)
.class public final Lcom/google/android/exoplayer2/drm/a$f;
.super Ljava/io/IOException;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation
