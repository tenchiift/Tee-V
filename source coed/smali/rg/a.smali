###### Class rg.a (rg.a)
.class public final Lrg/a;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/j;
.implements Le4/h$b;
.implements Lq4/p$a;
.implements La5/c;
.implements Lc4/y$c;
.implements Lc4/r$a;
.implements Lf4/b$a;
.implements Lu4/h;
.implements Lr4/a$a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lc4/j;",
        "Le4/h$b;",
        "Lq4/p$a;",
        "La5/c;",
        "Lc4/y$c;",
        "Lc4/r$a;",
        "Lf4/b$a;",
        "Lu4/h;",
        "Lr4/a$a<",
        "Ljava/util/List<",
        "+",
        "Lk7/c;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final a:Lrg/a$b;

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lc4/l;

.field public d:F

.field public final e:Landroid/os/Handler;

.field public final f:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lrg/a$a;",
            ">;"
        }
    .end annotation
.end field

.field public g:I

.field public h:I

.field public i:Z

.field public j:Landroid/view/Surface;

.field public k:Lc4/h0;

.field public l:Lc4/h0;

.field public m:Le4/o;

.field public n:Le4/o;

.field public o:Lrg/g$c;


# direct methods
.method public constructor <init>(Lrg/a$b;Lpc/a;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lrg/a$b;",
            "Lpc/a<",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrg/a;->a:Lrg/a$b;

    iput-object p2, p0, Lrg/a;->b:Lpc/a;

    const/high16 p1, 0x3f800000    # 1.0f

    iput p1, p0, Lrg/a;->d:F

    sget-object p1, Lqg/b;->a:[I

    invoke-static {}, Lqg/b;->c()I

    move-result p1

    const/4 p2, 0x0

    invoke-static {p2}, Lqg/b;->b(Z)I

    move-result v0

    sget-object v1, Lqg/b;->b:[I

    const/4 v2, 0x4

    invoke-static {v0, p2, v2}, Luc/j;->q(III)I

    move-result p2

    const/4 v0, 0x0

    invoke-static {p2, v0, v0}, Lqg/b;->a(ILng/e;Ljava/lang/String;)I

    move-result p2

    aget p2, v1, p2

    new-instance v0, Lc4/l;

    invoke-direct {v0, p1, p2}, Lc4/l;-><init>(II)V

    iput-object v0, p0, Lrg/a;->c:Lc4/l;

    iget-object p1, v0, Lc4/l;->c:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1, p0}, Ljava/util/concurrent/CopyOnWriteArraySet;->add(Ljava/lang/Object;)Z

    new-instance p1, Landroid/os/Handler;

    invoke-direct {p1}, Landroid/os/Handler;-><init>()V

    iput-object p1, p0, Lrg/a;->e:Landroid/os/Handler;

    new-instance p1, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {p1}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object p1, p0, Lrg/a;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 p1, 0x1

    iput p1, p0, Lrg/a;->h:I

    iput p1, p0, Lrg/a;->g:I

    iget-object p1, v0, Lc4/l;->e:[I

    const/4 p2, 0x2

    aget v1, p1, p2

    const/4 v2, -0x1

    if-eq v1, v2, :cond_5a

    aput v2, p1, p2

    iget-object p1, v0, Lc4/l;->b:Lc4/m;

    iget-object p1, p1, Lc4/m;->a:Landroid/os/Handler;

    const/16 v0, 0x8

    invoke-virtual {p1, v0, p2, v2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    :cond_5a
    return-void
.end method


# virtual methods
.method public final A(F)V
    .registers 4

    iget v0, p0, Lrg/a;->d:F

    cmpg-float v0, v0, p1

    if-nez v0, :cond_7

    goto :goto_16

    :cond_7
    iput p1, p0, Lrg/a;->d:F

    iget-object v0, p0, Lrg/a;->l:Lc4/h0;

    if-eqz v0, :cond_16

    iget-object v1, p0, Lrg/a;->c:Lc4/l;

    invoke-static {p1}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p1

    invoke-virtual {v1, v0, p1}, Lc4/l;->a(Lc4/i;Ljava/lang/Object;)V

    :cond_16
    :goto_16
    return-void
.end method

.method public final B(Z)V
    .registers 6

    iget-object v0, p0, Lrg/a;->c:Lc4/l;

    iget-boolean v1, v0, Lc4/l;->f:Z

    if-eq v1, p1, :cond_31

    iput-boolean p1, v0, Lc4/l;->f:Z

    iget v1, v0, Lc4/l;->h:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lc4/l;->h:I

    iget-object v1, v0, Lc4/l;->b:Lc4/m;

    iget-object v1, v1, Lc4/m;->a:Landroid/os/Handler;

    const/4 v2, 0x3

    const/4 v3, 0x0

    invoke-virtual {v1, v2, p1, v3}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    iget-object p1, v0, Lc4/l;->c:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {p1}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_21
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_31

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lc4/j;

    invoke-interface {v0}, Lc4/j;->a()V

    goto :goto_21

    :cond_31
    return-void
.end method

.method public final C(II)V
    .registers 6

    iget-object v0, p0, Lrg/a;->c:Lc4/l;

    iget-object v1, v0, Lc4/l;->e:[I

    aget v2, v1, p1

    if-eq v2, p2, :cond_17

    aput p2, v1, p1

    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iget-object v0, v0, Lc4/m;->a:Landroid/os/Handler;

    const/16 v1, 0x8

    invoke-virtual {v0, v1, p1, p2}, Landroid/os/Handler;->obtainMessage(III)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :cond_17
    const/4 v0, 0x2

    if-ne p1, v0, :cond_25

    if-gez p2, :cond_25

    iget-object p1, p0, Lrg/a;->o:Lrg/g$c;

    if-eqz p1, :cond_25

    sget-object p2, Ldc/u;->a:Ldc/u;

    invoke-virtual {p1, p2}, Lrg/g$c;->a(Ljava/util/List;)V

    :cond_25
    return-void
.end method

.method public final a()V
    .registers 1

    invoke-virtual {p0}, Lrg/a;->u()V

    return-void
.end method

.method public final b(IFII)V
    .registers 6

    iget-object p4, p0, Lrg/a;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {p4}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p4

    :goto_6
    invoke-interface {p4}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lrg/a$a;

    invoke-interface {v0, p1, p2, p3}, Lrg/a$a;->b(IFI)V

    goto :goto_6

    :cond_16
    return-void
.end method

.method public final c(JJLjava/lang/String;)V
    .registers 6

    return-void
.end method

.method public final d(Lc4/w$a;)V
    .registers 2

    return-void
.end method

.method public final e(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lu4/b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lrg/a;->o:Lrg/g$c;

    if-eqz v0, :cond_13

    iget-object v1, p0, Lrg/a;->c:Lc4/l;

    iget-object v1, v1, Lc4/l;->e:[I

    const/4 v2, 0x2

    aget v1, v1, v2

    const/4 v2, -0x1

    if-eq v1, v2, :cond_13

    if-eqz v0, :cond_13

    invoke-virtual {v0, p1}, Lrg/g$c;->a(Ljava/util/List;)V

    :cond_13
    return-void
.end method

.method public final f(ILc4/g0;)V
    .registers 3

    return-void
.end method

.method public final g(IJJ)V
    .registers 6

    return-void
.end method

.method public final h(ILe4/o;IJ)V
    .registers 6

    return-void
.end method

.method public final i()V
    .registers 2

    iget-object v0, p0, Lrg/a;->b:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void
.end method

.method public final j(IJIILe4/o;JJ)V
    .registers 11

    return-void
.end method

.method public final k(Lc4/h;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lrg/a;->g:I

    iget-object v0, p0, Lrg/a;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_9
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lrg/a$a;

    invoke-interface {v1, p1}, Lrg/a$a;->c(Ljava/lang/Exception;)V

    goto :goto_9

    :cond_19
    return-void
.end method

.method public final l(IJIILe4/o;JJJJ)V
    .registers 15

    return-void
.end method

.method public final m(Ld4/b$f;)V
    .registers 2

    return-void
.end method

.method public final n(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Ljava/util/List;

    return-void
.end method

.method public final o(IJJ)V
    .registers 6

    return-void
.end method

.method public final p(ILjava/io/IOException;)V
    .registers 3

    return-void
.end method

.method public final q(IJ)V
    .registers 4

    return-void
.end method

.method public final r(Ld4/b$e;)V
    .registers 2

    return-void
.end method

.method public final s(Landroid/media/MediaCodec$CryptoException;)V
    .registers 2

    return-void
.end method

.method public final t(I)Ljava/util/List;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer/MediaFormat;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lrg/a;->c:Lc4/l;

    iget-object v1, v0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v1, v1, p1

    const/4 v2, 0x0

    if-eqz v1, :cond_b

    array-length v1, v1

    goto :goto_c

    :cond_b
    const/4 v1, 0x0

    :goto_c
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    if-lez v1, :cond_13

    goto :goto_14

    :cond_13
    const/4 v3, 0x0

    :goto_14
    if-eqz v3, :cond_2e

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v1

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :goto_1f
    if-ge v2, v1, :cond_2d

    iget-object v4, v0, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    aget-object v4, v4, p1

    aget-object v4, v4, v2

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_2d
    return-object v3

    :cond_2e
    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public final u()V
    .registers 6

    iget-object v0, p0, Lrg/a;->c:Lc4/l;

    iget-boolean v1, v0, Lc4/l;->f:Z

    iget v2, p0, Lrg/a;->g:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_a

    goto :goto_14

    :cond_a
    iget v0, v0, Lc4/l;->g:I

    const/4 v4, 0x3

    if-ne v2, v4, :cond_13

    const/4 v2, 0x1

    if-ne v0, v2, :cond_13

    goto :goto_14

    :cond_13
    move v3, v0

    :goto_14
    iget-boolean v0, p0, Lrg/a;->i:Z

    if-ne v0, v1, :cond_1e

    iget v0, p0, Lrg/a;->h:I

    if-eq v0, v3, :cond_1d

    goto :goto_1e

    :cond_1d
    return-void

    :cond_1e
    :goto_1e
    iget-object v0, p0, Lrg/a;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lrg/a$a;

    invoke-interface {v2, v3}, Lrg/a$a;->a(I)V

    goto :goto_24

    :cond_34
    iput-boolean v1, p0, Lrg/a;->i:Z

    iput v3, p0, Lrg/a;->h:I

    return-void
.end method

.method public final v([Lc4/h0;La5/j;)V
    .registers 7

    const/4 p2, 0x0

    const/4 v0, 0x0

    :goto_2
    const/4 v1, 0x4

    if-ge v0, v1, :cond_13

    aget-object v1, p1, v0

    if-nez v1, :cond_10

    new-instance v1, Lc4/g;

    invoke-direct {v1}, Lc4/h0;-><init>()V

    aput-object v1, p1, v0

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_13
    aget-object v0, p1, p2

    iput-object v0, p0, Lrg/a;->k:Lc4/h0;

    const/4 v0, 0x1

    aget-object v1, p1, v0

    iput-object v1, p0, Lrg/a;->l:Lc4/h0;

    const/4 v2, 0x2

    aget-object v2, p1, v2

    iget v2, p0, Lrg/a;->d:F

    invoke-static {v2}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v2

    iget-object v3, p0, Lrg/a;->c:Lc4/l;

    invoke-virtual {v3, v1, v2}, Lc4/l;->a(Lc4/i;Ljava/lang/Object;)V

    invoke-virtual {p0, p2}, Lrg/a;->y(Z)V

    array-length p2, p1

    invoke-static {p1, p2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Lc4/h0;

    iget-object p2, v3, Lc4/l;->d:[[Lcom/google/android/exoplayer/MediaFormat;

    const/4 v1, 0x0

    invoke-static {p2, v1}, Ljava/util/Arrays;->fill([Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object p2, v3, Lc4/l;->b:Lc4/m;

    iget-object p2, p2, Lc4/m;->a:Landroid/os/Handler;

    invoke-virtual {p2, v0, p1}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    invoke-virtual {p1}, Landroid/os/Message;->sendToTarget()V

    const/4 p1, 0x3

    iput p1, p0, Lrg/a;->g:I

    return-void
.end method

.method public final w(Ljava/io/IOException;)V
    .registers 4

    iget-object v0, p0, Lrg/a;->f:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_6
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lrg/a$a;

    invoke-interface {v1, p1}, Lrg/a$a;->c(Ljava/lang/Exception;)V

    goto :goto_6

    :cond_16
    const/4 p1, 0x1

    iput p1, p0, Lrg/a;->g:I

    invoke-virtual {p0}, Lrg/a;->u()V

    return-void
.end method

.method public final x()V
    .registers 3

    iget v0, p0, Lrg/a;->g:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_f

    iget-object v0, p0, Lrg/a;->c:Lc4/l;

    iget-object v0, v0, Lc4/l;->b:Lc4/m;

    iget-object v0, v0, Lc4/m;->a:Landroid/os/Handler;

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :cond_f
    iget-object v0, p0, Lrg/a;->a:Lrg/a$b;

    invoke-interface {v0}, Lrg/a$b;->cancel()V

    const/4 v1, 0x0

    iput-object v1, p0, Lrg/a;->m:Le4/o;

    iput-object v1, p0, Lrg/a;->n:Le4/o;

    iput-object v1, p0, Lrg/a;->k:Lc4/h0;

    iput-object v1, p0, Lrg/a;->l:Lc4/h0;

    const/4 v1, 0x2

    iput v1, p0, Lrg/a;->g:I

    invoke-virtual {p0}, Lrg/a;->u()V

    invoke-interface {v0, p0}, Lrg/a$b;->a(Lrg/a;)V

    return-void
.end method

.method public final y(Z)V
    .registers 8

    iget-object v0, p0, Lrg/a;->k:Lc4/h0;

    if-nez v0, :cond_5

    return-void

    :cond_5
    if-eqz p1, :cond_48

    iget-object p1, p0, Lrg/a;->c:Lc4/l;

    iget-object v1, p0, Lrg/a;->j:Landroid/view/Surface;

    iget-object p1, p1, Lc4/l;->b:Lc4/m;

    monitor-enter p1

    :try_start_e
    iget-boolean v2, p1, Lc4/m;->n:Z

    if-eqz v2, :cond_1d

    const-string v0, "ExoPlayerImplInternal"

    const-string v1, "Sent message(1) after release. Message ignored."

    invoke-static {v0, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I
    :try_end_19
    .catchall {:try_start_e .. :try_end_19} :catchall_1b

    monitor-exit p1

    return-void

    :catchall_1b
    move-exception v0

    goto :goto_46

    :cond_1d
    :try_start_1d
    iget v2, p1, Lc4/m;->r:I

    add-int/lit8 v3, v2, 0x1

    iput v3, p1, Lc4/m;->r:I

    iget-object v3, p1, Lc4/m;->a:Landroid/os/Handler;

    invoke-static {v0, v1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    const/4 v1, 0x1

    const/16 v4, 0x9

    const/4 v5, 0x0

    invoke-virtual {v3, v4, v1, v5, v0}, Landroid/os/Handler;->obtainMessage(IIILjava/lang/Object;)Landroid/os/Message;

    move-result-object v0

    invoke-virtual {v0}, Landroid/os/Message;->sendToTarget()V

    :goto_34
    iget v0, p1, Lc4/m;->s:I
    :try_end_36
    .catchall {:try_start_1d .. :try_end_36} :catchall_1b

    if-gt v0, v2, :cond_44

    :try_start_38
    invoke-virtual {p1}, Ljava/lang/Object;->wait()V
    :try_end_3b
    .catch Ljava/lang/InterruptedException; {:try_start_38 .. :try_end_3b} :catch_3c
    .catchall {:try_start_38 .. :try_end_3b} :catchall_1b

    goto :goto_34

    :catch_3c
    :try_start_3c
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Thread;->interrupt()V
    :try_end_43
    .catchall {:try_start_3c .. :try_end_43} :catchall_1b

    goto :goto_34

    :cond_44
    monitor-exit p1

    return-void

    :goto_46
    :try_start_46
    monitor-exit p1
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_1b

    throw v0

    :cond_48
    iget-object p1, p0, Lrg/a;->c:Lc4/l;

    iget-object v1, p0, Lrg/a;->j:Landroid/view/Surface;

    invoke-virtual {p1, v0, v1}, Lc4/l;->a(Lc4/i;Ljava/lang/Object;)V

    return-void
.end method

.method public final z()V
    .registers 6

    iget-object v0, p0, Lrg/a;->a:Lrg/a$b;

    invoke-interface {v0}, Lrg/a$b;->cancel()V

    const/4 v0, 0x1

    iput v0, p0, Lrg/a;->g:I

    const/4 v0, 0x0

    iput-object v0, p0, Lrg/a;->j:Landroid/view/Surface;

    iget-object v1, p0, Lrg/a;->c:Lc4/l;

    iget-object v2, v1, Lc4/l;->b:Lc4/m;

    monitor-enter v2

    :try_start_10
    iget-boolean v3, v2, Lc4/m;->n:Z
    :try_end_12
    .catchall {:try_start_10 .. :try_end_12} :catchall_24

    if-eqz v3, :cond_16

    monitor-exit v2

    goto :goto_34

    :cond_16
    :try_start_16
    iget-object v3, v2, Lc4/m;->a:Landroid/os/Handler;

    const/4 v4, 0x5

    invoke-virtual {v3, v4}, Landroid/os/Handler;->sendEmptyMessage(I)Z

    :goto_1c
    iget-boolean v3, v2, Lc4/m;->n:Z
    :try_end_1e
    .catchall {:try_start_16 .. :try_end_1e} :catchall_24

    if-nez v3, :cond_2e

    :try_start_20
    invoke-virtual {v2}, Ljava/lang/Object;->wait()V
    :try_end_23
    .catch Ljava/lang/InterruptedException; {:try_start_20 .. :try_end_23} :catch_26
    .catchall {:try_start_20 .. :try_end_23} :catchall_24

    goto :goto_1c

    :catchall_24
    move-exception v0

    goto :goto_3a

    :catch_26
    :try_start_26
    invoke-static {}, Ljava/lang/Thread;->currentThread()Ljava/lang/Thread;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Thread;->interrupt()V

    goto :goto_1c

    :cond_2e
    iget-object v3, v2, Lc4/m;->b:Lb5/o;

    invoke-virtual {v3}, Landroid/os/HandlerThread;->quit()Z
    :try_end_33
    .catchall {:try_start_26 .. :try_end_33} :catchall_24

    monitor-exit v2

    :goto_34
    iget-object v1, v1, Lc4/l;->a:Lc4/k;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    return-void

    :goto_3a
    :try_start_3a
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_3a .. :try_end_3b} :catchall_24

    throw v0
.end method

###### Class rg.a.InterfaceC0332a (rg.a$a)
.class public interface abstract Lrg/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(I)V
.end method

.method public abstract b(IFI)V
.end method

.method public abstract c(Ljava/lang/Exception;)V
.end method

###### Class rg.a.b (rg.a$b)
.class public interface abstract Lrg/a$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Lrg/a;)V
.end method

.method public abstract cancel()V
.end method
