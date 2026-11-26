###### Class e4.r (e4.r)
.class public final Le4/r;
.super Le4/c;

# interfaces
.implements Le4/d$a;


# instance fields
.field public final g:Le4/d;

.field public h:Lcom/google/android/exoplayer/MediaFormat;

.field public i:Lh4/a;

.field public j:Li4/l;

.field public volatile k:I

.field public volatile l:Z


# direct methods
.method public constructor <init>(La5/l;La5/g;ILe4/o;Le4/d;I)V
    .registers 14

    const/4 v3, 0x2

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v4, p3

    move-object v5, p4

    move v6, p6

    invoke-direct/range {v0 .. v6}, Le4/c;-><init>(La5/e;La5/g;IILe4/o;I)V

    iput-object p5, v0, Le4/r;->g:Le4/d;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Le4/c;->d:La5/g;

    iget v1, p0, Le4/r;->k:I

    invoke-static {v0, v1}, Lb5/r;->j(La5/g;I)La5/g;

    move-result-object v0

    :try_start_8
    new-instance v1, Li4/b;

    iget-object v2, p0, Le4/c;->f:La5/e;

    iget-wide v3, v0, La5/g;->b:J

    invoke-interface {v2, v0}, La5/e;->a(La5/g;)J

    move-result-wide v5

    invoke-direct/range {v1 .. v6}, Li4/b;-><init>(La5/e;JJ)V

    iget v0, p0, Le4/r;->k:I

    const/4 v2, 0x1

    if-nez v0, :cond_30

    iget-object v0, p0, Le4/r;->g:Le4/d;

    iget-object v3, v0, Le4/d;->a:Li4/e;

    iput-object p0, v0, Le4/d;->c:Le4/c;

    iget-boolean v4, v0, Le4/d;->b:Z

    if-nez v4, :cond_2a

    invoke-interface {v3, v0}, Li4/e;->f(Li4/f;)V

    iput-boolean v2, v0, Le4/d;->b:Z

    goto :goto_30

    :cond_2a
    invoke-interface {v3}, Li4/e;->b()V
    :try_end_2d
    .catchall {:try_start_8 .. :try_end_2d} :catchall_2e

    goto :goto_30

    :catchall_2e
    move-exception v0

    goto :goto_66

    :cond_30
    :goto_30
    const/4 v0, 0x0

    const/4 v3, 0x0

    :goto_32
    if-nez v3, :cond_56

    :try_start_34
    iget-boolean v3, p0, Le4/r;->l:Z

    if-nez v3, :cond_56

    iget-object v3, p0, Le4/r;->g:Le4/d;

    iget-object v3, v3, Le4/d;->a:Li4/e;

    const/4 v4, 0x0

    invoke-interface {v3, v1, v4}, Li4/e;->g(Li4/b;Li4/j;)I

    move-result v3

    if-eq v3, v2, :cond_45

    const/4 v4, 0x1

    goto :goto_46

    :cond_45
    const/4 v4, 0x0

    :goto_46
    invoke-static {v4}, La1/h;->f(Z)V
    :try_end_49
    .catchall {:try_start_34 .. :try_end_49} :catchall_4a

    goto :goto_32

    :catchall_4a
    move-exception v0

    :try_start_4b
    iget-wide v1, v1, Li4/b;->c:J

    iget-object v3, p0, Le4/c;->d:La5/g;

    iget-wide v3, v3, La5/g;->b:J

    sub-long/2addr v1, v3

    long-to-int v2, v1

    iput v2, p0, Le4/r;->k:I

    throw v0

    :cond_56
    iget-wide v0, v1, Li4/b;->c:J

    iget-object v2, p0, Le4/c;->d:La5/g;

    iget-wide v2, v2, La5/g;->b:J

    sub-long/2addr v0, v2

    long-to-int v1, v0

    iput v1, p0, Le4/r;->k:I
    :try_end_60
    .catchall {:try_start_4b .. :try_end_60} :catchall_2e

    iget-object v0, p0, Le4/c;->f:La5/e;

    invoke-static {v0}, Lb5/r;->d(La5/e;)V

    return-void

    :goto_66
    iget-object v1, p0, Le4/c;->f:La5/e;

    invoke-static {v1}, Lb5/r;->d(La5/e;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le4/r;->l:Z

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Le4/r;->l:Z

    return v0
.end method

.method public final d(Li4/l;)V
    .registers 2

    iput-object p1, p0, Le4/r;->j:Li4/l;

    return-void
.end method

.method public final e()J
    .registers 3

    iget v0, p0, Le4/r;->k:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public final f(Lh4/a;)V
    .registers 2

    iput-object p1, p0, Le4/r;->i:Lh4/a;

    return-void
.end method

.method public final g(JIII[B)V
    .registers 7

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unexpected sample data in initialization chunk"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final h(Lcom/google/android/exoplayer/MediaFormat;)V
    .registers 2

    iput-object p1, p0, Le4/r;->h:Lcom/google/android/exoplayer/MediaFormat;

    return-void
.end method

.method public final i(ILb5/m;)V
    .registers 3

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unexpected sample data in initialization chunk"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final j(Li4/b;IZ)I
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Unexpected sample data in initialization chunk"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
