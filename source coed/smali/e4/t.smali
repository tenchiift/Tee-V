###### Class e4.t (e4.t)
.class public final Le4/t;
.super Le4/b;


# instance fields
.field public final m:Lcom/google/android/exoplayer/MediaFormat;

.field public volatile n:I

.field public volatile o:Z


# direct methods
.method public constructor <init>(La5/l;La5/g;Le4/o;JJILcom/google/android/exoplayer/MediaFormat;I)V
    .registers 23

    const/4 v3, 0x1

    const/4 v10, 0x1

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move-object v4, p3

    move-wide/from16 v5, p4

    move-wide/from16 v7, p6

    move/from16 v9, p8

    move/from16 v11, p10

    invoke-direct/range {v0 .. v11}, Le4/b;-><init>(La5/e;La5/g;ILe4/o;JJIZI)V

    move-object/from16 p1, p9

    iput-object p1, p0, Le4/t;->m:Lcom/google/android/exoplayer/MediaFormat;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    iget-object v0, p0, Le4/c;->d:La5/g;

    iget v1, p0, Le4/t;->n:I

    invoke-static {v0, v1}, Lb5/r;->j(La5/g;I)La5/g;

    move-result-object v0

    :try_start_8
    iget-object v1, p0, Le4/c;->f:La5/e;

    invoke-interface {v1, v0}, La5/e;->a(La5/g;)J

    const/4 v0, 0x0

    :goto_e
    const/4 v1, -0x1

    if-eq v0, v1, :cond_43

    iget v2, p0, Le4/t;->n:I

    add-int/2addr v2, v0

    iput v2, p0, Le4/t;->n:I

    iget-object v0, p0, Le4/b;->k:Li4/c;

    iget-object v2, p0, Le4/c;->f:La5/e;

    iget-object v0, v0, Li4/c;->a:Li4/k;

    const v3, 0x7fffffff

    invoke-virtual {v0, v3}, Li4/k;->c(I)I

    move-result v3

    iget-object v4, v0, Li4/k;->i:La5/a;

    iget-object v5, v4, La5/a;->a:[B

    iget v6, v0, Li4/k;->j:I

    iget v4, v4, La5/a;->b:I

    add-int/2addr v4, v6

    invoke-interface {v2, v5, v4, v3}, La5/e;->read([BII)I

    move-result v2

    if-ne v2, v1, :cond_34

    const/4 v0, -0x1

    goto :goto_e

    :cond_34
    iget v1, v0, Li4/k;->j:I

    add-int/2addr v1, v2

    iput v1, v0, Li4/k;->j:I

    iget-wide v3, v0, Li4/k;->h:J

    int-to-long v5, v2

    add-long/2addr v3, v5

    iput-wide v3, v0, Li4/k;->h:J

    move v0, v2

    goto :goto_e

    :catchall_41
    move-exception v0

    goto :goto_55

    :cond_43
    iget v5, p0, Le4/t;->n:I

    iget-object v1, p0, Le4/b;->k:Li4/c;

    iget-wide v2, p0, Le4/s;->g:J

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v4, 0x1

    invoke-virtual/range {v1 .. v7}, Li4/c;->g(JIII[B)V
    :try_end_4f
    .catchall {:try_start_8 .. :try_end_4f} :catchall_41

    iget-object v0, p0, Le4/c;->f:La5/e;

    invoke-static {v0}, Lb5/r;->d(La5/e;)V

    return-void

    :goto_55
    iget-object v1, p0, Le4/c;->f:La5/e;

    invoke-static {v1}, Lb5/r;->d(La5/e;)V

    throw v0
.end method

.method public final b()V
    .registers 2

    const/4 v0, 0x1

    iput-boolean v0, p0, Le4/t;->o:Z

    return-void
.end method

.method public final c()Z
    .registers 2

    iget-boolean v0, p0, Le4/t;->o:Z

    return v0
.end method

.method public final e()J
    .registers 3

    iget v0, p0, Le4/t;->n:I

    int-to-long v0, v0

    return-wide v0
.end method

.method public final k()Lh4/a;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final l()Lcom/google/android/exoplayer/MediaFormat;
    .registers 2

    iget-object v0, p0, Le4/t;->m:Lcom/google/android/exoplayer/MediaFormat;

    return-object v0
.end method
