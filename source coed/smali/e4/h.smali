###### Class e4.h (e4.h)
.class public final Le4/h;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/d0;
.implements Lc4/d0$a;
.implements La5/p$a;


# instance fields
.field public final a:Li4/c;

.field public final b:I

.field public final c:Lc4/f;

.field public final d:Le4/l;

.field public final e:Le4/e;

.field public final f:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Le4/b;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Le4/b;",
            ">;"
        }
    .end annotation
.end field

.field public final h:I

.field public final i:Landroid/os/Handler;

.field public final j:Le4/h$b;

.field public k:I

.field public l:J

.field public m:J

.field public n:J

.field public o:J

.field public p:Z

.field public q:La5/p;

.field public r:Z

.field public s:Ljava/io/IOException;

.field public t:I

.field public u:I

.field public v:J

.field public w:J

.field public x:Lh4/a;

.field public y:Lcom/google/android/exoplayer/MediaFormat;

.field public z:Le4/o;


# direct methods
.method public constructor <init>(Le4/l;Lc4/f;ILandroid/os/Handler;Le4/h$b;I)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/h;->d:Le4/l;

    iput-object p2, p0, Le4/h;->c:Lc4/f;

    iput p3, p0, Le4/h;->h:I

    iput-object p4, p0, Le4/h;->i:Landroid/os/Handler;

    iput-object p5, p0, Le4/h;->j:Le4/h$b;

    iput p6, p0, Le4/h;->b:I

    new-instance p1, Le4/e;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le4/h;->e:Le4/e;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-static {p1}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object p1

    iput-object p1, p0, Le4/h;->g:Ljava/util/List;

    new-instance p1, Li4/c;

    iget-object p2, p2, Lc4/f;->a:La5/h;

    invoke-direct {p1, p2}, Li4/c;-><init>(La5/h;)V

    iput-object p1, p0, Le4/h;->a:Li4/c;

    const/4 p1, 0x0

    iput p1, p0, Le4/h;->k:I

    const-wide/high16 p1, -0x8000000000000000L

    iput-wide p1, p0, Le4/h;->n:J

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Le4/h;->s:Ljava/io/IOException;

    if-eqz v0, :cond_b

    iget v1, p0, Le4/h;->u:I

    const/4 v2, 0x3

    if-gt v1, v2, :cond_a

    goto :goto_b

    :cond_a
    throw v0

    :cond_b
    :goto_b
    iget-object v0, p0, Le4/h;->e:Le4/e;

    iget-object v0, v0, Le4/e;->b:Le4/c;

    if-nez v0, :cond_16

    iget-object v0, p0, Le4/h;->d:Le4/l;

    invoke-interface {v0}, Le4/l;->a()V

    :cond_16
    return-void
.end method

.method public final b(I)Lcom/google/android/exoplayer/MediaFormat;
    .registers 4

    iget v0, p0, Le4/h;->k:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Le4/h;->d:Le4/l;

    invoke-interface {v0, p1}, Le4/l;->b(I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p1

    return-object p1
.end method

.method public final c(J)V
    .registers 7

    iget v0, p0, Le4/h;->k:I

    const/4 v1, 0x3

    const/4 v2, 0x1

    if-ne v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, La1/h;->f(Z)V

    invoke-virtual {p0}, Le4/h;->k()Z

    move-result v0

    if-eqz v0, :cond_15

    iget-wide v0, p0, Le4/h;->n:J

    goto :goto_17

    :cond_15
    iget-wide v0, p0, Le4/h;->l:J

    :goto_17
    iput-wide p1, p0, Le4/h;->l:J

    iput-wide p1, p0, Le4/h;->m:J

    cmp-long v3, v0, p1

    if-nez v3, :cond_20

    return-void

    :cond_20
    invoke-virtual {p0}, Le4/h;->k()Z

    move-result v0

    if-nez v0, :cond_50

    iget-object v0, p0, Le4/h;->a:Li4/c;

    invoke-virtual {v0, p1, p2}, Li4/c;->e(J)Z

    move-result v1

    if-eqz v1, :cond_50

    invoke-virtual {v0}, Li4/c;->a()Z

    move-result p1

    :goto_32
    if-eqz p1, :cond_53

    iget-object p2, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {p2}, Ljava/util/LinkedList;->size()I

    move-result v1

    if-le v1, v2, :cond_53

    invoke-virtual {p2, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Le4/b;

    iget v1, v1, Le4/b;->l:I

    iget-object v3, v0, Li4/c;->a:Li4/k;

    iget-object v3, v3, Li4/k;->c:Li4/k$a;

    iget v3, v3, Li4/k$a;->h:I

    if-gt v1, v3, :cond_53

    invoke-virtual {p2}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    goto :goto_32

    :cond_50
    invoke-virtual {p0, p1, p2}, Le4/h;->u(J)V

    :cond_53
    iput-boolean v2, p0, Le4/h;->p:Z

    return-void
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Le4/h;->e:Le4/e;

    const/4 v1, 0x0

    iput-object v1, v0, Le4/e;->b:Le4/c;

    iput-object v1, p0, Le4/h;->s:Ljava/io/IOException;

    const/4 v0, 0x0

    iput v0, p0, Le4/h;->u:I

    return-void
.end method

.method public final e(I)Z
    .registers 11

    iget-object v0, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->size()I

    move-result v0

    const/4 v1, 0x0

    if-gt v0, p1, :cond_a

    return v1

    :cond_a
    iget-object v0, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le4/b;

    iget-wide v2, v0, Le4/s;->h:J

    const/4 v0, 0x0

    :goto_15
    iget-object v2, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {v2}, Ljava/util/LinkedList;->size()I

    move-result v2

    if-le v2, p1, :cond_2a

    iget-object v0, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le4/b;

    iget-wide v2, v0, Le4/s;->g:J

    iput-boolean v1, p0, Le4/h;->r:Z

    goto :goto_15

    :cond_2a
    iget-object p1, p0, Le4/h;->a:Li4/c;

    iget v0, v0, Le4/b;->l:I

    iget-object v2, p1, Li4/c;->a:Li4/k;

    iget-object v3, v2, Li4/k;->c:Li4/k$a;

    iget v4, v3, Li4/k$a;->h:I

    iget v5, v3, Li4/k$a;->g:I

    add-int/2addr v4, v5

    sub-int/2addr v4, v0

    const/4 v0, 0x1

    if-ltz v4, :cond_3f

    if-gt v4, v5, :cond_3f

    const/4 v5, 0x1

    goto :goto_40

    :cond_3f
    const/4 v5, 0x0

    :goto_40
    invoke-static {v5}, La1/h;->d(Z)V

    if-nez v4, :cond_5e

    iget v4, v3, Li4/k$a;->h:I

    if-nez v4, :cond_4c

    const-wide/16 v3, 0x0

    goto :goto_71

    :cond_4c
    iget v4, v3, Li4/k$a;->j:I

    if-nez v4, :cond_52

    iget v4, v3, Li4/k$a;->a:I

    :cond_52
    sub-int/2addr v4, v0

    iget-object v5, v3, Li4/k$a;->b:[J

    aget-wide v6, v5, v4

    iget-object v3, v3, Li4/k$a;->c:[I

    aget v3, v3, v4

    int-to-long v3, v3

    add-long/2addr v3, v6

    goto :goto_71

    :cond_5e
    iget v5, v3, Li4/k$a;->g:I

    sub-int/2addr v5, v4

    iput v5, v3, Li4/k$a;->g:I

    iget v5, v3, Li4/k$a;->j:I

    iget v6, v3, Li4/k$a;->a:I

    add-int/2addr v5, v6

    sub-int/2addr v5, v4

    rem-int/2addr v5, v6

    iput v5, v3, Li4/k$a;->j:I

    iget-object v3, v3, Li4/k$a;->b:[J

    aget-wide v4, v3, v5

    move-wide v3, v4

    :goto_71
    iput-wide v3, v2, Li4/k;->h:J

    iget-wide v5, v2, Li4/k;->g:J

    sub-long/2addr v3, v5

    long-to-int v4, v3

    iget v3, v2, Li4/k;->b:I

    div-int v5, v4, v3

    rem-int/2addr v4, v3

    iget-object v6, v2, Li4/k;->d:Ljava/util/concurrent/LinkedBlockingDeque;

    invoke-virtual {v6}, Ljava/util/concurrent/LinkedBlockingDeque;->size()I

    move-result v7

    sub-int/2addr v7, v5

    add-int/lit8 v5, v7, -0x1

    if-nez v4, :cond_88

    goto :goto_89

    :cond_88
    move v7, v5

    :goto_89
    if-ge v1, v7, :cond_99

    iget-object v5, v2, Li4/k;->a:La5/h;

    invoke-virtual {v6}, Ljava/util/concurrent/LinkedBlockingDeque;->removeLast()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, La5/a;

    invoke-virtual {v5, v8}, La5/h;->d(La5/a;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_89

    :cond_99
    invoke-virtual {v6}, Ljava/util/concurrent/LinkedBlockingDeque;->peekLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, La5/a;

    iput-object v1, v2, Li4/k;->i:La5/a;

    if-nez v4, :cond_a4

    goto :goto_a5

    :cond_a4
    move v3, v4

    :goto_a5
    iput v3, v2, Li4/k;->j:I

    iget-object v1, p1, Li4/c;->a:Li4/k;

    iget-object v2, p1, Li4/c;->b:Lc4/c0;

    invoke-virtual {v1, v2}, Li4/k;->b(Lc4/c0;)Z

    move-result v1

    if-eqz v1, :cond_b6

    iget-object v1, p1, Li4/c;->b:Lc4/c0;

    iget-wide v1, v1, Lc4/c0;->e:J

    goto :goto_b8

    :cond_b6
    const-wide/high16 v1, -0x8000000000000000L

    :goto_b8
    iput-wide v1, p1, Li4/c;->f:J

    iget-object p1, p0, Le4/h;->i:Landroid/os/Handler;

    if-eqz p1, :cond_c6

    new-instance v1, Le4/j;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_c6
    return v0
.end method

.method public final f()V
    .registers 8

    const/4 v0, 0x0

    iget-object v1, p0, Le4/h;->e:Le4/e;

    iput-boolean v0, v1, Le4/e;->c:Z

    iget-object v0, p0, Le4/h;->g:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v2

    iput v2, v1, Le4/e;->a:I

    iget-wide v2, p0, Le4/h;->n:J

    const-wide/high16 v4, -0x8000000000000000L

    cmp-long v6, v2, v4

    if-eqz v6, :cond_16

    goto :goto_18

    :cond_16
    iget-wide v2, p0, Le4/h;->l:J

    :goto_18
    iget-object v4, p0, Le4/h;->d:Le4/l;

    invoke-interface {v4, v0, v2, v3, v1}, Le4/l;->d(Ljava/util/List;JLe4/e;)V

    iget-boolean v0, v1, Le4/e;->c:Z

    iput-boolean v0, p0, Le4/h;->r:Z

    return-void
.end method

.method public final g()J
    .registers 6

    iget v0, p0, Le4/h;->k:I

    const/4 v1, 0x3

    if-ne v0, v1, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, La1/h;->f(Z)V

    invoke-virtual {p0}, Le4/h;->k()Z

    move-result v0

    if-eqz v0, :cond_14

    iget-wide v0, p0, Le4/h;->n:J

    return-wide v0

    :cond_14
    iget-boolean v0, p0, Le4/h;->r:Z

    if-eqz v0, :cond_1b

    const-wide/16 v0, -0x3

    return-wide v0

    :cond_1b
    iget-object v0, p0, Le4/h;->a:Li4/c;

    iget-wide v0, v0, Li4/c;->f:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-nez v4, :cond_27

    iget-wide v0, p0, Le4/h;->l:J

    :cond_27
    return-wide v0
.end method

.method public final getTrackCount()I
    .registers 3

    iget v0, p0, Le4/h;->k:I

    const/4 v1, 0x2

    if-eq v0, v1, :cond_b

    const/4 v1, 0x3

    if-ne v0, v1, :cond_9

    goto :goto_b

    :cond_9
    const/4 v0, 0x0

    goto :goto_c

    :cond_b
    :goto_b
    const/4 v0, 0x1

    :goto_c
    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Le4/h;->d:Le4/l;

    invoke-interface {v0}, Le4/l;->getTrackCount()I

    move-result v0

    return v0
.end method

.method public final h(I)J
    .registers 4

    iget-boolean p1, p0, Le4/h;->p:Z

    if-eqz p1, :cond_a

    const/4 p1, 0x0

    iput-boolean p1, p0, Le4/h;->p:Z

    iget-wide v0, p0, Le4/h;->m:J

    return-wide v0

    :cond_a
    const-wide/high16 v0, -0x8000000000000000L

    return-wide v0
.end method

.method public final i(La5/p$c;)V
    .registers 4

    iget-object p1, p0, Le4/h;->e:Le4/e;

    iget-object p1, p1, Le4/e;->b:Le4/c;

    invoke-virtual {p1}, Le4/c;->e()J

    move-result-wide v0

    invoke-virtual {p0, v0, v1}, Le4/h;->t(J)V

    invoke-virtual {p0}, Le4/h;->d()V

    iget p1, p0, Le4/h;->k:I

    const/4 v0, 0x3

    if-ne p1, v0, :cond_19

    iget-wide v0, p0, Le4/h;->n:J

    invoke-virtual {p0, v0, v1}, Le4/h;->u(J)V

    return-void

    :cond_19
    iget-object p1, p0, Le4/h;->a:Li4/c;

    invoke-virtual {p1}, Li4/c;->b()V

    iget-object p1, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    invoke-virtual {p0}, Le4/h;->d()V

    iget-object p1, p0, Le4/h;->c:Lc4/f;

    invoke-virtual {p1}, Lc4/f;->b()V

    return-void
.end method

.method public final j(J)Z
    .registers 8

    iget p1, p0, Le4/h;->k:I

    const/4 p2, 0x0

    const/4 v0, 0x2

    const/4 v1, 0x1

    if-eq p1, v1, :cond_c

    if-ne p1, v0, :cond_a

    goto :goto_c

    :cond_a
    const/4 p1, 0x0

    goto :goto_d

    :cond_c
    :goto_c
    const/4 p1, 0x1

    :goto_d
    invoke-static {p1}, La1/h;->f(Z)V

    iget p1, p0, Le4/h;->k:I

    if-ne p1, v0, :cond_15

    return v1

    :cond_15
    iget-object p1, p0, Le4/h;->d:Le4/l;

    invoke-interface {p1}, Le4/l;->j()Z

    move-result v2

    if-nez v2, :cond_1e

    return p2

    :cond_1e
    invoke-interface {p1}, Le4/l;->getTrackCount()I

    move-result v2

    if-lez v2, :cond_3f

    new-instance v2, La5/p;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Loader:"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-interface {p1, p2}, Le4/l;->b(I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p1

    iget-object p1, p1, Lcom/google/android/exoplayer/MediaFormat;->b:Ljava/lang/String;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, La5/p;-><init>(Ljava/lang/String;)V

    iput-object v2, p0, Le4/h;->q:La5/p;

    :cond_3f
    iput v0, p0, Le4/h;->k:I

    return v1
.end method

.method public final k()Z
    .registers 6

    iget-wide v0, p0, Le4/h;->n:J

    const-wide/high16 v2, -0x8000000000000000L

    cmp-long v4, v0, v2

    if-eqz v4, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final l(La5/p$c;Ljava/io/IOException;)V
    .registers 5

    iput-object p2, p0, Le4/h;->s:Ljava/io/IOException;

    iget p1, p0, Le4/h;->u:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Le4/h;->u:I

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iput-wide v0, p0, Le4/h;->v:J

    iget-object p1, p0, Le4/h;->i:Landroid/os/Handler;

    if-eqz p1, :cond_1a

    new-instance v0, Le4/i;

    invoke-direct {v0, p0, p2}, Le4/i;-><init>(Le4/h;Ljava/io/IOException;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_1a
    invoke-virtual {p0}, Le4/h;->v()V

    return-void
.end method

.method public final m(I)V
    .registers 8

    iget-object p1, p0, Le4/h;->a:Li4/c;

    iget-object v0, p0, Le4/h;->f:Ljava/util/LinkedList;

    iget-object v1, p0, Le4/h;->c:Lc4/f;

    iget v2, p0, Le4/h;->k:I

    const/4 v3, 0x3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-ne v2, v3, :cond_f

    const/4 v2, 0x1

    goto :goto_10

    :cond_f
    const/4 v2, 0x0

    :goto_10
    invoke-static {v2}, La1/h;->f(Z)V

    iget v2, p0, Le4/h;->t:I

    sub-int/2addr v2, v5

    iput v2, p0, Le4/h;->t:I

    if-nez v2, :cond_1b

    const/4 v4, 0x1

    :cond_1b
    invoke-static {v4}, La1/h;->f(Z)V

    const/4 v2, 0x2

    iput v2, p0, Le4/h;->k:I

    :try_start_21
    iget-object v2, p0, Le4/h;->d:Le4/l;

    invoke-interface {v2}, Le4/l;->disable()V
    :try_end_26
    .catchall {:try_start_21 .. :try_end_26} :catchall_40

    invoke-virtual {v1, p0}, Lc4/f;->c(Ljava/lang/Object;)V

    iget-object v2, p0, Le4/h;->q:La5/p;

    iget-boolean v3, v2, La5/p;->c:Z

    if-eqz v3, :cond_33

    invoke-virtual {v2}, La5/p;->a()V

    return-void

    :cond_33
    invoke-virtual {p1}, Li4/c;->b()V

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    invoke-virtual {p0}, Le4/h;->d()V

    invoke-virtual {v1}, Lc4/f;->b()V

    return-void

    :catchall_40
    move-exception v2

    invoke-virtual {v1, p0}, Lc4/f;->c(Ljava/lang/Object;)V

    iget-object v3, p0, Le4/h;->q:La5/p;

    iget-boolean v4, v3, La5/p;->c:Z

    if-eqz v4, :cond_4e

    invoke-virtual {v3}, La5/p;->a()V

    goto :goto_5a

    :cond_4e
    invoke-virtual {p1}, Li4/c;->b()V

    invoke-virtual {v0}, Ljava/util/LinkedList;->clear()V

    invoke-virtual {p0}, Le4/h;->d()V

    invoke-virtual {v1}, Lc4/f;->b()V

    :goto_5a
    throw v2
.end method

.method public final n(IJ)V
    .registers 8

    iget v0, p0, Le4/h;->k:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-ne v0, v1, :cond_9

    const/4 v0, 0x1

    goto :goto_a

    :cond_9
    const/4 v0, 0x0

    :goto_a
    invoke-static {v0}, La1/h;->f(Z)V

    iget v0, p0, Le4/h;->t:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Le4/h;->t:I

    if-nez v0, :cond_16

    goto :goto_17

    :cond_16
    const/4 v3, 0x0

    :goto_17
    invoke-static {v3}, La1/h;->f(Z)V

    const/4 v0, 0x3

    iput v0, p0, Le4/h;->k:I

    iget-object v0, p0, Le4/h;->d:Le4/l;

    invoke-interface {v0, p1}, Le4/l;->f(I)V

    iget-object p1, p0, Le4/h;->c:Lc4/f;

    iget v0, p0, Le4/h;->h:I

    invoke-virtual {p1, v0, p0}, Lc4/f;->a(ILjava/lang/Object;)V

    const/4 p1, 0x0

    iput-object p1, p0, Le4/h;->z:Le4/o;

    iput-object p1, p0, Le4/h;->y:Lcom/google/android/exoplayer/MediaFormat;

    iput-object p1, p0, Le4/h;->x:Lh4/a;

    iput-wide p2, p0, Le4/h;->l:J

    iput-wide p2, p0, Le4/h;->m:J

    iput-boolean v2, p0, Le4/h;->p:Z

    invoke-virtual {p0, p2, p3}, Le4/h;->u(J)V

    return-void
.end method

.method public final o()Lc4/d0$a;
    .registers 3

    iget v0, p0, Le4/h;->k:I

    const/4 v1, 0x1

    if-nez v0, :cond_7

    const/4 v0, 0x1

    goto :goto_8

    :cond_7
    const/4 v0, 0x0

    :goto_8
    invoke-static {v0}, La1/h;->f(Z)V

    iput v1, p0, Le4/h;->k:I

    return-object p0
.end method

.method public final p(IJLc4/a0;Lc4/c0;)I
    .registers 15

    iget p1, p0, Le4/h;->k:I

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    invoke-static {p1}, La1/h;->f(Z)V

    iput-wide p2, p0, Le4/h;->l:J

    iget-boolean p1, p0, Le4/h;->p:Z

    if-nez p1, :cond_19

    invoke-virtual {p0}, Le4/h;->k()Z

    move-result p1

    if-eqz p1, :cond_1c

    :cond_19
    move-object v4, p0

    goto/16 :goto_bb

    :cond_1c
    iget-object p1, p0, Le4/h;->a:Li4/c;

    invoke-virtual {p1}, Li4/c;->a()Z

    move-result p2

    iget-object p3, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {p3}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le4/b;

    :goto_2a
    if-eqz p2, :cond_4c

    invoke-virtual {p3}, Ljava/util/LinkedList;->size()I

    move-result v3

    if-le v3, v2, :cond_4c

    invoke-virtual {p3, v2}, Ljava/util/LinkedList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Le4/b;

    iget v3, v3, Le4/b;->l:I

    iget-object v4, p1, Li4/c;->a:Li4/k;

    iget-object v4, v4, Li4/k;->c:Li4/k$a;

    iget v4, v4, Li4/k$a;->h:I

    if-gt v3, v4, :cond_4c

    invoke-virtual {p3}, Ljava/util/LinkedList;->removeFirst()Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le4/b;

    goto :goto_2a

    :cond_4c
    iget-object v5, v0, Le4/c;->c:Le4/o;

    iget-object p3, p0, Le4/h;->z:Le4/o;

    invoke-virtual {v5, p3}, Le4/o;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-nez p3, :cond_68

    iget v6, v0, Le4/c;->b:I

    iget-wide v7, v0, Le4/s;->g:J

    iget-object p3, p0, Le4/h;->i:Landroid/os/Handler;

    if-eqz p3, :cond_68

    new-instance v3, Le4/k;

    move-object v4, p0

    invoke-direct/range {v3 .. v8}, Le4/k;-><init>(Le4/h;Le4/o;IJ)V

    invoke-virtual {p3, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_69

    :cond_68
    move-object v4, p0

    :goto_69
    iput-object v5, v4, Le4/h;->z:Le4/o;

    if-nez p2, :cond_71

    iget-boolean p3, v0, Le4/b;->j:Z

    if-eqz p3, :cond_8e

    :cond_71
    invoke-virtual {v0}, Le4/b;->l()Lcom/google/android/exoplayer/MediaFormat;

    move-result-object p3

    invoke-virtual {v0}, Le4/b;->k()Lh4/a;

    move-result-object v0

    iget-object v3, v4, Le4/h;->y:Lcom/google/android/exoplayer/MediaFormat;

    invoke-virtual {p3, v3}, Lcom/google/android/exoplayer/MediaFormat;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b1

    iget-object v3, v4, Le4/h;->x:Lh4/a;

    invoke-static {v3, v0}, Lb5/r;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8a

    goto :goto_b1

    :cond_8a
    iput-object p3, v4, Le4/h;->y:Lcom/google/android/exoplayer/MediaFormat;

    iput-object v0, v4, Le4/h;->x:Lh4/a;

    :cond_8e
    if-nez p2, :cond_96

    iget-boolean p1, v4, Le4/h;->r:Z

    if-eqz p1, :cond_bb

    const/4 p1, -0x1

    return p1

    :cond_96
    invoke-virtual {p1, p5}, Li4/c;->c(Lc4/c0;)Z

    move-result p1

    if-eqz p1, :cond_bb

    iget-wide p1, p5, Lc4/c0;->e:J

    iget-wide p3, v4, Le4/h;->m:J

    cmp-long v0, p1, p3

    if-gez v0, :cond_a5

    goto :goto_a6

    :cond_a5
    const/4 v2, 0x0

    :goto_a6
    iget p1, p5, Lc4/c0;->d:I

    if-eqz v2, :cond_ac

    const/high16 v1, 0x8000000

    :cond_ac
    or-int/2addr p1, v1

    iput p1, p5, Lc4/c0;->d:I

    const/4 p1, -0x3

    return p1

    :cond_b1
    :goto_b1
    iput-object p3, p4, Lc4/a0;->a:Ljava/lang/Object;

    iput-object v0, p4, Lc4/a0;->b:Ljava/lang/Object;

    iput-object p3, v4, Le4/h;->y:Lcom/google/android/exoplayer/MediaFormat;

    iput-object v0, v4, Le4/h;->x:Lh4/a;

    const/4 p1, -0x4

    return p1

    :cond_bb
    :goto_bb
    const/4 p1, -0x2

    return p1
.end method

.method public final q(IJ)Z
    .registers 7

    iget p1, p0, Le4/h;->k:I

    const/4 v0, 0x3

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ne p1, v0, :cond_9

    const/4 p1, 0x1

    goto :goto_a

    :cond_9
    const/4 p1, 0x0

    :goto_a
    invoke-static {p1}, La1/h;->f(Z)V

    iput-wide p2, p0, Le4/h;->l:J

    iget-object p1, p0, Le4/h;->d:Le4/l;

    invoke-interface {p1}, Le4/l;->e()V

    invoke-virtual {p0}, Le4/h;->v()V

    iget-boolean p1, p0, Le4/h;->r:Z

    if-nez p1, :cond_25

    iget-object p1, p0, Le4/h;->a:Li4/c;

    invoke-virtual {p1}, Li4/c;->a()Z

    move-result p1

    if-eqz p1, :cond_24

    goto :goto_25

    :cond_24
    return v1

    :cond_25
    :goto_25
    return v2
.end method

.method public final r(La5/p$c;)V
    .registers 20

    move-object/from16 v1, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v11

    iget-wide v2, v1, Le4/h;->w:J

    sub-long v13, v11, v2

    iget-object v0, v1, Le4/h;->e:Le4/e;

    iget-object v0, v0, Le4/e;->b:Le4/c;

    iget-object v2, v1, Le4/h;->d:Le4/l;

    invoke-interface {v2, v0}, Le4/l;->c(Le4/c;)V

    instance-of v2, v0, Le4/b;

    iget-object v15, v1, Le4/h;->i:Landroid/os/Handler;

    if-eqz v2, :cond_3e

    move-object v2, v0

    check-cast v2, Le4/b;

    invoke-virtual {v0}, Le4/c;->e()J

    move-result-wide v3

    move-wide v5, v3

    iget v4, v2, Le4/c;->a:I

    move-wide v6, v5

    iget v5, v2, Le4/c;->b:I

    move-wide v7, v6

    iget-object v6, v2, Le4/c;->c:Le4/o;

    move-wide v9, v7

    iget-wide v7, v2, Le4/s;->g:J

    iget-wide v2, v2, Le4/s;->h:J

    if-eqz v15, :cond_58

    new-instance v0, Le4/g;

    move-wide/from16 v16, v9

    move-wide v9, v2

    move-wide/from16 v2, v16

    invoke-direct/range {v0 .. v14}, Le4/g;-><init>(Le4/h;JIILe4/o;JJJJ)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_58

    :cond_3e
    invoke-virtual {v0}, Le4/c;->e()J

    move-result-wide v2

    iget v4, v0, Le4/c;->a:I

    iget v5, v0, Le4/c;->b:I

    iget-object v6, v0, Le4/c;->c:Le4/o;

    if-eqz v15, :cond_58

    new-instance v0, Le4/g;

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    move-object/from16 v1, p0

    invoke-direct/range {v0 .. v14}, Le4/g;-><init>(Le4/h;JIILe4/o;JJJJ)V

    invoke-virtual {v15, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_58
    :goto_58
    invoke-virtual/range {p0 .. p0}, Le4/h;->d()V

    invoke-virtual/range {p0 .. p0}, Le4/h;->v()V

    return-void
.end method

.method public final release()V
    .registers 4

    iget v0, p0, Le4/h;->k:I

    const/4 v1, 0x3

    const/4 v2, 0x0

    if-eq v0, v1, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, La1/h;->f(Z)V

    iget-object v0, p0, Le4/h;->q:La5/p;

    if-eqz v0, :cond_16

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, La5/p;->b(Li4/g$a;)V

    iput-object v1, p0, Le4/h;->q:La5/p;

    :cond_16
    iput v2, p0, Le4/h;->k:I

    return-void
.end method

.method public final s()V
    .registers 14

    iget-object v0, p0, Le4/h;->e:Le4/e;

    iget-object v11, v0, Le4/e;->b:Le4/c;

    if-nez v11, :cond_7

    return-void

    :cond_7
    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v2

    iput-wide v2, p0, Le4/h;->w:J

    instance-of v0, v11, Le4/b;

    iget-object v12, p0, Le4/h;->i:Landroid/os/Handler;

    if-eqz v0, :cond_4e

    move-object v0, v11

    check-cast v0, Le4/b;

    iget-object v2, p0, Le4/h;->a:Li4/c;

    iput-object v2, v0, Le4/b;->k:Li4/c;

    iget-object v2, v2, Li4/c;->a:Li4/k;

    iget-object v2, v2, Li4/k;->c:Li4/k$a;

    iget v3, v2, Li4/k$a;->h:I

    iget v2, v2, Li4/k$a;->g:I

    add-int/2addr v3, v2

    iput v3, v0, Le4/b;->l:I

    iget-object v2, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {v2, v0}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Le4/h;->k()Z

    move-result v2

    if-eqz v2, :cond_34

    const-wide/high16 v2, -0x8000000000000000L

    iput-wide v2, p0, Le4/h;->n:J

    :cond_34
    iget-object v2, v0, Le4/c;->d:La5/g;

    iget-wide v2, v2, La5/g;->d:J

    iget v4, v0, Le4/c;->a:I

    iget v5, v0, Le4/c;->b:I

    iget-object v6, v0, Le4/c;->c:Le4/o;

    iget-wide v7, v0, Le4/s;->g:J

    iget-wide v9, v0, Le4/s;->h:J

    if-eqz v12, :cond_67

    new-instance v0, Le4/f;

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Le4/f;-><init>(Le4/h;JIILe4/o;JJ)V

    invoke-virtual {v12, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_67

    :cond_4e
    iget-object v0, v11, Le4/c;->d:La5/g;

    iget-wide v2, v0, La5/g;->d:J

    iget v4, v11, Le4/c;->a:I

    iget v5, v11, Le4/c;->b:I

    iget-object v6, v11, Le4/c;->c:Le4/o;

    if-eqz v12, :cond_67

    new-instance v0, Le4/f;

    const-wide/16 v7, -0x1

    const-wide/16 v9, -0x1

    move-object v1, p0

    invoke-direct/range {v0 .. v10}, Le4/f;-><init>(Le4/h;JIILe4/o;JJ)V

    invoke-virtual {v12, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_67
    :goto_67
    iget-object v0, p0, Le4/h;->q:La5/p;

    invoke-virtual {v0, v11, p0}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void
.end method

.method public final t(J)V
    .registers 3

    iget-object p1, p0, Le4/h;->i:Landroid/os/Handler;

    if-eqz p1, :cond_c

    new-instance p2, Le4/h$a;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1, p2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_c
    return-void
.end method

.method public final u(J)V
    .registers 3

    iput-wide p1, p0, Le4/h;->n:J

    const/4 p1, 0x0

    iput-boolean p1, p0, Le4/h;->r:Z

    iget-object p1, p0, Le4/h;->q:La5/p;

    iget-boolean p2, p1, La5/p;->c:Z

    if-eqz p2, :cond_f

    invoke-virtual {p1}, La5/p;->a()V

    return-void

    :cond_f
    iget-object p1, p0, Le4/h;->a:Li4/c;

    invoke-virtual {p1}, Li4/c;->b()V

    iget-object p1, p0, Le4/h;->f:Ljava/util/LinkedList;

    invoke-virtual {p1}, Ljava/util/LinkedList;->clear()V

    invoke-virtual {p0}, Le4/h;->d()V

    invoke-virtual {p0}, Le4/h;->v()V

    return-void
.end method

.method public final v()V
    .registers 19

    move-object/from16 v5, p0

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v7

    invoke-virtual {v5}, Le4/h;->k()Z

    move-result v0

    iget-object v9, v5, Le4/h;->f:Ljava/util/LinkedList;

    const-wide/16 v1, -0x1

    if-eqz v0, :cond_13

    iget-wide v3, v5, Le4/h;->n:J

    goto :goto_21

    :cond_13
    iget-boolean v0, v5, Le4/h;->r:Z

    if-eqz v0, :cond_19

    move-wide v3, v1

    goto :goto_21

    :cond_19
    invoke-virtual {v9}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le4/b;

    iget-wide v3, v0, Le4/s;->h:J

    :goto_21
    iget-object v0, v5, Le4/h;->s:Ljava/io/IOException;

    const/4 v10, 0x0

    const/4 v11, 0x1

    if-eqz v0, :cond_29

    const/4 v12, 0x1

    goto :goto_2a

    :cond_29
    const/4 v12, 0x0

    :goto_2a
    iget-object v0, v5, Le4/h;->q:La5/p;

    iget-boolean v0, v0, La5/p;->c:Z

    if-nez v0, :cond_35

    if-eqz v12, :cond_33

    goto :goto_35

    :cond_33
    const/4 v6, 0x0

    goto :goto_36

    :cond_35
    :goto_35
    const/4 v6, 0x1

    :goto_36
    iget-object v13, v5, Le4/h;->e:Le4/e;

    if-nez v6, :cond_76

    iget-object v0, v13, Le4/e;->b:Le4/c;

    if-nez v0, :cond_42

    cmp-long v0, v3, v1

    if-nez v0, :cond_4c

    :cond_42
    iget-wide v14, v5, Le4/h;->o:J

    sub-long v14, v7, v14

    const-wide/16 v16, 0x7d0

    cmp-long v0, v14, v16

    if-lez v0, :cond_76

    :cond_4c
    iput-wide v7, v5, Le4/h;->o:J

    invoke-virtual {v5}, Le4/h;->f()V

    iget v0, v13, Le4/e;->a:I

    invoke-virtual {v5, v0}, Le4/h;->e(I)Z

    move-result v0

    iget-object v14, v13, Le4/e;->b:Le4/c;

    if-nez v14, :cond_5d

    :goto_5b
    move-wide v3, v1

    goto :goto_76

    :cond_5d
    if-eqz v0, :cond_76

    invoke-virtual {v5}, Le4/h;->k()Z

    move-result v0

    if-eqz v0, :cond_68

    iget-wide v1, v5, Le4/h;->n:J

    goto :goto_5b

    :cond_68
    iget-boolean v0, v5, Le4/h;->r:Z

    if-eqz v0, :cond_6d

    goto :goto_5b

    :cond_6d
    invoke-virtual {v9}, Ljava/util/LinkedList;->getLast()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Le4/b;

    iget-wide v1, v0, Le4/s;->h:J

    goto :goto_5b

    :cond_76
    :goto_76
    iget-object v0, v5, Le4/h;->c:Lc4/f;

    iget-wide v1, v5, Le4/h;->l:J

    invoke-virtual/range {v0 .. v6}, Lc4/f;->d(JJLjava/lang/Object;Z)Z

    move-result v0

    if-eqz v12, :cond_fa

    iget-wide v0, v5, Le4/h;->v:J

    sub-long/2addr v7, v0

    iget v0, v5, Le4/h;->u:I

    int-to-long v0, v0

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x3e8

    mul-long v0, v0, v2

    const-wide/16 v2, 0x1388

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v0

    cmp-long v2, v7, v0

    if-ltz v2, :cond_105

    const/4 v0, 0x0

    iput-object v0, v5, Le4/h;->s:Ljava/io/IOException;

    iget-object v1, v13, Le4/e;->b:Le4/c;

    instance-of v2, v1, Le4/b;

    if-nez v2, :cond_bd

    invoke-virtual {v5}, Le4/h;->f()V

    iget v0, v13, Le4/e;->a:I

    invoke-virtual {v5, v0}, Le4/h;->e(I)Z

    iget-object v0, v13, Le4/e;->b:Le4/c;

    if-ne v0, v1, :cond_b2

    iget-object v0, v5, Le4/h;->q:La5/p;

    invoke-virtual {v0, v1, v5}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void

    :cond_b2
    invoke-virtual {v1}, Le4/c;->e()J

    move-result-wide v0

    invoke-virtual {v5, v0, v1}, Le4/h;->t(J)V

    invoke-virtual {v5}, Le4/h;->s()V

    return-void

    :cond_bd
    invoke-virtual {v9}, Ljava/util/LinkedList;->getFirst()Ljava/lang/Object;

    move-result-object v2

    if-ne v1, v2, :cond_c9

    iget-object v0, v5, Le4/h;->q:La5/p;

    invoke-virtual {v0, v1, v5}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void

    :cond_c9
    invoke-virtual {v9}, Ljava/util/LinkedList;->removeLast()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le4/b;

    if-ne v1, v2, :cond_d2

    goto :goto_d3

    :cond_d2
    const/4 v11, 0x0

    :goto_d3
    invoke-static {v11}, La1/h;->f(Z)V

    invoke-virtual {v5}, Le4/h;->f()V

    invoke-virtual {v9, v2}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object v2, v13, Le4/e;->b:Le4/c;

    if-ne v2, v1, :cond_e6

    iget-object v0, v5, Le4/h;->q:La5/p;

    invoke-virtual {v0, v1, v5}, La5/p;->c(La5/p$c;La5/p$a;)V

    return-void

    :cond_e6
    invoke-virtual {v1}, Le4/c;->e()J

    move-result-wide v1

    invoke-virtual {v5, v1, v2}, Le4/h;->t(J)V

    iget v1, v13, Le4/e;->a:I

    invoke-virtual {v5, v1}, Le4/h;->e(I)Z

    iput-object v0, v5, Le4/h;->s:Ljava/io/IOException;

    iput v10, v5, Le4/h;->u:I

    invoke-virtual {v5}, Le4/h;->s()V

    return-void

    :cond_fa
    iget-object v1, v5, Le4/h;->q:La5/p;

    iget-boolean v1, v1, La5/p;->c:Z

    if-nez v1, :cond_105

    if-eqz v0, :cond_105

    invoke-virtual {v5}, Le4/h;->s()V

    :cond_105
    return-void
.end method

###### Class e4.h.a (e4.h$a)
.class public final Le4/h$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final run()V
    .registers 1

    return-void
.end method

###### Class e4.h.b (e4.h$b)
.class public interface abstract Le4/h$b;
.super Ljava/lang/Object;

# interfaces
.implements Le4/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation
