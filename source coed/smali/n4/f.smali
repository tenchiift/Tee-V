###### Class n4.f (n4.f)
.class public final Ln4/f;
.super Ln4/e;


# static fields
.field public static final m:[D


# instance fields
.field public b:Z

.field public c:J

.field public final d:[Z

.field public final e:Ln4/f$a;

.field public f:Z

.field public g:J

.field public h:J

.field public i:Z

.field public j:Z

.field public k:J

.field public l:J


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [D

    fill-array-data v0, :array_a

    sput-object v0, Ln4/f;->m:[D

    return-void

    :array_a
    .array-data 8
        0x4037f9dcb5112287L    # 23.976023976023978
        0x4038000000000000L    # 24.0
        0x4039000000000000L    # 25.0
        0x403df853e2556b28L    # 29.97002997002997
        0x403e000000000000L    # 30.0
        0x4049000000000000L    # 50.0
        0x404df853e2556b28L    # 59.94005994005994
        0x404e000000000000L    # 60.0
    .end array-data
.end method

.method public constructor <init>(Li4/m;)V
    .registers 3

    invoke-direct {p0, p1}, Ln4/e;-><init>(Li4/m;)V

    const/4 p1, 0x4

    new-array p1, p1, [Z

    iput-object p1, p0, Ln4/f;->d:[Z

    new-instance p1, Ln4/f$a;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x80

    new-array v0, v0, [B

    iput-object v0, p1, Ln4/f$a;->d:[B

    iput-object p1, p0, Ln4/f;->e:Ln4/f$a;

    return-void
.end method


# virtual methods
.method public final a(Lb5/m;)V
    .registers 27

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v2

    if-lez v2, :cond_172

    iget v2, v1, Lb5/m;->b:I

    iget v3, v1, Lb5/m;->c:I

    iget-object v4, v1, Lb5/m;->a:[B

    iget-wide v5, v0, Ln4/f;->g:J

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Ln4/f;->g:J

    invoke-virtual {v1}, Lb5/m;->a()I

    move-result v5

    iget-object v6, v0, Ln4/e;->a:Li4/m;

    invoke-interface {v6, v5, v1}, Li4/m;->i(ILb5/m;)V

    move v5, v2

    :goto_24
    iget-object v7, v0, Ln4/f;->d:[Z

    invoke-static {v4, v2, v3, v7}, Lb5/k;->b([BII[Z)I

    move-result v2

    iget-object v7, v0, Ln4/f;->e:Ln4/f$a;

    if-ne v2, v3, :cond_36

    iget-boolean v1, v0, Ln4/f;->b:Z

    if-nez v1, :cond_172

    invoke-virtual {v7, v5, v4, v3}, Ln4/f$a;->a(I[BI)V

    return-void

    :cond_36
    iget-object v8, v1, Lb5/m;->a:[B

    add-int/lit8 v9, v2, 0x3

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    iget-boolean v10, v0, Ln4/f;->b:Z

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-nez v10, :cond_11a

    sub-int v10, v2, v5

    if-lez v10, :cond_4b

    invoke-virtual {v7, v5, v4, v2}, Ln4/f$a;->a(I[BI)V

    :cond_4b
    if-gez v10, :cond_4f

    neg-int v5, v10

    goto :goto_50

    :cond_4f
    const/4 v5, 0x0

    :goto_50
    iget-boolean v10, v7, Ln4/f$a;->a:Z

    if-eqz v10, :cond_113

    iget v10, v7, Ln4/f$a;->c:I

    if-nez v10, :cond_62

    const/16 v10, 0xb5

    if-ne v8, v10, :cond_62

    iget v5, v7, Ln4/f$a;->b:I

    iput v5, v7, Ln4/f$a;->c:I

    goto/16 :goto_11a

    :cond_62
    iget v10, v7, Ln4/f$a;->b:I

    sub-int/2addr v10, v5

    iput v10, v7, Ln4/f$a;->b:I

    iput-boolean v12, v7, Ln4/f$a;->a:Z

    iget-object v5, v7, Ln4/f$a;->d:[B

    invoke-static {v5, v10}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v5

    const/4 v10, 0x4

    aget-byte v13, v5, v10

    and-int/lit16 v13, v13, 0xff

    const/4 v14, 0x5

    aget-byte v15, v5, v14

    const/16 v16, 0x5

    and-int/lit16 v14, v15, 0xff

    const/16 v17, 0x6

    aget-byte v12, v5, v17

    and-int/lit16 v12, v12, 0xff

    shl-int/2addr v13, v10

    shr-int/2addr v14, v10

    or-int v21, v13, v14

    and-int/lit8 v13, v15, 0xf

    const/16 v14, 0x8

    shl-int/2addr v13, v14

    or-int v22, v13, v12

    const/4 v12, 0x7

    aget-byte v13, v5, v12

    and-int/lit16 v13, v13, 0xf0

    shr-int/2addr v13, v10

    const/4 v15, 0x2

    if-eq v13, v15, :cond_af

    const/4 v15, 0x3

    if-eq v13, v15, :cond_a9

    if-eq v13, v10, :cond_9f

    const/high16 v10, 0x3f800000    # 1.0f

    const/high16 v24, 0x3f800000    # 1.0f

    goto :goto_b5

    :cond_9f
    mul-int/lit8 v10, v22, 0x79

    int-to-float v10, v10

    mul-int/lit8 v13, v21, 0x64

    :goto_a4
    int-to-float v13, v13

    div-float/2addr v10, v13

    move/from16 v24, v10

    goto :goto_b5

    :cond_a9
    mul-int/lit8 v10, v22, 0x10

    int-to-float v10, v10

    mul-int/lit8 v13, v21, 0x9

    goto :goto_a4

    :cond_af
    mul-int/lit8 v10, v22, 0x4

    int-to-float v10, v10

    mul-int/lit8 v13, v21, 0x3

    goto :goto_a4

    :goto_b5
    const-wide/16 v19, -0x1

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v23

    const-string v18, "video/mpeg2"

    invoke-static/range {v18 .. v24}, Lcom/google/android/exoplayer/MediaFormat;->h(Ljava/lang/String;JIILjava/util/List;F)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v10

    aget-byte v12, v5, v12

    and-int/lit8 v12, v12, 0xf

    sub-int/2addr v12, v11

    if-ltz v12, :cond_f4

    if-ge v12, v14, :cond_f4

    sget-object v13, Ln4/f;->m:[D

    aget-wide v12, v13, v12

    iget v7, v7, Ln4/f$a;->c:I

    add-int/lit8 v7, v7, 0x9

    aget-byte v5, v5, v7

    and-int/lit8 v7, v5, 0x60

    shr-int/lit8 v7, v7, 0x5

    and-int/lit8 v5, v5, 0x1f

    if-eq v7, v5, :cond_ea

    int-to-double v14, v7

    const-wide/high16 v16, 0x3ff0000000000000L    # 1.0

    add-double v14, v14, v16

    add-int/lit8 v5, v5, 0x1

    move-wide/from16 v18, v12

    int-to-double v11, v5

    div-double/2addr v14, v11

    mul-double v12, v14, v18

    goto :goto_ec

    :cond_ea
    move-wide/from16 v18, v12

    :goto_ec
    const-wide v14, 0x412e848000000000L    # 1000000.0

    div-double/2addr v14, v12

    double-to-long v11, v14

    goto :goto_f6

    :cond_f4
    const-wide/16 v11, 0x0

    :goto_f6
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-static {v10, v5}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v5

    iget-object v7, v5, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Lcom/google/android/exoplayer/MediaFormat;

    invoke-interface {v6, v7}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    iget-object v5, v5, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v5, Ljava/lang/Long;

    invoke-virtual {v5}, Ljava/lang/Long;->longValue()J

    move-result-wide v10

    iput-wide v10, v0, Ln4/f;->c:J

    const/4 v5, 0x1

    iput-boolean v5, v0, Ln4/f;->b:Z

    goto :goto_11a

    :cond_113
    const/4 v5, 0x1

    const/16 v10, 0xb3

    if-ne v8, v10, :cond_11a

    iput-boolean v5, v7, Ln4/f$a;->a:Z

    :cond_11a
    :goto_11a
    iget-boolean v5, v0, Ln4/f;->b:Z

    if-eqz v5, :cond_16e

    const/16 v5, 0xb8

    if-eq v8, v5, :cond_124

    if-nez v8, :cond_16e

    :cond_124
    sub-int v23, v3, v2

    iget-boolean v7, v0, Ln4/f;->f:Z

    if-eqz v7, :cond_149

    iget-boolean v7, v0, Ln4/f;->j:Z

    iget-wide v10, v0, Ln4/f;->g:J

    iget-wide v12, v0, Ln4/f;->k:J

    sub-long/2addr v10, v12

    long-to-int v11, v10

    sub-int v22, v11, v23

    iget-wide v10, v0, Ln4/f;->l:J

    const/16 v24, 0x0

    iget-object v12, v0, Ln4/e;->a:Li4/m;

    move/from16 v21, v7

    move-wide/from16 v19, v10

    move-object/from16 v18, v12

    invoke-interface/range {v18 .. v24}, Li4/m;->g(JIII[B)V

    move/from16 v7, v23

    const/4 v10, 0x0

    iput-boolean v10, v0, Ln4/f;->j:Z

    goto :goto_14c

    :cond_149
    move/from16 v7, v23

    const/4 v10, 0x0

    :goto_14c
    if-ne v8, v5, :cond_154

    iput-boolean v10, v0, Ln4/f;->f:Z

    const/4 v5, 0x1

    iput-boolean v5, v0, Ln4/f;->j:Z

    goto :goto_16e

    :cond_154
    iget-boolean v5, v0, Ln4/f;->i:Z

    if-eqz v5, :cond_15b

    iget-wide v10, v0, Ln4/f;->h:J

    goto :goto_160

    :cond_15b
    iget-wide v10, v0, Ln4/f;->l:J

    iget-wide v12, v0, Ln4/f;->c:J

    add-long/2addr v10, v12

    :goto_160
    iput-wide v10, v0, Ln4/f;->l:J

    iget-wide v10, v0, Ln4/f;->g:J

    int-to-long v7, v7

    sub-long/2addr v10, v7

    iput-wide v10, v0, Ln4/f;->k:J

    const/4 v10, 0x0

    iput-boolean v10, v0, Ln4/f;->i:Z

    const/4 v5, 0x1

    iput-boolean v5, v0, Ln4/f;->f:Z

    :cond_16e
    :goto_16e
    move v5, v2

    move v2, v9

    goto/16 :goto_24

    :cond_172
    return-void
.end method

.method public final b()V
    .registers 1

    return-void
.end method

.method public final c(JZ)V
    .registers 6

    const-wide/16 v0, -0x1

    cmp-long p3, p1, v0

    if-eqz p3, :cond_8

    const/4 p3, 0x1

    goto :goto_9

    :cond_8
    const/4 p3, 0x0

    :goto_9
    iput-boolean p3, p0, Ln4/f;->i:Z

    if-eqz p3, :cond_f

    iput-wide p1, p0, Ln4/f;->h:J

    :cond_f
    return-void
.end method

.method public final d()V
    .registers 3

    iget-object v0, p0, Ln4/f;->d:[Z

    invoke-static {v0}, Lb5/k;->a([Z)V

    iget-object v0, p0, Ln4/f;->e:Ln4/f$a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Ln4/f$a;->a:Z

    iput v1, v0, Ln4/f$a;->b:I

    iput v1, v0, Ln4/f$a;->c:I

    iput-boolean v1, p0, Ln4/f;->i:Z

    iput-boolean v1, p0, Ln4/f;->f:Z

    const-wide/16 v0, 0x0

    iput-wide v0, p0, Ln4/f;->g:J

    return-void
.end method

###### Class n4.f.a (n4.f$a)
.class public final Ln4/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:[B


# virtual methods
.method public final a(I[BI)V
    .registers 7

    iget-boolean v0, p0, Ln4/f$a;->a:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    sub-int/2addr p3, p1

    iget-object v0, p0, Ln4/f$a;->d:[B

    array-length v1, v0

    iget v2, p0, Ln4/f$a;->b:I

    add-int/2addr v2, p3

    if-ge v1, v2, :cond_16

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Ln4/f$a;->d:[B

    :cond_16
    iget-object v0, p0, Ln4/f$a;->d:[B

    iget v1, p0, Ln4/f$a;->b:I

    invoke-static {p2, p1, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Ln4/f$a;->b:I

    add-int/2addr p1, p3

    iput p1, p0, Ln4/f$a;->b:I

    return-void
.end method
