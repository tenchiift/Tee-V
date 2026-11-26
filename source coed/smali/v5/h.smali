###### Class v5.h (v5.h)
.class public final Lv5/h;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# instance fields
.field public final a:Ld7/x;

.field public final b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public d:Ll5/w;

.field public e:I

.field public f:I

.field public g:I

.field public h:J

.field public i:Lcom/google/android/exoplayer2/Format;

.field public j:I

.field public k:J


# direct methods
.method public constructor <init>(Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    const/16 v1, 0x12

    new-array v1, v1, [B

    invoke-direct {v0, v1}, Ld7/x;-><init>([B)V

    iput-object v0, p0, Lv5/h;->a:Ld7/x;

    const/4 v0, 0x0

    iput v0, p0, Lv5/h;->e:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/h;->k:J

    iput-object p1, p0, Lv5/h;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lv5/h;->e:I

    iput v0, p0, Lv5/h;->f:I

    iput v0, p0, Lv5/h;->g:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/h;->k:J

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/h;->d:Ll5/w;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    :cond_9
    :goto_9
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    if-lez v2, :cond_2fc

    iget v2, v0, Lv5/h;->e:I

    const/16 v5, 0x8

    const/4 v6, 0x0

    const/4 v7, 0x2

    const/4 v8, 0x1

    iget-object v9, v0, Lv5/h;->a:Ld7/x;

    if-eqz v2, :cond_2a4

    if-eq v2, v8, :cond_5c

    if-ne v2, v7, :cond_56

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    iget v3, v0, Lv5/h;->j:I

    iget v4, v0, Lv5/h;->f:I

    sub-int/2addr v3, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->min(II)I

    move-result v2

    iget-object v3, v0, Lv5/h;->d:Ll5/w;

    invoke-interface {v3, v2, v1}, Ll5/w;->a(ILd7/x;)V

    iget v3, v0, Lv5/h;->f:I

    add-int/2addr v3, v2

    iput v3, v0, Lv5/h;->f:I

    iget v11, v0, Lv5/h;->j:I

    if-ne v3, v11, :cond_9

    iget-wide v8, v0, Lv5/h;->k:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v8, v2

    if-eqz v4, :cond_53

    iget-object v7, v0, Lv5/h;->d:Ll5/w;

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v10, 0x1

    invoke-interface/range {v7 .. v13}, Ll5/w;->d(JIIILl5/w$a;)V

    iget-wide v2, v0, Lv5/h;->k:J

    iget-wide v4, v0, Lv5/h;->h:J

    add-long/2addr v2, v4

    iput-wide v2, v0, Lv5/h;->k:J

    :cond_53
    iput v6, v0, Lv5/h;->e:I

    goto :goto_9

    :cond_56
    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1}, Ljava/lang/IllegalStateException;-><init>()V

    throw v1

    :cond_5c
    iget-object v2, v9, Ld7/x;->a:[B

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v10

    iget v11, v0, Lv5/h;->f:I

    const/16 v12, 0x12

    rsub-int/lit8 v11, v11, 0x12

    invoke-static {v10, v11}, Ljava/lang/Math;->min(II)I

    move-result v10

    iget v11, v0, Lv5/h;->f:I

    invoke-virtual {v1, v11, v2, v10}, Ld7/x;->c(I[BI)V

    iget v2, v0, Lv5/h;->f:I

    add-int/2addr v2, v10

    iput v2, v0, Lv5/h;->f:I

    if-ne v2, v12, :cond_9

    iget-object v2, v9, Ld7/x;->a:[B

    iget-object v10, v0, Lv5/h;->i:Lcom/google/android/exoplayer2/Format;

    const/16 v11, 0xe

    const/16 v15, 0x3c

    const/16 v16, 0x3

    const/16 v3, 0x1f

    const/16 v17, 0x1

    const/4 v8, -0x2

    const/4 v12, -0x1

    if-nez v10, :cond_1b3

    iget-object v10, v0, Lv5/h;->c:Ljava/lang/String;

    const/16 v18, 0x0

    aget-byte v6, v2, v18

    const/16 v13, 0x7f

    if-ne v6, v13, :cond_a0

    new-instance v6, Ld7/w;

    array-length v13, v2

    invoke-direct {v6, v2, v13}, Ld7/w;-><init>([BI)V

    const/16 v22, 0x2

    const/16 v26, 0x8

    goto/16 :goto_156

    :cond_a0
    array-length v6, v2

    invoke-static {v2, v6}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v6

    aget-byte v13, v6, v18

    if-eq v13, v8, :cond_ab

    if-ne v13, v12, :cond_be

    :cond_ab
    const/4 v13, 0x0

    :goto_ac
    array-length v12, v6

    add-int/lit8 v12, v12, -0x1

    if-ge v13, v12, :cond_be

    aget-byte v12, v6, v13

    add-int/lit8 v20, v13, 0x1

    aget-byte v21, v6, v20

    aput-byte v21, v6, v13

    aput-byte v12, v6, v20

    add-int/lit8 v13, v13, 0x2

    goto :goto_ac

    :cond_be
    new-instance v12, Ld7/w;

    array-length v13, v6

    invoke-direct {v12, v6, v13}, Ld7/w;-><init>([BI)V

    aget-byte v13, v6, v18

    if-ne v13, v3, :cond_14d

    new-instance v13, Ld7/w;

    array-length v3, v6

    invoke-direct {v13, v6, v3}, Ld7/w;-><init>([BI)V

    :goto_ce
    invoke-virtual {v13}, Ld7/w;->b()I

    move-result v3

    const/16 v8, 0x10

    if-lt v3, v8, :cond_14d

    invoke-virtual {v13, v7}, Ld7/w;->l(I)V

    invoke-virtual {v13, v11}, Ld7/w;->f(I)I

    move-result v3

    and-int/lit16 v3, v3, 0x3fff

    iget v8, v12, Ld7/w;->c:I

    rsub-int/lit8 v8, v8, 0x8

    invoke-static {v8, v11}, Ljava/lang/Math;->min(II)I

    move-result v8

    const/16 v22, 0x2

    iget v7, v12, Ld7/w;->c:I

    rsub-int/lit8 v23, v7, 0x8

    sub-int v23, v23, v8

    const v24, 0xff00

    shr-int v7, v24, v7

    shl-int v24, v17, v23

    add-int/lit8 v24, v24, -0x1

    or-int v7, v7, v24

    iget-object v4, v12, Ld7/w;->a:[B

    iget v14, v12, Ld7/w;->b:I

    aget-byte v26, v4, v14

    and-int v7, v26, v7

    int-to-byte v7, v7

    aput-byte v7, v4, v14

    rsub-int/lit8 v8, v8, 0xe

    ushr-int v26, v3, v8

    shl-int v23, v26, v23

    or-int v7, v7, v23

    int-to-byte v7, v7

    aput-byte v7, v4, v14

    add-int/lit8 v14, v14, 0x1

    :goto_112
    if-le v8, v5, :cond_127

    iget-object v4, v12, Ld7/w;->a:[B

    add-int/lit8 v7, v14, 0x1

    add-int/lit8 v23, v8, -0x8

    const/16 v26, 0x8

    ushr-int v5, v3, v23

    int-to-byte v5, v5

    aput-byte v5, v4, v14

    add-int/lit8 v8, v8, -0x8

    move v14, v7

    const/16 v5, 0x8

    goto :goto_112

    :cond_127
    const/16 v26, 0x8

    rsub-int/lit8 v4, v8, 0x8

    iget-object v5, v12, Ld7/w;->a:[B

    aget-byte v7, v5, v14

    shl-int v23, v17, v4

    add-int/lit8 v23, v23, -0x1

    and-int v7, v7, v23

    int-to-byte v7, v7

    aput-byte v7, v5, v14

    shl-int v8, v17, v8

    add-int/lit8 v8, v8, -0x1

    and-int/2addr v3, v8

    shl-int/2addr v3, v4

    or-int/2addr v3, v7

    int-to-byte v3, v3

    aput-byte v3, v5, v14

    invoke-virtual {v12, v11}, Ld7/w;->l(I)V

    invoke-virtual {v12}, Ld7/w;->a()V

    const/16 v5, 0x8

    const/4 v7, 0x2

    const/4 v8, -0x2

    goto :goto_ce

    :cond_14d
    const/16 v22, 0x2

    const/16 v26, 0x8

    array-length v3, v6

    invoke-virtual {v12, v3, v6}, Ld7/w;->i(I[B)V

    move-object v6, v12

    :goto_156
    invoke-virtual {v6, v15}, Ld7/w;->l(I)V

    const/4 v3, 0x6

    invoke-virtual {v6, v3}, Ld7/w;->f(I)I

    move-result v4

    sget-object v3, Le5/u;->a:[I

    aget v3, v3, v4

    const/4 v4, 0x4

    invoke-virtual {v6, v4}, Ld7/w;->f(I)I

    move-result v5

    sget-object v4, Le5/u;->b:[I

    aget v4, v4, v5

    const/4 v5, 0x5

    invoke-virtual {v6, v5}, Ld7/w;->f(I)I

    move-result v7

    const/16 v5, 0x1d

    if-lt v7, v5, :cond_176

    const/4 v5, -0x1

    goto :goto_17e

    :cond_176
    sget-object v5, Le5/u;->c:[I

    aget v5, v5, v7

    mul-int/lit16 v5, v5, 0x3e8

    div-int/lit8 v5, v5, 0x2

    :goto_17e
    const/16 v7, 0xa

    invoke-virtual {v6, v7}, Ld7/w;->l(I)V

    const/4 v7, 0x2

    invoke-virtual {v6, v7}, Ld7/w;->f(I)I

    move-result v6

    if-lez v6, :cond_18c

    const/4 v6, 0x1

    goto :goto_18d

    :cond_18c
    const/4 v6, 0x0

    :goto_18d
    add-int/2addr v3, v6

    new-instance v6, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v6}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v10, v6, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v7, "audio/vnd.dts"

    iput-object v7, v6, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v5, v6, Lcom/google/android/exoplayer2/Format$b;->f:I

    iput v3, v6, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v4, v6, Lcom/google/android/exoplayer2/Format$b;->y:I

    const/4 v3, 0x0

    iput-object v3, v6, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iget-object v3, v0, Lv5/h;->b:Ljava/lang/String;

    iput-object v3, v6, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v6}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    iput-object v3, v0, Lv5/h;->i:Lcom/google/android/exoplayer2/Format;

    iget-object v4, v0, Lv5/h;->d:Ll5/w;

    invoke-interface {v4, v3}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    goto :goto_1b7

    :cond_1b3
    const/16 v18, 0x0

    const/16 v26, 0x8

    :goto_1b7
    aget-byte v3, v2, v18

    const/4 v4, 0x7

    const/4 v5, -0x2

    if-eq v3, v5, :cond_215

    const/4 v5, -0x1

    if-eq v3, v5, :cond_1ff

    const/16 v5, 0x1f

    if-eq v3, v5, :cond_1e2

    const/16 v19, 0x5

    aget-byte v5, v2, v19

    and-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0xc

    const/16 v25, 0x6

    aget-byte v6, v2, v25

    and-int/lit16 v6, v6, 0xff

    const/16 v24, 0x4

    shl-int/lit8 v6, v6, 0x4

    or-int/2addr v5, v6

    aget-byte v6, v2, v4

    :goto_1d9
    and-int/lit16 v6, v6, 0xf0

    shr-int/lit8 v6, v6, 0x4

    or-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x0

    goto :goto_229

    :cond_1e2
    const/16 v24, 0x4

    const/16 v25, 0x6

    aget-byte v5, v2, v25

    and-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0xc

    aget-byte v6, v2, v4

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x4

    or-int/2addr v5, v6

    aget-byte v6, v2, v26

    :goto_1f5
    and-int/2addr v6, v15

    const/16 v22, 0x2

    shr-int/lit8 v6, v6, 0x2

    or-int/2addr v5, v6

    add-int/lit8 v5, v5, 0x1

    const/4 v6, 0x1

    goto :goto_229

    :cond_1ff
    aget-byte v5, v2, v4

    and-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0xc

    const/16 v25, 0x6

    aget-byte v6, v2, v25

    and-int/lit16 v6, v6, 0xff

    const/16 v24, 0x4

    shl-int/lit8 v6, v6, 0x4

    or-int/2addr v5, v6

    const/16 v6, 0x9

    aget-byte v6, v2, v6

    goto :goto_1f5

    :cond_215
    const/16 v24, 0x4

    aget-byte v5, v2, v24

    and-int/lit8 v5, v5, 0x3

    shl-int/lit8 v5, v5, 0xc

    aget-byte v6, v2, v4

    and-int/lit16 v6, v6, 0xff

    shl-int/lit8 v6, v6, 0x4

    or-int/2addr v5, v6

    const/16 v25, 0x6

    aget-byte v6, v2, v25

    goto :goto_1d9

    :goto_229
    if-eqz v6, :cond_22e

    mul-int/lit8 v5, v5, 0x10

    div-int/2addr v5, v11

    :cond_22e
    iput v5, v0, Lv5/h;->j:I

    const/4 v5, -0x2

    if-eq v3, v5, :cond_26d

    const/4 v5, -0x1

    if-eq v3, v5, :cond_261

    const/16 v5, 0x1f

    if-eq v3, v5, :cond_250

    const/16 v24, 0x4

    aget-byte v3, v2, v24

    and-int/lit8 v3, v3, 0x1

    const/16 v25, 0x6

    shl-int/lit8 v3, v3, 0x6

    const/16 v19, 0x5

    aget-byte v2, v2, v19

    and-int/lit16 v2, v2, 0xfc

    const/16 v22, 0x2

    :goto_24c
    shr-int/lit8 v2, v2, 0x2

    or-int/2addr v2, v3

    goto :goto_280

    :cond_250
    const/16 v19, 0x5

    const/16 v22, 0x2

    const/16 v24, 0x4

    const/16 v25, 0x6

    aget-byte v3, v2, v19

    and-int/2addr v3, v4

    shl-int/lit8 v3, v3, 0x4

    aget-byte v2, v2, v25

    :goto_25f
    and-int/2addr v2, v15

    goto :goto_24c

    :cond_261
    const/16 v22, 0x2

    const/16 v24, 0x4

    aget-byte v3, v2, v24

    and-int/2addr v3, v4

    shl-int/lit8 v3, v3, 0x4

    aget-byte v2, v2, v4

    goto :goto_25f

    :cond_26d
    const/16 v19, 0x5

    const/16 v22, 0x2

    const/16 v24, 0x4

    aget-byte v3, v2, v19

    and-int/lit8 v3, v3, 0x1

    const/16 v25, 0x6

    shl-int/lit8 v3, v3, 0x6

    aget-byte v2, v2, v24

    and-int/lit16 v2, v2, 0xfc

    goto :goto_24c

    :goto_280
    add-int/lit8 v2, v2, 0x1

    mul-int/lit8 v2, v2, 0x20

    int-to-long v2, v2

    const-wide/32 v4, 0xf4240

    mul-long v2, v2, v4

    iget-object v4, v0, Lv5/h;->i:Lcom/google/android/exoplayer2/Format;

    iget v4, v4, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v4, v4

    div-long/2addr v2, v4

    long-to-int v3, v2

    int-to-long v2, v3

    iput-wide v2, v0, Lv5/h;->h:J

    const/4 v2, 0x0

    invoke-virtual {v9, v2}, Ld7/x;->A(I)V

    iget-object v2, v0, Lv5/h;->d:Ll5/w;

    const/16 v3, 0x12

    invoke-interface {v2, v3, v9}, Ll5/w;->a(ILd7/x;)V

    const/4 v7, 0x2

    iput v7, v0, Lv5/h;->e:I

    goto/16 :goto_9

    :cond_2a4
    const/16 v16, 0x3

    const/16 v17, 0x1

    const/16 v26, 0x8

    :cond_2aa
    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v2

    if-lez v2, :cond_9

    iget v2, v0, Lv5/h;->g:I

    shl-int/lit8 v2, v2, 0x8

    iput v2, v0, Lv5/h;->g:I

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v3

    or-int/2addr v2, v3

    iput v2, v0, Lv5/h;->g:I

    const v3, 0x7ffe8001

    if-eq v2, v3, :cond_2d1

    const v3, -0x180fe80

    if-eq v2, v3, :cond_2d1

    const v3, 0x1fffe800

    if-eq v2, v3, :cond_2d1

    const v3, -0xe0ff18

    if-ne v2, v3, :cond_2aa

    :cond_2d1
    iget-object v3, v9, Ld7/x;->a:[B

    shr-int/lit8 v4, v2, 0x18

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/16 v18, 0x0

    aput-byte v4, v3, v18

    shr-int/lit8 v4, v2, 0x10

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    aput-byte v4, v3, v17

    shr-int/lit8 v4, v2, 0x8

    and-int/lit16 v4, v4, 0xff

    int-to-byte v4, v4

    const/16 v22, 0x2

    aput-byte v4, v3, v22

    and-int/lit16 v2, v2, 0xff

    int-to-byte v2, v2

    aput-byte v2, v3, v16

    const/4 v4, 0x4

    iput v4, v0, Lv5/h;->f:I

    const/4 v2, 0x0

    iput v2, v0, Lv5/h;->g:I

    const/4 v2, 0x1

    iput v2, v0, Lv5/h;->e:I

    goto/16 :goto_9

    :cond_2fc
    return-void
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 4

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/h;->c:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget p2, p2, Lv5/d0$c;->d:I

    const/4 v0, 0x1

    invoke-interface {p1, p2, v0}, Ll5/j;->b(II)Ll5/w;

    move-result-object p1

    iput-object p1, p0, Lv5/h;->d:Ll5/w;

    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f(IJ)V
    .registers 6

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long p1, p2, v0

    if-eqz p1, :cond_b

    iput-wide p2, p0, Lv5/h;->k:J

    :cond_b
    return-void
.end method
