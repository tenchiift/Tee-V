###### Class z5.a (z5.a)
.class public final Lz5/a;
.super Lk7/c;


# virtual methods
.method public final i(Ly5/b;Ljava/nio/ByteBuffer;)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 19

    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->get()B

    move-result v0

    const/16 v1, 0x74

    const/4 v2, 0x0

    if-ne v0, v1, :cond_dd

    new-instance v0, Ld7/w;

    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Ljava/nio/Buffer;->limit()I

    move-result v3

    invoke-direct {v0, v1, v3}, Ld7/w;-><init>([BI)V

    const/16 v1, 0xc

    invoke-virtual {v0, v1}, Ld7/w;->l(I)V

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v3

    invoke-virtual {v0}, Ld7/w;->d()I

    move-result v4

    add-int/2addr v4, v3

    const/4 v3, 0x4

    sub-int/2addr v4, v3

    const/16 v5, 0x2c

    invoke-virtual {v0, v5}, Ld7/w;->l(I)V

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v5

    invoke-virtual {v0, v5}, Ld7/w;->m(I)V

    const/16 v5, 0x10

    invoke-virtual {v0, v5}, Ld7/w;->l(I)V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    :cond_3c
    :goto_3c
    invoke-virtual {v0}, Ld7/w;->d()I

    move-result v7

    if-ge v7, v4, :cond_d0

    const/16 v7, 0x30

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    const/16 v7, 0x8

    invoke-virtual {v0, v7}, Ld7/w;->f(I)I

    move-result v8

    invoke-virtual {v0, v3}, Ld7/w;->l(I)V

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v9

    invoke-virtual {v0}, Ld7/w;->d()I

    move-result v10

    add-int/2addr v10, v9

    move-object v9, v2

    move-object v11, v9

    :goto_5b
    invoke-virtual {v0}, Ld7/w;->d()I

    move-result v12

    if-ge v12, v10, :cond_b9

    invoke-virtual {v0, v7}, Ld7/w;->f(I)I

    move-result v12

    invoke-virtual {v0, v7}, Ld7/w;->f(I)I

    move-result v13

    invoke-virtual {v0}, Ld7/w;->d()I

    move-result v14

    add-int/2addr v14, v13

    const/4 v15, 0x2

    if-ne v12, v15, :cond_a2

    invoke-virtual {v0, v5}, Ld7/w;->f(I)I

    move-result v12

    invoke-virtual {v0, v7}, Ld7/w;->l(I)V

    const/4 v13, 0x3

    if-ne v12, v13, :cond_b3

    :cond_7b
    invoke-virtual {v0}, Ld7/w;->d()I

    move-result v12

    if-ge v12, v14, :cond_b3

    invoke-virtual {v0, v7}, Ld7/w;->f(I)I

    move-result v9

    sget-object v12, Lp9/c;->a:Ljava/nio/charset/Charset;

    new-array v13, v9, [B

    invoke-virtual {v0, v9, v13}, Ld7/w;->h(I[B)V

    new-instance v9, Ljava/lang/String;

    invoke-direct {v9, v13, v12}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v0, v7}, Ld7/w;->f(I)I

    move-result v12

    const/4 v13, 0x0

    :goto_96
    if-ge v13, v12, :cond_7b

    invoke-virtual {v0, v7}, Ld7/w;->f(I)I

    move-result v15

    invoke-virtual {v0, v15}, Ld7/w;->m(I)V

    add-int/lit8 v13, v13, 0x1

    goto :goto_96

    :cond_a2
    const/16 v15, 0x15

    if-ne v12, v15, :cond_b3

    sget-object v11, Lp9/c;->a:Ljava/nio/charset/Charset;

    new-array v12, v13, [B

    invoke-virtual {v0, v13, v12}, Ld7/w;->h(I[B)V

    new-instance v13, Ljava/lang/String;

    invoke-direct {v13, v12, v11}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    move-object v11, v13

    :cond_b3
    mul-int/lit8 v14, v14, 0x8

    invoke-virtual {v0, v14}, Ld7/w;->j(I)V

    goto :goto_5b

    :cond_b9
    mul-int/lit8 v10, v10, 0x8

    invoke-virtual {v0, v10}, Ld7/w;->j(I)V

    if-eqz v9, :cond_3c

    if-eqz v11, :cond_3c

    new-instance v7, Lcom/google/android/exoplayer2/metadata/dvbsi/AppInfoTable;

    invoke-virtual {v9, v11}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-direct {v7, v8, v9}, Lcom/google/android/exoplayer2/metadata/dvbsi/AppInfoTable;-><init>(ILjava/lang/String;)V

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3c

    :cond_d0
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_d7

    goto :goto_dd

    :cond_d7
    new-instance v0, Lcom/google/android/exoplayer2/metadata/Metadata;

    invoke-direct {v0, v6}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>(Ljava/util/ArrayList;)V

    return-object v0

    :cond_dd
    :goto_dd
    return-object v2
.end method
