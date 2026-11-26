###### Class o4.a (o4.a)
.class public final Lo4/a;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;
.implements Li4/l;


# instance fields
.field public b:Li4/f;

.field public c:Li4/m;

.field public d:Lo4/b;

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lo4/a;->f:I

    return-void
.end method

.method public final c()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final e(Li4/b;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    invoke-static {p1}, Lo4/c;->a(Li4/b;)Lo4/b;

    move-result-object p1

    if-eqz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final f(Li4/f;)V
    .registers 3

    iput-object p1, p0, Lo4/a;->b:Li4/f;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Li4/f;->k(I)Li4/m;

    move-result-object v0

    iput-object v0, p0, Lo4/a;->c:Li4/m;

    const/4 v0, 0x0

    iput-object v0, p0, Lo4/a;->d:Lo4/b;

    invoke-interface {p1}, Li4/f;->e()V

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lo4/a;->d:Lo4/b;

    if-nez v2, :cond_1d

    invoke-static {v1}, Lo4/c;->a(Li4/b;)Lo4/b;

    move-result-object v2

    iput-object v2, v0, Lo4/a;->d:Lo4/b;

    if-eqz v2, :cond_15

    iget v2, v2, Lo4/b;->d:I

    iput v2, v0, Lo4/a;->e:I

    goto :goto_1d

    :cond_15
    new-instance v1, Lc4/b0;

    const-string v2, "Error initializing WavHeader. Did you sniff first?"

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1d
    :goto_1d
    iget-object v2, v0, Lo4/a;->d:Lo4/b;

    iget-wide v3, v2, Lo4/b;->g:J

    const-wide/32 v5, 0xf4240

    const/4 v7, 0x0

    const-wide/16 v8, 0x0

    cmp-long v10, v3, v8

    if-eqz v10, :cond_33

    iget-wide v3, v2, Lo4/b;->h:J

    cmp-long v10, v3, v8

    if-eqz v10, :cond_33

    goto/16 :goto_c4

    :cond_33
    iput v7, v1, Li4/b;->e:I

    new-instance v3, Lb5/m;

    const/16 v4, 0x8

    invoke-direct {v3, v4}, Lb5/m;-><init>(I)V

    invoke-static {v1, v3}, Lo4/c$a;->a(Li4/b;Lb5/m;)Lo4/c$a;

    move-result-object v8

    :goto_40
    iget-wide v9, v8, Lo4/c$a;->b:J

    iget v8, v8, Lo4/c$a;->a:I

    const-string v11, "data"

    invoke-static {v11}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v11

    if-eq v8, v11, :cond_88

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v12, "Ignoring unknown WAV chunk: "

    invoke-direct {v11, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    const-string v12, "WavHeaderReader"

    invoke-static {v12, v11}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const-wide/16 v11, 0x8

    add-long/2addr v9, v11

    const-string v11, "RIFF"

    invoke-static {v11}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v11

    if-ne v8, v11, :cond_6c

    const-wide/16 v9, 0xc

    :cond_6c
    const-wide/32 v11, 0x7fffffff

    cmp-long v13, v9, v11

    if-gtz v13, :cond_7c

    long-to-int v8, v9

    invoke-virtual {v1, v8}, Li4/b;->f(I)V

    invoke-static {v1, v3}, Lo4/c$a;->a(Li4/b;Lb5/m;)Lo4/c$a;

    move-result-object v8

    goto :goto_40

    :cond_7c
    new-instance v1, Lc4/b0;

    const-string v2, "Chunk is too large (~2GB+) to skip; id: "

    invoke-static {v8, v2}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_88
    invoke-virtual {v1, v4}, Li4/b;->f(I)V

    iget-wide v3, v1, Li4/b;->c:J

    iput-wide v3, v2, Lo4/b;->g:J

    iput-wide v9, v2, Lo4/b;->h:J

    iget-object v2, v0, Lo4/a;->c:Li4/m;

    iget-object v3, v0, Lo4/a;->d:Lo4/b;

    iget v15, v3, Lo4/b;->b:I

    iget v4, v3, Lo4/b;->e:I

    mul-int v4, v4, v15

    iget v14, v3, Lo4/b;->a:I

    mul-int v10, v4, v14

    iget-wide v8, v3, Lo4/b;->h:J

    iget v4, v3, Lo4/b;->d:I

    int-to-long v11, v4

    div-long/2addr v8, v11

    mul-long v8, v8, v5

    int-to-long v11, v15

    div-long v12, v8, v11

    const/16 v17, 0x0

    iget v3, v3, Lo4/b;->f:I

    const/4 v8, 0x0

    const-string v9, "audio/raw"

    const v11, 0x8000

    const/16 v16, 0x0

    move/from16 v18, v3

    invoke-static/range {v8 .. v18}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v3

    invoke-interface {v2, v3}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iget-object v2, v0, Lo4/a;->b:Li4/f;

    invoke-interface {v2, v0}, Li4/f;->d(Li4/l;)V

    :goto_c4
    iget-object v2, v0, Lo4/a;->c:Li4/m;

    const v3, 0x8000

    iget v4, v0, Lo4/a;->f:I

    sub-int/2addr v3, v4

    const/4 v4, 0x1

    invoke-interface {v2, v1, v3, v4}, Li4/m;->j(Li4/b;IZ)I

    move-result v2

    const/4 v3, -0x1

    if-eq v2, v3, :cond_d9

    iget v4, v0, Lo4/a;->f:I

    add-int/2addr v4, v2

    iput v4, v0, Lo4/a;->f:I

    :cond_d9
    iget v4, v0, Lo4/a;->f:I

    iget v8, v0, Lo4/a;->e:I

    div-int v9, v4, v8

    mul-int v14, v9, v8

    if-lez v14, :cond_fc

    iget-wide v8, v1, Li4/b;->c:J

    int-to-long v10, v4

    sub-long/2addr v8, v10

    sub-int v15, v4, v14

    iput v15, v0, Lo4/a;->f:I

    iget-object v10, v0, Lo4/a;->c:Li4/m;

    iget-object v1, v0, Lo4/a;->d:Lo4/b;

    mul-long v8, v8, v5

    iget v1, v1, Lo4/b;->c:I

    int-to-long v4, v1

    div-long v11, v8, v4

    const/4 v13, 0x1

    const/16 v16, 0x0

    invoke-interface/range {v10 .. v16}, Li4/m;->g(JIII[B)V

    :cond_fc
    if-ne v2, v3, :cond_ff

    return v3

    :cond_ff
    return v7
.end method

.method public final h(J)J
    .registers 6

    iget-object v0, p0, Lo4/a;->d:Lo4/b;

    iget v1, v0, Lo4/b;->c:I

    int-to-long v1, v1

    mul-long p1, p1, v1

    const-wide/32 v1, 0xf4240

    div-long/2addr p1, v1

    iget v1, v0, Lo4/b;->d:I

    int-to-long v1, v1

    div-long/2addr p1, v1

    mul-long p1, p1, v1

    iget-wide v0, v0, Lo4/b;->g:J

    add-long/2addr p1, v0

    return-wide p1
.end method
