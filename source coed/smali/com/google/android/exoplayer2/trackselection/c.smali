###### Class com.google.android.exoplayer2.trackselection.c (com.google.android.exoplayer2.trackselection.c)
.class public abstract Lcom/google/android/exoplayer2/trackselection/c;
.super Lb7/h;


# instance fields
.field public c:Lcom/google/android/exoplayer2/trackselection/c$a;


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 2

    check-cast p1, Lcom/google/android/exoplayer2/trackselection/c$a;

    iput-object p1, p0, Lcom/google/android/exoplayer2/trackselection/c;->c:Lcom/google/android/exoplayer2/trackselection/c$a;

    return-void
.end method

.method public final b([Lc5/k1;Lcom/google/android/exoplayer2/source/TrackGroupArray;Lg6/q$a;Lc5/q1;)Lb7/i;
    .registers 39
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lc5/m;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    array-length v2, v0

    const/4 v3, 0x1

    add-int/2addr v2, v3

    new-array v2, v2, [I

    array-length v4, v0

    add-int/2addr v4, v3

    new-array v5, v4, [[Lcom/google/android/exoplayer2/source/TrackGroup;

    array-length v6, v0

    add-int/2addr v6, v3

    new-array v6, v6, [[[I

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_13
    if-ge v8, v4, :cond_22

    iget v9, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    new-array v10, v9, [Lcom/google/android/exoplayer2/source/TrackGroup;

    aput-object v10, v5, v8

    new-array v9, v9, [[I

    aput-object v9, v6, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_13

    :cond_22
    array-length v4, v0

    new-array v8, v4, [I

    const/4 v9, 0x0

    :goto_26
    if-ge v9, v4, :cond_33

    aget-object v10, v0, v9

    invoke-interface {v10}, Lc5/k1;->supportsMixedMimeTypeAdaptation()I

    move-result v10

    aput v10, v8, v9

    add-int/lit8 v9, v9, 0x1

    goto :goto_26

    :cond_33
    const/4 v4, 0x0

    :goto_34
    iget v9, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-ge v4, v9, :cond_c9

    iget-object v9, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v9, v9, v4

    iget-object v11, v9, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    iget v12, v9, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    aget-object v13, v11, v7

    iget-object v13, v13, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    invoke-static {v13}, Ld7/s;->h(Ljava/lang/String;)I

    move-result v13

    const/4 v14, 0x5

    if-ne v13, v14, :cond_4d

    const/4 v13, 0x1

    goto :goto_4e

    :cond_4d
    const/4 v13, 0x0

    :goto_4e
    array-length v14, v0

    const/16 p3, 0x7

    const/16 p4, 0x0

    const/4 v10, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x1

    :goto_57
    array-length v7, v0

    if-ge v15, v7, :cond_94

    aget-object v7, v0, v15

    const/4 v1, 0x0

    const/4 v3, 0x0

    const/16 v17, 0x1

    :goto_60
    if-ge v3, v12, :cond_75

    move-object/from16 v18, v2

    aget-object v2, v11, v3

    invoke-interface {v7, v2}, Lc5/k1;->supportsFormat(Lcom/google/android/exoplayer2/Format;)I

    move-result v2

    and-int/lit8 v2, v2, 0x7

    invoke-static {v1, v2}, Ljava/lang/Math;->max(II)I

    move-result v1

    add-int/lit8 v3, v3, 0x1

    move-object/from16 v2, v18

    goto :goto_60

    :cond_75
    move-object/from16 v18, v2

    aget v2, v18, v15

    if-nez v2, :cond_7d

    const/4 v2, 0x1

    goto :goto_7e

    :cond_7d
    const/4 v2, 0x0

    :goto_7e
    if-gt v1, v10, :cond_88

    if-ne v1, v10, :cond_8c

    if-eqz v13, :cond_8c

    if-nez v16, :cond_8c

    if-eqz v2, :cond_8c

    :cond_88
    move v10, v1

    move/from16 v16, v2

    move v14, v15

    :cond_8c
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, v18

    const/4 v3, 0x1

    goto :goto_57

    :cond_94
    move-object/from16 v18, v2

    const/16 v17, 0x1

    array-length v1, v0

    if-ne v14, v1, :cond_9e

    new-array v1, v12, [I

    goto :goto_b1

    :cond_9e
    aget-object v1, v0, v14

    new-array v2, v12, [I

    const/4 v3, 0x0

    :goto_a3
    if-ge v3, v12, :cond_b0

    aget-object v7, v11, v3

    invoke-interface {v1, v7}, Lc5/k1;->supportsFormat(Lcom/google/android/exoplayer2/Format;)I

    move-result v7

    aput v7, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_a3

    :cond_b0
    move-object v1, v2

    :goto_b1
    aget v2, v18, v14

    aget-object v3, v5, v14

    aput-object v9, v3, v2

    aget-object v3, v6, v14

    aput-object v1, v3, v2

    add-int/lit8 v2, v2, 0x1

    aput v2, v18, v14

    add-int/lit8 v4, v4, 0x1

    move-object/from16 v1, p2

    move-object/from16 v2, v18

    const/4 v3, 0x1

    const/4 v7, 0x0

    goto/16 :goto_34

    :cond_c9
    move-object/from16 v18, v2

    const/16 p3, 0x7

    const/16 p4, 0x0

    const/16 v17, 0x1

    array-length v1, v0

    new-array v1, v1, [Lcom/google/android/exoplayer2/source/TrackGroupArray;

    array-length v2, v0

    new-array v2, v2, [Ljava/lang/String;

    array-length v3, v0

    new-array v3, v3, [I

    const/4 v4, 0x0

    :goto_db
    array-length v7, v0

    if-ge v4, v7, :cond_10c

    aget v7, v18, v4

    new-instance v9, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v10, v5, v4

    invoke-static {v7, v10}, Ld7/j0;->G(I[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v10

    check-cast v10, [Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v9, v10}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    aput-object v9, v1, v4

    aget-object v9, v6, v4

    invoke-static {v7, v9}, Ld7/j0;->G(I[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [[I

    aput-object v7, v6, v4

    aget-object v7, v0, v4

    invoke-interface {v7}, Lc5/k1;->getName()Ljava/lang/String;

    move-result-object v7

    aput-object v7, v2, v4

    aget-object v7, v0, v4

    invoke-interface {v7}, Lc5/k1;->getTrackType()I

    move-result v7

    aput v7, v3, v4

    add-int/lit8 v4, v4, 0x1

    goto :goto_db

    :cond_10c
    array-length v2, v0

    aget v2, v18, v2

    new-instance v4, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    array-length v0, v0

    aget-object v0, v5, v0

    invoke-static {v2, v0}, Ld7/j0;->G(I[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {v4, v0}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    new-instance v0, Lcom/google/android/exoplayer2/trackselection/c$a;

    invoke-direct {v0, v3, v1, v8, v6}, Lcom/google/android/exoplayer2/trackselection/c$a;-><init>([I[Lcom/google/android/exoplayer2/source/TrackGroupArray;[I[[[I)V

    move-object/from16 v9, p0

    check-cast v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iget-object v2, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->e:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v2

    move-object v13, v2

    check-cast v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    iget v2, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->a:I

    new-array v4, v2, [Lcom/google/android/exoplayer2/trackselection/b$a;

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v15, 0x0

    :goto_136
    const/4 v10, 0x2

    if-ge v5, v2, :cond_15e

    aget v11, v3, v5

    if-ne v10, v11, :cond_15b

    if-nez v7, :cond_150

    aget-object v7, v1, v5

    aget-object v10, v6, v5

    aget v11, v8, v5

    invoke-virtual {v9, v7, v10, v11, v13}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->i(Lcom/google/android/exoplayer2/source/TrackGroupArray;[[IILcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lcom/google/android/exoplayer2/trackselection/b$a;

    move-result-object v7

    aput-object v7, v4, v5

    if-eqz v7, :cond_14f

    const/4 v7, 0x1

    goto :goto_150

    :cond_14f
    const/4 v7, 0x0

    :cond_150
    :goto_150
    aget-object v10, v1, v5

    iget v10, v10, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-lez v10, :cond_158

    const/4 v10, 0x1

    goto :goto_159

    :cond_158
    const/4 v10, 0x0

    :goto_159
    or-int/2addr v10, v15

    move v15, v10

    :cond_15b
    add-int/lit8 v5, v5, 0x1

    goto :goto_136

    :cond_15e
    const/16 p1, 0x0

    const/4 v5, -0x1

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_164
    if-ge v11, v2, :cond_1d1

    aget v10, v3, v11

    const/4 v7, 0x1

    if-ne v7, v10, :cond_1bc

    iget-boolean v7, v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->G:Z

    if-nez v7, :cond_175

    if-nez v15, :cond_172

    goto :goto_175

    :cond_172
    move-object v7, v14

    const/4 v14, 0x0

    goto :goto_177

    :cond_175
    :goto_175
    move-object v7, v14

    const/4 v14, 0x1

    :goto_177
    aget-object v10, v1, v11

    move/from16 v18, v11

    aget-object v11, v6, v18

    move-object/from16 v19, v12

    aget v12, v8, v18

    move-object/from16 p2, v19

    move-object/from16 v19, v1

    move-object v1, v7

    move-object/from16 v7, p2

    move-object/from16 p2, v3

    const/4 v3, 0x2

    invoke-virtual/range {v9 .. v14}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->h(Lcom/google/android/exoplayer2/source/TrackGroupArray;[[IILcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Z)Landroid/util/Pair;

    move-result-object v10

    if-eqz v10, :cond_1c5

    if-eqz v1, :cond_19d

    iget-object v11, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v11, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$a;

    invoke-virtual {v11, v1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$a;->a(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$a;)I

    move-result v11

    if-lez v11, :cond_1c5

    :cond_19d
    const/4 v1, -0x1

    if-eq v5, v1, :cond_1a2

    aput-object p1, v4, v5

    :cond_1a2
    iget-object v1, v10, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v1, Lcom/google/android/exoplayer2/trackselection/b$a;

    aput-object v1, v4, v18

    iget-object v5, v1, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v1, v1, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    aget v1, v1, p4

    iget-object v5, v5, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v1, v5, v1

    iget-object v12, v1, Lcom/google/android/exoplayer2/Format;->c:Ljava/lang/String;

    iget-object v1, v10, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v14, v1

    check-cast v14, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$a;

    move/from16 v5, v18

    goto :goto_1c7

    :cond_1bc
    move-object/from16 v19, v1

    move-object/from16 p2, v3

    move/from16 v18, v11

    move-object v7, v12

    move-object v1, v14

    const/4 v3, 0x2

    :cond_1c5
    move-object v14, v1

    move-object v12, v7

    :goto_1c7
    add-int/lit8 v11, v18, 0x1

    move-object/from16 v3, p2

    move-object/from16 v1, v19

    const/4 v10, 0x2

    const/16 v17, 0x1

    goto :goto_164

    :cond_1d1
    move-object/from16 v19, v1

    move-object/from16 p2, v3

    move-object v7, v12

    move-object/from16 v8, p1

    const/4 v1, 0x0

    const/4 v5, -0x1

    :goto_1da
    const/4 v3, 0x2

    if-ge v1, v2, :cond_31d

    aget v10, p2, v1

    const/4 v11, 0x1

    if-eq v10, v11, :cond_311

    if-eq v10, v3, :cond_311

    const/4 v11, 0x3

    if-eq v10, v11, :cond_27a

    aget-object v10, v19, v1

    aget-object v11, v6, v1

    move-object/from16 v15, p1

    move-object/from16 v18, v15

    const/4 v12, 0x0

    const/4 v14, 0x0

    :goto_1f1
    iget v3, v10, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-ge v12, v3, :cond_263

    iget-object v3, v10, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v3, v3, v12

    aget-object v20, v11, v12

    move/from16 v21, v1

    move-object/from16 v22, v6

    move-object/from16 v1, v18

    move-object/from16 v18, v15

    move v15, v14

    const/4 v14, 0x0

    :goto_205
    iget v6, v3, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-ge v14, v6, :cond_253

    aget v6, v20, v14

    move-object/from16 v23, v10

    iget-boolean v10, v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->E:Z

    invoke-static {v6, v10}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->e(IZ)Z

    move-result v6

    if-eqz v6, :cond_246

    iget-object v6, v3, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v6, v6, v14

    new-instance v10, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$b;

    move-object/from16 v24, v3

    aget v3, v20, v14

    invoke-direct {v10, v6, v3}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$b;-><init>(Lcom/google/android/exoplayer2/Format;I)V

    if-eqz v1, :cond_23f

    iget-boolean v3, v10, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$b;->b:Z

    iget-boolean v6, v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$b;->b:Z

    move-object/from16 v25, v11

    sget-object v11, Lq9/n;->a:Lq9/n$a;

    invoke-virtual {v11, v3, v6}, Lq9/n$a;->c(ZZ)Lq9/n;

    move-result-object v3

    iget-boolean v6, v10, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$b;->a:Z

    iget-boolean v11, v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$b;->a:Z

    invoke-virtual {v3, v6, v11}, Lq9/n;->c(ZZ)Lq9/n;

    move-result-object v3

    invoke-virtual {v3}, Lq9/n;->e()I

    move-result v3

    if-lez v3, :cond_24a

    goto :goto_241

    :cond_23f
    move-object/from16 v25, v11

    :goto_241
    move-object v1, v10

    move v15, v14

    move-object/from16 v18, v24

    goto :goto_24a

    :cond_246
    move-object/from16 v24, v3

    move-object/from16 v25, v11

    :cond_24a
    :goto_24a
    add-int/lit8 v14, v14, 0x1

    move-object/from16 v10, v23

    move-object/from16 v3, v24

    move-object/from16 v11, v25

    goto :goto_205

    :cond_253
    move-object/from16 v23, v10

    move-object/from16 v25, v11

    add-int/lit8 v12, v12, 0x1

    move v14, v15

    move-object/from16 v15, v18

    move-object/from16 v6, v22

    move-object/from16 v18, v1

    move/from16 v1, v21

    goto :goto_1f1

    :cond_263
    move/from16 v21, v1

    move-object/from16 v22, v6

    if-nez v15, :cond_26c

    move-object/from16 v1, p1

    goto :goto_276

    :cond_26c
    new-instance v1, Lcom/google/android/exoplayer2/trackselection/b$a;

    filled-new-array {v14}, [I

    move-result-object v3

    const/4 v6, 0x0

    invoke-direct {v1, v15, v3, v6}, Lcom/google/android/exoplayer2/trackselection/b$a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V

    :goto_276
    aput-object v1, v4, v21

    goto/16 :goto_315

    :cond_27a
    move/from16 v21, v1

    move-object/from16 v22, v6

    aget-object v1, v19, v21

    aget-object v3, v22, v21

    move-object/from16 v11, p1

    move-object v12, v11

    const/4 v6, 0x0

    const/4 v10, -0x1

    :goto_287
    iget v14, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-ge v6, v14, :cond_2da

    iget-object v14, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v14, v14, v6

    aget-object v15, v3, v6

    move-object/from16 v18, v1

    move-object/from16 v20, v3

    move-object v1, v12

    move-object v12, v11

    move v11, v10

    const/4 v10, 0x0

    :goto_299
    iget v3, v14, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-ge v10, v3, :cond_2ce

    aget v3, v15, v10

    move/from16 v23, v6

    iget-boolean v6, v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->E:Z

    invoke-static {v3, v6}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->e(IZ)Z

    move-result v3

    if-eqz v3, :cond_2c7

    iget-object v3, v14, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v3, v3, v10

    new-instance v6, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;

    move/from16 v24, v10

    aget v10, v15, v24

    invoke-direct {v6, v3, v13, v10, v7}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;-><init>(Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;ILjava/lang/String;)V

    iget-boolean v3, v6, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;->a:Z

    if-eqz v3, :cond_2c9

    if-eqz v1, :cond_2c2

    invoke-virtual {v6, v1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;->a(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;)I

    move-result v3

    if-lez v3, :cond_2c9

    :cond_2c2
    move-object v1, v6

    move-object v12, v14

    move/from16 v11, v24

    goto :goto_2c9

    :cond_2c7
    move/from16 v24, v10

    :cond_2c9
    :goto_2c9
    add-int/lit8 v10, v24, 0x1

    move/from16 v6, v23

    goto :goto_299

    :cond_2ce
    move/from16 v23, v6

    add-int/lit8 v6, v23, 0x1

    move v10, v11

    move-object v11, v12

    move-object/from16 v3, v20

    move-object v12, v1

    move-object/from16 v1, v18

    goto :goto_287

    :cond_2da
    if-nez v11, :cond_2df

    move-object/from16 v1, p1

    goto :goto_2f0

    :cond_2df
    new-instance v1, Lcom/google/android/exoplayer2/trackselection/b$a;

    filled-new-array {v10}, [I

    move-result-object v3

    const/4 v6, 0x0

    invoke-direct {v1, v11, v3, v6}, Lcom/google/android/exoplayer2/trackselection/b$a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v12}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    :goto_2f0
    if-eqz v1, :cond_315

    if-eqz v8, :cond_2fe

    iget-object v3, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;

    invoke-virtual {v3, v8}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;->a(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;)I

    move-result v3

    if-lez v3, :cond_315

    :cond_2fe
    const/4 v3, -0x1

    if-eq v5, v3, :cond_303

    aput-object p1, v4, v5

    :cond_303
    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, Lcom/google/android/exoplayer2/trackselection/b$a;

    aput-object v3, v4, v21

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v8, v1

    check-cast v8, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$d;

    move/from16 v5, v21

    goto :goto_315

    :cond_311
    move/from16 v21, v1

    move-object/from16 v22, v6

    :cond_315
    :goto_315
    add-int/lit8 v1, v21, 0x1

    move-object/from16 v6, v22

    const/16 p4, 0x0

    goto/16 :goto_1da

    :cond_31d
    move-object/from16 v22, v6

    const/4 v1, 0x0

    :goto_320
    if-ge v1, v2, :cond_369

    iget-object v3, v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->I:Landroid/util/SparseBooleanArray;

    iget-object v5, v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->H:Landroid/util/SparseArray;

    invoke-virtual {v3, v1}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v3

    if-eqz v3, :cond_32f

    aput-object p1, v4, v1

    goto :goto_366

    :cond_32f
    aget-object v3, v19, v1

    invoke-virtual {v5, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Map;

    if-eqz v6, :cond_366

    invoke-interface {v6, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_366

    invoke-virtual {v5, v1}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map;

    if-eqz v5, :cond_34e

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    goto :goto_350

    :cond_34e
    move-object/from16 v5, p1

    :goto_350
    if-nez v5, :cond_355

    move-object/from16 v6, p1

    goto :goto_364

    :cond_355
    new-instance v6, Lcom/google/android/exoplayer2/trackselection/b$a;

    iget v7, v5, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->a:I

    iget-object v3, v3, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v3, v3, v7

    iget-object v7, v5, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->b:[I

    iget v5, v5, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->d:I

    invoke-direct {v6, v3, v7, v5}, Lcom/google/android/exoplayer2/trackselection/b$a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V

    :goto_364
    aput-object v6, v4, v1

    :cond_366
    :goto_366
    add-int/lit8 v1, v1, 0x1

    goto :goto_320

    :cond_369
    iget-object v1, v9, Lb7/h;->b:Lc7/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->d:Lcom/google/android/exoplayer2/trackselection/a$b;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    const/4 v5, 0x0

    :goto_379
    array-length v6, v4

    const-wide/16 v7, 0x0

    if-ge v5, v6, :cond_3a7

    aget-object v6, v4, v5

    if-eqz v6, :cond_39d

    iget-object v6, v6, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    array-length v6, v6

    const/4 v11, 0x1

    if-le v6, v11, :cond_39d

    sget-object v6, Lq9/r;->b:Lq9/r$b;

    new-instance v6, Lq9/r$a;

    invoke-direct {v6}, Lq9/r$a;-><init>()V

    new-instance v9, Lcom/google/android/exoplayer2/trackselection/a$a;

    invoke-direct {v9, v7, v8, v7, v8}, Lcom/google/android/exoplayer2/trackselection/a$a;-><init>(JJ)V

    invoke-virtual {v6, v9}, Lq9/r$a;->b(Ljava/lang/Object;)V

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v6, p1

    goto :goto_3a2

    :cond_39d
    move-object/from16 v6, p1

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3a2
    add-int/lit8 v5, v5, 0x1

    move-object/from16 p1, v6

    goto :goto_379

    :cond_3a7
    move-object/from16 v6, p1

    array-length v5, v4

    new-array v9, v5, [[J

    const/4 v10, 0x0

    :goto_3ad
    array-length v11, v4

    if-ge v10, v11, :cond_3e5

    aget-object v11, v4, v10

    if-nez v11, :cond_3ba

    const/4 v12, 0x0

    new-array v11, v12, [J

    aput-object v11, v9, v10

    goto :goto_3df

    :cond_3ba
    iget-object v12, v11, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    array-length v14, v12

    new-array v14, v14, [J

    aput-object v14, v9, v10

    const/4 v14, 0x0

    :goto_3c2
    array-length v15, v12

    if-ge v14, v15, :cond_3da

    aget-object v15, v9, v10

    iget-object v6, v11, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    aget v18, v12, v14

    iget-object v6, v6, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v6, v6, v18

    iget v6, v6, Lcom/google/android/exoplayer2/Format;->h:I

    int-to-long v7, v6

    aput-wide v7, v15, v14

    add-int/lit8 v14, v14, 0x1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    goto :goto_3c2

    :cond_3da
    aget-object v6, v9, v10

    invoke-static {v6}, Ljava/util/Arrays;->sort([J)V

    :goto_3df
    add-int/lit8 v10, v10, 0x1

    const/4 v6, 0x0

    const-wide/16 v7, 0x0

    goto :goto_3ad

    :cond_3e5
    new-array v6, v5, [I

    new-array v7, v5, [J

    const/4 v8, 0x0

    :goto_3ea
    if-ge v8, v5, :cond_3fc

    aget-object v10, v9, v8

    array-length v11, v10

    if-nez v11, :cond_3f4

    const-wide/16 v14, 0x0

    goto :goto_3f7

    :cond_3f4
    const/4 v12, 0x0

    aget-wide v14, v10, v12

    :goto_3f7
    aput-wide v14, v7, v8

    add-int/lit8 v8, v8, 0x1

    goto :goto_3ea

    :cond_3fc
    invoke-static {v3, v7}, Lcom/google/android/exoplayer2/trackselection/a;->q(Ljava/util/ArrayList;[J)V

    sget-object v8, Lq9/j0;->a:Lq9/j0;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v10, "expectedValuesPerKey"

    const/4 v11, 0x2

    invoke-static {v11, v10}, La4/b;->g(ILjava/lang/String;)V

    new-instance v10, Ljava/util/TreeMap;

    invoke-direct {v10, v8}, Ljava/util/TreeMap;-><init>(Ljava/util/Comparator;)V

    new-instance v8, Lq9/g0;

    invoke-direct {v8}, Lq9/g0;-><init>()V

    new-instance v11, Lq9/h0;

    invoke-direct {v11}, Ljava/lang/Object;-><init>()V

    invoke-interface {v10}, Ljava/util/Map;->isEmpty()Z

    move-result v12

    if-eqz v12, :cond_639

    iput-object v10, v11, Lq9/e;->d:Ljava/util/Map;

    iput-object v8, v11, Lq9/h0;->f:Lq9/g0;

    const/4 v8, 0x0

    :goto_424
    if-ge v8, v5, :cond_4de

    aget-object v10, v9, v8

    array-length v12, v10

    const/4 v14, 0x1

    if-gt v12, v14, :cond_434

    move-object/from16 v26, v1

    move/from16 v23, v5

    move-object/from16 v18, v6

    goto/16 :goto_4d4

    :cond_434
    array-length v10, v10

    new-array v12, v10, [D

    const/4 v14, 0x0

    :goto_438
    aget-object v15, v9, v8

    move-object/from16 v26, v1

    array-length v1, v15

    const-wide/16 v20, 0x0

    if-ge v14, v1, :cond_45c

    move v1, v5

    move-object/from16 v18, v6

    aget-wide v5, v15, v14

    const-wide/16 v23, -0x1

    cmp-long v15, v5, v23

    if-nez v15, :cond_44d

    goto :goto_452

    :cond_44d
    long-to-double v5, v5

    invoke-static {v5, v6}, Ljava/lang/Math;->log(D)D

    move-result-wide v20

    :goto_452
    aput-wide v20, v12, v14

    add-int/lit8 v14, v14, 0x1

    move v5, v1

    move-object/from16 v6, v18

    move-object/from16 v1, v26

    goto :goto_438

    :cond_45c
    move v1, v5

    move-object/from16 v18, v6

    add-int/lit8 v10, v10, -0x1

    aget-wide v5, v12, v10

    const/4 v14, 0x0

    aget-wide v23, v12, v14

    sub-double v5, v5, v23

    const/4 v14, 0x0

    :goto_469
    if-ge v14, v10, :cond_4d2

    aget-wide v23, v12, v14

    add-int/lit8 v14, v14, 0x1

    aget-wide v27, v12, v14

    add-double v23, v23, v27

    const-wide/high16 v27, 0x3fe0000000000000L    # 0.5

    mul-double v23, v23, v27

    cmpl-double v15, v5, v20

    if-nez v15, :cond_47e

    const-wide/high16 v23, 0x3ff0000000000000L    # 1.0

    goto :goto_485

    :cond_47e
    const/4 v15, 0x0

    aget-wide v27, v12, v15

    sub-double v23, v23, v27

    div-double v23, v23, v5

    :goto_485
    invoke-static/range {v23 .. v24}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v15

    move/from16 v23, v1

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    move-wide/from16 v24, v5

    iget-object v5, v11, Lq9/e;->d:Ljava/util/Map;

    invoke-interface {v5, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/Collection;

    if-nez v6, :cond_4bf

    iget-object v6, v11, Lq9/h0;->f:Lq9/g0;

    invoke-virtual {v6}, Lq9/g0;->k()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/util/List;

    check-cast v6, Ljava/util/List;

    invoke-interface {v6, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4b7

    iget v1, v11, Lq9/e;->e:I

    const/16 v17, 0x1

    add-int/lit8 v1, v1, 0x1

    iput v1, v11, Lq9/e;->e:I

    invoke-interface {v5, v15, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4cd

    :cond_4b7
    new-instance v0, Ljava/lang/AssertionError;

    const-string v1, "New Collection violated the Collection spec"

    invoke-direct {v0, v1}, Ljava/lang/AssertionError;-><init>(Ljava/lang/Object;)V

    throw v0

    :cond_4bf
    const/16 v17, 0x1

    invoke-interface {v6, v1}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_4cd

    iget v1, v11, Lq9/e;->e:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v11, Lq9/e;->e:I

    :cond_4cd
    :goto_4cd
    move/from16 v1, v23

    move-wide/from16 v5, v24

    goto :goto_469

    :cond_4d2
    move/from16 v23, v1

    :goto_4d4
    add-int/lit8 v8, v8, 0x1

    move-object/from16 v6, v18

    move/from16 v5, v23

    move-object/from16 v1, v26

    goto/16 :goto_424

    :cond_4de
    move-object/from16 v26, v1

    move-object/from16 v18, v6

    iget-object v1, v11, Lq9/g;->b:Ljava/util/Collection;

    if-nez v1, :cond_4ed

    new-instance v1, Lq9/g$a;

    invoke-direct {v1, v11}, Lq9/g$a;-><init>(Lq9/e;)V

    iput-object v1, v11, Lq9/g;->b:Ljava/util/Collection;

    :cond_4ed
    invoke-static {v1}, Lq9/r;->H(Ljava/util/Collection;)Lq9/r;

    move-result-object v1

    const/4 v6, 0x0

    :goto_4f2
    invoke-virtual {v1}, Ljava/util/AbstractCollection;->size()I

    move-result v5

    if-ge v6, v5, :cond_516

    invoke-interface {v1, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    aget v8, v18, v5

    const/16 v17, 0x1

    add-int/lit8 v8, v8, 0x1

    aput v8, v18, v5

    aget-object v10, v9, v5

    aget-wide v11, v10, v8

    aput-wide v11, v7, v5

    invoke-static {v3, v7}, Lcom/google/android/exoplayer2/trackselection/a;->q(Ljava/util/ArrayList;[J)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_4f2

    :cond_516
    const/4 v6, 0x0

    :goto_517
    array-length v1, v4

    if-ge v6, v1, :cond_52b

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_528

    aget-wide v8, v7, v6

    const-wide/16 v10, 0x2

    mul-long v8, v8, v10

    aput-wide v8, v7, v6

    :cond_528
    add-int/lit8 v6, v6, 0x1

    goto :goto_517

    :cond_52b
    invoke-static {v3, v7}, Lcom/google/android/exoplayer2/trackselection/a;->q(Ljava/util/ArrayList;[J)V

    new-instance v1, Lq9/r$a;

    invoke-direct {v1}, Lq9/r$a;-><init>()V

    const/4 v6, 0x0

    :goto_534
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    if-ge v6, v5, :cond_54f

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lq9/r$a;

    if-nez v5, :cond_545

    sget-object v5, Lq9/l0;->e:Lq9/l0;

    goto :goto_549

    :cond_545
    invoke-virtual {v5}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v5

    :goto_549
    invoke-virtual {v1, v5}, Lq9/r$a;->b(Ljava/lang/Object;)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_534

    :cond_54f
    invoke-virtual {v1}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v1

    array-length v3, v4

    new-array v3, v3, [Lcom/google/android/exoplayer2/trackselection/b;

    const/4 v6, 0x0

    :goto_557
    array-length v5, v4

    if-ge v6, v5, :cond_59f

    aget-object v5, v4, v6

    if-eqz v5, :cond_563

    iget-object v7, v5, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    array-length v8, v7

    if-nez v8, :cond_565

    :cond_563
    const/4 v12, 0x0

    goto :goto_59c

    :cond_565
    array-length v8, v7

    const/4 v11, 0x1

    if-ne v8, v11, :cond_578

    new-instance v8, Lb7/e;

    iget-object v5, v5, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    const/4 v12, 0x0

    aget v7, v7, v12

    filled-new-array {v7}, [I

    move-result-object v7

    invoke-direct {v8, v5, v7}, Lb7/b;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[I)V

    goto :goto_59a

    :cond_578
    const/4 v12, 0x0

    iget-object v5, v5, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-virtual {v1, v6}, Lq9/l0;->get(I)Ljava/lang/Object;

    move-result-object v8

    move-object/from16 v33, v8

    check-cast v33, Lq9/r;

    new-instance v23, Lcom/google/android/exoplayer2/trackselection/a;

    const/16 v8, 0x2710

    int-to-long v8, v8

    const/16 v10, 0x61a8

    int-to-long v10, v10

    move-wide/from16 v31, v10

    move-object/from16 v24, v5

    move-object/from16 v25, v7

    move-wide/from16 v27, v8

    move-wide/from16 v29, v10

    invoke-direct/range {v23 .. v33}, Lcom/google/android/exoplayer2/trackselection/a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[ILc7/d;JJJLq9/r;)V

    move-object/from16 v8, v23

    :goto_59a
    aput-object v8, v3, v6

    :goto_59c
    add-int/lit8 v6, v6, 0x1

    goto :goto_557

    :cond_59f
    const/4 v12, 0x0

    new-array v1, v2, [Lc5/l1;

    const/4 v6, 0x0

    :goto_5a3
    if-ge v6, v2, :cond_5c2

    iget-object v4, v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->I:Landroid/util/SparseBooleanArray;

    invoke-virtual {v4, v6}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v4

    if-nez v4, :cond_5b9

    aget v4, p2, v6

    const/4 v5, 0x7

    if-eq v4, v5, :cond_5b6

    aget-object v4, v3, v6

    if-eqz v4, :cond_5ba

    :cond_5b6
    sget-object v4, Lc5/l1;->b:Lc5/l1;

    goto :goto_5bb

    :cond_5b9
    const/4 v5, 0x7

    :cond_5ba
    const/4 v4, 0x0

    :goto_5bb
    aput-object v4, v1, v6

    add-int/lit8 v6, v6, 0x1

    const/16 p3, 0x7

    goto :goto_5a3

    :cond_5c2
    iget-boolean v4, v13, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->F:Z

    if-eqz v4, :cond_627

    const/4 v4, -0x1

    const/4 v5, -0x1

    const/4 v6, 0x0

    :goto_5c9
    if-ge v6, v2, :cond_611

    aget v7, p2, v6

    aget-object v8, v3, v6

    const/4 v11, 0x1

    if-eq v7, v11, :cond_5d8

    const/4 v11, 0x2

    if-ne v7, v11, :cond_5d6

    goto :goto_5d9

    :cond_5d6
    :goto_5d6
    const/4 v7, -0x1

    goto :goto_60e

    :cond_5d8
    const/4 v11, 0x2

    :goto_5d9
    if-eqz v8, :cond_5d6

    aget-object v9, v22, v6

    aget-object v10, v19, v6

    invoke-interface {v8}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v13

    invoke-virtual {v10, v13}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(Lcom/google/android/exoplayer2/source/TrackGroup;)I

    move-result v10

    const/4 v13, 0x0

    :goto_5e8
    invoke-interface {v8}, Lb7/f;->length()I

    move-result v14

    if-ge v13, v14, :cond_5ff

    aget-object v14, v9, v10

    invoke-interface {v8, v13}, Lb7/f;->e(I)I

    move-result v15

    aget v14, v14, v15

    const/16 v15, 0x20

    and-int/2addr v14, v15

    if-eq v14, v15, :cond_5fc

    goto :goto_5d6

    :cond_5fc
    add-int/lit8 v13, v13, 0x1

    goto :goto_5e8

    :cond_5ff
    const/4 v14, 0x1

    if-ne v7, v14, :cond_609

    const/4 v7, -0x1

    if-eq v5, v7, :cond_607

    :goto_605
    const/4 v2, 0x0

    goto :goto_613

    :cond_607
    move v5, v6

    goto :goto_60e

    :cond_609
    const/4 v7, -0x1

    if-eq v4, v7, :cond_60d

    goto :goto_605

    :cond_60d
    move v4, v6

    :goto_60e
    add-int/lit8 v6, v6, 0x1

    goto :goto_5c9

    :cond_611
    const/4 v7, -0x1

    const/4 v2, 0x1

    :goto_613
    if-eq v5, v7, :cond_619

    if-eq v4, v7, :cond_619

    const/4 v7, 0x1

    goto :goto_61a

    :cond_619
    const/4 v7, 0x0

    :goto_61a
    and-int/2addr v2, v7

    if-eqz v2, :cond_627

    new-instance v2, Lc5/l1;

    const/4 v11, 0x1

    invoke-direct {v2, v11}, Lc5/l1;-><init>(Z)V

    aput-object v2, v1, v5

    aput-object v2, v1, v4

    :cond_627
    invoke-static {v1, v3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object v1

    new-instance v2, Lb7/i;

    iget-object v3, v1, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v3, [Lc5/l1;

    iget-object v1, v1, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v1, [Lcom/google/android/exoplayer2/trackselection/b;

    invoke-direct {v2, v3, v1, v0}, Lb7/i;-><init>([Lc5/l1;[Lcom/google/android/exoplayer2/trackselection/b;Lcom/google/android/exoplayer2/trackselection/c$a;)V

    return-object v2

    :cond_639
    new-instance v0, Ljava/lang/IllegalArgumentException;

    invoke-direct {v0}, Ljava/lang/IllegalArgumentException;-><init>()V

    throw v0
.end method

###### Class com.google.android.exoplayer2.trackselection.c.a (com.google.android.exoplayer2.trackselection.c$a)
.class public final Lcom/google/android/exoplayer2/trackselection/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:[I

.field public final c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public final d:[I

.field public final e:[[[I


# direct methods
.method public constructor <init>([I[Lcom/google/android/exoplayer2/source/TrackGroupArray;[I[[[I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->b:[I

    iput-object p2, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iput-object p4, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->e:[[[I

    iput-object p3, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->d:[I

    array-length p1, p1

    iput p1, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->a:I

    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 15

    const/4 v0, 0x0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_3
    iget v3, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->a:I

    if-ge v1, v3, :cond_48

    iget-object v3, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->b:[I

    aget v3, v3, v1

    if-ne v3, p1, :cond_45

    iget-object v3, p0, Lcom/google/android/exoplayer2/trackselection/c$a;->e:[[[I

    aget-object v3, v3, v1

    array-length v4, v3

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_14
    if-ge v5, v4, :cond_41

    aget-object v7, v3, v5

    array-length v8, v7

    const/4 v9, 0x0

    :goto_1a
    if-ge v9, v8, :cond_3e

    aget v10, v7, v9

    and-int/lit8 v10, v10, 0x7

    const/4 v11, 0x1

    if-eqz v10, :cond_37

    if-eq v10, v11, :cond_37

    const/4 v12, 0x2

    if-eq v10, v12, :cond_37

    const/4 v11, 0x3

    if-eq v10, v11, :cond_36

    const/4 v3, 0x4

    if-ne v10, v3, :cond_30

    const/4 v6, 0x3

    goto :goto_41

    :cond_30
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1

    :cond_36
    const/4 v11, 0x2

    :cond_37
    invoke-static {v6, v11}, Ljava/lang/Math;->max(II)I

    move-result v6

    add-int/lit8 v9, v9, 0x1

    goto :goto_1a

    :cond_3e
    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_41
    :goto_41
    invoke-static {v2, v6}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_45
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_48
    return v2
.end method
