###### Class k4.c (k4.c)
.class public final Lk4/c;
.super Ljava/lang/Object;

# interfaces
.implements Li4/e;


# static fields
.field public static final m:I

.field public static final n:I

.field public static final o:I


# instance fields
.field public final b:J

.field public final c:Lb5/m;

.field public final d:Lb5/j;

.field public e:Li4/f;

.field public f:Li4/m;

.field public g:I

.field public h:Li4/i;

.field public i:Lk4/c$a;

.field public j:J

.field public k:J

.field public l:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const-string v0, "Xing"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lk4/c;->m:I

    const-string v0, "Info"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lk4/c;->n:I

    const-string v0, "VBRI"

    invoke-static {v0}, Lb5/r;->g(Ljava/lang/String;)I

    move-result v0

    sput v0, Lk4/c;->o:I

    return-void
.end method

.method public constructor <init>()V
    .registers 3

    const-wide/16 v0, -0x1

    invoke-direct {p0, v0, v1}, Lk4/c;-><init>(J)V

    return-void
.end method

.method public constructor <init>(J)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lk4/c;->b:J

    new-instance p1, Lb5/m;

    const/4 p2, 0x4

    invoke-direct {p1, p2}, Lb5/m;-><init>(I)V

    iput-object p1, p0, Lk4/c;->c:Lb5/m;

    new-instance p1, Lb5/j;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lk4/c;->d:Lb5/j;

    const-wide/16 p1, -0x1

    iput-wide p1, p0, Lk4/c;->j:J

    return-void
.end method


# virtual methods
.method public final a(Li4/b;Z)Z
    .registers 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v2, 0x0

    iput v2, v1, Li4/b;->e:I

    iget-wide v3, v1, Li4/b;->c:J

    const-wide/16 v5, 0x0

    const/4 v7, 0x4

    const/4 v8, 0x1

    cmp-long v9, v3, v5

    if-nez v9, :cond_213

    sget v3, Lk4/b;->a:I

    new-instance v3, Lb5/m;

    const/16 v4, 0xa

    invoke-direct {v3, v4}, Lb5/m;-><init>(I)V

    const/4 v6, 0x0

    const/4 v9, 0x0

    :goto_1c
    iget-object v10, v3, Lb5/m;->a:[B

    invoke-virtual {v1, v10, v2, v4, v2}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v3, v2}, Lb5/m;->w(I)V

    invoke-virtual {v3}, Lb5/m;->p()I

    move-result v10

    sget v11, Lk4/b;->a:I

    if-eq v10, v11, :cond_44

    iput v2, v1, Li4/b;->e:I

    invoke-virtual {v1, v9, v2}, Li4/b;->a(IZ)Z

    iput-object v6, v0, Lk4/c;->h:Li4/i;

    iget-wide v3, v1, Li4/b;->c:J

    iget v5, v1, Li4/b;->e:I

    int-to-long v5, v5

    add-long/2addr v3, v5

    long-to-int v4, v3

    if-nez p2, :cond_3f

    invoke-virtual {v1, v4}, Li4/b;->f(I)V

    :cond_3f
    const/4 v3, 0x0

    :goto_40
    const/4 v5, 0x0

    const/4 v6, 0x0

    goto/16 :goto_217

    :cond_44
    invoke-virtual {v3}, Lb5/m;->n()I

    move-result v10

    invoke-virtual {v3}, Lb5/m;->n()I

    move-result v11

    invoke-virtual {v3}, Lb5/m;->n()I

    move-result v12

    invoke-virtual {v3}, Lb5/m;->m()I

    move-result v13

    if-nez v6, :cond_206

    const/16 v14, 0xff

    if-eq v11, v14, :cond_206

    const/4 v11, 0x2

    if-lt v10, v11, :cond_206

    if-gt v10, v7, :cond_206

    const/high16 v15, 0x300000

    if-gt v13, v15, :cond_206

    if-ne v10, v11, :cond_6d

    and-int/lit8 v15, v12, 0x3f

    if-nez v15, :cond_206

    and-int/lit8 v15, v12, 0x40

    if-nez v15, :cond_206

    :cond_6d
    const/4 v15, 0x3

    if-ne v10, v15, :cond_74

    and-int/lit8 v16, v12, 0x1f

    if-nez v16, :cond_206

    :cond_74
    if-ne v10, v7, :cond_7a

    and-int/lit8 v16, v12, 0xf

    if-nez v16, :cond_206

    :cond_7a
    new-array v6, v13, [B

    invoke-virtual {v1, v6, v2, v13, v2}, Li4/b;->b([BIIZ)Z

    new-instance v5, Lb5/m;

    invoke-direct {v5, v6}, Lb5/m;-><init>([B)V

    if-eq v10, v7, :cond_b1

    and-int/lit16 v4, v12, 0x80

    if-eqz v4, :cond_ae

    move v11, v13

    const/4 v4, 0x0

    const/16 v17, 0x2

    :goto_8e
    add-int/lit8 v7, v4, 0x1

    if-ge v7, v11, :cond_aa

    aget-byte v15, v6, v4

    and-int/2addr v15, v14

    if-ne v15, v14, :cond_a6

    aget-byte v15, v6, v7

    if-nez v15, :cond_a6

    add-int/lit8 v15, v4, 0x2

    sub-int v4, v11, v4

    add-int/lit8 v4, v4, -0x2

    invoke-static {v6, v15, v6, v7, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    add-int/lit8 v11, v11, -0x1

    :cond_a6
    move v4, v7

    const/4 v7, 0x4

    const/4 v15, 0x3

    goto :goto_8e

    :cond_aa
    invoke-virtual {v5, v11}, Lb5/m;->v(I)V

    goto :goto_c6

    :cond_ae
    const/16 v17, 0x2

    goto :goto_c6

    :cond_b1
    const/16 v17, 0x2

    invoke-static {v5, v2}, Lk4/b;->a(Lb5/m;Z)Z

    move-result v4

    if-eqz v4, :cond_bd

    invoke-static {v5, v2}, Lk4/b;->b(Lb5/m;Z)V

    goto :goto_c6

    :cond_bd
    invoke-static {v5, v8}, Lk4/b;->a(Lb5/m;Z)Z

    move-result v4

    if-eqz v4, :cond_c6

    invoke-static {v5, v8}, Lk4/b;->b(Lb5/m;Z)V

    :cond_c6
    :goto_c6
    invoke-virtual {v5, v2}, Lb5/m;->w(I)V

    const/4 v4, 0x6

    const/4 v6, 0x3

    if-ne v10, v6, :cond_106

    and-int/lit8 v6, v12, 0x40

    if-eqz v6, :cond_106

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v6

    const/4 v7, 0x4

    if-ge v6, v7, :cond_dd

    :cond_d8
    :goto_d8
    const/4 v6, 0x0

    const/16 v11, 0xa

    goto/16 :goto_20b

    :cond_dd
    invoke-virtual {v5}, Lb5/m;->q()I

    move-result v6

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v11

    if-le v6, v11, :cond_e8

    goto :goto_d8

    :cond_e8
    if-lt v6, v4, :cond_102

    const/4 v11, 0x2

    invoke-virtual {v5, v11}, Lb5/m;->x(I)V

    invoke-virtual {v5}, Lb5/m;->q()I

    move-result v11

    invoke-virtual {v5, v7}, Lb5/m;->w(I)V

    iget v7, v5, Lb5/m;->c:I

    sub-int/2addr v7, v11

    invoke-virtual {v5, v7}, Lb5/m;->v(I)V

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v7

    if-ge v7, v6, :cond_102

    goto :goto_d8

    :cond_102
    invoke-virtual {v5, v6}, Lb5/m;->x(I)V

    goto :goto_125

    :cond_106
    const/4 v7, 0x4

    if-ne v10, v7, :cond_125

    and-int/lit8 v6, v12, 0x40

    if-eqz v6, :cond_125

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v6

    if-ge v6, v7, :cond_114

    goto :goto_d8

    :cond_114
    invoke-virtual {v5}, Lb5/m;->m()I

    move-result v6

    if-lt v6, v4, :cond_d8

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v11

    add-int/2addr v11, v7

    if-le v6, v11, :cond_122

    goto :goto_d8

    :cond_122
    invoke-virtual {v5, v6}, Lb5/m;->w(I)V

    :cond_125
    :goto_125
    const-string v6, "US-ASCII"

    const/4 v11, 0x2

    if-ne v10, v11, :cond_165

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v7

    if-ge v7, v4, :cond_136

    :cond_130
    :goto_130
    const/4 v6, 0x0

    const/16 v11, 0xa

    :goto_133
    const/4 v14, 0x2

    goto/16 :goto_1e4

    :cond_136
    invoke-static {v6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    const/4 v7, 0x3

    invoke-virtual {v5, v7, v6}, Lb5/m;->l(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "\u0000\u0000\u0000"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_148

    goto :goto_130

    :cond_148
    invoke-virtual {v5}, Lb5/m;->p()I

    move-result v7

    if-eqz v7, :cond_130

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v11

    if-le v7, v11, :cond_155

    goto :goto_130

    :cond_155
    const-string v11, "COM"

    invoke-virtual {v6, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_160

    const/16 v11, 0xa

    goto :goto_1b5

    :cond_160
    const/16 v11, 0xa

    const/4 v14, 0x2

    goto/16 :goto_1df

    :cond_165
    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v7

    const/16 v11, 0xa

    if-ge v7, v11, :cond_16f

    :goto_16d
    const/4 v6, 0x0

    goto :goto_133

    :cond_16f
    invoke-static {v6}, Ljava/nio/charset/Charset;->forName(Ljava/lang/String;)Ljava/nio/charset/Charset;

    move-result-object v6

    const/4 v7, 0x4

    invoke-virtual {v5, v7, v6}, Lb5/m;->l(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v6

    const-string v12, "\u0000\u0000\u0000\u0000"

    invoke-virtual {v6, v12}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v12

    if-eqz v12, :cond_181

    goto :goto_16d

    :cond_181
    if-ne v10, v7, :cond_188

    invoke-virtual {v5}, Lb5/m;->m()I

    move-result v12

    goto :goto_18c

    :cond_188
    invoke-virtual {v5}, Lb5/m;->q()I

    move-result v12

    :goto_18c
    if-eqz v12, :cond_1c0

    invoke-virtual {v5}, Lb5/m;->a()I

    move-result v14

    const/16 v17, 0x2

    add-int/lit8 v14, v14, -0x2

    if-le v12, v14, :cond_199

    goto :goto_1c0

    :cond_199
    invoke-virtual {v5}, Lb5/m;->s()I

    move-result v14

    if-ne v10, v7, :cond_1a3

    and-int/lit8 v7, v14, 0xc

    if-nez v7, :cond_1aa

    :cond_1a3
    const/4 v7, 0x3

    if-ne v10, v7, :cond_1ac

    and-int/lit16 v7, v14, 0xc0

    if-eqz v7, :cond_1ac

    :cond_1aa
    const/4 v14, 0x2

    goto :goto_1de

    :cond_1ac
    const-string v7, "COMM"

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1aa

    move v7, v12

    :goto_1b5
    invoke-virtual {v5}, Lb5/m;->n()I

    move-result v6

    if-ltz v6, :cond_1c0

    sget-object v12, Lk4/b;->b:[Ljava/nio/charset/Charset;

    array-length v14, v12

    if-lt v6, v14, :cond_1c2

    :cond_1c0
    :goto_1c0
    const/4 v14, 0x2

    goto :goto_1dc

    :cond_1c2
    aget-object v6, v12, v6

    sub-int/2addr v7, v8

    invoke-virtual {v5, v7, v6}, Lb5/m;->l(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "\u0000"

    invoke-virtual {v6, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v6

    array-length v7, v6

    const/4 v14, 0x2

    if-ne v7, v14, :cond_1dc

    aget-object v7, v6, v2

    aget-object v6, v6, v8

    invoke-static {v7, v6}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    goto :goto_1e4

    :cond_1dc
    :goto_1dc
    const/4 v6, 0x0

    goto :goto_1e4

    :goto_1de
    move v7, v12

    :goto_1df
    invoke-virtual {v5, v7}, Lb5/m;->x(I)V

    goto/16 :goto_125

    :goto_1e4
    if-eqz v6, :cond_204

    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    const/4 v12, 0x3

    if-le v7, v12, :cond_125

    iget-object v7, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v7, v12}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    invoke-static {v7, v6}, Li4/i;->a(Ljava/lang/String;Ljava/lang/String;)Li4/i;

    move-result-object v6

    if-eqz v6, :cond_125

    goto :goto_20b

    :cond_204
    const/4 v6, 0x0

    goto :goto_20b

    :cond_206
    const/16 v11, 0xa

    invoke-virtual {v1, v13, v2}, Li4/b;->a(IZ)Z

    :goto_20b
    add-int/lit8 v13, v13, 0xa

    add-int/2addr v9, v13

    const/16 v4, 0xa

    const/4 v7, 0x4

    goto/16 :goto_1c

    :cond_213
    const/4 v3, 0x0

    const/4 v4, 0x0

    goto/16 :goto_40

    :goto_217
    if-eqz p2, :cond_21e

    const/16 v7, 0x1000

    if-ne v3, v7, :cond_21e

    goto :goto_238

    :cond_21e
    if-nez p2, :cond_22d

    const/high16 v7, 0x20000

    if-eq v3, v7, :cond_225

    goto :goto_22d

    :cond_225
    new-instance v1, Lc4/b0;

    const-string v2, "Searched too many bytes."

    invoke-direct {v1, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_22d
    :goto_22d
    iget-object v7, v0, Lk4/c;->c:Lb5/m;

    iget-object v9, v7, Lb5/m;->a:[B

    const/4 v10, 0x4

    invoke-virtual {v1, v9, v2, v10, v8}, Li4/b;->b([BIIZ)Z

    move-result v9

    if-nez v9, :cond_239

    :goto_238
    return v2

    :cond_239
    invoke-virtual {v7, v2}, Lb5/m;->w(I)V

    invoke-virtual {v7}, Lb5/m;->e()I

    move-result v7

    if-eqz v5, :cond_24a

    const v9, -0x1f400

    and-int v10, v7, v9

    and-int/2addr v9, v5

    if-ne v10, v9, :cond_251

    :cond_24a
    invoke-static {v7}, Lb5/j;->a(I)I

    move-result v9

    const/4 v10, -0x1

    if-ne v9, v10, :cond_264

    :cond_251
    add-int/lit8 v3, v3, 0x1

    if-eqz p2, :cond_25d

    iput v2, v1, Li4/b;->e:I

    add-int v5, v4, v3

    invoke-virtual {v1, v5, v2}, Li4/b;->a(IZ)Z

    goto :goto_260

    :cond_25d
    invoke-virtual {v1, v8}, Li4/b;->f(I)V

    :goto_260
    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x4

    goto :goto_217

    :cond_264
    add-int/2addr v6, v8

    if-ne v6, v8, :cond_26f

    iget-object v5, v0, Lk4/c;->d:Lb5/j;

    invoke-static {v7, v5}, Lb5/j;->b(ILb5/j;)Z

    move v5, v7

    const/4 v7, 0x4

    goto :goto_27e

    :cond_26f
    const/4 v7, 0x4

    if-ne v6, v7, :cond_27e

    if-eqz p2, :cond_279

    add-int/2addr v4, v3

    invoke-virtual {v1, v4}, Li4/b;->f(I)V

    goto :goto_27b

    :cond_279
    iput v2, v1, Li4/b;->e:I

    :goto_27b
    iput v5, v0, Lk4/c;->g:I

    return v8

    :cond_27e
    :goto_27e
    add-int/lit8 v9, v9, -0x4

    invoke-virtual {v1, v9, v2}, Li4/b;->a(IZ)Z

    goto :goto_217
.end method

.method public final b()V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lk4/c;->g:I

    const-wide/16 v1, 0x0

    iput-wide v1, p0, Lk4/c;->k:J

    const-wide/16 v1, -0x1

    iput-wide v1, p0, Lk4/c;->j:J

    iput v0, p0, Lk4/c;->l:I

    return-void
.end method

.method public final e(Li4/b;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    const/4 v0, 0x1

    invoke-virtual {p0, p1, v0}, Lk4/c;->a(Li4/b;Z)Z

    move-result p1

    return p1
.end method

.method public final f(Li4/f;)V
    .registers 3

    iput-object p1, p0, Lk4/c;->e:Li4/f;

    const/4 v0, 0x0

    invoke-interface {p1, v0}, Li4/f;->k(I)Li4/m;

    move-result-object v0

    iput-object v0, p0, Lk4/c;->f:Li4/m;

    invoke-interface {p1}, Li4/f;->e()V

    return-void
.end method

.method public final g(Li4/b;Li4/j;)I
    .registers 38
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;,
            Ljava/lang/InterruptedException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget v2, v0, Lk4/c;->g:I

    const/4 v3, -0x1

    const/4 v4, 0x0

    if-nez v2, :cond_14

    :try_start_a
    invoke-virtual {v0, v1, v4}, Lk4/c;->a(Li4/b;Z)Z

    move-result v2
    :try_end_e
    .catch Ljava/io/EOFException; {:try_start_a .. :try_end_e} :catch_f

    goto :goto_11

    :catch_f
    nop

    const/4 v2, 0x0

    :goto_11
    if-nez v2, :cond_14

    return v3

    :cond_14
    iget-object v2, v0, Lk4/c;->i:Lk4/c$a;

    const/4 v9, 0x1

    iget-object v10, v0, Lk4/c;->c:Lb5/m;

    iget-object v14, v0, Lk4/c;->d:Lb5/j;

    if-nez v2, :cond_23c

    new-instance v2, Lb5/m;

    iget v15, v14, Lb5/j;->c:I

    invoke-direct {v2, v15}, Lb5/m;-><init>(I)V

    iget-object v15, v2, Lb5/m;->a:[B

    const-wide/16 v16, -0x1

    iget v5, v14, Lb5/j;->c:I

    invoke-virtual {v1, v15, v4, v5, v4}, Li4/b;->b([BIIZ)Z

    iget-wide v5, v1, Li4/b;->c:J

    const-wide/32 v29, 0xf4240

    iget-wide v12, v1, Li4/b;->b:J

    iget v15, v14, Lb5/j;->a:I

    and-int/2addr v15, v9

    const/16 v18, 0x15

    const-wide/16 v31, 0x0

    const/16 v7, 0x24

    iget v8, v14, Lb5/j;->e:I

    if-eqz v15, :cond_49

    if-eq v8, v9, :cond_46

    const/16 v8, 0x24

    goto :goto_50

    :cond_46
    :goto_46
    const/16 v8, 0x15

    goto :goto_50

    :cond_49
    if-eq v8, v9, :cond_4c

    goto :goto_46

    :cond_4c
    const/16 v18, 0xd

    const/16 v8, 0xd

    :goto_50
    iget v15, v2, Lb5/m;->c:I

    add-int/lit8 v3, v8, 0x4

    if-lt v15, v3, :cond_5e

    invoke-virtual {v2, v8}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v3

    goto :goto_5f

    :cond_5e
    const/4 v3, 0x0

    :goto_5f
    sget v15, Lk4/c;->m:I

    const/16 v33, 0x0

    const/16 v34, 0x0

    if-eq v3, v15, :cond_6b

    sget v15, Lk4/c;->n:I

    if-ne v3, v15, :cond_70

    :cond_6b
    move-wide/from16 v26, v5

    move-wide v6, v12

    goto/16 :goto_135

    :cond_70
    iget v3, v2, Lb5/m;->c:I

    const/16 v8, 0x28

    if-lt v3, v8, :cond_131

    invoke-virtual {v2, v7}, Lb5/m;->w(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v3

    sget v7, Lk4/c;->o:I

    if-ne v3, v7, :cond_131

    const/16 v3, 0xa

    invoke-virtual {v2, v3}, Lb5/m;->x(I)V

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v3

    if-gtz v3, :cond_91

    move-wide v6, v12

    :goto_8d
    move-object/from16 v2, v34

    goto/16 :goto_126

    :cond_91
    iget v7, v14, Lb5/j;->d:I

    move-wide/from16 v24, v12

    int-to-long v11, v3

    const/16 v3, 0x7d00

    if-lt v7, v3, :cond_9f

    const/16 v3, 0x480

    :goto_9c
    move-wide/from16 v26, v5

    goto :goto_a2

    :cond_9f
    const/16 v3, 0x240

    goto :goto_9c

    :goto_a2
    int-to-long v4, v3

    mul-long v20, v4, v29

    int-to-long v3, v7

    move-wide/from16 v22, v3

    move-wide/from16 v18, v11

    invoke-static/range {v18 .. v23}, Lb5/r;->m(JJJ)J

    move-result-wide v3

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v5

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v7

    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v8

    const/4 v11, 0x2

    invoke-virtual {v2, v11}, Lb5/m;->x(I)V

    iget v12, v14, Lb5/j;->c:I

    int-to-long v12, v12

    add-long v12, v26, v12

    add-int/lit8 v6, v5, 0x1

    new-array v15, v6, [J

    new-array v11, v6, [J

    aput-wide v31, v15, v33

    aput-wide v12, v11, v33

    move/from16 v21, v7

    const/4 v7, 0x1

    :goto_d0
    if-ge v7, v6, :cond_11f

    if-eq v8, v9, :cond_ef

    const/4 v9, 0x2

    if-eq v8, v9, :cond_ea

    const/4 v9, 0x3

    if-eq v8, v9, :cond_e5

    const/4 v9, 0x4

    if-eq v8, v9, :cond_e0

    move-wide/from16 v6, v24

    goto :goto_8d

    :cond_e0
    invoke-virtual {v2}, Lb5/m;->q()I

    move-result v18

    goto :goto_f3

    :cond_e5
    invoke-virtual {v2}, Lb5/m;->p()I

    move-result v18

    goto :goto_f3

    :cond_ea
    invoke-virtual {v2}, Lb5/m;->s()I

    move-result v18

    goto :goto_f3

    :cond_ef
    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v18

    :goto_f3
    mul-int v9, v18, v21

    move/from16 v18, v8

    int-to-long v8, v9

    add-long/2addr v12, v8

    int-to-long v8, v7

    mul-long v8, v8, v3

    move/from16 v19, v6

    move/from16 v22, v7

    int-to-long v6, v5

    div-long/2addr v8, v6

    aput-wide v8, v15, v22

    cmp-long v6, v24, v16

    if-nez v6, :cond_10c

    move-wide v8, v12

    move-wide/from16 v6, v24

    goto :goto_112

    :cond_10c
    move-wide/from16 v6, v24

    invoke-static {v6, v7, v12, v13}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    :goto_112
    aput-wide v8, v11, v22

    add-int/lit8 v8, v22, 0x1

    move-wide/from16 v24, v6

    move v7, v8

    move/from16 v8, v18

    move/from16 v6, v19

    const/4 v9, 0x1

    goto :goto_d0

    :cond_11f
    move-wide/from16 v6, v24

    new-instance v2, Lk4/d;

    invoke-direct {v2, v3, v4, v15, v11}, Lk4/d;-><init>(J[J[J)V

    :goto_126
    iput-object v2, v0, Lk4/c;->i:Lk4/c$a;

    iget v2, v14, Lb5/j;->c:I

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    move-wide/from16 v23, v6

    goto/16 :goto_1d7

    :cond_131
    move-wide/from16 v23, v12

    goto/16 :goto_1d7

    :goto_135
    iget v3, v14, Lb5/j;->g:I

    iget v4, v14, Lb5/j;->d:I

    iget v5, v14, Lb5/j;->c:I

    int-to-long v11, v5

    add-long v19, v26, v11

    invoke-virtual {v2}, Lb5/m;->e()I

    move-result v5

    and-int/lit8 v9, v5, 0x1

    const/4 v11, 0x1

    if-ne v9, v11, :cond_14d

    invoke-virtual {v2}, Lb5/m;->q()I

    move-result v9

    if-nez v9, :cond_150

    :cond_14d
    move-wide/from16 v23, v6

    goto :goto_19f

    :cond_150
    int-to-long v11, v9

    move-wide/from16 v27, v6

    move v7, v5

    int-to-long v5, v3

    mul-long v23, v5, v29

    int-to-long v3, v4

    move-wide/from16 v25, v3

    move-wide/from16 v21, v11

    invoke-static/range {v21 .. v26}, Lb5/r;->m(JJJ)J

    move-result-wide v21

    const/4 v3, 0x6

    and-int/lit8 v4, v7, 0x6

    if-eq v4, v3, :cond_175

    new-instance v18, Lk4/e;

    move-wide/from16 v23, v27

    const-wide/16 v26, 0x0

    const/16 v28, 0x0

    const/16 v25, 0x0

    invoke-direct/range {v18 .. v28}, Lk4/e;-><init>(JJJ[JJI)V

    :goto_172
    move-object/from16 v2, v18

    goto :goto_1a1

    :cond_175
    move-wide/from16 v23, v27

    invoke-virtual {v2}, Lb5/m;->q()I

    move-result v3

    int-to-long v3, v3

    const/4 v11, 0x1

    invoke-virtual {v2, v11}, Lb5/m;->x(I)V

    const/16 v5, 0x63

    new-array v6, v5, [J

    const/4 v7, 0x0

    :goto_185
    if-ge v7, v5, :cond_191

    invoke-virtual {v2}, Lb5/m;->n()I

    move-result v9

    int-to-long v11, v9

    aput-wide v11, v6, v7

    add-int/lit8 v7, v7, 0x1

    goto :goto_185

    :cond_191
    new-instance v18, Lk4/e;

    iget v2, v14, Lb5/j;->c:I

    move/from16 v28, v2

    move-wide/from16 v26, v3

    move-object/from16 v25, v6

    invoke-direct/range {v18 .. v28}, Lk4/e;-><init>(JJJ[JJI)V

    goto :goto_172

    :goto_19f
    move-object/from16 v2, v34

    :goto_1a1
    iput-object v2, v0, Lk4/c;->i:Lk4/c$a;

    if-eqz v2, :cond_1d2

    iget-object v2, v0, Lk4/c;->h:Li4/i;

    if-nez v2, :cond_1d2

    const/4 v2, 0x0

    iput v2, v1, Li4/b;->e:I

    add-int/lit16 v8, v8, 0x8d

    invoke-virtual {v1, v8, v2}, Li4/b;->a(IZ)Z

    iget-object v3, v10, Lb5/m;->a:[B

    const/4 v6, 0x3

    invoke-virtual {v1, v3, v2, v6, v2}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v10, v2}, Lb5/m;->w(I)V

    invoke-virtual {v10}, Lb5/m;->p()I

    move-result v2

    sget-object v3, Li4/i;->c:Ljava/util/regex/Pattern;

    shr-int/lit8 v3, v2, 0xc

    and-int/lit16 v2, v2, 0xfff

    if-nez v3, :cond_1cb

    if-nez v2, :cond_1cb

    move-object/from16 v4, v34

    goto :goto_1d0

    :cond_1cb
    new-instance v4, Li4/i;

    invoke-direct {v4, v3, v2}, Li4/i;-><init>(II)V

    :goto_1d0
    iput-object v4, v0, Lk4/c;->h:Li4/i;

    :cond_1d2
    iget v2, v14, Lb5/j;->c:I

    invoke-virtual {v1, v2}, Li4/b;->f(I)V

    :goto_1d7
    iget-object v2, v0, Lk4/c;->i:Lk4/c$a;

    if-nez v2, :cond_201

    const/4 v2, 0x0

    iput v2, v1, Li4/b;->e:I

    iget-object v3, v10, Lb5/m;->a:[B

    const/4 v15, 0x4

    invoke-virtual {v1, v3, v2, v15, v2}, Li4/b;->b([BIIZ)Z

    invoke-virtual {v10, v2}, Lb5/m;->w(I)V

    invoke-virtual {v10}, Lb5/m;->e()I

    move-result v2

    invoke-static {v2, v14}, Lb5/j;->b(ILb5/j;)Z

    new-instance v18, Lk4/a;

    iget-wide v2, v1, Li4/b;->c:J

    iget v4, v14, Lb5/j;->f:I

    move-wide/from16 v20, v2

    move/from16 v19, v4

    move-wide/from16 v22, v23

    invoke-direct/range {v18 .. v23}, Lk4/a;-><init>(IJJ)V

    move-object/from16 v2, v18

    iput-object v2, v0, Lk4/c;->i:Lk4/c$a;

    :cond_201
    iget-object v2, v0, Lk4/c;->e:Li4/f;

    iget-object v3, v0, Lk4/c;->i:Lk4/c$a;

    invoke-interface {v2, v3}, Li4/f;->d(Li4/l;)V

    iget-object v2, v14, Lb5/j;->b:Ljava/lang/String;

    iget-object v3, v0, Lk4/c;->i:Lk4/c$a;

    invoke-interface {v3}, Lk4/c$a;->d()J

    move-result-wide v22

    iget v3, v14, Lb5/j;->e:I

    iget v4, v14, Lb5/j;->d:I

    const/16 v27, 0x0

    const/16 v28, -0x1

    const/16 v18, 0x0

    const/16 v20, -0x1

    const/16 v21, 0x1000

    const/16 v26, 0x0

    move-object/from16 v19, v2

    move/from16 v24, v3

    move/from16 v25, v4

    invoke-static/range {v18 .. v28}, Lcom/google/android/exoplayer/MediaFormat;->f(Ljava/lang/String;Ljava/lang/String;IIJIILjava/util/List;Ljava/lang/String;I)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    iget-object v3, v0, Lk4/c;->h:Li4/i;

    if-eqz v3, :cond_236

    iget v4, v3, Li4/i;->a:I

    iget v3, v3, Li4/i;->b:I

    invoke-virtual {v2, v4, v3}, Lcom/google/android/exoplayer/MediaFormat;->c(II)Lcom/google/android/exoplayer/MediaFormat;

    move-result-object v2

    :cond_236
    iget-object v3, v0, Lk4/c;->f:Li4/m;

    invoke-interface {v3, v2}, Li4/m;->h(Lcom/google/android/exoplayer/MediaFormat;)V

    goto :goto_243

    :cond_23c
    const-wide/16 v16, -0x1

    const-wide/32 v29, 0xf4240

    const-wide/16 v31, 0x0

    :goto_243
    iget v2, v0, Lk4/c;->l:I

    if-nez v2, :cond_2ad

    const/4 v2, 0x0

    iput v2, v1, Li4/b;->e:I

    iget-object v3, v10, Lb5/m;->a:[B

    const/4 v11, 0x1

    const/4 v15, 0x4

    invoke-virtual {v1, v3, v2, v15, v11}, Li4/b;->b([BIIZ)Z

    move-result v3

    if-nez v3, :cond_256

    :goto_254
    const/4 v11, 0x0

    goto :goto_281

    :cond_256
    invoke-virtual {v10, v2}, Lb5/m;->w(I)V

    invoke-virtual {v10}, Lb5/m;->e()I

    move-result v2

    const v3, -0x1f400

    and-int v4, v2, v3

    iget v5, v0, Lk4/c;->g:I

    and-int/2addr v3, v5

    if-ne v4, v3, :cond_273

    invoke-static {v2}, Lb5/j;->a(I)I

    move-result v3

    const/4 v4, -0x1

    if-eq v3, v4, :cond_273

    invoke-static {v2, v14}, Lb5/j;->b(ILb5/j;)Z

    const/4 v11, 0x1

    goto :goto_281

    :cond_273
    const/4 v2, 0x0

    iput v2, v0, Lk4/c;->g:I

    const/4 v11, 0x1

    invoke-virtual {v1, v11}, Li4/b;->f(I)V

    :try_start_27a
    invoke-virtual {v0, v1, v2}, Lk4/c;->a(Li4/b;Z)Z

    move-result v11
    :try_end_27e
    .catch Ljava/io/EOFException; {:try_start_27a .. :try_end_27e} :catch_27f

    goto :goto_281

    :catch_27f
    nop

    goto :goto_254

    :goto_281
    if-nez v11, :cond_285

    :goto_283
    const/4 v3, -0x1

    goto :goto_2e5

    :cond_285
    iget-wide v2, v0, Lk4/c;->j:J

    cmp-long v4, v2, v16

    if-nez v4, :cond_2a9

    iget-object v2, v0, Lk4/c;->i:Lk4/c$a;

    iget-wide v3, v1, Li4/b;->c:J

    invoke-interface {v2, v3, v4}, Lk4/c$a;->a(J)J

    move-result-wide v2

    iput-wide v2, v0, Lk4/c;->j:J

    iget-wide v2, v0, Lk4/c;->b:J

    cmp-long v4, v2, v16

    if-eqz v4, :cond_2a9

    iget-object v4, v0, Lk4/c;->i:Lk4/c$a;

    move-wide/from16 v5, v31

    invoke-interface {v4, v5, v6}, Lk4/c$a;->a(J)J

    move-result-wide v4

    iget-wide v6, v0, Lk4/c;->j:J

    sub-long/2addr v2, v4

    add-long/2addr v2, v6

    iput-wide v2, v0, Lk4/c;->j:J

    :cond_2a9
    iget v2, v14, Lb5/j;->c:I

    iput v2, v0, Lk4/c;->l:I

    :cond_2ad
    iget-object v2, v0, Lk4/c;->f:Li4/m;

    iget v3, v0, Lk4/c;->l:I

    const/4 v11, 0x1

    invoke-interface {v2, v1, v3, v11}, Li4/m;->j(Li4/b;IZ)I

    move-result v1

    const/4 v4, -0x1

    if-ne v1, v4, :cond_2ba

    goto :goto_283

    :cond_2ba
    iget v2, v0, Lk4/c;->l:I

    sub-int/2addr v2, v1

    iput v2, v0, Lk4/c;->l:I

    if-lez v2, :cond_2c3

    :goto_2c1
    const/4 v3, 0x0

    goto :goto_2e5

    :cond_2c3
    iget-wide v1, v0, Lk4/c;->j:J

    iget-wide v3, v0, Lk4/c;->k:J

    mul-long v3, v3, v29

    iget v5, v14, Lb5/j;->d:I

    int-to-long v5, v5

    div-long/2addr v3, v5

    add-long v6, v3, v1

    iget-object v5, v0, Lk4/c;->f:Li4/m;

    iget v9, v14, Lb5/j;->c:I

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x1

    invoke-interface/range {v5 .. v11}, Li4/m;->g(JIII[B)V

    iget-wide v1, v0, Lk4/c;->k:J

    iget v3, v14, Lb5/j;->g:I

    int-to-long v3, v3

    add-long/2addr v1, v3

    iput-wide v1, v0, Lk4/c;->k:J

    const/4 v2, 0x0

    iput v2, v0, Lk4/c;->l:I

    goto :goto_2c1

    :goto_2e5
    return v3
.end method

###### Class k4.c.a (k4.c$a)
.class public interface abstract Lk4/c$a;
.super Ljava/lang/Object;

# interfaces
.implements Li4/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(J)J
.end method

.method public abstract d()J
.end method
