###### Class u4.i (u4.i)
.class public final Lu4/i;
.super Lc4/e0;

# interfaces
.implements Landroid/os/Handler$Callback;


# static fields
.field public static final s:Ljava/util/ArrayList;


# instance fields
.field public final h:Landroid/os/Handler;

.field public final i:Lu4/h;

.field public final j:Lc4/a0;

.field public final k:[Lu4/f;

.field public l:I

.field public m:Z

.field public n:Lu4/d;

.field public o:Lu4/d;

.field public p:Lu4/g;

.field public q:Landroid/os/HandlerThread;

.field public r:I


# direct methods
.method static constructor <clinit>()V
    .registers 4

    const-class v0, Lu4/f;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sput-object v1, Lu4/i;->s:Ljava/util/ArrayList;

    :try_start_9
    const-class v2, Lz4/d;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_12
    .catch Ljava/lang/ClassNotFoundException; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v1, Lu4/i;->s:Ljava/util/ArrayList;

    const-class v2, Lx4/c;

    sget-object v3, Lx4/c;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_1f
    .catch Ljava/lang/ClassNotFoundException; {:try_start_12 .. :try_end_1f} :catch_1f

    :catch_1f
    :try_start_1f
    sget-object v1, Lu4/i;->s:Ljava/util/ArrayList;

    const-class v2, Lz4/a;

    sget v3, Lz4/a;->c:I

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_2c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_1f .. :try_end_2c} :catch_2c

    :catch_2c
    :try_start_2c
    sget-object v1, Lu4/i;->s:Ljava/util/ArrayList;

    const-class v2, Lw4/a;

    sget-object v3, Lw4/a;->b:Ljava/util/regex/Pattern;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_39
    .catch Ljava/lang/ClassNotFoundException; {:try_start_2c .. :try_end_39} :catch_39

    :catch_39
    :try_start_39
    sget-object v1, Lu4/i;->s:Ljava/util/ArrayList;

    const-class v2, Ly4/a;

    invoke-virtual {v2, v0}, Ljava/lang/Class;->asSubclass(Ljava/lang/Class;)Ljava/lang/Class;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_44
    .catch Ljava/lang/ClassNotFoundException; {:try_start_39 .. :try_end_44} :catch_44

    :catch_44
    return-void
.end method

.method public varargs constructor <init>(Lc4/d0;Lu4/h;Landroid/os/Looper;[Lu4/f;)V
    .registers 7

    const/4 v0, 0x1

    new-array v0, v0, [Lc4/d0;

    const/4 v1, 0x0

    aput-object p1, v0, v1

    const-string p1, "Unexpected error creating default parser"

    invoke-direct {p0, v0}, Lc4/e0;-><init>([Lc4/d0;)V

    iput-object p2, p0, Lu4/i;->i:Lu4/h;

    if-nez p3, :cond_11

    const/4 p2, 0x0

    goto :goto_16

    :cond_11
    new-instance p2, Landroid/os/Handler;

    invoke-direct {p2, p3, p0}, Landroid/os/Handler;-><init>(Landroid/os/Looper;Landroid/os/Handler$Callback;)V

    :goto_16
    iput-object p2, p0, Lu4/i;->h:Landroid/os/Handler;

    array-length p2, p4

    if-nez p2, :cond_46

    sget-object p2, Lu4/i;->s:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p3

    new-array p4, p3, [Lu4/f;

    :goto_23
    if-ge v1, p3, :cond_46

    :try_start_25
    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Class;

    invoke-virtual {v0}, Ljava/lang/Class;->newInstance()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lu4/f;

    aput-object v0, p4, v1
    :try_end_33
    .catch Ljava/lang/InstantiationException; {:try_start_25 .. :try_end_33} :catch_38
    .catch Ljava/lang/IllegalAccessException; {:try_start_25 .. :try_end_33} :catch_36

    add-int/lit8 v1, v1, 0x1

    goto :goto_23

    :catch_36
    move-exception p2

    goto :goto_3a

    :catch_38
    move-exception p2

    goto :goto_40

    :goto_3a
    new-instance p3, Ljava/lang/IllegalStateException;

    invoke-direct {p3, p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :goto_40
    new-instance p3, Ljava/lang/IllegalStateException;

    invoke-direct {p3, p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw p3

    :cond_46
    iput-object p4, p0, Lu4/i;->k:[Lu4/f;

    new-instance p1, Lc4/a0;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lu4/i;->j:Lc4/a0;

    return-void
.end method


# virtual methods
.method public final c()J
    .registers 3

    const-wide/16 v0, -0x3

    return-wide v0
.end method

.method public final h()Z
    .registers 6

    iget-boolean v0, p0, Lu4/i;->m:Z

    if-eqz v0, :cond_17

    iget-object v0, p0, Lu4/i;->n:Lu4/d;

    if-eqz v0, :cond_15

    invoke-virtual {p0}, Lu4/i;->t()J

    move-result-wide v0

    const-wide v2, 0x7fffffffffffffffL

    cmp-long v4, v0, v2

    if-nez v4, :cond_17

    :cond_15
    const/4 v0, 0x1

    return v0

    :cond_17
    const/4 v0, 0x0

    return v0
.end method

.method public final handleMessage(Landroid/os/Message;)Z
    .registers 3

    iget v0, p1, Landroid/os/Message;->what:I

    if-eqz v0, :cond_6

    const/4 p1, 0x0

    return p1

    :cond_6
    iget-object p1, p1, Landroid/os/Message;->obj:Ljava/lang/Object;

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lu4/i;->i:Lu4/h;

    invoke-interface {v0, p1}, Lu4/h;->e(Ljava/util/List;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final i()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final k()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    const/4 v0, 0x0

    iput-object v0, p0, Lu4/i;->n:Lu4/d;

    iput-object v0, p0, Lu4/i;->o:Lu4/d;

    iget-object v1, p0, Lu4/i;->q:Landroid/os/HandlerThread;

    invoke-virtual {v1}, Landroid/os/HandlerThread;->quit()Z

    iput-object v0, p0, Lu4/i;->q:Landroid/os/HandlerThread;

    iput-object v0, p0, Lu4/i;->p:Lu4/g;

    sget-object v0, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-object v1, p0, Lu4/i;->h:Landroid/os/Handler;

    if-eqz v1, :cond_1d

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    goto :goto_22

    :cond_1d
    iget-object v1, p0, Lu4/i;->i:Lu4/h;

    invoke-interface {v1, v0}, Lu4/h;->e(Ljava/util/List;)V

    :goto_22
    invoke-super {p0}, Lc4/e0;->k()V

    return-void
.end method

.method public final l(IJZ)V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    invoke-super {p0, p1, p2, p3, p4}, Lc4/e0;->l(IJZ)V

    invoke-virtual {p0, p1}, Lc4/e0;->e(I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p1

    const/4 p2, 0x0

    :goto_8
    iget-object p3, p0, Lu4/i;->k:[Lu4/f;

    array-length p4, p3

    if-ge p2, p4, :cond_1b

    aget-object p4, p3, p2

    iget-object v0, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-interface {p4, v0}, Lu4/f;->a(Ljava/lang/String;)Z

    move-result p4

    if-eqz p4, :cond_18

    goto :goto_1c

    :cond_18
    add-int/lit8 p2, p2, 0x1

    goto :goto_8

    :cond_1b
    const/4 p2, -0x1

    :goto_1c
    iput p2, p0, Lu4/i;->l:I

    new-instance p1, Landroid/os/HandlerThread;

    const-string p2, "textParser"

    invoke-direct {p1, p2}, Landroid/os/HandlerThread;-><init>(Ljava/lang/String;)V

    iput-object p1, p0, Lu4/i;->q:Landroid/os/HandlerThread;

    invoke-virtual {p1}, Ljava/lang/Thread;->start()V

    new-instance p1, Lu4/g;

    iget-object p2, p0, Lu4/i;->q:Landroid/os/HandlerThread;

    invoke-virtual {p2}, Landroid/os/HandlerThread;->getLooper()Landroid/os/Looper;

    move-result-object p2

    iget p4, p0, Lu4/i;->l:I

    aget-object p3, p3, p4

    invoke-direct {p1, p2, p3}, Lu4/g;-><init>(Landroid/os/Looper;Lu4/f;)V

    iput-object p1, p0, Lu4/i;->p:Lu4/g;

    return-void
.end method

.method public final q(JJZ)V
    .registers 12
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc4/h;
        }
    .end annotation

    iget-object p3, p0, Lu4/i;->o:Lu4/d;

    if-nez p3, :cond_15

    :try_start_4
    iget-object p3, p0, Lu4/i;->p:Lu4/g;

    invoke-virtual {p3}, Lu4/g;->b()Lu4/d;

    move-result-object p3

    iput-object p3, p0, Lu4/i;->o:Lu4/d;
    :try_end_c
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_c} :catch_d

    goto :goto_15

    :catch_d
    move-exception v0

    move-object p1, v0

    new-instance p2, Lc4/h;

    invoke-direct {p2, p1}, Ljava/lang/Exception;-><init>(Ljava/lang/Throwable;)V

    throw p2

    :cond_15
    :goto_15
    iget p3, p0, Lc4/h0;->a:I

    const/4 p4, 0x3

    if-eq p3, p4, :cond_1c

    goto/16 :goto_b2

    :cond_1c
    iget-object p3, p0, Lu4/i;->n:Lu4/d;

    const/4 p4, 0x0

    const/4 p5, 0x1

    if-eqz p3, :cond_36

    invoke-virtual {p0}, Lu4/i;->t()J

    move-result-wide v0

    const/4 p3, 0x0

    :goto_27
    cmp-long v2, v0, p1

    if-gtz v2, :cond_37

    iget p3, p0, Lu4/i;->r:I

    add-int/2addr p3, p5

    iput p3, p0, Lu4/i;->r:I

    invoke-virtual {p0}, Lu4/i;->t()J

    move-result-wide v0

    const/4 p3, 0x1

    goto :goto_27

    :cond_36
    const/4 p3, 0x0

    :cond_37
    iget-object v0, p0, Lu4/i;->o:Lu4/d;

    if-eqz v0, :cond_4d

    iget-wide v1, v0, Lu4/d;->a:J

    cmp-long v3, v1, p1

    if-gtz v3, :cond_4d

    iput-object v0, p0, Lu4/i;->n:Lu4/d;

    const/4 p3, 0x0

    iput-object p3, p0, Lu4/i;->o:Lu4/d;

    invoke-virtual {v0, p1, p2}, Lu4/d;->a(J)I

    move-result p3

    iput p3, p0, Lu4/i;->r:I

    const/4 p3, 0x1

    :cond_4d
    if-eqz p3, :cond_66

    iget-object p3, p0, Lu4/i;->n:Lu4/d;

    invoke-virtual {p3, p1, p2}, Lu4/d;->b(J)Ljava/util/List;

    move-result-object p3

    iget-object v0, p0, Lu4/i;->h:Landroid/os/Handler;

    if-eqz v0, :cond_61

    invoke-virtual {v0, p4, p3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p3

    invoke-virtual {p3}, Landroid/os/Message;->sendToTarget()V

    goto :goto_66

    :cond_61
    iget-object v0, p0, Lu4/i;->i:Lu4/h;

    invoke-interface {v0, p3}, Lu4/h;->e(Ljava/util/List;)V

    :cond_66
    :goto_66
    iget-boolean p3, p0, Lu4/i;->m:Z

    if-nez p3, :cond_b2

    iget-object p3, p0, Lu4/i;->o:Lu4/d;

    if-nez p3, :cond_b2

    iget-object p3, p0, Lu4/i;->p:Lu4/g;

    monitor-enter p3

    :try_start_71
    iget-boolean v0, p3, Lu4/g;->d:Z
    :try_end_73
    .catchall {:try_start_71 .. :try_end_73} :catchall_ae

    monitor-exit p3

    if-nez v0, :cond_b2

    iget-object p3, p0, Lu4/i;->p:Lu4/g;

    invoke-virtual {p3}, Lu4/g;->c()Lc4/c0;

    move-result-object v5

    invoke-virtual {v5}, Lc4/c0;->a()V

    iget-object v4, p0, Lu4/i;->j:Lc4/a0;

    iget-object v0, p0, Lc4/e0;->e:Lc4/d0$a;

    iget v1, p0, Lc4/e0;->f:I

    move-wide v2, p1

    invoke-interface/range {v0 .. v5}, Lc4/d0$a;->p(IJLc4/a0;Lc4/c0;)I

    move-result p1

    const/4 p2, -0x4

    if-ne p1, p2, :cond_9f

    iget-object p1, p0, Lu4/i;->p:Lu4/g;

    iget-object p2, p0, Lu4/i;->j:Lc4/a0;

    iget-object p2, p2, Lc4/a0;->a:Ljava/lang/Object;

    check-cast p2, Lcom/google/android/exoplayer/MediaFormat;

    iget-object p1, p1, Lu4/g;->b:Landroid/os/Handler;

    invoke-virtual {p1, p4, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    return-void

    :cond_9f
    const/4 p2, -0x3

    if-ne p1, p2, :cond_a8

    iget-object p1, p0, Lu4/i;->p:Lu4/g;

    invoke-virtual {p1}, Lu4/g;->d()V

    return-void

    :cond_a8
    const/4 p2, -0x1

    if-ne p1, p2, :cond_b2

    iput-boolean p5, p0, Lu4/i;->m:Z

    return-void

    :catchall_ae
    move-exception v0

    move-object p1, v0

    :try_start_b0
    monitor-exit p3
    :try_end_b1
    .catchall {:try_start_b0 .. :try_end_b1} :catchall_ae

    throw p1

    :cond_b2
    :goto_b2
    return-void
.end method

.method public final r(Lcom/google/android/exoplayer/MediaFormat;)Z
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget-object v2, p0, Lu4/i;->k:[Lu4/f;

    array-length v3, v2

    const/4 v4, -0x1

    if-ge v1, v3, :cond_16

    aget-object v2, v2, v1

    iget-object v3, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-interface {v2, v3}, Lu4/f;->a(Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_13

    goto :goto_17

    :cond_13
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_16
    const/4 v1, -0x1

    :goto_17
    if-eq v1, v4, :cond_1b

    const/4 p1, 0x1

    return p1

    :cond_1b
    return v0
.end method

.method public final s(J)V
    .registers 4

    const/4 p1, 0x0

    iput-boolean p1, p0, Lu4/i;->m:Z

    const/4 p2, 0x0

    iput-object p2, p0, Lu4/i;->n:Lu4/d;

    iput-object p2, p0, Lu4/i;->o:Lu4/d;

    sget-object p2, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iget-object v0, p0, Lu4/i;->h:Landroid/os/Handler;

    if-eqz v0, :cond_16

    invoke-virtual {v0, p1, p2}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    goto :goto_1b

    :cond_16
    iget-object p1, p0, Lu4/i;->i:Lu4/h;

    invoke-interface {p1, p2}, Lu4/h;->e(Ljava/util/List;)V

    :goto_1b
    iget-object p1, p0, Lu4/i;->p:Lu4/g;

    if-eqz p1, :cond_22

    invoke-virtual {p1}, Lu4/g;->a()V

    :cond_22
    return-void
.end method

.method public final t()J
    .registers 3

    iget v0, p0, Lu4/i;->r:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_19

    iget-object v1, p0, Lu4/i;->n:Lu4/d;

    iget-object v1, v1, Lu4/d;->b:Lu4/e;

    invoke-interface {v1}, Lu4/e;->e()I

    move-result v1

    if-lt v0, v1, :cond_10

    goto :goto_19

    :cond_10
    iget-object v0, p0, Lu4/i;->n:Lu4/d;

    iget v1, p0, Lu4/i;->r:I

    invoke-virtual {v0, v1}, Lu4/d;->d(I)J

    move-result-wide v0

    return-wide v0

    :cond_19
    :goto_19
    const-wide v0, 0x7fffffffffffffffL

    return-wide v0
.end method
