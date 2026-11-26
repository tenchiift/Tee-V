###### Class n6.h (n6.h)
.class public final Ln6/h;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ln6/f;

.field public final b:Landroid/net/Uri;


# direct methods
.method public constructor <init>(Ln6/a;Landroid/net/Uri;)V
    .registers 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iget-object v2, v1, Ln6/a;->i:Lq9/t;

    const-string v3, "control"

    invoke-virtual {v2, v3}, Lq9/t;->containsKey(Ljava/lang/Object;)Z

    move-result v4

    invoke-static {v4}, Ld7/a;->b(Z)V

    new-instance v4, Lcom/google/android/exoplayer2/Format$b;

    invoke-direct {v4}, Lcom/google/android/exoplayer2/Format$b;-><init>()V

    iget v5, v1, Ln6/a;->e:I

    iget-object v6, v1, Ln6/a;->j:Ln6/a$b;

    if-lez v5, :cond_1f

    iput v5, v4, Lcom/google/android/exoplayer2/Format$b;->f:I

    :cond_1f
    iget v5, v6, Ln6/a$b;->a:I

    iget-object v7, v6, Ln6/a$b;->b:Ljava/lang/String;

    invoke-static {v7}, Lcd/f;->v(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v8}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, -0x1

    const/4 v12, 0x0

    sparse-switch v9, :sswitch_data_24e

    :goto_34
    const/4 v8, -0x1

    goto :goto_56

    :sswitch_36
    const-string v9, "H264"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_3f

    goto :goto_34

    :cond_3f
    const/4 v8, 0x2

    goto :goto_56

    :sswitch_41
    const-string v9, "AC3"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_4a

    goto :goto_34

    :cond_4a
    const/4 v8, 0x1

    goto :goto_56

    :sswitch_4c
    const-string v9, "MPEG4-GENERIC"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_55

    goto :goto_34

    :cond_55
    const/4 v8, 0x0

    :goto_56
    const-string v9, "audio/mp4a-latm"

    const-string v14, "video/avc"

    const-string v15, "audio/ac3"

    packed-switch v8, :pswitch_data_25c

    new-instance v1, Ljava/lang/IllegalArgumentException;

    invoke-direct {v1, v7}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v1

    :pswitch_65
    move-object v7, v14

    goto :goto_6a

    :pswitch_67
    move-object v7, v15

    goto :goto_6a

    :pswitch_69
    move-object v7, v9

    :goto_6a
    iput-object v7, v4, Lcom/google/android/exoplayer2/Format$b;->k:Ljava/lang/String;

    iget v8, v6, Ln6/a$b;->c:I

    const/16 v16, 0x1

    const-string v13, "audio"

    iget-object v1, v1, Ln6/a;->a:Ljava/lang/String;

    invoke-virtual {v13, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_8d

    iget v1, v6, Ln6/a$b;->d:I

    if-eq v1, v11, :cond_7f

    goto :goto_88

    :cond_7f
    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_87

    const/4 v1, 0x6

    goto :goto_88

    :cond_87
    const/4 v1, 0x1

    :goto_88
    iput v8, v4, Lcom/google/android/exoplayer2/Format$b;->y:I

    iput v1, v4, Lcom/google/android/exoplayer2/Format$b;->x:I

    goto :goto_8e

    :cond_8d
    const/4 v1, -0x1

    :goto_8e
    const-string v6, "fmtp"

    invoke-virtual {v2, v6}, Lq9/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-nez v6, :cond_9f

    sget-object v6, Lq9/m0;->g:Lq9/m0;

    move-object/from16 v21, v2

    const/16 v17, 0x0

    goto :goto_107

    :cond_9f
    sget v13, Ld7/j0;->a:I

    const-string v13, " "

    invoke-virtual {v6, v13, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v13

    array-length v11, v13

    if-ne v11, v10, :cond_ac

    const/4 v11, 0x1

    goto :goto_ad

    :cond_ac
    const/4 v11, 0x0

    :goto_ad
    invoke-static {v6, v11}, Ld7/a;->a(Ljava/lang/String;Z)V

    aget-object v6, v13, v16

    const-string v11, ";\\s?"

    invoke-virtual {v6, v11, v12}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    const/16 v11, 0x8

    new-array v11, v11, [Ljava/lang/Object;

    array-length v13, v6

    const/16 v17, 0x0

    const/16 v18, 0x0

    :goto_c1
    if-ge v12, v13, :cond_ff

    move-object/from16 p1, v6

    aget-object v6, p1, v12

    move/from16 v19, v12

    const-string v12, "="

    invoke-virtual {v6, v12, v10}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    aget-object v12, v6, v17

    aget-object v6, v6, v16

    move/from16 v10, v18

    add-int/lit8 v18, v10, 0x1

    move/from16 v20, v13

    mul-int/lit8 v13, v18, 0x2

    move-object/from16 v21, v2

    array-length v2, v11

    if-le v13, v2, :cond_ea

    array-length v2, v11

    invoke-static {v2, v13}, Lq9/p$b;->a(II)I

    move-result v2

    invoke-static {v11, v2}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v2

    move-object v11, v2

    :cond_ea
    invoke-static {v12, v6}, La4/b;->f(Ljava/lang/Object;Ljava/lang/Object;)V

    mul-int/lit8 v2, v10, 0x2

    aput-object v12, v11, v2

    add-int/lit8 v2, v2, 0x1

    aput-object v6, v11, v2

    add-int/lit8 v12, v19, 0x1

    move-object/from16 v6, p1

    move/from16 v13, v20

    move-object/from16 v2, v21

    const/4 v10, 0x2

    goto :goto_c1

    :cond_ff
    move-object/from16 v21, v2

    move/from16 v10, v18

    invoke-static {v10, v11}, Lq9/m0;->r(I[Ljava/lang/Object;)Lq9/m0;

    move-result-object v6

    :goto_107
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v10, -0x3313c2e

    const-string v11, "profile-level-id"

    if-eq v2, v10, :cond_1c6

    const v1, 0xb269698

    if-eq v2, v1, :cond_1c0

    const v1, 0x4f62373a

    if-eq v2, v1, :cond_11f

    :cond_11c
    const/4 v10, 0x0

    goto/16 :goto_201

    :cond_11f
    invoke-virtual {v7, v14}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11c

    invoke-virtual {v6}, Lq9/t;->isEmpty()Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v1}, Ld7/a;->b(Z)V

    const-string v1, "sprop-parameter-sets"

    invoke-virtual {v6, v1}, Lq9/t;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ld7/a;->b(Z)V

    invoke-virtual {v6, v1}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget v2, Ld7/j0;->a:I

    const-string v2, ","

    const/4 v7, -0x1

    invoke-virtual {v1, v2, v7}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v7, 0x2

    if-ne v2, v7, :cond_14f

    const/4 v2, 0x1

    goto :goto_150

    :cond_14f
    const/4 v2, 0x0

    :goto_150
    invoke-static {v2}, Ld7/a;->b(Z)V

    aget-object v2, v1, v17

    const/4 v10, 0x0

    invoke-static {v2, v10}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v2

    array-length v7, v2

    const/4 v9, 0x4

    add-int/2addr v7, v9

    new-array v7, v7, [B

    sget-object v12, Ld7/t;->a:[B

    invoke-static {v12, v10, v7, v10, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v13, v2

    invoke-static {v2, v10, v7, v9, v13}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    aget-object v1, v1, v16

    invoke-static {v1, v10}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v1

    array-length v2, v1

    add-int/2addr v2, v9

    new-array v2, v2, [B

    invoke-static {v12, v10, v2, v10, v9}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    array-length v12, v1

    invoke-static {v1, v10, v2, v9, v12}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    sget-object v1, Lq9/r;->b:Lq9/r$b;

    const/4 v1, 0x2

    new-array v12, v1, [Ljava/lang/Object;

    aput-object v7, v12, v10

    aput-object v2, v12, v16

    invoke-static {v12}, La1/h;->e([Ljava/lang/Object;)V

    invoke-static {v1, v12}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object v1

    iput-object v1, v4, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    invoke-virtual {v1, v10}, Lq9/l0;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [B

    array-length v2, v1

    invoke-static {v9, v1, v2}, Ld7/t;->c(I[BI)Ld7/t$b;

    move-result-object v1

    iget v2, v1, Ld7/t$b;->g:F

    iput v2, v4, Lcom/google/android/exoplayer2/Format$b;->t:F

    iget v2, v1, Ld7/t$b;->f:I

    iput v2, v4, Lcom/google/android/exoplayer2/Format$b;->q:I

    iget v2, v1, Ld7/t$b;->e:I

    iput v2, v4, Lcom/google/android/exoplayer2/Format$b;->p:I

    invoke-virtual {v6, v11}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-eqz v2, :cond_1b3

    const-string v1, "avc1."

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    goto :goto_201

    :cond_1b3
    iget v2, v1, Ld7/t$b;->a:I

    iget v7, v1, Ld7/t$b;->b:I

    iget v1, v1, Ld7/t$b;->c:I

    invoke-static {v2, v7, v1}, Ld7/c;->a(III)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    goto :goto_201

    :cond_1c0
    const/4 v10, 0x0

    invoke-virtual {v7, v15}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    goto :goto_201

    :cond_1c6
    const/4 v10, 0x0

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_201

    const/4 v7, -0x1

    if-eq v1, v7, :cond_1d2

    const/4 v2, 0x1

    goto :goto_1d3

    :cond_1d2
    const/4 v2, 0x0

    :goto_1d3
    invoke-static {v2}, Ld7/a;->b(Z)V

    invoke-virtual {v6}, Lq9/t;->isEmpty()Z

    move-result v2

    xor-int/lit8 v2, v2, 0x1

    invoke-static {v2}, Ld7/a;->b(Z)V

    invoke-virtual {v6, v11}, Lq9/t;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    invoke-static {v2}, Ld7/a;->b(Z)V

    invoke-virtual {v6, v11}, Lq9/m0;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v7, "mp4a.40."

    invoke-virtual {v7, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iput-object v2, v4, Lcom/google/android/exoplayer2/Format$b;->h:Ljava/lang/String;

    invoke-static {v8, v1}, Le5/a;->a(II)[B

    move-result-object v1

    invoke-static {v1}, Lq9/r;->K(Ljava/lang/Object;)Lq9/l0;

    move-result-object v1

    iput-object v1, v4, Lcom/google/android/exoplayer2/Format$b;->m:Ljava/util/List;

    :cond_201
    :goto_201
    if-lez v8, :cond_205

    const/4 v1, 0x1

    goto :goto_206

    :cond_205
    const/4 v1, 0x0

    :goto_206
    invoke-static {v1}, Ld7/a;->b(Z)V

    const/16 v1, 0x60

    if-lt v5, v1, :cond_20f

    const/4 v12, 0x1

    goto :goto_210

    :cond_20f
    const/4 v12, 0x0

    :goto_210
    invoke-static {v12}, Ld7/a;->b(Z)V

    new-instance v1, Ln6/f;

    new-instance v2, Lcom/google/android/exoplayer2/Format;

    invoke-direct {v2, v4}, Lcom/google/android/exoplayer2/Format;-><init>(Lcom/google/android/exoplayer2/Format$b;)V

    invoke-direct {v1, v2, v5, v8, v6}, Ln6/f;-><init>(Lcom/google/android/exoplayer2/Format;IILq9/m0;)V

    iput-object v1, v0, Ln6/h;->a:Ln6/f;

    move-object/from16 v1, v21

    invoke-virtual {v1, v3}, Lq9/t;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v2

    invoke-virtual {v2}, Landroid/net/Uri;->isAbsolute()Z

    move-result v3

    if-eqz v3, :cond_233

    move-object v1, v2

    goto :goto_24a

    :cond_233
    const-string v2, "*"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23e

    move-object/from16 v1, p2

    goto :goto_24a

    :cond_23e
    invoke-virtual/range {p2 .. p2}, Landroid/net/Uri;->buildUpon()Landroid/net/Uri$Builder;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/net/Uri$Builder;->appendEncodedPath(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v1

    invoke-virtual {v1}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    :goto_24a
    iput-object v1, v0, Ln6/h;->b:Landroid/net/Uri;

    return-void

    nop

    :sswitch_data_24e
    .sparse-switch
        -0x7290cac7 -> :sswitch_4c
        0xfc51 -> :sswitch_41
        0x217d28 -> :sswitch_36
    .end sparse-switch

    :pswitch_data_25c
    .packed-switch 0x0
        :pswitch_69
        :pswitch_67
        :pswitch_65
    .end packed-switch
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    const/4 v1, 0x0

    if-eqz p1, :cond_27

    const-class v2, Ln6/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v3

    if-eq v2, v3, :cond_10

    goto :goto_27

    :cond_10
    check-cast p1, Ln6/h;

    iget-object v2, p0, Ln6/h;->a:Ln6/f;

    iget-object v3, p1, Ln6/h;->a:Ln6/f;

    invoke-virtual {v2, v3}, Ln6/f;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_27

    iget-object v2, p0, Ln6/h;->b:Landroid/net/Uri;

    iget-object p1, p1, Ln6/h;->b:Landroid/net/Uri;

    invoke-virtual {v2, p1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_27

    return v0

    :cond_27
    :goto_27
    return v1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Ln6/h;->a:Ln6/f;

    invoke-virtual {v0}, Ln6/f;->hashCode()I

    move-result v0

    add-int/lit16 v0, v0, 0xd9

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Ln6/h;->b:Landroid/net/Uri;

    invoke-virtual {v1}, Landroid/net/Uri;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method
