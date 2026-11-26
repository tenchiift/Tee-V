###### Class s5.b (s5.b)
.class public final Ls5/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:[B


# direct methods
.method static constructor <clinit>()V
    .registers 2

    sget v0, Ld7/j0;->a:I

    sget-object v0, Lp9/c;->c:Ljava/nio/charset/Charset;

    const-string v1, "OpusHead"

    invoke-virtual {v1, v0}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v0

    sput-object v0, Ls5/b;->a:[B

    return-void
.end method

.method public static a(ILd7/x;)Landroid/util/Pair;
    .registers 6

    const/16 v0, 0xc

    add-int/2addr p0, v0

    invoke-virtual {p1, p0}, Ld7/x;->A(I)V

    const/4 p0, 0x1

    invoke-virtual {p1, p0}, Ld7/x;->B(I)V

    invoke-static {p1}, Ls5/b;->b(Ld7/x;)I

    const/4 v1, 0x2

    invoke-virtual {p1, v1}, Ld7/x;->B(I)V

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v2

    and-int/lit16 v3, v2, 0x80

    if-eqz v3, :cond_1c

    invoke-virtual {p1, v1}, Ld7/x;->B(I)V

    :cond_1c
    and-int/lit8 v3, v2, 0x40

    if-eqz v3, :cond_27

    invoke-virtual {p1}, Ld7/x;->v()I

    move-result v3

    invoke-virtual {p1, v3}, Ld7/x;->B(I)V

    :cond_27
    and-int/lit8 v2, v2, 0x20

    if-eqz v2, :cond_2e

    invoke-virtual {p1, v1}, Ld7/x;->B(I)V

    :cond_2e
    invoke-virtual {p1, p0}, Ld7/x;->B(I)V

    invoke-static {p1}, Ls5/b;->b(Ld7/x;)I

    invoke-virtual {p1}, Ld7/x;->q()I

    move-result v1

    invoke-static {v1}, Ld7/s;->e(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "audio/mpeg"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6a

    const-string v2, "audio/vnd.dts"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6a

    const-string v2, "audio/vnd.dts.hd"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_55

    goto :goto_6a

    :cond_55
    invoke-virtual {p1, v0}, Ld7/x;->B(I)V

    invoke-virtual {p1, p0}, Ld7/x;->B(I)V

    invoke-static {p1}, Ls5/b;->b(Ld7/x;)I

    move-result p0

    new-array v0, p0, [B

    const/4 v2, 0x0

    invoke-virtual {p1, v2, v0, p0}, Ld7/x;->c(I[BI)V

    invoke-static {v1, v0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0

    :cond_6a
    :goto_6a
    const/4 p0, 0x0

    invoke-static {v1, p0}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p0

    return-object p0
.end method

.method public static b(Ld7/x;)I
    .registers 4

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v0

    and-int/lit8 v1, v0, 0x7f

    :goto_6
    const/16 v2, 0x80

    and-int/2addr v0, v2

    if-ne v0, v2, :cond_15

    invoke-virtual {p0}, Ld7/x;->q()I

    move-result v0

    shl-int/lit8 v1, v1, 0x7

    and-int/lit8 v2, v0, 0x7f

    or-int/2addr v1, v2

    goto :goto_6

    :cond_15
    return v1
.end method

.method public static c(Ld7/x;II)Landroid/util/Pair;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ld7/x;",
            "II)",
            "Landroid/util/Pair<",
            "Ljava/lang/Integer;",
            "Ls5/k;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    iget v1, v0, Ld7/x;->b:I

    :goto_4
    sub-int v2, v1, p1

    move/from16 v4, p2

    if-ge v2, v4, :cond_11b

    invoke-virtual {v0, v1}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v2

    const/4 v5, 0x0

    const/4 v6, 0x1

    if-lez v2, :cond_17

    const/4 v7, 0x1

    goto :goto_18

    :cond_17
    const/4 v7, 0x0

    :goto_18
    const-string v8, "childAtomSize must be positive"

    invoke-static {v8, v7}, Ll5/k;->a(Ljava/lang/String;Z)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v7

    const v8, 0x73696e66

    if-ne v7, v8, :cond_118

    add-int/lit8 v7, v1, 0x8

    const/4 v8, -0x1

    const/4 v9, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_2d
    sub-int v13, v7, v1

    const/4 v14, 0x4

    if-ge v13, v2, :cond_65

    invoke-virtual {v0, v7}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v13

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v15

    const/16 v16, 0x0

    const v3, 0x66726d61

    if-ne v15, v3, :cond_4d

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    goto :goto_63

    :cond_4d
    const v3, 0x7363686d

    if-ne v15, v3, :cond_5c

    invoke-virtual {v0, v14}, Ld7/x;->B(I)V

    sget-object v3, Lp9/c;->c:Ljava/nio/charset/Charset;

    invoke-virtual {v0, v14, v3}, Ld7/x;->o(ILjava/nio/charset/Charset;)Ljava/lang/String;

    move-result-object v11

    goto :goto_63

    :cond_5c
    const v3, 0x73636869

    if-ne v15, v3, :cond_63

    move v9, v7

    move v12, v13

    :cond_63
    :goto_63
    add-int/2addr v7, v13

    goto :goto_2d

    :cond_65
    const/16 v16, 0x0

    const-string v3, "cenc"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8c

    const-string v3, "cbc1"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8c

    const-string v3, "cens"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_8c

    const-string v3, "cbcs"

    invoke-virtual {v3, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_88

    goto :goto_8c

    :cond_88
    move-object/from16 v3, v16

    goto/16 :goto_115

    :cond_8c
    :goto_8c
    if-eqz v10, :cond_90

    const/4 v3, 0x1

    goto :goto_91

    :cond_90
    const/4 v3, 0x0

    :goto_91
    const-string v7, "frma atom is mandatory"

    invoke-static {v7, v3}, Ll5/k;->a(Ljava/lang/String;Z)V

    if-eq v9, v8, :cond_9a

    const/4 v3, 0x1

    goto :goto_9b

    :cond_9a
    const/4 v3, 0x0

    :goto_9b
    const-string v7, "schi atom is mandatory"

    invoke-static {v7, v3}, Ll5/k;->a(Ljava/lang/String;Z)V

    add-int/lit8 v3, v9, 0x8

    :goto_a2
    sub-int v7, v3, v9

    if-ge v7, v12, :cond_104

    invoke-virtual {v0, v3}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v7

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v8

    const v13, 0x74656e63

    if-ne v8, v13, :cond_101

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v3

    invoke-static {v3}, Ls5/a;->b(I)I

    move-result v3

    invoke-virtual {v0, v6}, Ld7/x;->B(I)V

    if-nez v3, :cond_c9

    invoke-virtual {v0, v6}, Ld7/x;->B(I)V

    const/4 v14, 0x0

    const/4 v15, 0x0

    goto :goto_d4

    :cond_c9
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v3

    and-int/lit16 v7, v3, 0xf0

    shr-int/2addr v7, v14

    and-int/lit8 v3, v3, 0xf

    move v15, v3

    move v14, v7

    :goto_d4
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v3

    if-ne v3, v6, :cond_dd

    move-object v3, v10

    const/4 v10, 0x1

    goto :goto_df

    :cond_dd
    move-object v3, v10

    const/4 v10, 0x0

    :goto_df
    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v12

    const/16 v7, 0x10

    new-array v13, v7, [B

    invoke-virtual {v0, v5, v13, v7}, Ld7/x;->c(I[BI)V

    if-eqz v10, :cond_f9

    if-nez v12, :cond_f9

    invoke-virtual {v0}, Ld7/x;->q()I

    move-result v7

    new-array v8, v7, [B

    invoke-virtual {v0, v5, v8, v7}, Ld7/x;->c(I[BI)V

    move-object/from16 v16, v8

    :cond_f9
    new-instance v9, Ls5/k;

    move-object v8, v3

    invoke-direct/range {v9 .. v16}, Ls5/k;-><init>(ZLjava/lang/String;I[BII[B)V

    move-object v3, v9

    goto :goto_107

    :cond_101
    move-object v8, v10

    add-int/2addr v3, v7

    goto :goto_a2

    :cond_104
    move-object v8, v10

    move-object/from16 v3, v16

    :goto_107
    if-eqz v3, :cond_10a

    const/4 v5, 0x1

    :cond_10a
    const-string v6, "tenc atom is mandatory"

    invoke-static {v6, v5}, Ll5/k;->a(Ljava/lang/String;Z)V

    sget v5, Ld7/j0;->a:I

    invoke-static {v8, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v3

    :goto_115
    if-eqz v3, :cond_118

    return-object v3

    :cond_118
    add-int/2addr v1, v2

    goto/16 :goto_4

    :cond_11b
    const/16 v16, 0x0

    return-object v16
.end method

.method public static d(Ls5/j;Ls5/a$a;Ll5/q;)Ls5/m;
    .registers 45
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    iget-object v3, v1, Ls5/j;->f:Lcom/google/android/exoplayer2/Format;

    const v4, 0x7374737a

    invoke-virtual {v0, v4}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v4

    if-eqz v4, :cond_15

    new-instance v6, Ls5/b$c;

    invoke-direct {v6, v4, v3}, Ls5/b$c;-><init>(Ls5/a$b;Lcom/google/android/exoplayer2/Format;)V

    goto :goto_23

    :cond_15
    const v4, 0x73747a32

    invoke-virtual {v0, v4}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v4

    if-eqz v4, :cond_550

    new-instance v6, Ls5/b$d;

    invoke-direct {v6, v4}, Ls5/b$d;-><init>(Ls5/a$b;)V

    :goto_23
    invoke-interface {v6}, Ls5/b$b;->b()I

    move-result v4

    const/4 v7, 0x0

    if-nez v4, :cond_3b

    new-instance v0, Ls5/m;

    new-array v2, v7, [J

    new-array v3, v7, [I

    new-array v5, v7, [J

    new-array v6, v7, [I

    const-wide/16 v7, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v0 .. v8}, Ls5/m;-><init>(Ls5/j;[J[II[J[IJ)V

    return-object v0

    :cond_3b
    const v8, 0x7374636f

    invoke-virtual {v0, v8}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v8

    const/4 v9, 0x1

    if-nez v8, :cond_51

    const v8, 0x636f3634

    invoke-virtual {v0, v8}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v10, 0x1

    goto :goto_52

    :cond_51
    const/4 v10, 0x0

    :goto_52
    iget-object v8, v8, Ls5/a$b;->b:Ld7/x;

    const v11, 0x73747363

    invoke-virtual {v0, v11}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v11

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v11, v11, Ls5/a$b;->b:Ld7/x;

    const v12, 0x73747473

    invoke-virtual {v0, v12}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v12

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v12, v12, Ls5/a$b;->b:Ld7/x;

    const v13, 0x73747373

    invoke-virtual {v0, v13}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v13

    if-eqz v13, :cond_78

    iget-object v13, v13, Ls5/a$b;->b:Ld7/x;

    goto :goto_79

    :cond_78
    const/4 v13, 0x0

    :goto_79
    const v14, 0x63747473

    invoke-virtual {v0, v14}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v0

    if-eqz v0, :cond_85

    iget-object v0, v0, Ls5/a$b;->b:Ld7/x;

    goto :goto_86

    :cond_85
    const/4 v0, 0x0

    :goto_86
    new-instance v14, Ls5/b$a;

    invoke-direct {v14, v11, v8, v10}, Ls5/b$a;-><init>(Ld7/x;Ld7/x;Z)V

    const/16 v8, 0xc

    invoke-virtual {v12, v8}, Ld7/x;->A(I)V

    invoke-virtual {v12}, Ld7/x;->t()I

    move-result v10

    sub-int/2addr v10, v9

    invoke-virtual {v12}, Ld7/x;->t()I

    move-result v11

    invoke-virtual {v12}, Ld7/x;->t()I

    move-result v15

    if-eqz v0, :cond_a7

    invoke-virtual {v0, v8}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->t()I

    move-result v16

    goto :goto_a9

    :cond_a7
    const/16 v16, 0x0

    :goto_a9
    if-eqz v13, :cond_c1

    invoke-virtual {v13, v8}, Ld7/x;->A(I)V

    invoke-virtual {v13}, Ld7/x;->t()I

    move-result v8

    if-lez v8, :cond_bd

    invoke-virtual {v13}, Ld7/x;->t()I

    move-result v17

    add-int/lit8 v17, v17, -0x1

    :goto_ba
    const/16 v18, 0x0

    goto :goto_c3

    :cond_bd
    const/4 v13, 0x0

    :goto_be
    const/16 v17, -0x1

    goto :goto_ba

    :cond_c1
    const/4 v8, 0x0

    goto :goto_be

    :goto_c3
    invoke-interface {v6}, Ls5/b$b;->c()I

    move-result v7

    const/16 v19, 0x1

    iget v9, v1, Ls5/j;->b:I

    move-object/from16 v20, v6

    iget-wide v5, v1, Ls5/j;->c:J

    move-object/from16 v21, v0

    iget-object v0, v1, Ls5/j;->i:[J

    move-object/from16 v22, v0

    iget-object v0, v1, Ls5/j;->h:[J

    move/from16 v23, v8

    iget-object v8, v3, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    move/from16 v24, v10

    move/from16 v25, v11

    const/4 v10, -0x1

    const-wide/16 v26, 0x0

    if-eq v7, v10, :cond_19a

    const-string v10, "audio/raw"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_fc

    const-string v10, "audio/g711-mlaw"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_fc

    const-string v10, "audio/g711-alaw"

    invoke-virtual {v10, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_19a

    :cond_fc
    if-nez v24, :cond_19a

    if-nez v16, :cond_19a

    if-nez v23, :cond_19a

    iget v8, v14, Ls5/b$a;->a:I

    new-array v10, v8, [J

    new-array v11, v8, [I

    :goto_108
    invoke-virtual {v14}, Ls5/b$a;->a()Z

    move-result v12

    if-eqz v12, :cond_11f

    iget v12, v14, Ls5/b$a;->b:I

    move-object v13, v10

    move-object/from16 v16, v11

    iget-wide v10, v14, Ls5/b$a;->d:J

    aput-wide v10, v13, v12

    iget v10, v14, Ls5/b$a;->c:I

    aput v10, v16, v12

    move-object v10, v13

    move-object/from16 v11, v16

    goto :goto_108

    :cond_11f
    move-object v13, v10

    move-object/from16 v16, v11

    int-to-long v10, v15

    const/16 v12, 0x2000

    div-int/2addr v12, v7

    const/4 v14, 0x0

    const/4 v15, 0x0

    :goto_128
    if-ge v14, v8, :cond_138

    move/from16 p1, v7

    aget v7, v16, v14

    invoke-static {v7, v12}, Ld7/j0;->g(II)I

    move-result v7

    add-int/2addr v15, v7

    add-int/lit8 v14, v14, 0x1

    move/from16 v7, p1

    goto :goto_128

    :cond_138
    move/from16 p1, v7

    new-array v7, v15, [J

    new-array v14, v15, [I

    move-object/from16 v17, v7

    new-array v7, v15, [J

    new-array v15, v15, [I

    move-object/from16 v20, v7

    move-wide/from16 v23, v10

    const/4 v7, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/16 v21, 0x0

    :goto_14d
    if-ge v7, v8, :cond_187

    aget v25, v16, v7

    aget-wide v28, v13, v7

    move/from16 v40, v25

    move/from16 v25, v7

    move/from16 v7, v40

    :goto_159
    if-lez v7, :cond_182

    invoke-static {v12, v7}, Ljava/lang/Math;->min(II)I

    move-result v30

    aput-wide v28, v17, v21

    move/from16 v31, v7

    mul-int v7, p1, v30

    aput v7, v14, v21

    invoke-static {v11, v7}, Ljava/lang/Math;->max(II)I

    move-result v11

    move/from16 v32, v8

    int-to-long v7, v10

    mul-long v7, v7, v23

    aput-wide v7, v20, v21

    aput v19, v15, v21

    aget v7, v14, v21

    int-to-long v7, v7

    add-long v28, v28, v7

    add-int v10, v10, v30

    sub-int v7, v31, v30

    add-int/lit8 v21, v21, 0x1

    move/from16 v8, v32

    goto :goto_159

    :cond_182
    move/from16 v32, v8

    add-int/lit8 v7, v25, 0x1

    goto :goto_14d

    :cond_187
    int-to-long v7, v10

    mul-long v7, v7, v23

    move-object/from16 v25, v0

    move-object/from16 v23, v3

    move-wide/from16 v29, v5

    move-wide v5, v7

    move/from16 v24, v9

    move-object/from16 v2, v17

    move-object/from16 v0, v20

    :goto_197
    move-object v3, v14

    goto/16 :goto_2f4

    :cond_19a
    new-array v7, v4, [J

    new-array v8, v4, [I

    new-array v10, v4, [J

    new-array v11, v4, [I

    move-wide/from16 v29, v5

    move-object/from16 p1, v13

    move v2, v15

    move/from16 v15, v23

    move/from16 v13, v25

    move-wide/from16 v31, v26

    move-wide/from16 v33, v31

    const/4 v6, 0x0

    const/16 v28, 0x0

    const/16 v35, 0x0

    move-object/from16 v25, v0

    move-object/from16 v23, v3

    move/from16 v3, v17

    const/4 v0, 0x0

    move/from16 v17, v16

    move-object/from16 v16, v12

    move/from16 v12, v24

    move/from16 v24, v9

    const/4 v9, 0x0

    :goto_1c4
    const-string v5, "AtomParsers"

    if-ge v9, v4, :cond_277

    move-wide/from16 v36, v33

    move/from16 v33, v28

    const/16 v28, 0x1

    :goto_1ce
    if-nez v33, :cond_1eb

    invoke-virtual {v14}, Ls5/b$a;->a()Z

    move-result v28

    if-eqz v28, :cond_1eb

    move/from16 v34, v12

    move/from16 v38, v13

    iget-wide v12, v14, Ls5/b$a;->d:J

    move/from16 v39, v4

    iget v4, v14, Ls5/b$a;->c:I

    move/from16 v33, v4

    move-wide/from16 v36, v12

    move/from16 v12, v34

    move/from16 v13, v38

    move/from16 v4, v39

    goto :goto_1ce

    :cond_1eb
    move/from16 v39, v4

    move/from16 v34, v12

    move/from16 v38, v13

    if-nez v28, :cond_211

    const-string v2, "Unexpected end of chunk data"

    invoke-static {v5, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v7, v9}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v2

    invoke-static {v8, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v3

    invoke-static {v10, v9}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    invoke-static {v11, v9}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object v7

    move-object v14, v3

    move-object v10, v4

    move-object v11, v7

    move v4, v9

    move-object v7, v2

    move/from16 v2, v33

    goto/16 :goto_280

    :cond_211
    if-eqz v21, :cond_228

    move/from16 v5, v35

    :goto_215
    if-nez v5, :cond_224

    if-lez v17, :cond_224

    invoke-virtual/range {v21 .. v21}, Ld7/x;->t()I

    move-result v5

    invoke-virtual/range {v21 .. v21}, Ld7/x;->d()I

    move-result v0

    add-int/lit8 v17, v17, -0x1

    goto :goto_215

    :cond_224
    add-int/lit8 v5, v5, -0x1

    move/from16 v35, v5

    :cond_228
    aput-wide v36, v7, v9

    invoke-interface/range {v20 .. v20}, Ls5/b$b;->a()I

    move-result v4

    aput v4, v8, v9

    if-le v4, v6, :cond_233

    move v6, v4

    :cond_233
    int-to-long v4, v0

    add-long v4, v31, v4

    aput-wide v4, v10, v9

    if-nez p1, :cond_23c

    const/4 v4, 0x1

    goto :goto_23d

    :cond_23c
    const/4 v4, 0x0

    :goto_23d
    aput v4, v11, v9

    if-ne v9, v3, :cond_250

    aput v19, v11, v9

    add-int/lit8 v15, v15, -0x1

    if-lez v15, :cond_250

    invoke-virtual/range {p1 .. p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual/range {p1 .. p1}, Ld7/x;->t()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    :cond_250
    int-to-long v4, v2

    add-long v31, v31, v4

    add-int/lit8 v13, v38, -0x1

    if-nez v13, :cond_266

    if-lez v34, :cond_266

    invoke-virtual/range {v16 .. v16}, Ld7/x;->t()I

    move-result v2

    invoke-virtual/range {v16 .. v16}, Ld7/x;->d()I

    move-result v4

    add-int/lit8 v12, v34, -0x1

    move v13, v2

    move v2, v4

    goto :goto_268

    :cond_266
    move/from16 v12, v34

    :goto_268
    aget v4, v8, v9

    int-to-long v4, v4

    add-long v4, v36, v4

    add-int/lit8 v28, v33, -0x1

    add-int/lit8 v9, v9, 0x1

    move-wide/from16 v33, v4

    move/from16 v4, v39

    goto/16 :goto_1c4

    :cond_277
    move/from16 v39, v4

    move/from16 v34, v12

    move/from16 v38, v13

    move-object v14, v8

    move/from16 v2, v28

    :goto_280
    int-to-long v8, v0

    add-long v8, v31, v8

    if-eqz v21, :cond_295

    :goto_285
    if-lez v17, :cond_295

    invoke-virtual/range {v21 .. v21}, Ld7/x;->t()I

    move-result v0

    if-eqz v0, :cond_28f

    const/4 v0, 0x0

    goto :goto_296

    :cond_28f
    invoke-virtual/range {v21 .. v21}, Ld7/x;->d()I

    add-int/lit8 v17, v17, -0x1

    goto :goto_285

    :cond_295
    const/4 v0, 0x1

    :goto_296
    if-nez v15, :cond_2a2

    if-nez v38, :cond_2a2

    if-nez v2, :cond_2a2

    if-nez v34, :cond_2a2

    if-nez v35, :cond_2a2

    if-nez v0, :cond_2ed

    :cond_2a2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v12, "Inconsistent stbl box for track "

    invoke-direct {v3, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v12, v1, Ls5/j;->a:I

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ": remainingSynchronizationSamples "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v15}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", remainingSamplesAtTimestampDelta "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v13, v38

    invoke-virtual {v3, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v12, ", remainingSamplesInChunk "

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingTimestampDeltaChanges "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v12, v34

    invoke-virtual {v3, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", remainingSamplesAtTimestampOffset "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    move/from16 v2, v35

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-nez v0, :cond_2e1

    const-string v0, ", ctts invalid"

    goto :goto_2e3

    :cond_2e1
    const-string v0, ""

    :goto_2e3
    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v5, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_2ed
    move-object v2, v7

    move-object v0, v10

    move-object v15, v11

    move v11, v6

    move-wide v5, v8

    goto/16 :goto_197

    :goto_2f4
    const-wide/32 v7, 0xf4240

    iget-wide v9, v1, Ls5/j;->c:J

    invoke-static/range {v5 .. v10}, Ld7/j0;->K(JJJ)J

    move-result-wide v7

    if-nez v25, :cond_30d

    move-wide/from16 v9, v29

    invoke-static {v0, v9, v10}, Ld7/j0;->L([JJ)V

    move-object v5, v0

    new-instance v0, Ls5/m;

    move v4, v11

    move-object v6, v15

    invoke-direct/range {v0 .. v8}, Ls5/m;-><init>(Ls5/j;[J[II[J[IJ)V

    return-object v0

    :cond_30d
    move v7, v11

    move v11, v4

    move v4, v7

    move-wide v7, v5

    move-object v6, v15

    move-wide/from16 v9, v29

    move-object v5, v0

    move-object/from16 v0, v25

    array-length v12, v0

    const/4 v13, 0x1

    if-ne v12, v13, :cond_3da

    move/from16 v12, v24

    if-ne v12, v13, :cond_3d7

    array-length v13, v5

    const/4 v14, 0x2

    if-lt v13, v14, :cond_3d7

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-wide v13, v22, v18

    aget-wide v28, v0, v18

    move-object/from16 p1, v2

    move-object v15, v3

    iget-wide v2, v1, Ls5/j;->c:J

    move-wide/from16 v30, v2

    iget-wide v2, v1, Ls5/j;->d:J

    move-wide/from16 v32, v2

    invoke-static/range {v28 .. v33}, Ld7/j0;->K(JJJ)J

    move-result-wide v2

    add-long/2addr v2, v13

    move-wide/from16 v16, v2

    array-length v2, v5

    const/16 v19, 0x1

    add-int/lit8 v2, v2, -0x1

    const/4 v3, 0x4

    move/from16 v20, v4

    const/4 v4, 0x0

    invoke-static {v3, v4, v2}, Ld7/j0;->k(III)I

    move-result v21

    const/16 v18, 0x4

    array-length v3, v5

    add-int/lit8 v3, v3, -0x4

    invoke-static {v3, v4, v2}, Ld7/j0;->k(III)I

    move-result v2

    aget-wide v24, v5, v4

    cmp-long v3, v24, v13

    if-gtz v3, :cond_36a

    aget-wide v3, v5, v21

    cmp-long v21, v13, v3

    if-gez v21, :cond_36a

    aget-wide v2, v5, v2

    cmp-long v4, v2, v16

    if-gez v4, :cond_36a

    cmp-long v2, v16, v7

    if-gtz v2, :cond_36a

    const/4 v2, 0x1

    goto :goto_36b

    :cond_36a
    const/4 v2, 0x0

    :goto_36b
    if-eqz v2, :cond_3cf

    sub-long v28, v7, v16

    sub-long v30, v13, v24

    move-object/from16 v2, v23

    iget v3, v2, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v3, v3

    iget-wide v13, v1, Ls5/j;->c:J

    move-wide/from16 v32, v3

    move-wide/from16 v34, v13

    invoke-static/range {v30 .. v35}, Ld7/j0;->K(JJJ)J

    move-result-wide v3

    iget v2, v2, Lcom/google/android/exoplayer2/Format;->z:I

    int-to-long v13, v2

    move-object v2, v6

    move-wide/from16 v16, v7

    iget-wide v6, v1, Ls5/j;->c:J

    move-wide/from16 v32, v6

    move-wide/from16 v30, v13

    invoke-static/range {v28 .. v33}, Ld7/j0;->K(JJJ)J

    move-result-wide v6

    cmp-long v8, v3, v26

    if-nez v8, :cond_3a0

    cmp-long v8, v6, v26

    if-eqz v8, :cond_399

    goto :goto_3a0

    :cond_399
    move-object v6, v2

    move-object v3, v15

    move/from16 v4, v20

    move-object/from16 v2, p1

    goto :goto_3de

    :cond_3a0
    :goto_3a0
    const-wide/32 v13, 0x7fffffff

    cmp-long v8, v3, v13

    if-gtz v8, :cond_399

    cmp-long v8, v6, v13

    if-gtz v8, :cond_399

    long-to-int v4, v3

    move-object/from16 v3, p2

    iput v4, v3, Ll5/q;->a:I

    long-to-int v4, v6

    iput v4, v3, Ll5/q;->b:I

    invoke-static {v5, v9, v10}, Ld7/j0;->L([JJ)V

    const/16 v18, 0x0

    aget-wide v6, v0, v18

    const-wide/32 v8, 0xf4240

    iget-wide v10, v1, Ls5/j;->d:J

    invoke-static/range {v6 .. v11}, Ld7/j0;->K(JJJ)J

    move-result-wide v7

    new-instance v0, Ls5/m;

    move-object v6, v2

    move-object v3, v15

    move/from16 v4, v20

    move-object/from16 v2, p1

    invoke-direct/range {v0 .. v8}, Ls5/m;-><init>(Ls5/j;[J[II[J[IJ)V

    return-object v0

    :cond_3cf
    move-object/from16 v2, p1

    move-wide/from16 v16, v7

    move-object v3, v15

    move/from16 v4, v20

    goto :goto_3de

    :cond_3d7
    move-wide/from16 v16, v7

    goto :goto_3de

    :cond_3da
    move-wide/from16 v16, v7

    move/from16 v12, v24

    :goto_3de
    array-length v7, v0

    const/4 v13, 0x1

    const/16 v18, 0x0

    if-ne v7, v13, :cond_419

    aget-wide v7, v0, v18

    cmp-long v9, v7, v26

    if-nez v9, :cond_418

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aget-wide v7, v22, v18

    const/4 v0, 0x0

    :goto_3f0
    array-length v9, v5

    if-ge v0, v9, :cond_407

    aget-wide v9, v5, v0

    sub-long v18, v9, v7

    const-wide/32 v20, 0xf4240

    iget-wide v9, v1, Ls5/j;->c:J

    move-wide/from16 v22, v9

    invoke-static/range {v18 .. v23}, Ld7/j0;->K(JJJ)J

    move-result-wide v9

    aput-wide v9, v5, v0

    add-int/lit8 v0, v0, 0x1

    goto :goto_3f0

    :cond_407
    sub-long v9, v16, v7

    const-wide/32 v11, 0xf4240

    iget-wide v13, v1, Ls5/j;->c:J

    invoke-static/range {v9 .. v14}, Ld7/j0;->K(JJJ)J

    move-result-wide v7

    new-instance v0, Ls5/m;

    invoke-direct/range {v0 .. v8}, Ls5/m;-><init>(Ls5/j;[J[II[J[IJ)V

    return-object v0

    :cond_418
    const/4 v13, 0x1

    :cond_419
    if-ne v12, v13, :cond_41d

    const/4 v13, 0x1

    goto :goto_41e

    :cond_41d
    const/4 v13, 0x0

    :goto_41e
    array-length v7, v0

    new-array v7, v7, [I

    array-length v8, v0

    new-array v8, v8, [I

    invoke-virtual/range {v22 .. v22}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_42b
    array-length v15, v0

    if-ge v9, v15, :cond_488

    move-object v15, v7

    move-object/from16 v16, v8

    aget-wide v7, v22, v9

    const-wide/16 v20, -0x1

    cmp-long v17, v7, v20

    if-eqz v17, :cond_479

    aget-wide v28, v0, v9

    move/from16 v17, v9

    move/from16 p1, v10

    iget-wide v9, v1, Ls5/j;->c:J

    move-wide/from16 v30, v9

    iget-wide v9, v1, Ls5/j;->d:J

    move-wide/from16 v32, v9

    invoke-static/range {v28 .. v33}, Ld7/j0;->K(JJJ)J

    move-result-wide v9

    move/from16 v20, v4

    const/4 v4, 0x1

    invoke-static {v5, v7, v8, v4}, Ld7/j0;->f([JJZ)I

    move-result v19

    aput v19, v15, v17

    add-long/2addr v7, v9

    invoke-static {v5, v7, v8, v13}, Ld7/j0;->b([JJZ)I

    move-result v7

    aput v7, v16, v17

    :goto_45b
    aget v7, v15, v17

    aget v8, v16, v17

    if-ge v7, v8, :cond_46b

    aget v9, v6, v7

    and-int/2addr v9, v4

    if-nez v9, :cond_46b

    add-int/lit8 v7, v7, 0x1

    aput v7, v15, v17

    goto :goto_45b

    :cond_46b
    sub-int v9, v8, v7

    add-int/2addr v9, v12

    if-eq v14, v7, :cond_472

    const/4 v7, 0x1

    goto :goto_473

    :cond_472
    const/4 v7, 0x0

    :goto_473
    or-int v7, p1, v7

    move v10, v7

    move v14, v8

    move v12, v9

    goto :goto_480

    :cond_479
    move/from16 v20, v4

    move/from16 v17, v9

    move/from16 p1, v10

    const/4 v4, 0x1

    :goto_480
    add-int/lit8 v9, v17, 0x1

    move-object v7, v15

    move-object/from16 v8, v16

    move/from16 v4, v20

    goto :goto_42b

    :cond_488
    move/from16 v20, v4

    move-object v15, v7

    move-object/from16 v16, v8

    move/from16 p1, v10

    const/4 v4, 0x1

    if-eq v12, v11, :cond_494

    const/4 v9, 0x1

    goto :goto_495

    :cond_494
    const/4 v9, 0x0

    :goto_495
    or-int v4, p1, v9

    if-eqz v4, :cond_49c

    new-array v7, v12, [J

    goto :goto_49d

    :cond_49c
    move-object v7, v2

    :goto_49d
    if-eqz v4, :cond_4a2

    new-array v8, v12, [I

    goto :goto_4a3

    :cond_4a2
    move-object v8, v3

    :goto_4a3
    if-eqz v4, :cond_4a7

    const/4 v11, 0x0

    goto :goto_4a9

    :cond_4a7
    move/from16 v11, v20

    :goto_4a9
    if-eqz v4, :cond_4ae

    new-array v9, v12, [I

    goto :goto_4af

    :cond_4ae
    move-object v9, v6

    :goto_4af
    new-array v10, v12, [J

    move v13, v4

    move v4, v11

    move-wide/from16 v28, v26

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_4b7
    array-length v14, v0

    if-ge v11, v14, :cond_535

    aget-wide v17, v22, v11

    aget v14, v15, v11

    move-object/from16 v25, v0

    aget v0, v16, v11

    move/from16 p1, v4

    if-eqz v13, :cond_4d1

    sub-int v4, v0, v14

    invoke-static {v2, v14, v7, v12, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v3, v14, v8, v12, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v6, v14, v9, v12, v4}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    :cond_4d1
    move/from16 v4, p1

    :goto_4d3
    if-ge v14, v0, :cond_51a

    const-wide/32 v30, 0xf4240

    move-object/from16 v19, v2

    move-object/from16 v20, v3

    iget-wide v2, v1, Ls5/j;->d:J

    move-wide/from16 v32, v2

    invoke-static/range {v28 .. v33}, Ld7/j0;->K(JJJ)J

    move-result-wide v2

    aget-wide v23, v5, v14

    move-wide/from16 p1, v2

    sub-long v2, v23, v17

    move-object/from16 v23, v5

    move-object/from16 v21, v6

    move-wide/from16 v5, v26

    invoke-static {v5, v6, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v30

    const-wide/32 v32, 0xf4240

    iget-wide v2, v1, Ls5/j;->c:J

    move-wide/from16 v34, v2

    invoke-static/range {v30 .. v35}, Ld7/j0;->K(JJJ)J

    move-result-wide v2

    add-long v2, p1, v2

    aput-wide v2, v10, v12

    if-eqz v13, :cond_50b

    aget v2, v8, v12

    if-le v2, v4, :cond_50b

    aget v4, v20, v14

    :cond_50b
    add-int/lit8 v12, v12, 0x1

    add-int/lit8 v14, v14, 0x1

    move-wide/from16 v26, v5

    move-object/from16 v2, v19

    move-object/from16 v3, v20

    move-object/from16 v6, v21

    move-object/from16 v5, v23

    goto :goto_4d3

    :cond_51a
    move-object/from16 v19, v2

    move-object/from16 v20, v3

    move-object/from16 v23, v5

    move-object/from16 v21, v6

    move-wide/from16 v5, v26

    aget-wide v2, v25, v11

    add-long v28, v28, v2

    add-int/lit8 v11, v11, 0x1

    move-object/from16 v2, v19

    move-object/from16 v3, v20

    move-object/from16 v6, v21

    move-object/from16 v5, v23

    move-object/from16 v0, v25

    goto :goto_4b7

    :cond_535
    move/from16 p1, v4

    const-wide/32 v30, 0xf4240

    iget-wide v2, v1, Ls5/j;->d:J

    move-wide/from16 v32, v2

    invoke-static/range {v28 .. v33}, Ld7/j0;->K(JJJ)J

    move-result-wide v2

    new-instance v0, Ls5/m;

    move-object v6, v9

    move-object v5, v10

    move-wide/from16 v40, v2

    move-object v2, v7

    move-object v3, v8

    move-wide/from16 v7, v40

    invoke-direct/range {v0 .. v8}, Ls5/m;-><init>(Ls5/j;[J[II[J[IJ)V

    return-object v0

    :cond_550
    const-string v0, "Track has no sample table size information"

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0
.end method

.method public static e(Ls5/a$a;Ll5/q;JLcom/google/android/exoplayer2/drm/DrmInitData;ZZLp9/d;)Ljava/util/ArrayList;
    .registers 72
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    iget-object v2, v0, Ls5/a$a;->d:Ljava/util/ArrayList;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    :goto_c
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v6

    if-ge v5, v6, :cond_c5b

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ls5/a$a;

    iget v7, v6, Ls5/a;->a:I

    const v8, 0x7472616b

    if-eq v7, v8, :cond_2a

    move-object/from16 v0, p7

    move-object/from16 v33, v2

    move-object v2, v3

    move/from16 v35, v5

    move-object/from16 v3, p1

    goto/16 :goto_c50

    :cond_2a
    const v7, 0x6d766864

    invoke-virtual {v0, v7}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v8, 0x6d646961

    invoke-virtual {v6, v8}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v10, 0x68646c72    # 4.3148E24f

    invoke-virtual {v9, v10}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v10

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v10, v10, Ls5/a$b;->b:Ld7/x;

    const/16 v11, 0x10

    invoke-virtual {v10, v11}, Ld7/x;->A(I)V

    invoke-virtual {v10}, Ld7/x;->d()I

    move-result v10

    const v12, 0x736f756e

    const/4 v13, -0x1

    const/16 v16, 0x5

    if-ne v10, v12, :cond_5d

    const/4 v10, 0x1

    goto :goto_83

    :cond_5d
    const v12, 0x76696465

    if-ne v10, v12, :cond_64

    const/4 v10, 0x2

    goto :goto_83

    :cond_64
    const v12, 0x74657874

    if-eq v10, v12, :cond_82

    const v12, 0x7362746c

    if-eq v10, v12, :cond_82

    const v12, 0x73756274

    if-eq v10, v12, :cond_82

    const v12, 0x636c6370

    if-ne v10, v12, :cond_79

    goto :goto_82

    :cond_79
    const v12, 0x6d657461

    if-ne v10, v12, :cond_80

    const/4 v10, 0x5

    goto :goto_83

    :cond_80
    const/4 v10, -0x1

    goto :goto_83

    :cond_82
    :goto_82
    const/4 v10, 0x3

    :goto_83
    const/16 v17, 0x3

    if-ne v10, v13, :cond_92

    move-object/from16 v0, p7

    move-object/from16 v33, v2

    move-object/from16 v47, v3

    move/from16 v35, v5

    const/4 v8, 0x0

    goto/16 :goto_c1a

    :cond_92
    const v8, 0x746b6864

    invoke-virtual {v6, v8}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v8, Ls5/a$b;->b:Ld7/x;

    const/16 v15, 0x8

    invoke-virtual {v8, v15}, Ld7/x;->A(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v21

    invoke-static/range {v21 .. v21}, Ls5/a;->b(I)I

    move-result v21

    if-nez v21, :cond_b0

    const/16 v4, 0x8

    goto :goto_b2

    :cond_b0
    const/16 v4, 0x10

    :goto_b2
    invoke-virtual {v8, v4}, Ld7/x;->B(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v4

    const/4 v12, 0x4

    invoke-virtual {v8, v12}, Ld7/x;->B(I)V

    iget v14, v8, Ld7/x;->b:I

    if-nez v21, :cond_c2

    const/4 v15, 0x4

    :cond_c2
    const/4 v12, 0x0

    :goto_c3
    const-wide/16 v24, 0x0

    const-wide v26, -0x7fffffffffffffffL    # -4.9E-324

    if-ge v12, v15, :cond_ed

    iget-object v11, v8, Ld7/x;->a:[B

    add-int v29, v14, v12

    aget-byte v11, v11, v29

    if-eq v11, v13, :cond_e8

    if-nez v21, :cond_db

    invoke-virtual {v8}, Ld7/x;->r()J

    move-result-wide v11

    goto :goto_df

    :cond_db
    invoke-virtual {v8}, Ld7/x;->u()J

    move-result-wide v11

    :goto_df
    cmp-long v14, v11, v24

    if-nez v14, :cond_e5

    :goto_e3
    move-wide/from16 v11, v26

    :cond_e5
    const/16 v14, 0x10

    goto :goto_f1

    :cond_e8
    add-int/lit8 v12, v12, 0x1

    const/16 v11, 0x10

    goto :goto_c3

    :cond_ed
    invoke-virtual {v8, v15}, Ld7/x;->B(I)V

    goto :goto_e3

    :goto_f1
    invoke-virtual {v8, v14}, Ld7/x;->B(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v14

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v15

    const/4 v13, 0x4

    invoke-virtual {v8, v13}, Ld7/x;->B(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v13

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v8

    const/high16 v0, 0x10000

    if-nez v14, :cond_117

    if-ne v15, v0, :cond_117

    const/high16 v0, -0x10000

    if-ne v13, v0, :cond_119

    if-nez v8, :cond_119

    const/16 v0, 0x5a

    goto :goto_134

    :cond_117
    const/high16 v0, -0x10000

    :cond_119
    if-nez v14, :cond_128

    if-ne v15, v0, :cond_128

    const/high16 v0, 0x10000

    if-ne v13, v0, :cond_126

    if-nez v8, :cond_126

    const/16 v0, 0x10e

    goto :goto_134

    :cond_126
    const/high16 v0, -0x10000

    :cond_128
    if-ne v14, v0, :cond_133

    if-nez v15, :cond_133

    if-nez v13, :cond_133

    if-ne v8, v0, :cond_133

    const/16 v0, 0xb4

    goto :goto_134

    :cond_133
    const/4 v0, 0x0

    :goto_134
    cmp-long v8, p2, v26

    if-nez v8, :cond_13b

    move-wide/from16 v33, v11

    goto :goto_13d

    :cond_13b
    move-wide/from16 v33, p2

    :goto_13d
    iget-object v7, v7, Ls5/a$b;->b:Ld7/x;

    const/16 v8, 0x8

    invoke-virtual {v7, v8}, Ld7/x;->A(I)V

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v8

    invoke-static {v8}, Ls5/a;->b(I)I

    move-result v8

    if-nez v8, :cond_151

    const/16 v8, 0x8

    goto :goto_153

    :cond_151
    const/16 v8, 0x10

    :goto_153
    invoke-virtual {v7, v8}, Ld7/x;->B(I)V

    invoke-virtual {v7}, Ld7/x;->r()J

    move-result-wide v37

    cmp-long v7, v33, v26

    if-nez v7, :cond_162

    :goto_15e
    const v7, 0x6d696e66

    goto :goto_16a

    :cond_162
    const-wide/32 v35, 0xf4240

    invoke-static/range {v33 .. v38}, Ld7/j0;->K(JJJ)J

    move-result-wide v26

    goto :goto_15e

    :goto_16a
    invoke-virtual {v9, v7}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v7, 0x7374626c

    invoke-virtual {v8, v7}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v7, 0x6d646864

    invoke-virtual {v9, v7}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v7, v7, Ls5/a$b;->b:Ld7/x;

    const/16 v9, 0x8

    invoke-virtual {v7, v9}, Ld7/x;->A(I)V

    invoke-virtual {v7}, Ld7/x;->d()I

    move-result v9

    invoke-static {v9}, Ls5/a;->b(I)I

    move-result v9

    if-nez v9, :cond_199

    const/16 v11, 0x8

    goto :goto_19b

    :cond_199
    const/16 v11, 0x10

    :goto_19b
    invoke-virtual {v7, v11}, Ld7/x;->B(I)V

    invoke-virtual {v7}, Ld7/x;->r()J

    move-result-wide v11

    if-nez v9, :cond_1a6

    const/4 v9, 0x4

    goto :goto_1a8

    :cond_1a6
    const/16 v9, 0x8

    :goto_1a8
    invoke-virtual {v7, v9}, Ld7/x;->B(I)V

    invoke-virtual {v7}, Ld7/x;->v()I

    move-result v7

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v13, ""

    invoke-direct {v9, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    shr-int/lit8 v13, v7, 0xa

    and-int/lit8 v13, v13, 0x1f

    add-int/lit8 v13, v13, 0x60

    int-to-char v13, v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    shr-int/lit8 v13, v7, 0x5

    and-int/lit8 v13, v13, 0x1f

    add-int/lit8 v13, v13, 0x60

    int-to-char v13, v13

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    and-int/lit8 v7, v7, 0x1f

    add-int/lit8 v7, v7, 0x60

    int-to-char v7, v7

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v9

    invoke-static {v9, v7}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v7

    const v9, 0x73747364

    invoke-virtual {v8, v9}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v8, v8, Ls5/a$b;->b:Ld7/x;

    iget-object v9, v7, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v9, Ljava/lang/String;

    const/16 v11, 0xc

    invoke-virtual {v8, v11}, Ld7/x;->A(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v11

    new-array v12, v11, [Ls5/k;

    move-wide/from16 v14, v24

    move-wide/from16 v24, v26

    const/4 v13, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    const/16 v29, 0x0

    :goto_204
    if-ge v13, v11, :cond_b6c

    iget v14, v8, Ld7/x;->b:I

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v15

    move-object/from16 v33, v2

    if-lez v15, :cond_214

    const/4 v2, 0x1

    :goto_211
    move/from16 v34, v4

    goto :goto_216

    :cond_214
    const/4 v2, 0x0

    goto :goto_211

    :goto_216
    const-string v4, "childAtomSize must be positive"

    invoke-static {v4, v2}, Ll5/k;->a(Ljava/lang/String;Z)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v2

    move/from16 v35, v5

    const v5, 0x61766331

    if-eq v2, v5, :cond_271

    const v5, 0x61766333

    if-eq v2, v5, :cond_271

    const v5, 0x656e6376

    if-eq v2, v5, :cond_271

    const v5, 0x6d317620

    if-eq v2, v5, :cond_271

    const v5, 0x6d703476

    if-eq v2, v5, :cond_271

    const v5, 0x68766331

    if-eq v2, v5, :cond_271

    const v5, 0x68657631

    if-eq v2, v5, :cond_271

    const v5, 0x73323633

    if-eq v2, v5, :cond_271

    const v5, 0x48323633

    if-eq v2, v5, :cond_271

    const v5, 0x76703038

    if-eq v2, v5, :cond_271

    const v5, 0x76703039

    if-eq v2, v5, :cond_271

    const v5, 0x61763031

    if-eq v2, v5, :cond_271

    const v5, 0x64766176

    if-eq v2, v5, :cond_271

    const v5, 0x64766131

    if-eq v2, v5, :cond_271

    const v5, 0x64766865

    if-eq v2, v5, :cond_271

    const v5, 0x64766831

    if-ne v2, v5, :cond_289

    :cond_271
    move/from16 v49, v0

    move-object/from16 v47, v3

    move-object/from16 v60, v6

    move-object/from16 v48, v7

    move/from16 v56, v10

    move/from16 v36, v11

    move-object/from16 v57, v12

    move/from16 v46, v13

    move/from16 v50, v14

    move/from16 v51, v15

    const/4 v5, -0x1

    const/4 v14, 0x0

    goto/16 :goto_866

    :cond_289
    const v5, 0x656e6361

    move/from16 v56, v10

    const v10, 0x6d703461

    if-eq v2, v10, :cond_303

    if-eq v2, v5, :cond_303

    const v10, 0x61632d33

    if-eq v2, v10, :cond_303

    const v10, 0x65632d33

    if-eq v2, v10, :cond_303

    const v10, 0x61632d34

    if-eq v2, v10, :cond_303

    const v10, 0x64747363

    if-eq v2, v10, :cond_303

    const v10, 0x64747365

    if-eq v2, v10, :cond_303

    const v10, 0x64747368

    if-eq v2, v10, :cond_303

    const v10, 0x6474736c

    if-eq v2, v10, :cond_303

    const v10, 0x64747378

    if-eq v2, v10, :cond_303

    const v10, 0x73616d72

    if-eq v2, v10, :cond_303

    const v10, 0x73617762

    if-eq v2, v10, :cond_303

    const v10, 0x6c70636d

    if-eq v2, v10, :cond_303

    const v10, 0x736f7774

    if-eq v2, v10, :cond_303

    const v10, 0x74776f73

    if-eq v2, v10, :cond_303

    const v10, 0x2e6d7032

    if-eq v2, v10, :cond_303

    const v10, 0x2e6d7033

    if-eq v2, v10, :cond_303

    const v10, 0x6d686131

    if-eq v2, v10, :cond_303

    const v10, 0x6d686d31

    if-eq v2, v10, :cond_303

    const v10, 0x616c6163

    if-eq v2, v10, :cond_303

    const v10, 0x616c6177

    if-eq v2, v10, :cond_303

    const v10, 0x756c6177

    if-eq v2, v10, :cond_303

    const v10, 0x4f707573

    if-eq v2, v10, :cond_303

    const v10, 0x664c6143

    if-ne v2, v10, :cond_309

    :cond_303
    move/from16 v36, v11

    move-object/from16 v57, v12

    goto/16 :goto_3f5

    :cond_309
    const v10, 0x77767474

    const v4, 0x74783367

    const v5, 0x54544d4c

    if-eq v2, v5, :cond_37f

    if-eq v2, v4, :cond_37f

    if-eq v2, v10, :cond_37f

    const v10, 0x73747070

    if-eq v2, v10, :cond_37f

    const v10, 0x63363038

    if-ne v2, v10, :cond_323

    goto :goto_37f

    :cond_323
    const v4, 0x6d657474

    if-ne v2, v4, :cond_361

    add-int/lit8 v5, v14, 0x10

    invoke-virtual {v8, v5}, Ld7/x;->A(I)V

    if-ne v2, v4, :cond_34c

    invoke-virtual {v8}, Ld7/x;->l()Ljava/lang/String;

    invoke-virtual {v8}, Ld7/x;->l()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_34c

    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v2, v4, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v2, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object/from16 v26, v2

    :cond_34c
    move-object/from16 v47, v3

    :goto_34e
    move-object/from16 v60, v6

    move-object/from16 v48, v7

    move-object/from16 v42, v9

    move/from16 v36, v11

    move-object/from16 v57, v12

    :goto_358
    move/from16 v46, v13

    move/from16 v50, v14

    move/from16 v55, v15

    :goto_35e
    const/4 v7, 0x0

    goto/16 :goto_b49

    :cond_361
    const v4, 0x63616d6d

    if-ne v2, v4, :cond_34c

    new-instance v2, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v2}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v2, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    const-string v4, "application/x-camera-motion"

    iput-object v4, v2, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    new-instance v4, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v4, v2}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object/from16 v47, v3

    move-object/from16 v26, v4

    goto :goto_34e

    :cond_37f
    :goto_37f
    add-int/lit8 v10, v14, 0x10

    invoke-virtual {v8, v10}, Ld7/x;->A(I)V

    const-string v10, "application/ttml+xml"

    const-wide v41, 0x7fffffffffffffffL

    if-ne v2, v5, :cond_393

    :goto_38d
    move/from16 v36, v11

    move-wide/from16 v4, v41

    const/4 v2, 0x0

    goto :goto_3c9

    :cond_393
    if-ne v2, v4, :cond_3a8

    add-int/lit8 v2, v15, -0x10

    new-array v4, v2, [B

    const/4 v5, 0x0

    invoke-virtual {v8, v5, v4, v2}, Ld7/x;->c(I[BI)V

    invoke-static {v4}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v2

    const-string v10, "application/x-quicktime-tx3g"

    move/from16 v36, v11

    move-wide/from16 v4, v41

    goto :goto_3c9

    :cond_3a8
    const v4, 0x77767474

    if-ne v2, v4, :cond_3b0

    const-string v10, "application/x-mp4-vtt"

    goto :goto_38d

    :cond_3b0
    const v4, 0x73747070

    if-ne v2, v4, :cond_3bb

    move/from16 v36, v11

    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    goto :goto_3c9

    :cond_3bb
    const v10, 0x63363038

    if-ne v2, v10, :cond_3ef

    const-string v10, "application/x-mp4-cea-608"

    move/from16 v36, v11

    move-wide/from16 v4, v41

    const/4 v2, 0x0

    const/16 v27, 0x1

    :goto_3c9
    new-instance v11, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v11}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    move-object/from16 v57, v12

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v12

    iput-object v12, v11, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v10, v11, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v9, v11, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    iput-wide v4, v11, Lcom/google/android/exoplayer2/Format$b;->o:J

    iput-object v2, v11, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    new-instance v2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v2, v11}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object/from16 v26, v2

    move-object/from16 v47, v3

    move-object/from16 v60, v6

    move-object/from16 v48, v7

    move-object/from16 v42, v9

    goto/16 :goto_358

    :cond_3ef
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0

    :goto_3f5
    add-int/lit8 v10, v14, 0x10

    invoke-virtual {v8, v10}, Ld7/x;->A(I)V

    if-eqz p6, :cond_405

    invoke-virtual {v8}, Ld7/x;->v()I

    move-result v10

    const/4 v11, 0x6

    invoke-virtual {v8, v11}, Ld7/x;->B(I)V

    goto :goto_40b

    :cond_405
    const/16 v10, 0x8

    invoke-virtual {v8, v10}, Ld7/x;->B(I)V

    const/4 v10, 0x0

    :goto_40b
    const/16 v11, 0x14

    if-eqz v10, :cond_412

    const/4 v12, 0x1

    if-ne v10, v12, :cond_415

    :cond_412
    move-object/from16 v60, v6

    goto :goto_446

    :cond_415
    const/4 v12, 0x2

    if-ne v10, v12, :cond_434

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Ld7/x;->B(I)V

    invoke-virtual {v8}, Ld7/x;->k()J

    move-result-wide v58

    invoke-static/range {v58 .. v59}, Ljava/lang/Double;->longBitsToDouble(J)D

    move-result-wide v58

    move-object/from16 v60, v6

    invoke-static/range {v58 .. v59}, Ljava/lang/Math;->round(D)J

    move-result-wide v5

    long-to-int v6, v5

    invoke-virtual {v8}, Ld7/x;->t()I

    move-result v5

    invoke-virtual {v8, v11}, Ld7/x;->B(I)V

    goto :goto_47c

    :cond_434
    move-object/from16 v60, v6

    move/from16 v49, v0

    move-object/from16 v47, v3

    move-object/from16 v48, v7

    move/from16 v46, v13

    move/from16 v50, v14

    move/from16 v51, v15

    const/4 v5, -0x1

    const/4 v14, 0x0

    goto/16 :goto_85e

    :goto_446
    invoke-virtual {v8}, Ld7/x;->v()I

    move-result v5

    const/4 v6, 0x6

    invoke-virtual {v8, v6}, Ld7/x;->B(I)V

    iget-object v6, v8, Ld7/x;->a:[B

    iget v12, v8, Ld7/x;->b:I

    add-int/lit8 v11, v12, 0x1

    iput v11, v8, Ld7/x;->b:I

    move/from16 v61, v5

    aget-byte v5, v6, v12

    and-int/lit16 v5, v5, 0xff

    const/16 v22, 0x8

    shl-int/lit8 v5, v5, 0x8

    move/from16 v62, v5

    add-int/lit8 v5, v12, 0x2

    iput v5, v8, Ld7/x;->b:I

    aget-byte v5, v6, v11

    and-int/lit16 v5, v5, 0xff

    or-int v6, v62, v5

    const/16 v23, 0x4

    add-int/lit8 v12, v12, 0x4

    iput v12, v8, Ld7/x;->b:I

    const/4 v12, 0x1

    if-ne v10, v12, :cond_47a

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Ld7/x;->B(I)V

    :cond_47a
    move/from16 v5, v61

    :goto_47c
    iget v10, v8, Ld7/x;->b:I

    const v12, 0x656e6361

    if-ne v2, v12, :cond_4ab

    invoke-static {v8, v14, v15}, Ls5/b;->c(Ld7/x;II)Landroid/util/Pair;

    move-result-object v11

    if-eqz v11, :cond_4a6

    iget-object v2, v11, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez v1, :cond_495

    const/4 v12, 0x0

    goto :goto_49f

    :cond_495
    iget-object v12, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v12, Ls5/k;

    iget-object v12, v12, Ls5/k;->b:Ljava/lang/String;

    invoke-virtual {v1, v12}, Lcom/google/android/exoplayer2/drm/DrmInitData;->a(Ljava/lang/String;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v12

    :goto_49f
    iget-object v11, v11, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ls5/k;

    aput-object v11, v57, v13

    goto :goto_4a7

    :cond_4a6
    move-object v12, v1

    :goto_4a7
    invoke-virtual {v8, v10}, Ld7/x;->A(I)V

    goto :goto_4ac

    :cond_4ab
    move-object v12, v1

    :goto_4ac
    const-string v11, "audio/ac4"

    const-string v58, "audio/eac3"

    move/from16 v61, v5

    const-string v5, "audio/ac3"

    move/from16 v62, v6

    const v6, 0x61632d33

    if-ne v2, v6, :cond_4c0

    move-object/from16 v53, v5

    :goto_4bd
    const/4 v2, -0x1

    goto/16 :goto_570

    :cond_4c0
    const v6, 0x65632d33

    if-ne v2, v6, :cond_4c8

    move-object/from16 v53, v58

    goto :goto_4bd

    :cond_4c8
    const v6, 0x61632d34

    if-ne v2, v6, :cond_4d0

    move-object/from16 v53, v11

    goto :goto_4bd

    :cond_4d0
    const v6, 0x64747363

    if-ne v2, v6, :cond_4da

    const-string v2, "audio/vnd.dts"

    :goto_4d7
    move-object/from16 v53, v2

    goto :goto_4bd

    :cond_4da
    const v6, 0x64747368

    if-eq v2, v6, :cond_56c

    const v6, 0x6474736c

    if-ne v2, v6, :cond_4e6

    goto/16 :goto_56c

    :cond_4e6
    const v6, 0x64747365

    if-ne v2, v6, :cond_4ee

    const-string v2, "audio/vnd.dts.hd;profile=lbr"

    goto :goto_4d7

    :cond_4ee
    const v6, 0x64747378

    if-ne v2, v6, :cond_4f6

    const-string v2, "audio/vnd.dts.uhd"

    goto :goto_4d7

    :cond_4f6
    const v6, 0x73616d72

    if-ne v2, v6, :cond_4fe

    const-string v2, "audio/3gpp"

    goto :goto_4d7

    :cond_4fe
    const v6, 0x73617762

    if-ne v2, v6, :cond_506

    const-string v2, "audio/amr-wb"

    goto :goto_4d7

    :cond_506
    const-string v6, "audio/raw"

    move-object/from16 v53, v6

    const v6, 0x6c70636d

    if-eq v2, v6, :cond_56a

    const v6, 0x736f7774

    if-ne v2, v6, :cond_515

    goto :goto_56a

    :cond_515
    const v6, 0x74776f73

    if-ne v2, v6, :cond_51d

    const/high16 v2, 0x10000000

    goto :goto_570

    :cond_51d
    const v6, 0x2e6d7032

    if-eq v2, v6, :cond_566

    const v6, 0x2e6d7033

    if-ne v2, v6, :cond_528

    goto :goto_566

    :cond_528
    const v6, 0x6d686131

    if-ne v2, v6, :cond_530

    const-string v2, "audio/mha1"

    goto :goto_4d7

    :cond_530
    const v6, 0x6d686d31

    if-ne v2, v6, :cond_538

    const-string v2, "audio/mhm1"

    goto :goto_4d7

    :cond_538
    const v6, 0x616c6163

    if-ne v2, v6, :cond_540

    const-string v2, "audio/alac"

    goto :goto_4d7

    :cond_540
    const v6, 0x616c6177

    if-ne v2, v6, :cond_548

    const-string v2, "audio/g711-alaw"

    goto :goto_4d7

    :cond_548
    const v6, 0x756c6177

    if-ne v2, v6, :cond_550

    const-string v2, "audio/g711-mlaw"

    goto :goto_4d7

    :cond_550
    const v6, 0x4f707573

    if-ne v2, v6, :cond_559

    const-string v2, "audio/opus"

    goto/16 :goto_4d7

    :cond_559
    const v6, 0x664c6143

    if-ne v2, v6, :cond_562

    const-string v2, "audio/flac"

    goto/16 :goto_4d7

    :cond_562
    const/4 v2, -0x1

    const/16 v53, 0x0

    goto :goto_570

    :cond_566
    :goto_566
    const-string v2, "audio/mpeg"

    goto/16 :goto_4d7

    :cond_56a
    :goto_56a
    const/4 v2, 0x2

    goto :goto_570

    :cond_56c
    :goto_56c
    const-string v2, "audio/vnd.dts.hd"

    goto/16 :goto_4d7

    :goto_570
    move/from16 v49, v0

    move-object/from16 v47, v3

    move-object/from16 v48, v7

    move/from16 v46, v13

    move-object/from16 v0, v53

    move/from16 v6, v61

    const/4 v3, 0x0

    const/4 v7, 0x0

    move v13, v10

    move/from16 v10, v62

    :goto_581
    sub-int v1, v13, v14

    if-ge v1, v15, :cond_82e

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v1

    move/from16 v41, v13

    if-lez v1, :cond_592

    const/4 v13, 0x1

    goto :goto_593

    :cond_592
    const/4 v13, 0x0

    :goto_593
    invoke-static {v4, v13}, Ll5/k;->a(Ljava/lang/String;Z)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v13

    move/from16 v50, v14

    const v14, 0x6d686143

    if-ne v13, v14, :cond_5bc

    add-int/lit8 v7, v1, -0xd

    new-array v13, v7, [B

    add-int/lit8 v14, v41, 0xd

    invoke-virtual {v8, v14}, Ld7/x;->A(I)V

    const/4 v14, 0x0

    invoke-virtual {v8, v14, v13, v7}, Ld7/x;->c(I[BI)V

    invoke-static {v13}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v7

    move-object/from16 v42, v5

    move/from16 v51, v15

    :goto_5b6
    const/4 v5, -0x1

    const/4 v14, 0x0

    const/16 v15, 0x14

    goto/16 :goto_824

    :cond_5bc
    const v14, 0x65736473

    if-eq v13, v14, :cond_7ac

    if-eqz p6, :cond_5d9

    const v14, 0x77617665

    if-ne v13, v14, :cond_5d9

    move-object/from16 v42, v5

    move-object/from16 v44, v7

    move/from16 v51, v15

    const v5, 0x616c6163

    const v7, 0x65736473

    const/4 v14, 0x4

    const/16 v15, 0x14

    goto/16 :goto_7bb

    :cond_5d9
    const v14, 0x64616333

    sget-object v42, Le5/b;->d:[I

    sget-object v43, Le5/b;->b:[I

    if-ne v13, v14, :cond_631

    add-int/lit8 v13, v41, 0x8

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v14

    and-int/lit16 v14, v14, 0xc0

    const/16 v39, 0x6

    shr-int/lit8 v14, v14, 0x6

    aget v14, v43, v14

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v26

    and-int/lit8 v43, v26, 0x38

    shr-int/lit8 v43, v43, 0x3

    aget v42, v42, v43

    const/16 v23, 0x4

    and-int/lit8 v26, v26, 0x4

    if-eqz v26, :cond_609

    add-int/lit8 v42, v42, 0x1

    :cond_609
    move-object/from16 v44, v7

    move/from16 v51, v15

    move/from16 v15, v42

    new-instance v7, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v7}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v13, v7, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v5, v7, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v15, v7, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v14, v7, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput-object v12, v7, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v9, v7, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v13, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v13, v7}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object/from16 v42, v5

    move-object/from16 v26, v13

    :goto_629
    const v5, 0x616c6163

    const/4 v14, 0x4

    :cond_62d
    const/16 v15, 0x14

    goto/16 :goto_7a9

    :cond_631
    move-object/from16 v44, v7

    move/from16 v51, v15

    const v7, 0x64656333

    if-ne v13, v7, :cond_6ad

    add-int/lit8 v13, v41, 0x8

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    const/4 v13, 0x2

    invoke-virtual {v8, v13}, Ld7/x;->B(I)V

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v13

    and-int/lit16 v13, v13, 0xc0

    const/16 v39, 0x6

    shr-int/lit8 v13, v13, 0x6

    aget v13, v43, v13

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v14

    and-int/lit8 v15, v14, 0xe

    const/16 v20, 0x1

    shr-int/lit8 v15, v15, 0x1

    aget v15, v42, v15

    and-int/lit8 v14, v14, 0x1

    if-eqz v14, :cond_665

    add-int/lit8 v15, v15, 0x1

    :cond_665
    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v14

    and-int/lit8 v14, v14, 0x1e

    shr-int/lit8 v14, v14, 0x1

    if-lez v14, :cond_67b

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v14

    const/16 v18, 0x2

    and-int/lit8 v14, v14, 0x2

    if-eqz v14, :cond_67b

    add-int/lit8 v15, v15, 0x2

    :cond_67b
    invoke-virtual {v8}, Ld7/x;->a()I

    move-result v14

    if-lez v14, :cond_690

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v14

    const/16 v20, 0x1

    and-int/lit8 v14, v14, 0x1

    if-eqz v14, :cond_690

    const-string v14, "audio/eac3-joc"

    :goto_68d
    move-object/from16 v42, v5

    goto :goto_693

    :cond_690
    move-object/from16 v14, v58

    goto :goto_68d

    :goto_693
    new-instance v5, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v5}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v7, v5, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v14, v5, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v15, v5, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v13, v5, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput-object v12, v5, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v9, v5, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    :goto_6a9
    move-object/from16 v26, v7

    goto/16 :goto_629

    :cond_6ad
    move-object/from16 v42, v5

    const v5, 0x64616334

    if-ne v13, v5, :cond_6ed

    add-int/lit8 v13, v41, 0x8

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v5

    const/4 v7, 0x1

    invoke-virtual {v8, v7}, Ld7/x;->B(I)V

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v13

    and-int/lit8 v13, v13, 0x20

    shr-int/lit8 v13, v13, 0x5

    if-ne v13, v7, :cond_6cf

    const v7, 0xbb80

    goto :goto_6d2

    :cond_6cf
    const v7, 0xac44

    :goto_6d2
    new-instance v13, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v13}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iput-object v5, v13, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v11, v13, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    const/4 v5, 0x2

    iput v5, v13, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v7, v13, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput-object v12, v13, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v9, v13, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v5, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v5, v13}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object/from16 v26, v5

    goto/16 :goto_629

    :cond_6ed
    const v5, 0x64647473

    if-ne v13, v5, :cond_70d

    new-instance v5, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v5}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v5, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v0, v5, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput v6, v5, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v10, v5, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput-object v12, v5, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v9, v5, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v7, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v7, v5}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    goto :goto_6a9

    :cond_70d
    const v5, 0x644f7073

    if-ne v13, v5, :cond_72c

    add-int/lit8 v5, v1, -0x8

    sget-object v7, Ls5/b;->a:[B

    array-length v13, v7

    add-int/2addr v13, v5

    invoke-static {v7, v13}, Ljava/util/Arrays;->copyOf([BI)[B

    move-result-object v13

    add-int/lit8 v14, v41, 0x8

    invoke-virtual {v8, v14}, Ld7/x;->A(I)V

    array-length v7, v7

    invoke-virtual {v8, v7, v13, v5}, Ld7/x;->c(I[BI)V

    invoke-static {v13}, Lzc/g0;->a([B)Ljava/util/ArrayList;

    move-result-object v5

    :goto_729
    move-object v7, v5

    goto/16 :goto_5b6

    :cond_72c
    const v5, 0x64664c61

    if-ne v13, v5, :cond_75b

    add-int/lit8 v5, v1, -0xc

    add-int/lit8 v7, v1, -0x8

    new-array v7, v7, [B

    const/16 v13, 0x66

    const/16 v32, 0x0

    aput-byte v13, v7, v32

    const/16 v13, 0x4c

    const/16 v20, 0x1

    aput-byte v13, v7, v20

    const/16 v13, 0x61

    const/16 v18, 0x2

    aput-byte v13, v7, v18

    const/16 v13, 0x43

    aput-byte v13, v7, v17

    add-int/lit8 v13, v41, 0xc

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    const/4 v14, 0x4

    invoke-virtual {v8, v14, v7, v5}, Ld7/x;->c(I[BI)V

    invoke-static {v7}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v5

    goto :goto_729

    :cond_75b
    const v5, 0x616c6163

    const/4 v14, 0x4

    if-ne v13, v5, :cond_62d

    add-int/lit8 v6, v1, -0xc

    new-array v7, v6, [B

    add-int/lit8 v13, v41, 0xc

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    const/4 v10, 0x0

    invoke-virtual {v8, v10, v7, v6}, Ld7/x;->c(I[BI)V

    new-instance v6, Ld7/x;

    invoke-direct {v6, v7}, Ld7/x;-><init>([B)V

    const/16 v10, 0x9

    invoke-virtual {v6, v10}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->q()I

    move-result v10

    const/16 v15, 0x14

    invoke-virtual {v6, v15}, Ld7/x;->A(I)V

    invoke-virtual {v6}, Ld7/x;->t()I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    invoke-static {v6, v10}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v6

    iget-object v10, v6, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v10, Ljava/lang/Integer;

    invoke-virtual {v10}, Ljava/lang/Integer;->intValue()I

    move-result v10

    iget-object v6, v6, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v6, Ljava/lang/Integer;

    invoke-virtual {v6}, Ljava/lang/Integer;->intValue()I

    move-result v6

    invoke-static {v7}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v7

    :goto_7a5
    const/4 v5, -0x1

    const/4 v14, 0x0

    goto/16 :goto_824

    :goto_7a9
    move-object/from16 v7, v44

    goto :goto_7a5

    :cond_7ac
    move-object/from16 v42, v5

    move-object/from16 v44, v7

    move/from16 v51, v15

    const v5, 0x616c6163

    const/4 v14, 0x4

    const/16 v15, 0x14

    const v7, 0x65736473

    :goto_7bb
    if-ne v13, v7, :cond_7c1

    move/from16 v7, v41

    :goto_7bf
    const/4 v5, -0x1

    goto :goto_7e8

    :cond_7c1
    iget v7, v8, Ld7/x;->b:I

    :goto_7c3
    sub-int v13, v7, v41

    if-ge v13, v1, :cond_7e6

    invoke-virtual {v8, v7}, Ld7/x;->A(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v13

    if-lez v13, :cond_7d2

    const/4 v5, 0x1

    goto :goto_7d3

    :cond_7d2
    const/4 v5, 0x0

    :goto_7d3
    invoke-static {v4, v5}, Ll5/k;->a(Ljava/lang/String;Z)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v5

    const v14, 0x65736473

    if-ne v5, v14, :cond_7e0

    goto :goto_7bf

    :cond_7e0
    add-int/2addr v7, v13

    const v5, 0x616c6163

    const/4 v14, 0x4

    goto :goto_7c3

    :cond_7e6
    const/4 v7, -0x1

    goto :goto_7bf

    :goto_7e8
    if-eq v7, v5, :cond_822

    invoke-static {v7, v8}, Ls5/b;->a(ILd7/x;)Landroid/util/Pair;

    move-result-object v0

    iget-object v7, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, [B

    if-eqz v0, :cond_81d

    const-string v13, "audio/mp4a-latm"

    invoke-virtual {v13, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_812

    new-instance v3, Ld7/w;

    array-length v6, v0

    invoke-direct {v3, v0, v6}, Ld7/w;-><init>([BI)V

    const/4 v14, 0x0

    invoke-static {v3, v14}, Le5/a;->d(Ld7/w;Z)Le5/a$a;

    move-result-object v3

    iget v10, v3, Le5/a$a;->a:I

    iget v6, v3, Le5/a$a;->b:I

    iget-object v3, v3, Le5/a$a;->c:Ljava/lang/String;

    goto :goto_813

    :cond_812
    const/4 v14, 0x0

    :goto_813
    invoke-static {v0}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    move-object/from16 v63, v7

    move-object v7, v0

    move-object/from16 v0, v63

    goto :goto_824

    :cond_81d
    const/4 v14, 0x0

    move-object v0, v7

    :goto_81f
    move-object/from16 v7, v44

    goto :goto_824

    :cond_822
    const/4 v14, 0x0

    goto :goto_81f

    :goto_824
    add-int v13, v41, v1

    move-object/from16 v5, v42

    move/from16 v14, v50

    move/from16 v15, v51

    goto/16 :goto_581

    :cond_82e
    move-object/from16 v44, v7

    move/from16 v50, v14

    move/from16 v51, v15

    const/4 v5, -0x1

    const/4 v14, 0x0

    if-nez v26, :cond_85e

    if-eqz v0, :cond_85e

    new-instance v1, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v1}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v4

    iput-object v4, v1, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v0, v1, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v3, v1, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iput v6, v1, Lcom/google/android/exoplayer2/Format$b;->x:I

    iput v10, v1, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput v2, v1, Lcom/google/android/exoplayer2/Format$b;->z:I

    move-object/from16 v7, v44

    iput-object v7, v1, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    iput-object v12, v1, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    iput-object v9, v1, Lcom/google/android/exoplayer2/Format$b;->c:Ljava/lang/String;

    new-instance v0, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v0, v1}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object/from16 v26, v0

    :cond_85e
    :goto_85e
    move-object/from16 v42, v9

    move/from16 v0, v49

    move/from16 v55, v51

    goto/16 :goto_35e

    :goto_866
    add-int/lit8 v0, v50, 0x10

    invoke-virtual {v8, v0}, Ld7/x;->A(I)V

    const/16 v10, 0x10

    invoke-virtual {v8, v10}, Ld7/x;->B(I)V

    invoke-virtual {v8}, Ld7/x;->v()I

    move-result v0

    invoke-virtual {v8}, Ld7/x;->v()I

    move-result v1

    const/16 v3, 0x32

    invoke-virtual {v8, v3}, Ld7/x;->B(I)V

    iget v3, v8, Ld7/x;->b:I

    const v6, 0x656e6376

    if-ne v2, v6, :cond_8b6

    move/from16 v6, v50

    move/from16 v7, v51

    invoke-static {v8, v6, v7}, Ls5/b;->c(Ld7/x;II)Landroid/util/Pair;

    move-result-object v10

    if-eqz v10, :cond_8af

    iget-object v2, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    if-nez p4, :cond_89c

    move-object/from16 v12, p4

    const/4 v11, 0x0

    goto :goto_8a8

    :cond_89c
    iget-object v11, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Ls5/k;

    iget-object v11, v11, Ls5/k;->b:Ljava/lang/String;

    move-object/from16 v12, p4

    invoke-virtual {v12, v11}, Lcom/google/android/exoplayer2/drm/DrmInitData;->a(Ljava/lang/String;)Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-result-object v11

    :goto_8a8
    iget-object v10, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v10, Ls5/k;

    aput-object v10, v57, v46

    goto :goto_8b2

    :cond_8af
    move-object/from16 v12, p4

    move-object v11, v12

    :goto_8b2
    invoke-virtual {v8, v3}, Ld7/x;->A(I)V

    goto :goto_8bd

    :cond_8b6
    move-object/from16 v12, p4

    move/from16 v6, v50

    move/from16 v7, v51

    move-object v11, v12

    :goto_8bd
    const-string v10, "video/3gpp"

    const v13, 0x6d317620

    if-ne v2, v13, :cond_8c7

    const-string v13, "video/mpeg"

    goto :goto_8cf

    :cond_8c7
    const v13, 0x48323633

    if-ne v2, v13, :cond_8ce

    move-object v13, v10

    goto :goto_8cf

    :cond_8ce
    const/4 v13, 0x0

    :goto_8cf
    const/high16 v15, 0x3f800000    # 1.0f

    move/from16 v50, v6

    move-object/from16 v42, v9

    move-object/from16 v43, v10

    move-object v15, v13

    const/high16 v5, 0x3f800000    # 1.0f

    const/4 v6, 0x0

    const/4 v9, 0x0

    const/4 v10, -0x1

    const/4 v12, 0x0

    const/4 v14, 0x0

    const/16 v44, 0x0

    :goto_8e1
    sub-int v13, v3, v50

    if-ge v13, v7, :cond_b14

    invoke-virtual {v8, v3}, Ld7/x;->A(I)V

    iget v13, v8, Ld7/x;->b:I

    move/from16 v45, v3

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v3

    move-object/from16 v51, v12

    if-nez v3, :cond_8ff

    iget v12, v8, Ld7/x;->b:I

    sub-int v12, v12, v50

    if-ne v12, v7, :cond_8ff

    :goto_8fa
    move/from16 v55, v7

    const/4 v7, 0x0

    goto/16 :goto_b18

    :cond_8ff
    if-lez v3, :cond_903

    const/4 v12, 0x1

    goto :goto_904

    :cond_903
    const/4 v12, 0x0

    :goto_904
    invoke-static {v4, v12}, Ll5/k;->a(Ljava/lang/String;Z)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v12

    move-object/from16 v52, v4

    const v4, 0x61766343

    if-ne v12, v4, :cond_941

    if-nez v15, :cond_917

    const/4 v4, 0x1

    :goto_915
    const/4 v6, 0x0

    goto :goto_919

    :cond_917
    const/4 v4, 0x0

    goto :goto_915

    :goto_919
    invoke-static {v6, v4}, Ll5/k;->a(Ljava/lang/String;Z)V

    add-int/lit8 v13, v13, 0x8

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    invoke-static {v8}, Le7/a;->a(Ld7/x;)Le7/a;

    move-result-object v4

    iget-object v14, v4, Le7/a;->a:Ljava/util/ArrayList;

    iget v6, v4, Le7/a;->b:I

    if-nez v44, :cond_92d

    iget v5, v4, Le7/a;->e:F

    :cond_92d
    iget-object v4, v4, Le7/a;->f:Ljava/lang/String;

    const-string v12, "video/avc"

    :goto_931
    move/from16 v40, v2

    move/from16 v54, v3

    move/from16 v29, v6

    move/from16 v55, v7

    move-object v15, v12

    move-object/from16 v12, v51

    const/4 v3, 0x6

    const/4 v7, 0x0

    move-object v6, v4

    goto/16 :goto_b07

    :cond_941
    const v4, 0x68766343

    if-ne v12, v4, :cond_962

    if-nez v15, :cond_94b

    const/4 v4, 0x1

    :goto_949
    const/4 v6, 0x0

    goto :goto_94d

    :cond_94b
    const/4 v4, 0x0

    goto :goto_949

    :goto_94d
    invoke-static {v6, v4}, Ll5/k;->a(Ljava/lang/String;Z)V

    add-int/lit8 v13, v13, 0x8

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    invoke-static {v8}, Le7/c;->a(Ld7/x;)Le7/c;

    move-result-object v4

    iget-object v14, v4, Le7/c;->a:Ljava/util/List;

    iget v6, v4, Le7/c;->b:I

    iget-object v4, v4, Le7/c;->c:Ljava/lang/String;

    const-string v12, "video/hevc"

    goto :goto_931

    :cond_962
    const v4, 0x64766343

    if-eq v12, v4, :cond_96c

    const v4, 0x64767643

    if-ne v12, v4, :cond_976

    :cond_96c
    move/from16 v40, v2

    move/from16 v54, v3

    move/from16 v55, v7

    const/4 v3, 0x6

    const/4 v7, 0x0

    goto/16 :goto_af9

    :cond_976
    const v4, 0x76706343

    if-ne v12, v4, :cond_99c

    if-nez v15, :cond_980

    const/4 v4, 0x1

    :goto_97e
    const/4 v12, 0x0

    goto :goto_982

    :cond_980
    const/4 v4, 0x0

    goto :goto_97e

    :goto_982
    invoke-static {v12, v4}, Ll5/k;->a(Ljava/lang/String;Z)V

    const v4, 0x76703038

    if-ne v2, v4, :cond_98d

    const-string v12, "video/x-vnd.on2.vp8"

    goto :goto_98f

    :cond_98d
    const-string v12, "video/x-vnd.on2.vp9"

    :goto_98f
    move/from16 v40, v2

    :cond_991
    :goto_991
    move/from16 v54, v3

    move/from16 v55, v7

    move-object v15, v12

    :goto_996
    move-object/from16 v12, v51

    const/4 v3, 0x6

    const/4 v7, 0x0

    goto/16 :goto_b07

    :cond_99c
    const v4, 0x61763143

    if-ne v12, v4, :cond_9ba

    if-nez v15, :cond_9a6

    const/4 v4, 0x1

    :goto_9a4
    const/4 v12, 0x0

    goto :goto_9a8

    :cond_9a6
    const/4 v4, 0x0

    goto :goto_9a4

    :goto_9a8
    invoke-static {v12, v4}, Ll5/k;->a(Ljava/lang/String;Z)V

    const-string v4, "video/av01"

    move/from16 v40, v2

    move/from16 v54, v3

    move-object v15, v4

    move/from16 v55, v7

    move-object v7, v12

    :goto_9b5
    move-object/from16 v12, v51

    const/4 v3, 0x6

    goto/16 :goto_b07

    :cond_9ba
    const v4, 0x64323633

    if-ne v12, v4, :cond_9d3

    if-nez v15, :cond_9c4

    const/4 v4, 0x1

    :goto_9c2
    const/4 v12, 0x0

    goto :goto_9c6

    :cond_9c4
    const/4 v4, 0x0

    goto :goto_9c2

    :goto_9c6
    invoke-static {v12, v4}, Ll5/k;->a(Ljava/lang/String;Z)V

    move/from16 v40, v2

    move/from16 v54, v3

    move/from16 v55, v7

    move-object v7, v12

    move-object/from16 v15, v43

    goto :goto_9b5

    :cond_9d3
    move/from16 v40, v2

    const/4 v2, 0x0

    const v4, 0x65736473

    if-ne v12, v4, :cond_9f6

    if-nez v15, :cond_9df

    const/4 v12, 0x1

    goto :goto_9e0

    :cond_9df
    const/4 v12, 0x0

    :goto_9e0
    invoke-static {v2, v12}, Ll5/k;->a(Ljava/lang/String;Z)V

    invoke-static {v13, v8}, Ls5/b;->a(ILd7/x;)Landroid/util/Pair;

    move-result-object v2

    iget-object v12, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v12, Ljava/lang/String;

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, [B

    if-eqz v2, :cond_991

    invoke-static {v2}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v14

    goto :goto_991

    :cond_9f6
    const v2, 0x70617370

    if-ne v12, v2, :cond_a18

    add-int/lit8 v13, v13, 0x8

    invoke-virtual {v8, v13}, Ld7/x;->A(I)V

    invoke-virtual {v8}, Ld7/x;->t()I

    move-result v2

    invoke-virtual {v8}, Ld7/x;->t()I

    move-result v5

    int-to-float v2, v2

    int-to-float v5, v5

    div-float/2addr v2, v5

    move v5, v2

    move/from16 v54, v3

    move/from16 v55, v7

    move-object/from16 v12, v51

    const/4 v3, 0x6

    const/4 v7, 0x0

    const/16 v44, 0x1

    goto/16 :goto_b07

    :cond_a18
    const v2, 0x73763364

    if-ne v12, v2, :cond_a48

    add-int/lit8 v2, v13, 0x8

    :goto_a1f
    sub-int v9, v2, v13

    if-ge v9, v3, :cond_a41

    invoke-virtual {v8, v2}, Ld7/x;->A(I)V

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v9

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v12

    const v4, 0x70726f6a

    if-ne v12, v4, :cond_a3c

    iget-object v4, v8, Ld7/x;->a:[B

    add-int/2addr v9, v2

    invoke-static {v4, v2, v9}, Ljava/util/Arrays;->copyOfRange([BII)[B

    move-result-object v2

    move-object v9, v2

    goto :goto_a42

    :cond_a3c
    add-int/2addr v2, v9

    const v4, 0x65736473

    goto :goto_a1f

    :cond_a41
    const/4 v9, 0x0

    :cond_a42
    :goto_a42
    move/from16 v54, v3

    move/from16 v55, v7

    goto/16 :goto_996

    :cond_a48
    const v2, 0x73743364

    if-ne v12, v2, :cond_a6e

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v2

    const/4 v4, 0x3

    invoke-virtual {v8, v4}, Ld7/x;->B(I)V

    if-nez v2, :cond_a42

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v2

    if-eqz v2, :cond_a6c

    const/4 v12, 0x1

    if-eq v2, v12, :cond_a6a

    const/4 v12, 0x2

    if-eq v2, v12, :cond_a68

    if-eq v2, v4, :cond_a66

    goto :goto_a42

    :cond_a66
    const/4 v10, 0x3

    goto :goto_a42

    :cond_a68
    const/4 v10, 0x2

    goto :goto_a42

    :cond_a6a
    const/4 v10, 0x1

    goto :goto_a42

    :cond_a6c
    const/4 v10, 0x0

    goto :goto_a42

    :cond_a6e
    const/4 v4, 0x3

    const v2, 0x636f6c72

    if-ne v12, v2, :cond_a9f

    invoke-virtual {v8}, Ld7/x;->d()I

    move-result v2

    const v12, 0x6e636c78

    if-ne v2, v12, :cond_a7f

    const/4 v12, 0x1

    goto :goto_a80

    :cond_a7f
    const/4 v12, 0x0

    :goto_a80
    if-nez v12, :cond_aa6

    const v13, 0x6e636c63

    if-ne v2, v13, :cond_a88

    goto :goto_aa6

    :cond_a88
    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "Unsupported color type: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-static {v2}, Ls5/a;->a(I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v12, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const-string v12, "AtomParsers"

    invoke-static {v12, v2}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    :cond_a9f
    move/from16 v54, v3

    move/from16 v55, v7

    const/4 v3, 0x6

    const/4 v7, 0x0

    goto :goto_af6

    :cond_aa6
    :goto_aa6
    invoke-virtual {v8}, Ld7/x;->v()I

    move-result v2

    invoke-virtual {v8}, Ld7/x;->v()I

    move-result v13

    const/4 v4, 0x2

    invoke-virtual {v8, v4}, Ld7/x;->B(I)V

    if-eqz v12, :cond_abe

    invoke-virtual {v8}, Ld7/x;->q()I

    move-result v4

    and-int/lit16 v4, v4, 0x80

    if-eqz v4, :cond_abe

    const/4 v4, 0x1

    goto :goto_abf

    :cond_abe
    const/4 v4, 0x0

    :goto_abf
    new-instance v12, Lcom/google/android/exoplayer2/video/ColorInfo;

    invoke-static {v2}, Lcom/google/android/exoplayer2/video/ColorInfo;->a(I)I

    move-result v2

    if-eqz v4, :cond_acc

    const/4 v4, 0x1

    :goto_ac8
    move/from16 v54, v3

    const/4 v3, 0x1

    goto :goto_ace

    :cond_acc
    const/4 v4, 0x2

    goto :goto_ac8

    :goto_ace
    if-eq v13, v3, :cond_aed

    const/16 v3, 0x10

    if-eq v13, v3, :cond_ae7

    const/16 v3, 0x12

    move/from16 v55, v7

    const/4 v7, 0x7

    if-eq v13, v3, :cond_ae3

    const/4 v3, 0x6

    if-eq v13, v3, :cond_af0

    if-eq v13, v7, :cond_af0

    const/4 v7, 0x0

    const/4 v13, -0x1

    goto :goto_af2

    :cond_ae3
    const/4 v3, 0x6

    const/4 v7, 0x0

    const/4 v13, 0x7

    goto :goto_af2

    :cond_ae7
    move/from16 v55, v7

    const/4 v3, 0x6

    const/4 v7, 0x0

    const/4 v13, 0x6

    goto :goto_af2

    :cond_aed
    move/from16 v55, v7

    const/4 v3, 0x6

    :cond_af0
    const/4 v7, 0x0

    const/4 v13, 0x3

    :goto_af2
    invoke-direct {v12, v2, v4, v7, v13}, Lcom/google/android/exoplayer2/video/ColorInfo;-><init>(II[BI)V

    goto :goto_b07

    :cond_af6
    :goto_af6
    move-object/from16 v12, v51

    goto :goto_b07

    :goto_af9
    invoke-static {v8}, Lcom/google/android/gms/common/api/internal/z;->c(Ld7/x;)Lcom/google/android/gms/common/api/internal/z;

    move-result-object v2

    if-eqz v2, :cond_af6

    iget-object v2, v2, Lcom/google/android/gms/common/api/internal/z;->a:Ljava/lang/Object;

    move-object v6, v2

    check-cast v6, Ljava/lang/String;

    const-string v15, "video/dolby-vision"

    goto :goto_af6

    :goto_b07
    add-int v2, v45, v54

    move v3, v2

    move/from16 v2, v40

    move-object/from16 v4, v52

    move/from16 v7, v55

    const/16 v17, 0x3

    goto/16 :goto_8e1

    :cond_b14
    move-object/from16 v51, v12

    goto/16 :goto_8fa

    :goto_b18
    if-nez v15, :cond_b1d

    move/from16 v0, v49

    goto :goto_b49

    :cond_b1d
    new-instance v2, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v2}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    invoke-static/range {v34 .. v34}, Ljava/lang/Integer;->toString(I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lcom/google/android/exoplayer2/Format$b;->a:Ljava/lang/String;

    iput-object v15, v2, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iput-object v6, v2, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    iput v0, v2, Lcom/google/android/exoplayer2/Format$b;->p:I

    iput v1, v2, Lcom/google/android/exoplayer2/Format$b;->q:I

    iput v5, v2, Lcom/google/android/exoplayer2/Format$b;->t:F

    move/from16 v0, v49

    iput v0, v2, Lcom/google/android/exoplayer2/Format$b;->s:I

    iput-object v9, v2, Lcom/google/android/exoplayer2/Format$b;->u:[B

    iput v10, v2, Lcom/google/android/exoplayer2/Format$b;->v:I

    iput-object v14, v2, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    iput-object v11, v2, Lcom/google/android/exoplayer2/Format$b;->n:Lcom/google/android/exoplayer2/drm/DrmInitData;

    move-object/from16 v12, v51

    iput-object v12, v2, Lcom/google/android/exoplayer2/Format$b;->w:Lcom/google/android/exoplayer2/video/ColorInfo;

    new-instance v1, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v1, v2}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    move-object/from16 v26, v1

    :goto_b49
    add-int v14, v50, v55

    invoke-virtual {v8, v14}, Ld7/x;->A(I)V

    add-int/lit8 v13, v46, 0x1

    move-object/from16 v1, p4

    move-object/from16 v2, v33

    move/from16 v4, v34

    move/from16 v5, v35

    move/from16 v11, v36

    move-object/from16 v9, v42

    move-object/from16 v3, v47

    move-object/from16 v7, v48

    move/from16 v10, v56

    move-object/from16 v12, v57

    move-object/from16 v6, v60

    const-wide/16 v14, 0x0

    const/16 v17, 0x3

    goto/16 :goto_204

    :cond_b6c
    move-object/from16 v33, v2

    move-object/from16 v47, v3

    move/from16 v34, v4

    move/from16 v35, v5

    move-object/from16 v60, v6

    move-object/from16 v48, v7

    move/from16 v56, v10

    move-object/from16 v57, v12

    const/4 v7, 0x0

    if-nez p5, :cond_bf3

    const v0, 0x65647473

    move-object/from16 v6, v60

    invoke-virtual {v6, v0}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v0

    if-eqz v0, :cond_bf5

    const v1, 0x656c7374

    invoke-virtual {v0, v1}, Ls5/a$a;->d(I)Ls5/a$b;

    move-result-object v0

    if-nez v0, :cond_b95

    move-object v0, v7

    goto :goto_be4

    :cond_b95
    iget-object v0, v0, Ls5/a$b;->b:Ld7/x;

    const/16 v8, 0x8

    invoke-virtual {v0, v8}, Ld7/x;->A(I)V

    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v1

    invoke-static {v1}, Ls5/a;->b(I)I

    move-result v1

    invoke-virtual {v0}, Ld7/x;->t()I

    move-result v2

    new-array v3, v2, [J

    new-array v4, v2, [J

    const/4 v5, 0x0

    :goto_bad
    if-ge v5, v2, :cond_be0

    const/4 v12, 0x1

    if-ne v1, v12, :cond_bb7

    invoke-virtual {v0}, Ld7/x;->u()J

    move-result-wide v8

    goto :goto_bbb

    :cond_bb7
    invoke-virtual {v0}, Ld7/x;->r()J

    move-result-wide v8

    :goto_bbb
    aput-wide v8, v3, v5

    if-ne v1, v12, :cond_bc4

    invoke-virtual {v0}, Ld7/x;->k()J

    move-result-wide v8

    goto :goto_bc9

    :cond_bc4
    invoke-virtual {v0}, Ld7/x;->d()I

    move-result v8

    int-to-long v8, v8

    :goto_bc9
    aput-wide v8, v4, v5

    invoke-virtual {v0}, Ld7/x;->n()S

    move-result v8

    if-ne v8, v12, :cond_bd8

    const/4 v13, 0x2

    invoke-virtual {v0, v13}, Ld7/x;->B(I)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_bad

    :cond_bd8
    new-instance v0, Ljava/lang/IllegalArgumentException;

    const-string v1, "Unsupported media rate."

    invoke-direct {v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_be0
    invoke-static {v3, v4}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v0

    :goto_be4
    if-eqz v0, :cond_bf5

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, [J

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v0, [J

    move-object/from16 v31, v0

    move-object/from16 v30, v1

    goto :goto_bf9

    :cond_bf3
    move-object/from16 v6, v60

    :cond_bf5
    move-object/from16 v30, v7

    move-object/from16 v31, v30

    :goto_bf9
    if-nez v26, :cond_bff

    move-object/from16 v0, p7

    move-object v8, v7

    goto :goto_c1a

    :cond_bff
    new-instance v17, Ls5/j;

    move-object/from16 v0, v48

    iget-object v0, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v20

    move/from16 v18, v34

    move-wide/from16 v22, v37

    move/from16 v19, v56

    move-object/from16 v28, v57

    invoke-direct/range {v17 .. v31}, Ls5/j;-><init>(IIJJJLcom/google/android/exoplayer2/Format;I[Ls5/k;I[J[J)V

    move-object/from16 v0, p7

    move-object/from16 v8, v17

    :goto_c1a
    invoke-interface {v0, v8}, Lp9/d;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ls5/j;

    if-nez v1, :cond_c27

    move-object/from16 v3, p1

    move-object/from16 v2, v47

    goto :goto_c50

    :cond_c27
    const v2, 0x6d646961

    invoke-virtual {v6, v2}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v7, 0x6d696e66

    invoke-virtual {v2, v7}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const v7, 0x7374626c

    invoke-virtual {v2, v7}, Ls5/a$a;->c(I)Ls5/a$a;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-object/from16 v3, p1

    invoke-static {v1, v2, v3}, Ls5/b;->d(Ls5/j;Ls5/a$a;Ll5/q;)Ls5/m;

    move-result-object v1

    move-object/from16 v2, v47

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_c50
    add-int/lit8 v5, v35, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p4

    move-object v3, v2

    move-object/from16 v2, v33

    goto/16 :goto_c

    :cond_c5b
    move-object v2, v3

    return-object v2
.end method

###### Class s5.b.a (s5.b$a)
.class public final Ls5/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public b:I

.field public c:I

.field public d:J

.field public final e:Z

.field public final f:Ld7/x;

.field public final g:Ld7/x;

.field public h:I

.field public i:I


# direct methods
.method public constructor <init>(Ld7/x;Ld7/x;Z)V
    .registers 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/c1;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ls5/b$a;->g:Ld7/x;

    iput-object p2, p0, Ls5/b$a;->f:Ld7/x;

    iput-boolean p3, p0, Ls5/b$a;->e:Z

    const/16 p3, 0xc

    invoke-virtual {p2, p3}, Ld7/x;->A(I)V

    invoke-virtual {p2}, Ld7/x;->t()I

    move-result p2

    iput p2, p0, Ls5/b$a;->a:I

    invoke-virtual {p1, p3}, Ld7/x;->A(I)V

    invoke-virtual {p1}, Ld7/x;->t()I

    move-result p2

    iput p2, p0, Ls5/b$a;->i:I

    invoke-virtual {p1}, Ld7/x;->d()I

    move-result p1

    const/4 p2, 0x1

    if-ne p1, p2, :cond_25

    goto :goto_26

    :cond_25
    const/4 p2, 0x0

    :goto_26
    const-string p1, "first_chunk must be 1"

    invoke-static {p1, p2}, Ll5/k;->a(Ljava/lang/String;Z)V

    const/4 p1, -0x1

    iput p1, p0, Ls5/b$a;->b:I

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 5

    iget v0, p0, Ls5/b$a;->b:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ls5/b$a;->b:I

    iget v2, p0, Ls5/b$a;->a:I

    if-ne v0, v2, :cond_c

    const/4 v0, 0x0

    return v0

    :cond_c
    iget-boolean v0, p0, Ls5/b$a;->e:Z

    iget-object v2, p0, Ls5/b$a;->f:Ld7/x;

    if-eqz v0, :cond_17

    invoke-virtual {v2}, Ld7/x;->u()J

    move-result-wide v2

    goto :goto_1b

    :cond_17
    invoke-virtual {v2}, Ld7/x;->r()J

    move-result-wide v2

    :goto_1b
    iput-wide v2, p0, Ls5/b$a;->d:J

    iget v0, p0, Ls5/b$a;->b:I

    iget v2, p0, Ls5/b$a;->h:I

    if-ne v0, v2, :cond_3f

    iget-object v0, p0, Ls5/b$a;->g:Ld7/x;

    invoke-virtual {v0}, Ld7/x;->t()I

    move-result v2

    iput v2, p0, Ls5/b$a;->c:I

    const/4 v2, 0x4

    invoke-virtual {v0, v2}, Ld7/x;->B(I)V

    iget v2, p0, Ls5/b$a;->i:I

    sub-int/2addr v2, v1

    iput v2, p0, Ls5/b$a;->i:I

    if-lez v2, :cond_3c

    invoke-virtual {v0}, Ld7/x;->t()I

    move-result v0

    sub-int/2addr v0, v1

    goto :goto_3d

    :cond_3c
    const/4 v0, -0x1

    :goto_3d
    iput v0, p0, Ls5/b$a;->h:I

    :cond_3f
    return v1
.end method

###### Class s5.b.InterfaceC0337b (s5.b$b)
.class public interface abstract Ls5/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()I
.end method

.method public abstract b()I
.end method

.method public abstract c()I
.end method

###### Class s5.b.c (s5.b$c)
.class public final Ls5/b$c;
.super Ljava/lang/Object;

# interfaces
.implements Ls5/b$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Ld7/x;


# direct methods
.method public constructor <init>(Ls5/a$b;Lcom/google/android/exoplayer2/Format;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Ls5/a$b;->b:Ld7/x;

    iput-object p1, p0, Ls5/b$c;->c:Ld7/x;

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Ld7/x;->A(I)V

    invoke-virtual {p1}, Ld7/x;->t()I

    move-result v0

    const-string v1, "audio/raw"

    iget-object v2, p2, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_44

    iget v1, p2, Lcom/google/android/exoplayer2/Format;->A:I

    iget p2, p2, Lcom/google/android/exoplayer2/Format;->y:I

    invoke-static {v1, p2}, Ld7/j0;->x(II)I

    move-result p2

    if-eqz v0, :cond_28

    rem-int v1, v0, p2

    if-eqz v1, :cond_44

    :cond_28
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Audio sample size mismatch. stsd sample size: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ", stsz sample size: "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AtomParsers"

    invoke-static {v1, v0}, Ld7/p;->f(Ljava/lang/String;Ljava/lang/String;)V

    move v0, p2

    :cond_44
    if-nez v0, :cond_47

    const/4 v0, -0x1

    :cond_47
    iput v0, p0, Ls5/b$c;->a:I

    invoke-virtual {p1}, Ld7/x;->t()I

    move-result p1

    iput p1, p0, Ls5/b$c;->b:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 3

    const/4 v0, -0x1

    iget v1, p0, Ls5/b$c;->a:I

    if-ne v1, v0, :cond_c

    iget-object v0, p0, Ls5/b$c;->c:Ld7/x;

    invoke-virtual {v0}, Ld7/x;->t()I

    move-result v0

    return v0

    :cond_c
    return v1
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ls5/b$c;->b:I

    return v0
.end method

.method public final c()I
    .registers 2

    iget v0, p0, Ls5/b$c;->a:I

    return v0
.end method

###### Class s5.b.d (s5.b$d)
.class public final Ls5/b$d;
.super Ljava/lang/Object;

# interfaces
.implements Ls5/b$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Ld7/x;

.field public final b:I

.field public final c:I

.field public d:I

.field public e:I


# direct methods
.method public constructor <init>(Ls5/a$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Ls5/a$b;->b:Ld7/x;

    iput-object p1, p0, Ls5/b$d;->a:Ld7/x;

    const/16 v0, 0xc

    invoke-virtual {p1, v0}, Ld7/x;->A(I)V

    invoke-virtual {p1}, Ld7/x;->t()I

    move-result v0

    and-int/lit16 v0, v0, 0xff

    iput v0, p0, Ls5/b$d;->c:I

    invoke-virtual {p1}, Ld7/x;->t()I

    move-result p1

    iput p1, p0, Ls5/b$d;->b:I

    return-void
.end method


# virtual methods
.method public final a()I
    .registers 4

    const/16 v0, 0x8

    iget-object v1, p0, Ls5/b$d;->a:Ld7/x;

    iget v2, p0, Ls5/b$d;->c:I

    if-ne v2, v0, :cond_d

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v0

    return v0

    :cond_d
    const/16 v0, 0x10

    if-ne v2, v0, :cond_16

    invoke-virtual {v1}, Ld7/x;->v()I

    move-result v0

    return v0

    :cond_16
    iget v0, p0, Ls5/b$d;->d:I

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Ls5/b$d;->d:I

    rem-int/lit8 v0, v0, 0x2

    if-nez v0, :cond_2b

    invoke-virtual {v1}, Ld7/x;->q()I

    move-result v0

    iput v0, p0, Ls5/b$d;->e:I

    and-int/lit16 v0, v0, 0xf0

    shr-int/lit8 v0, v0, 0x4

    return v0

    :cond_2b
    iget v0, p0, Ls5/b$d;->e:I

    and-int/lit8 v0, v0, 0xf

    return v0
.end method

.method public final b()I
    .registers 2

    iget v0, p0, Ls5/b$d;->b:I

    return v0
.end method

.method public final c()I
    .registers 2

    const/4 v0, -0x1

    return v0
.end method
