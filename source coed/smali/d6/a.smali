###### Class d6.a (d6.a)
.class public final Ld6/a;
.super Lk7/c;


# instance fields
.field public final a:Ld7/x;

.field public final b:Ld7/w;

.field public c:Ld7/g0;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ld7/x;

    invoke-direct {v0}, Ld7/x;-><init>()V

    iput-object v0, p0, Ld6/a;->a:Ld7/x;

    new-instance v0, Ld7/w;

    invoke-direct {v0}, Ld7/w;-><init>()V

    iput-object v0, p0, Ld6/a;->b:Ld7/w;

    return-void
.end method


# virtual methods
.method public final i(Ly5/b;Ljava/nio/ByteBuffer;)Lcom/google/android/exoplayer2/metadata/Metadata;
    .registers 58

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Ld6/a;->c:Ld7/g0;

    if-eqz v2, :cond_12

    iget-wide v3, v1, Ly5/b;->i:J

    invoke-virtual {v2}, Ld7/g0;->d()J

    move-result-wide v5

    cmp-long v2, v3, v5

    if-eqz v2, :cond_23

    :cond_12
    new-instance v2, Ld7/g0;

    iget-wide v3, v1, Lf5/g;->e:J

    invoke-direct {v2, v3, v4}, Ld7/g0;-><init>(J)V

    iput-object v2, v0, Ld6/a;->c:Ld7/g0;

    iget-wide v3, v1, Lf5/g;->e:J

    iget-wide v5, v1, Ly5/b;->i:J

    sub-long/2addr v3, v5

    invoke-virtual {v2, v3, v4}, Ld7/g0;->a(J)J

    :cond_23
    invoke-virtual/range {p2 .. p2}, Ljava/nio/ByteBuffer;->array()[B

    move-result-object v1

    invoke-virtual/range {p2 .. p2}, Ljava/nio/Buffer;->limit()I

    move-result v2

    iget-object v3, v0, Ld6/a;->a:Ld7/x;

    invoke-virtual {v3, v2, v1}, Ld7/x;->y(I[B)V

    iget-object v4, v0, Ld6/a;->b:Ld7/w;

    invoke-virtual {v4, v2, v1}, Ld7/w;->i(I[B)V

    const/16 v1, 0x27

    invoke-virtual {v4, v1}, Ld7/w;->l(I)V

    const/4 v1, 0x1

    invoke-virtual {v4, v1}, Ld7/w;->f(I)I

    move-result v2

    int-to-long v5, v2

    const/16 v2, 0x20

    shl-long/2addr v5, v2

    invoke-virtual {v4, v2}, Ld7/w;->f(I)I

    move-result v7

    int-to-long v7, v7

    or-long v13, v5, v7

    const/16 v5, 0x14

    invoke-virtual {v4, v5}, Ld7/w;->l(I)V

    const/16 v5, 0xc

    invoke-virtual {v4, v5}, Ld7/w;->f(I)I

    move-result v5

    const/16 v6, 0x8

    invoke-virtual {v4, v6}, Ld7/w;->f(I)I

    move-result v4

    const/16 v6, 0xe

    invoke-virtual {v3, v6}, Ld7/x;->B(I)V

    if-eqz v4, :cond_271

    const/16 v7, 0xff

    const/4 v8, 0x4

    if-eq v4, v7, :cond_25f

    const-wide/16 v15, 0x1

    const-wide/16 v17, 0x0

    const-wide/16 v19, 0x80

    const-wide v21, -0x7fffffffffffffffL    # -4.9E-324

    if-eq v4, v8, :cond_175

    const/4 v5, 0x5

    if-eq v4, v5, :cond_8e

    const/4 v2, 0x6

    if-eq v4, v2, :cond_7e

    const/4 v2, 0x0

    :goto_7b
    const/4 v1, 0x0

    goto/16 :goto_277

    :cond_7e
    iget-object v2, v0, Ld6/a;->c:Ld7/g0;

    invoke-static {v13, v14, v3}, Lcom/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;->a(JLd7/x;)J

    move-result-wide v3

    invoke-virtual {v2, v3, v4}, Ld7/g0;->b(J)J

    move-result-wide v7

    new-instance v2, Lcom/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;

    invoke-direct {v2, v3, v4, v7, v8}, Lcom/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;-><init>(JJ)V

    goto :goto_7b

    :cond_8e
    iget-object v4, v0, Ld6/a;->c:Ld7/g0;

    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v24

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v5

    and-int/lit16 v5, v5, 0x80

    if-eqz v5, :cond_9f

    const/16 v26, 0x1

    goto :goto_a1

    :cond_9f
    const/16 v26, 0x0

    :goto_a1
    sget-object v5, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    if-nez v26, :cond_153

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v7

    and-int/lit16 v8, v7, 0x80

    if-eqz v8, :cond_af

    const/4 v8, 0x1

    goto :goto_b0

    :cond_af
    const/4 v8, 0x0

    :goto_b0
    and-int/lit8 v23, v7, 0x40

    if-eqz v23, :cond_b7

    const/16 v23, 0x1

    goto :goto_b9

    :cond_b7
    const/16 v23, 0x0

    :goto_b9
    and-int/lit8 v27, v7, 0x20

    if-eqz v27, :cond_c0

    const/16 v27, 0x1

    goto :goto_c2

    :cond_c0
    const/16 v27, 0x0

    :goto_c2
    and-int/lit8 v7, v7, 0x10

    if-eqz v7, :cond_c8

    const/4 v7, 0x1

    goto :goto_c9

    :cond_c8
    const/4 v7, 0x0

    :goto_c9
    if-eqz v23, :cond_d2

    if-nez v7, :cond_d2

    invoke-static {v13, v14, v3}, Lcom/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;->a(JLd7/x;)J

    move-result-wide v28

    goto :goto_d4

    :cond_d2
    move-wide/from16 v28, v21

    :goto_d4
    if-nez v23, :cond_10f

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v5

    const/16 p1, 0x20

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v5}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v9, 0x0

    const-wide/16 v30, 0x5a

    :goto_e4
    if-ge v9, v5, :cond_10b

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v33

    if-nez v7, :cond_f5

    invoke-static {v13, v14, v3}, Lcom/google/android/exoplayer2/metadata/scte35/TimeSignalCommand;->a(JLd7/x;)J

    move-result-wide v34

    move-wide/from16 v11, v34

    :goto_f2
    const-wide/16 v38, 0x3e8

    goto :goto_f8

    :cond_f5
    move-wide/from16 v11, v21

    goto :goto_f2

    :goto_f8
    new-instance v32, Lcom/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand$b;

    invoke-virtual {v4, v11, v12}, Ld7/g0;->b(J)J

    move-result-wide v36

    move-wide/from16 v34, v11

    invoke-direct/range {v32 .. v37}, Lcom/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand$b;-><init>(IJJ)V

    move-object/from16 v10, v32

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_e4

    :cond_10b
    move-object v5, v2

    :goto_10c
    const-wide/16 v38, 0x3e8

    goto :goto_114

    :cond_10f
    const/16 p1, 0x20

    const-wide/16 v30, 0x5a

    goto :goto_10c

    :goto_114
    if-eqz v27, :cond_131

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v2

    int-to-long v9, v2

    and-long v11, v9, v19

    cmp-long v2, v11, v17

    if-eqz v2, :cond_123

    const/4 v2, 0x1

    goto :goto_124

    :cond_123
    const/4 v2, 0x0

    :goto_124
    and-long/2addr v9, v15

    shl-long v9, v9, p1

    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v11

    or-long/2addr v9, v11

    mul-long v9, v9, v38

    div-long v21, v9, v30

    goto :goto_132

    :cond_131
    const/4 v2, 0x0

    :goto_132
    invoke-virtual {v3}, Ld7/x;->v()I

    move-result v9

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v10

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v3

    move/from16 v35, v2

    move/from16 v40, v3

    move/from16 v27, v8

    move/from16 v38, v9

    move/from16 v39, v10

    move-wide/from16 v36, v21

    move-wide/from16 v2, v28

    move/from16 v29, v7

    move/from16 v28, v23

    :goto_150
    move-object/from16 v34, v5

    goto :goto_166

    :cond_153
    move-wide/from16 v2, v21

    move-wide/from16 v36, v2

    const/16 v27, 0x0

    const/16 v28, 0x0

    const/16 v29, 0x0

    const/16 v35, 0x0

    const/16 v38, 0x0

    const/16 v39, 0x0

    const/16 v40, 0x0

    goto :goto_150

    :goto_166
    new-instance v23, Lcom/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand;

    invoke-virtual {v4, v2, v3}, Ld7/g0;->b(J)J

    move-result-wide v32

    move-wide/from16 v30, v2

    invoke-direct/range {v23 .. v40}, Lcom/google/android/exoplayer2/metadata/scte35/SpliceInsertCommand;-><init>(JZZZZJJLjava/util/List;ZJIII)V

    move-object/from16 v2, v23

    goto/16 :goto_7b

    :cond_175
    const/16 p1, 0x20

    const-wide/16 v30, 0x5a

    const-wide/16 v38, 0x3e8

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v2

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v5, 0x0

    :goto_185
    if-ge v5, v2, :cond_258

    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v41

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v7

    and-int/lit16 v7, v7, 0x80

    if-eqz v7, :cond_196

    const/16 v43, 0x1

    goto :goto_198

    :cond_196
    const/16 v43, 0x0

    :goto_198
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    if-nez v43, :cond_230

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v8

    and-int/lit16 v9, v8, 0x80

    if-eqz v9, :cond_1a9

    const/4 v9, 0x1

    goto :goto_1aa

    :cond_1a9
    const/4 v9, 0x0

    :goto_1aa
    and-int/lit8 v10, v8, 0x40

    if-eqz v10, :cond_1b0

    const/4 v10, 0x1

    goto :goto_1b1

    :cond_1b0
    const/4 v10, 0x0

    :goto_1b1
    and-int/lit8 v8, v8, 0x20

    if-eqz v8, :cond_1b7

    const/4 v8, 0x1

    goto :goto_1b8

    :cond_1b7
    const/4 v8, 0x0

    :goto_1b8
    if-eqz v10, :cond_1bf

    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v11

    goto :goto_1c1

    :cond_1bf
    move-wide/from16 v11, v21

    :goto_1c1
    if-nez v10, :cond_1ec

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v7

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13, v7}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v14, 0x0

    :goto_1cd
    if-ge v14, v7, :cond_1eb

    move-wide/from16 v23, v15

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v15

    move/from16 v16, v2

    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v1

    new-instance v6, Lcom/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand$b;

    invoke-direct {v6, v15, v1, v2}, Lcom/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand$b;-><init>(IJ)V

    invoke-virtual {v13, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v14, v14, 0x1

    move/from16 v2, v16

    move-wide/from16 v15, v23

    const/4 v1, 0x1

    goto :goto_1cd

    :cond_1eb
    move-object v7, v13

    :cond_1ec
    move-wide/from16 v23, v15

    move/from16 v16, v2

    if-eqz v8, :cond_20e

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v1

    int-to-long v1, v1

    and-long v13, v1, v19

    cmp-long v6, v13, v17

    if-eqz v6, :cond_1ff

    const/4 v6, 0x1

    goto :goto_200

    :cond_1ff
    const/4 v6, 0x0

    :goto_200
    and-long v1, v1, v23

    shl-long v1, v1, p1

    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v13

    or-long/2addr v1, v13

    mul-long v1, v1, v38

    div-long v1, v1, v30

    goto :goto_211

    :cond_20e
    move-wide/from16 v1, v21

    const/4 v6, 0x0

    :goto_211
    invoke-virtual {v3}, Ld7/x;->v()I

    move-result v8

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v13

    invoke-virtual {v3}, Ld7/x;->q()I

    move-result v14

    move-wide/from16 v50, v1

    move/from16 v49, v6

    move/from16 v52, v8

    move/from16 v44, v9

    move/from16 v45, v10

    move-wide/from16 v47, v11

    move/from16 v53, v13

    move/from16 v54, v14

    :goto_22d
    move-object/from16 v46, v7

    goto :goto_245

    :cond_230
    move-wide/from16 v23, v15

    move/from16 v16, v2

    move-wide/from16 v47, v21

    move-wide/from16 v50, v47

    const/16 v44, 0x0

    const/16 v45, 0x0

    const/16 v49, 0x0

    const/16 v52, 0x0

    const/16 v53, 0x0

    const/16 v54, 0x0

    goto :goto_22d

    :goto_245
    new-instance v40, Lcom/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand$c;

    invoke-direct/range {v40 .. v54}, Lcom/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand$c;-><init>(JZZZLjava/util/ArrayList;JZJIII)V

    move-object/from16 v1, v40

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v5, v5, 0x1

    move/from16 v2, v16

    move-wide/from16 v15, v23

    const/4 v1, 0x1

    goto/16 :goto_185

    :cond_258
    new-instance v2, Lcom/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand;

    invoke-direct {v2, v4}, Lcom/google/android/exoplayer2/metadata/scte35/SpliceScheduleCommand;-><init>(Ljava/util/ArrayList;)V

    goto/16 :goto_7b

    :cond_25f
    invoke-virtual {v3}, Ld7/x;->r()J

    move-result-wide v10

    sub-int/2addr v5, v8

    new-array v12, v5, [B

    const/4 v1, 0x0

    invoke-virtual {v3, v1, v12, v5}, Ld7/x;->c(I[BI)V

    new-instance v9, Lcom/google/android/exoplayer2/metadata/scte35/PrivateCommand;

    invoke-direct/range {v9 .. v14}, Lcom/google/android/exoplayer2/metadata/scte35/PrivateCommand;-><init>(J[BJ)V

    move-object v2, v9

    goto :goto_277

    :cond_271
    const/4 v1, 0x0

    new-instance v2, Lcom/google/android/exoplayer2/metadata/scte35/SpliceNullCommand;

    invoke-direct {v2}, Lcom/google/android/exoplayer2/metadata/scte35/SpliceNullCommand;-><init>()V

    :goto_277
    if-nez v2, :cond_281

    new-instance v2, Lcom/google/android/exoplayer2/metadata/Metadata;

    new-array v1, v1, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    invoke-direct {v2, v1}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    return-object v2

    :cond_281
    new-instance v3, Lcom/google/android/exoplayer2/metadata/Metadata;

    const/4 v4, 0x1

    new-array v4, v4, [Lcom/google/android/exoplayer2/metadata/Metadata$Entry;

    aput-object v2, v4, v1

    invoke-direct {v3, v4}, Lcom/google/android/exoplayer2/metadata/Metadata;-><init>([Lcom/google/android/exoplayer2/metadata/Metadata$Entry;)V

    return-object v3
.end method
