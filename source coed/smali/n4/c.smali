###### Class n4.c (n4.c)
.class public final Ln4/c;
.super Ln4/e;


# static fields
.field public static final o:[B


# instance fields
.field public final b:Lb5/l;

.field public final c:Lb5/m;

.field public final d:Li4/m;

.field public e:I

.field public f:I

.field public g:I

.field public h:Z

.field public i:Z

.field public j:J

.field public k:I

.field public l:J

.field public m:Li4/m;

.field public n:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Ln4/c;->o:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x49t
        0x44t
        0x33t
    .end array-data
.end method

.method public constructor <init>(Li4/m;Li4/m;)V
    .registers 31

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    invoke-direct/range {p0 .. p1}, Ln4/e;-><init>(Li4/m;)V

    iput-object v1, v0, Ln4/c;->d:Li4/m;

    new-instance v2, Lcom/google/android/exoplayer/MediaFormat;

    const/16 v26, -0x1

    const/16 v27, 0x0

    const/4 v3, 0x0

    const-string v4, "application/id3"

    const/4 v5, -0x1

    const/4 v6, -0x1

    const-wide/16 v7, -0x1

    const/4 v9, -0x1

    const/4 v10, -0x1

    const/4 v11, -0x1

    const/high16 v12, -0x40800000    # -1.0f

    const/4 v13, -0x1

    const/4 v14, -0x1

    const/4 v15, 0x0

    const-wide v16, 0x7fffffffffffffffL

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, -0x1

    const/16 v21, -0x1

    const/16 v22, -0x1

    const/16 v23, -0x1

    const/16 v24, -0x1

    const/16 v25, 0x0

    invoke-direct/range {v2 .. v27}, Lcom/google/android/exoplayer/MediaFormat;-><init>(Ljava/lang/String;Ljava/lang/String;IIJIIIFIILjava/lang/String;JLjava/util/List;ZIIIII[BILcom/google/android/exoplayer/ColorInfo;)V

    invoke-interface {v1, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    new-instance v1, Lb5/l;

    const/4 v2, 0x7

    new-array v3, v2, [B

    invoke-direct {v1, v3, v2}, Lb5/l;-><init>([BI)V

    iput-object v1, v0, Ln4/c;->b:Lb5/l;

    new-instance v1, Lb5/m;

    sget-object v2, Ln4/c;->o:[B

    const/16 v3, 0xa

    invoke-static {v2, v3}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v2

    invoke-direct {v1, v2}, Lb5/m;-><init>([B)V

    iput-object v1, v0, Ln4/c;->c:Lb5/m;

    const/4 v1, 0x0

    iput v1, v0, Ln4/c;->e:I

    iput v1, v0, Ln4/c;->f:I

    const/16 v1, 0x100

    iput v1, v0, Ln4/c;->g:I

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    :cond_4
    :goto_4
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_1b8

    iget v2, v0, Ln4/c;->e:I

    const/16 v3, 0x100

    const/4 v4, 0x0

    iget-object v5, v0, Ln4/c;->c:Lb5/m;

    const/4 v6, 0x3

    const/4 v7, 0x2

    const/4 v8, 0x1

    if-eqz v2, :cond_151

    const/16 v9, 0xa

    if-eq v2, v8, :cond_11b

    if-eq v2, v7, :cond_52

    if-eq v2, v6, :cond_1f

    goto :goto_4

    :cond_1f
    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    iget v5, v0, Ln4/c;->k:I

    iget v6, v0, Ln4/c;->f:I

    sub-int/2addr v5, v6

    invoke-static {v2, v5}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v5, v0, Ln4/c;->m:Li4/m;

    invoke-interface {v5, v2, v1}, Li4/m;->i(ILb5/m;)V

    iget v5, v0, Ln4/c;->f:I

    add-int/2addr v5, v2

    iput v5, v0, Ln4/c;->f:I

    iget v10, v0, Ln4/c;->k:I

    if-ne v5, v10, :cond_4

    iget-object v6, v0, Ln4/c;->m:Li4/m;

    iget-wide v7, v0, Ln4/c;->l:J

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v9, 0x1

    invoke-interface/range {v6 .. v12}, Li4/m;->g(JIII[B)V

    iget-wide v5, v0, Ln4/c;->l:J

    iget-wide v7, v0, Ln4/c;->n:J

    add-long/2addr v5, v7

    iput-wide v5, v0, Ln4/c;->l:J

    iput v4, v0, Ln4/c;->e:I

    iput v4, v0, Ln4/c;->f:I

    iput v3, v0, Ln4/c;->g:I

    goto :goto_4

    :cond_52
    iget-boolean v2, v0, Ln4/c;->h:Z

    const/4 v3, 0x7

    if-eqz v2, :cond_59

    const/4 v2, 0x7

    goto :goto_5a

    :cond_59
    const/4 v2, 0x5

    :goto_5a
    iget-object v5, v0, Ln4/c;->b:Lb5/l;

    iget-object v10, v5, Lb5/l;->b:[B

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v11

    iget v12, v0, Ln4/c;->f:I

    sub-int v12, v2, v12

    invoke-static {v11, v12}, Ljava/lang/Math;->min(II)I

    move-result v11

    iget v12, v0, Ln4/c;->f:I

    invoke-virtual {v1, v12, v10, v11}, Lb5/m;->c(I[BI)V

    iget v10, v0, Ln4/c;->f:I

    add-int/2addr v10, v11

    iput v10, v0, Ln4/c;->f:I

    if-ne v10, v2, :cond_4

    invoke-virtual {v5, v4}, Lb5/l;->i(I)V

    iget-boolean v2, v0, Ln4/c;->i:Z

    iget-object v10, v0, Ln4/e;->a:Li4/m;

    const/4 v11, 0x4

    if-nez v2, :cond_f9

    invoke-virtual {v5, v7}, Lb5/l;->f(I)I

    move-result v2

    add-int/2addr v2, v8

    if-eq v2, v7, :cond_a0

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v12, "Detected audio object type: "

    invoke-direct {v9, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", but assuming AAC LC."

    invoke-virtual {v9, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v9, "AdtsReader"

    invoke-static {v9, v2}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    const/4 v2, 0x2

    :cond_a0
    invoke-virtual {v5, v11}, Lb5/l;->f(I)I

    move-result v9

    invoke-virtual {v5, v8}, Lb5/l;->l(I)V

    invoke-virtual {v5, v6}, Lb5/l;->f(I)I

    move-result v12

    shl-int/2addr v2, v6

    and-int/lit16 v2, v2, 0xf8

    shr-int/lit8 v13, v9, 0x1

    and-int/2addr v13, v3

    or-int/2addr v2, v13

    int-to-byte v2, v2

    shl-int/lit8 v3, v9, 0x7

    and-int/lit16 v3, v3, 0x80

    shl-int/lit8 v9, v12, 0x3

    and-int/lit8 v9, v9, 0x78

    or-int/2addr v3, v9

    int-to-byte v3, v3

    new-array v7, v7, [B

    aput-byte v2, v7, v4

    aput-byte v3, v7, v8

    invoke-static {v7}, Lb5/b;->a([B)Landroid/util/Pair;

    move-result-object v2

    iget-object v3, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Integer;

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v18

    iget-object v2, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v19

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v20

    const/16 v21, 0x0

    const/16 v22, -0x1

    const/4 v12, 0x0

    const-string v13, "audio/mp4a-latm"

    const/4 v14, -0x1

    const/4 v15, -0x1

    const-wide/16 v16, -0x1

    invoke-static/range {v12 .. v22}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    iget v3, v2, Lcom/google/android/exoplayer/MediaFormat;->r:I

    int-to-long v12, v3

    const-wide/32 v14, 0x3d090000

    div-long/2addr v14, v12

    iput-wide v14, v0, Ln4/c;->j:J

    invoke-interface {v10, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iput-boolean v8, v0, Ln4/c;->i:Z

    goto :goto_fc

    :cond_f9
    invoke-virtual {v5, v9}, Lb5/l;->l(I)V

    :goto_fc
    invoke-virtual {v5, v11}, Lb5/l;->l(I)V

    const/16 v2, 0xd

    invoke-virtual {v5, v2}, Lb5/l;->f(I)I

    move-result v2

    add-int/lit8 v3, v2, -0x7

    iget-boolean v5, v0, Ln4/c;->h:Z

    if-eqz v5, :cond_10d

    add-int/lit8 v3, v2, -0x9

    :cond_10d
    iget-wide v7, v0, Ln4/c;->j:J

    iput v6, v0, Ln4/c;->e:I

    iput v4, v0, Ln4/c;->f:I

    iput-object v10, v0, Ln4/c;->m:Li4/m;

    iput-wide v7, v0, Ln4/c;->n:J

    iput v3, v0, Ln4/c;->k:I

    goto/16 :goto_4

    :cond_11b
    iget-object v2, v5, Lb5/m;->a:[B

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v3

    iget v4, v0, Ln4/c;->f:I

    rsub-int/lit8 v4, v4, 0xa

    invoke-static {v3, v4}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget v4, v0, Ln4/c;->f:I

    invoke-virtual {v1, v4, v2, v3}, Lb5/m;->c(I[BI)V

    iget v2, v0, Ln4/c;->f:I

    add-int/2addr v2, v3

    iput v2, v0, Ln4/c;->f:I

    if-ne v2, v9, :cond_4

    iget-object v2, v0, Ln4/c;->d:Li4/m;

    invoke-interface {v2, v9, v5}, Li4/m;->i(ILb5/m;)V

    const/4 v3, 0x6

    invoke-virtual {v5, v3}, Lb5/m;->w(I)V

    invoke-virtual {v5}, Lb5/m;->m()I

    move-result v3

    add-int/2addr v3, v9

    iput v6, v0, Ln4/c;->e:I

    iput v9, v0, Ln4/c;->f:I

    iput-object v2, v0, Ln4/c;->m:Li4/m;

    const-wide/16 v4, 0x0

    iput-wide v4, v0, Ln4/c;->n:J

    iput v3, v0, Ln4/c;->k:I

    goto/16 :goto_4

    :cond_151
    iget-object v2, v1, Lb5/m;->a:[B

    iget v9, v1, Lb5/m;->b:I

    iget v10, v1, Lb5/m;->c:I

    :goto_157
    if-ge v9, v10, :cond_1b3

    add-int/lit8 v11, v9, 0x1

    aget-byte v12, v2, v9

    and-int/lit16 v13, v12, 0xff

    iget v14, v0, Ln4/c;->g:I

    const/16 v15, 0x200

    if-ne v14, v15, :cond_17e

    const/16 v15, 0xf0

    if-lt v13, v15, :cond_17e

    const/16 v15, 0xff

    if-eq v13, v15, :cond_17e

    and-int/lit8 v2, v12, 0x1

    if-nez v2, :cond_172

    goto :goto_173

    :cond_172
    const/4 v8, 0x0

    :goto_173
    iput-boolean v8, v0, Ln4/c;->h:Z

    iput v7, v0, Ln4/c;->e:I

    iput v4, v0, Ln4/c;->f:I

    invoke-virtual {v1, v11}, Lb5/m;->w(I)V

    goto/16 :goto_4

    :cond_17e
    or-int v12, v14, v13

    const/16 v13, 0x149

    if-eq v12, v13, :cond_1ad

    const/16 v13, 0x1ff

    if-eq v12, v13, :cond_1a8

    const/16 v13, 0x344

    if-eq v12, v13, :cond_1a3

    const/16 v13, 0x433

    if-eq v12, v13, :cond_195

    if-eq v14, v3, :cond_1b1

    iput v3, v0, Ln4/c;->g:I

    goto :goto_157

    :cond_195
    iput v8, v0, Ln4/c;->e:I

    iput v6, v0, Ln4/c;->f:I

    iput v4, v0, Ln4/c;->k:I

    invoke-virtual {v5, v4}, Lb5/m;->w(I)V

    invoke-virtual {v1, v11}, Lb5/m;->w(I)V

    goto/16 :goto_4

    :cond_1a3
    const/16 v9, 0x400

    iput v9, v0, Ln4/c;->g:I

    goto :goto_1b1

    :cond_1a8
    const/16 v9, 0x200

    iput v9, v0, Ln4/c;->g:I

    goto :goto_1b1

    :cond_1ad
    const/16 v9, 0x300

    iput v9, v0, Ln4/c;->g:I

    :cond_1b1
    :goto_1b1
    move v9, v11

    goto :goto_157

    :cond_1b3
    invoke-virtual {v1, v9}, Lb5/m;->w(I)V

    goto/16 :goto_4

    :cond_1b8
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(JZ)V
    .registers 4

    iput-wide p1, p0, Ln4/c;->l:J

    return-void
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Ln4/c;->e:I

    iput v0, p0, Ln4/c;->f:I

    const/16 v0, 0x100

    iput v0, p0, Ln4/c;->g:I

    return-void
.end method
