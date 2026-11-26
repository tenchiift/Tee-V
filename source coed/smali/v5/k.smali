###### Class v5.k (v5.k)
.class public final Lv5/k;
.super Ljava/lang/Object;

# interfaces
.implements Lv5/j;


# static fields
.field public static final q:[D


# instance fields
.field public a:Ljava/lang/String;

.field public b:Ll5/w;

.field public final c:Lv5/e0;

.field public final d:Ld7/x;

.field public final e:Lv5/r;

.field public final f:[Z

.field public final g:Lv5/k$a;

.field public h:J

.field public i:Z

.field public j:Z

.field public k:J

.field public l:J

.field public m:J

.field public n:J

.field public o:Z

.field public p:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x8

    new-array v0, v0, [D

    fill-array-data v0, :array_a

    sput-object v0, Lv5/k;->q:[D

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

.method public constructor <init>(Lv5/e0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv5/k;->c:Lv5/e0;

    const/4 v0, 0x4

    new-array v0, v0, [Z

    iput-object v0, p0, Lv5/k;->f:[Z

    new-instance v0, Lv5/k$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v1, 0x80

    new-array v1, v1, [B

    iput-object v1, v0, Lv5/k$a;->d:[B

    iput-object v0, p0, Lv5/k;->g:Lv5/k$a;

    if-eqz p1, :cond_2a

    new-instance p1, Lv5/r;

    const/16 v0, 0xb2

    invoke-direct {p1, v0}, Lv5/r;-><init>(I)V

    iput-object p1, p0, Lv5/k;->e:Lv5/r;

    new-instance p1, Ld7/x;

    invoke-direct {p1}, Ld7/x;-><init>()V

    iput-object p1, p0, Lv5/k;->d:Ld7/x;

    goto :goto_2f

    :cond_2a
    const/4 p1, 0x0

    iput-object p1, p0, Lv5/k;->e:Lv5/r;

    iput-object p1, p0, Lv5/k;->d:Ld7/x;

    :goto_2f
    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/k;->l:J

    iput-wide v0, p0, Lv5/k;->n:J

    return-void
.end method


# virtual methods
.method public final b()V
    .registers 5

    iget-object v0, p0, Lv5/k;->f:[Z

    invoke-static {v0}, Ld7/t;->a([Z)V

    iget-object v0, p0, Lv5/k;->g:Lv5/k$a;

    const/4 v1, 0x0

    iput-boolean v1, v0, Lv5/k$a;->a:Z

    iput v1, v0, Lv5/k$a;->b:I

    iput v1, v0, Lv5/k$a;->c:I

    iget-object v0, p0, Lv5/k;->e:Lv5/r;

    if-eqz v0, :cond_15

    invoke-virtual {v0}, Lv5/r;->c()V

    :cond_15
    const-wide/16 v2, 0x0

    iput-wide v2, p0, Lv5/k;->h:J

    iput-boolean v1, p0, Lv5/k;->i:Z

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lv5/k;->l:J

    iput-wide v0, p0, Lv5/k;->n:J

    return-void
.end method

.method public final c(Ld7/x;)V
    .registers 24

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lv5/k;->b:Ll5/w;

    invoke-static {v2}, Ld7/a;->e(Ljava/lang/Object;)V

    iget v2, v1, Ld7/x;->b:I

    iget v3, v1, Ld7/x;->c:I

    iget-object v4, v1, Ld7/x;->a:[B

    iget-wide v5, v0, Lv5/k;->h:J

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v7

    int-to-long v7, v7

    add-long/2addr v5, v7

    iput-wide v5, v0, Lv5/k;->h:J

    iget-object v5, v0, Lv5/k;->b:Ll5/w;

    invoke-virtual {v1}, Ld7/x;->a()I

    move-result v6

    invoke-interface {v5, v6, v1}, Ll5/w;->a(ILd7/x;)V

    :goto_22
    iget-object v5, v0, Lv5/k;->f:[Z

    invoke-static {v4, v2, v3, v5}, Ld7/t;->b([BII[Z)I

    move-result v5

    iget-object v6, v0, Lv5/k;->g:Lv5/k$a;

    iget-object v7, v0, Lv5/k;->e:Lv5/r;

    if-ne v5, v3, :cond_3b

    iget-boolean v1, v0, Lv5/k;->j:Z

    if-nez v1, :cond_35

    invoke-virtual {v6, v2, v4, v3}, Lv5/k$a;->a(I[BI)V

    :cond_35
    if-eqz v7, :cond_3a

    invoke-virtual {v7, v2, v4, v3}, Lv5/r;->a(I[BI)V

    :cond_3a
    return-void

    :cond_3b
    iget-object v8, v1, Ld7/x;->a:[B

    add-int/lit8 v9, v5, 0x3

    aget-byte v8, v8, v9

    and-int/lit16 v8, v8, 0xff

    sub-int v10, v5, v2

    iget-boolean v11, v0, Lv5/k;->j:Z

    const/4 v13, 0x0

    if-nez v11, :cond_148

    if-lez v10, :cond_4f

    invoke-virtual {v6, v2, v4, v5}, Lv5/k$a;->a(I[BI)V

    :cond_4f
    if-gez v10, :cond_53

    neg-int v11, v10

    goto :goto_54

    :cond_53
    const/4 v11, 0x0

    :goto_54
    iget-boolean v15, v6, Lv5/k$a;->a:Z

    if-eqz v15, :cond_137

    iget v15, v6, Lv5/k$a;->b:I

    sub-int/2addr v15, v11

    iput v15, v6, Lv5/k$a;->b:I

    iget v11, v6, Lv5/k$a;->c:I

    if-nez v11, :cond_6b

    const/16 v11, 0xb5

    if-ne v8, v11, :cond_6b

    iput v15, v6, Lv5/k$a;->c:I

    move/from16 v21, v3

    goto/16 :goto_140

    :cond_6b
    iput-boolean v13, v6, Lv5/k$a;->a:Z

    iget-object v11, v0, Lv5/k;->a:Ljava/lang/String;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v15, v6, Lv5/k$a;->d:[B

    iget v13, v6, Lv5/k$a;->b:I

    invoke-static {v15, v13}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v13

    const/4 v15, 0x4

    const/16 v17, 0x1

    aget-byte v14, v13, v15

    and-int/lit16 v14, v14, 0xff

    const/16 v18, 0x5

    const/16 v19, 0x4

    aget-byte v15, v13, v18

    and-int/lit16 v12, v15, 0xff

    const/16 v20, 0x6

    move/from16 v21, v3

    aget-byte v3, v13, v20

    and-int/lit16 v3, v3, 0xff

    shl-int/lit8 v14, v14, 0x4

    shr-int/lit8 v12, v12, 0x4

    or-int/2addr v12, v14

    and-int/lit8 v14, v15, 0xf

    const/16 v15, 0x8

    shl-int/2addr v14, v15

    or-int/2addr v3, v14

    const/16 v20, 0x7

    aget-byte v14, v13, v20

    and-int/lit16 v14, v14, 0xf0

    shr-int/lit8 v14, v14, 0x4

    const/4 v15, 0x2

    if-eq v14, v15, :cond_be

    const/4 v15, 0x3

    if-eq v14, v15, :cond_b8

    const/4 v15, 0x4

    if-eq v14, v15, :cond_b0

    const/high16 v14, 0x3f800000    # 1.0f

    goto :goto_c4

    :cond_b0
    mul-int/lit8 v14, v3, 0x79

    int-to-float v14, v14

    mul-int/lit8 v15, v12, 0x64

    :goto_b5
    int-to-float v15, v15

    div-float/2addr v14, v15

    goto :goto_c4

    :cond_b8
    mul-int/lit8 v14, v3, 0x10

    int-to-float v14, v14

    mul-int/lit8 v15, v12, 0x9

    goto :goto_b5

    :cond_be
    mul-int/lit8 v14, v3, 0x4

    int-to-float v14, v14

    mul-int/lit8 v15, v12, 0x3

    goto :goto_b5

    :goto_c4
    new-instance v15, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v15}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v11, v15, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v11, "video/mpeg2"

    iput-object v11, v15, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v12, v15, Lcom/google/android/exoplayer2/Format$b;->p:I

    iput v3, v15, Lcom/google/android/exoplayer2/Format$b;->q:I

    iput v14, v15, Lcom/google/android/exoplayer2/Format$b;->t:F

    invoke-static {v13}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    iput-object v3, v15, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v3, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v3, v15}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    aget-byte v11, v13, v20

    and-int/lit8 v11, v11, 0xf

    add-int/lit8 v11, v11, -0x1

    if-ltz v11, :cond_116

    const/16 v12, 0x8

    if-ge v11, v12, :cond_116

    sget-object v12, Lv5/k;->q:[D

    aget-wide v11, v12, v11

    iget v6, v6, Lv5/k$a;->c:I

    add-int/lit8 v6, v6, 0x9

    aget-byte v6, v13, v6

    and-int/lit8 v13, v6, 0x60

    shr-int/lit8 v13, v13, 0x5

    and-int/lit8 v6, v6, 0x1f

    if-eq v13, v6, :cond_10c

    int-to-double v13, v13

    const-wide/high16 v18, 0x3ff0000000000000L    # 1.0

    add-double v13, v13, v18

    add-int/lit8 v6, v6, 0x1

    move-wide/from16 v18, v11

    int-to-double v11, v6

    div-double/2addr v13, v11

    mul-double v11, v13, v18

    goto :goto_10e

    :cond_10c
    move-wide/from16 v18, v11

    :goto_10e
    const-wide v13, 0x412e848000000000L    # 1000000.0

    div-double/2addr v13, v11

    double-to-long v11, v13

    goto :goto_118

    :cond_116
    const-wide/16 v11, 0x0

    :goto_118
    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-static {v3, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    iget-object v6, v0, Lv5/k;->b:Ll5/w;

    iget-object v11, v3, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v11, Lcom/google/android/exoplayer2/Format;

    invoke-interface {v6, v11}, Ll5/w;->b(Lcom/google/android/exoplayer2/Format;)V

    iget-object v3, v3, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Ljava/lang/Long;

    invoke-virtual {v3}, Ljava/lang/Long;->longValue()J

    move-result-wide v11

    iput-wide v11, v0, Lv5/k;->k:J

    const/4 v3, 0x1

    iput-boolean v3, v0, Lv5/k;->j:Z

    goto :goto_14a

    :cond_137
    move/from16 v21, v3

    const/4 v3, 0x1

    const/16 v11, 0xb3

    if-ne v8, v11, :cond_140

    iput-boolean v3, v6, Lv5/k$a;->a:Z

    :cond_140
    :goto_140
    sget-object v3, Lv5/k$a;->e:[B

    const/4 v11, 0x0

    const/4 v15, 0x3

    invoke-virtual {v6, v11, v3, v15}, Lv5/k$a;->a(I[BI)V

    goto :goto_14a

    :cond_148
    move/from16 v21, v3

    :goto_14a
    if-eqz v7, :cond_183

    if-lez v10, :cond_153

    invoke-virtual {v7, v2, v4, v5}, Lv5/r;->a(I[BI)V

    const/4 v11, 0x0

    goto :goto_154

    :cond_153
    neg-int v11, v10

    :goto_154
    invoke-virtual {v7, v11}, Lv5/r;->b(I)Z

    move-result v2

    if-eqz v2, :cond_172

    iget-object v2, v7, Lv5/r;->d:[B

    iget v3, v7, Lv5/r;->e:I

    invoke-static {v3, v2}, Ld7/t;->d(I[B)I

    move-result v2

    sget v3, Ld7/j0;->a:I

    iget-object v3, v7, Lv5/r;->d:[B

    iget-object v6, v0, Lv5/k;->d:Ld7/x;

    invoke-virtual {v6, v2, v3}, Ld7/x;->y(I[B)V

    iget-object v2, v0, Lv5/k;->c:Lv5/e0;

    iget-wide v10, v0, Lv5/k;->n:J

    invoke-virtual {v2, v10, v11, v6}, Lv5/e0;->a(JLd7/x;)V

    :cond_172
    const/16 v2, 0xb2

    if-ne v8, v2, :cond_183

    iget-object v2, v1, Ld7/x;->a:[B

    add-int/lit8 v3, v5, 0x2

    aget-byte v2, v2, v3

    const/4 v3, 0x1

    if-ne v2, v3, :cond_184

    invoke-virtual {v7, v8}, Lv5/r;->d(I)V

    goto :goto_184

    :cond_183
    const/4 v3, 0x1

    :cond_184
    :goto_184
    if-eqz v8, :cond_192

    const/16 v11, 0xb3

    if-ne v8, v11, :cond_18b

    goto :goto_192

    :cond_18b
    const/16 v2, 0xb8

    if-ne v8, v2, :cond_1f5

    iput-boolean v3, v0, Lv5/k;->o:Z

    goto :goto_1f5

    :cond_192
    :goto_192
    sub-int v15, v21, v5

    iget-boolean v2, v0, Lv5/k;->p:Z

    const-wide v5, -0x7fffffffffffffffL    # -4.9E-324

    if-eqz v2, :cond_1bb

    iget-boolean v2, v0, Lv5/k;->j:Z

    if-eqz v2, :cond_1bb

    iget-wide v11, v0, Lv5/k;->n:J

    cmp-long v2, v11, v5

    if-eqz v2, :cond_1bb

    iget-boolean v13, v0, Lv5/k;->o:Z

    iget-wide v2, v0, Lv5/k;->h:J

    move-wide/from16 v18, v5

    iget-wide v5, v0, Lv5/k;->m:J

    sub-long/2addr v2, v5

    long-to-int v3, v2

    sub-int v14, v3, v15

    iget-object v10, v0, Lv5/k;->b:Ll5/w;

    const/16 v16, 0x0

    invoke-interface/range {v10 .. v16}, Ll5/w;->d(JIIILl5/w$a;)V

    goto :goto_1bd

    :cond_1bb
    move-wide/from16 v18, v5

    :goto_1bd
    iget-boolean v2, v0, Lv5/k;->i:Z

    if-eqz v2, :cond_1c9

    iget-boolean v2, v0, Lv5/k;->p:Z

    if-eqz v2, :cond_1c6

    goto :goto_1c9

    :cond_1c6
    const/4 v3, 0x1

    const/4 v11, 0x0

    goto :goto_1ee

    :cond_1c9
    :goto_1c9
    iget-wide v2, v0, Lv5/k;->h:J

    int-to-long v5, v15

    sub-long/2addr v2, v5

    iput-wide v2, v0, Lv5/k;->m:J

    iget-wide v2, v0, Lv5/k;->l:J

    cmp-long v5, v2, v18

    if-eqz v5, :cond_1d6

    goto :goto_1e2

    :cond_1d6
    iget-wide v2, v0, Lv5/k;->n:J

    cmp-long v5, v2, v18

    if-eqz v5, :cond_1e0

    iget-wide v5, v0, Lv5/k;->k:J

    add-long/2addr v2, v5

    goto :goto_1e2

    :cond_1e0
    move-wide/from16 v2, v18

    :goto_1e2
    iput-wide v2, v0, Lv5/k;->n:J

    const/4 v11, 0x0

    iput-boolean v11, v0, Lv5/k;->o:Z

    move-wide/from16 v2, v18

    iput-wide v2, v0, Lv5/k;->l:J

    const/4 v3, 0x1

    iput-boolean v3, v0, Lv5/k;->i:Z

    :goto_1ee
    if-nez v8, :cond_1f2

    const/4 v13, 0x1

    goto :goto_1f3

    :cond_1f2
    const/4 v13, 0x0

    :goto_1f3
    iput-boolean v13, v0, Lv5/k;->p:Z

    :cond_1f5
    :goto_1f5
    move v2, v9

    move/from16 v3, v21

    goto/16 :goto_22
.end method

.method public final d(Ll5/j;Lv5/d0$c;)V
    .registers 5

    invoke-virtual {p2}, Lv5/d0$c;->a()V

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget-object v0, p2, Lv5/d0$c;->e:Ljava/lang/String;

    iput-object v0, p0, Lv5/k;->a:Ljava/lang/String;

    invoke-virtual {p2}, Lv5/d0$c;->b()V

    iget v0, p2, Lv5/d0$c;->d:I

    const/4 v1, 0x2

    invoke-interface {p1, v0, v1}, Ll5/j;->b(II)Ll5/w;

    move-result-object v0

    iput-object v0, p0, Lv5/k;->b:Ll5/w;

    iget-object v0, p0, Lv5/k;->c:Lv5/e0;

    if-eqz v0, :cond_1d

    invoke-virtual {v0, p1, p2}, Lv5/e0;->b(Ll5/j;Lv5/d0$c;)V

    :cond_1d
    return-void
.end method

.method public final e()V
    .registers 1

    return-void
.end method

.method public final f(IJ)V
    .registers 4

    iput-wide p2, p0, Lv5/k;->l:J

    return-void
.end method

###### Class v5.k.a (v5.k$a)
.class public final Lv5/k$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final e:[B


# instance fields
.field public a:Z

.field public b:I

.field public c:I

.field public d:[B


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x3

    new-array v0, v0, [B

    fill-array-data v0, :array_a

    sput-object v0, Lv5/k$a;->e:[B

    return-void

    nop

    :array_a
    .array-data 1
        0x0t
        0x0t
        0x1t
    .end array-data
.end method


# virtual methods
.method public final a(I[BI)V
    .registers 7

    iget-boolean v0, p0, Lv5/k$a;->a:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    sub-int/2addr p3, p1

    iget-object v0, p0, Lv5/k$a;->d:[B

    array-length v1, v0

    iget v2, p0, Lv5/k$a;->b:I

    add-int/2addr v2, p3

    if-ge v1, v2, :cond_16

    mul-int/lit8 v2, v2, 0x2

    invoke-static {v0, v2}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v0

    iput-object v0, p0, Lv5/k$a;->d:[B

    :cond_16
    iget-object v0, p0, Lv5/k$a;->d:[B

    iget v1, p0, Lv5/k$a;->b:I

    invoke-static {p2, p1, v0, v1, p3}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget p1, p0, Lv5/k$a;->b:I

    add-int/2addr p1, p3

    iput p1, p0, Lv5/k$a;->b:I

    return-void
.end method
