###### Class n4.i (n4.i)
.class public final Ln4/i;
.super Ln4/e;


# instance fields
.field public final b:Lb5/m;

.field public c:Z

.field public d:J

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(Li4/m;)V
    .registers 28

    invoke-direct/range {p0 .. p1}, Ln4/e;-><init>(Li4/m;)V

    new-instance v0, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v24, -0x1

    const/16 v25, 0x0

    const/4 v1, 0x0

    const-string v2, "application/id3"

    const/4 v3, -0x1

    const/4 v4, -0x1

    const-wide/16 v5, -0x1

    const/4 v7, -0x1

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/high16 v10, -0x40800000    # -1.0f

    const/4 v11, -0x1

    const/4 v12, -0x1

    const/4 v13, 0x0

    const-wide v14, 0x7fffffffffffffffL

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, -0x1

    const/16 v19, -0x1

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, 0x0

    invoke-direct/range {v0 .. v25}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    move-object v1, v0

    move-object/from16 v0, p1

    invoke-interface {v0, v1}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    new-instance v0, Lb5/m;

    const/16 v1, 0xa

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    move-object/from16 v1, p0

    iput-object v0, v1, Ln4/i;->b:Lb5/m;

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;)V
    .registers 10

    iget-boolean v0, p0, Ln4/i;->c:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    invoke-virtual {p1}, Lb5/m;->a()I

    move-result v0

    iget v1, p0, Ln4/i;->f:I

    const/16 v2, 0xa

    if-ge v1, v2, :cond_5a

    rsub-int/lit8 v1, v1, 0xa

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v1

    iget-object v3, p1, Lb5/m;->a:[B

    iget v4, p1, Lb5/m;->b:I

    iget-object v5, p0, Ln4/i;->b:Lb5/m;

    iget-object v6, v5, Lb5/m;->a:[B

    iget v7, p0, Ln4/i;->f:I

    invoke-static {v3, v4, v6, v7, v1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget v3, p0, Ln4/i;->f:I

    add-int/2addr v3, v1

    if-ne v3, v2, :cond_5a

    const/4 v1, 0x0

    invoke-virtual {v5, v1}, Lb5/m;->w(I)V

    const/16 v3, 0x49

    invoke-virtual {v5}, Lb5/m;->n()I

    move-result v4

    if-ne v3, v4, :cond_50

    const/16 v3, 0x44

    invoke-virtual {v5}, Lb5/m;->n()I

    move-result v4

    if-ne v3, v4, :cond_50

    const/16 v3, 0x33

    invoke-virtual {v5}, Lb5/m;->n()I

    move-result v4

    if-eq v3, v4, :cond_44

    goto :goto_50

    :cond_44
    const/4 v1, 0x3

    invoke-virtual {v5, v1}, Lb5/m;->x(I)V

    invoke-virtual {v5}, Lb5/m;->m()I

    move-result v1

    add-int/2addr v1, v2

    iput v1, p0, Ln4/i;->e:I

    goto :goto_5a

    :cond_50
    :goto_50
    const-string p1, "Id3Reader"

    const-string v0, "Discarding invalid ID3 tag"

    invoke-static {p1, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iput-boolean v1, p0, Ln4/i;->c:Z

    return-void

    :cond_5a
    :goto_5a
    iget v1, p0, Ln4/i;->e:I

    iget v2, p0, Ln4/i;->f:I

    sub-int/2addr v1, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    iget-object v1, p0, Ln4/e;->a:Li4/m;

    invoke-interface {v1, v0, p1}, Li4/m;->i(ILb5/m;)V

    iget p1, p0, Ln4/i;->f:I

    add-int/2addr p1, v0

    iput p1, p0, Ln4/i;->f:I

    return-void
.end method

.method public final b()V
    .registers 9

    iget-boolean v0, p0, Ln4/i;->c:Z

    if-eqz v0, :cond_1a

    iget v5, p0, Ln4/i;->e:I

    if-eqz v5, :cond_1a

    iget v0, p0, Ln4/i;->f:I

    if-eq v0, v5, :cond_d

    goto :goto_1a

    :cond_d
    iget-wide v2, p0, Ln4/i;->d:J

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget-object v1, p0, Ln4/e;->a:Li4/m;

    const/4 v4, 0x1

    invoke-interface/range {v1 .. v7}, Li4/m;->g(JIII[B)V

    const/4 v0, 0x0

    iput-boolean v0, p0, Ln4/i;->c:Z

    :cond_1a
    :goto_1a
    return-void
.end method

.method public final c(JZ)V
    .registers 4

    if-nez p3, :cond_3

    return-void

    :cond_3
    const/4 p3, 0x1

    iput-boolean p3, p0, Ln4/i;->c:Z

    iput-wide p1, p0, Ln4/i;->d:J

    const/4 p1, 0x0

    iput p1, p0, Ln4/i;->e:I

    iput p1, p0, Ln4/i;->f:I

    return-void
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Ln4/i;->c:Z

    return-void
.end method
