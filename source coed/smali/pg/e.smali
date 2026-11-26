###### Class pg.e (pg.e)
.class public final Lpg/e;
.super Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public static a(Landroid/content/Context;Lng/e;ZLjava/lang/String;ZI)Lpg/e$a;
    .registers 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    and-int/lit8 v2, p5, 0x4

    const/4 v3, 0x0

    if-eqz v2, :cond_b

    const/4 v2, 0x0

    goto :goto_d

    :cond_b
    move/from16 v2, p2

    :goto_d
    and-int/lit8 v4, p5, 0x8

    const/4 v5, 0x1

    if-eqz v4, :cond_14

    const/4 v4, 0x0

    goto :goto_15

    :cond_14
    const/4 v4, 0x1

    :goto_15
    and-int/lit8 v6, p5, 0x10

    if-eqz v6, :cond_1b

    const/4 v6, 0x0

    goto :goto_1d

    :cond_1b
    move-object/from16 v6, p3

    :goto_1d
    and-int/lit8 v8, p5, 0x20

    if-eqz v8, :cond_23

    const/4 v8, 0x0

    goto :goto_25

    :cond_23
    move/from16 v8, p4

    :goto_25
    const v9, 0x7fffffff

    sput v9, Ld7/p;->a:I

    sput-boolean v3, Ld7/p;->b:Z

    new-instance v9, Lcom/google/android/exoplayer2/trackselection/a$b;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    new-instance v10, Lpg/d;

    invoke-direct {v10, v0, v9}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;-><init>(Landroid/content/Context;Lcom/google/android/exoplayer2/trackselection/a$b;)V

    sget-object v9, Ldc/w;->a:Ldc/w;

    iput-object v9, v10, Lpg/d;->k:Ljava/util/Set;

    iput-object v9, v10, Lpg/d;->l:Ljava/util/Set;

    iput-object v9, v10, Lpg/d;->m:Ljava/util/Set;

    new-instance v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;

    invoke-direct {v9, v0}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;-><init>(Landroid/content/Context;)V

    new-array v11, v3, [Ljava/lang/String;

    invoke-virtual {v9, v11}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->a([Ljava/lang/String;)Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters$b;

    const/4 v11, 0x4

    invoke-static {v11}, Lvh/h0;->k(I)[Ljava/lang/String;

    move-result-object v12

    array-length v13, v12

    invoke-static {v12, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v12

    check-cast v12, [Ljava/lang/String;

    invoke-virtual {v9, v12}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->c([Ljava/lang/String;)V

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->C:Z

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->B:Z

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->A:Z

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->y:Z

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->z:Z

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->w:Z

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->E:Z

    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->G:Z

    sget-object v12, Lkg/g3;->P3:Lkg/g3;

    invoke-virtual {v12, v5}, Lkg/g3;->t(Z)J

    move-result-wide v12

    long-to-int v13, v12

    const/4 v12, 0x2

    const/4 v14, -0x1

    if-ne v13, v14, :cond_82

    iget-object v13, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->I:Landroid/util/SparseBooleanArray;

    const/4 v15, 0x3

    invoke-virtual {v13, v15}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v7

    if-ne v7, v5, :cond_7c

    goto :goto_7f

    :cond_7c
    invoke-virtual {v13, v15, v5}, Landroid/util/SparseBooleanArray;->put(IZ)V

    :goto_7f
    const/16 v17, 0x0

    goto :goto_b5

    :cond_82
    invoke-static {v12}, Lvh/h0;->k(I)[Ljava/lang/String;

    move-result-object v7

    array-length v13, v7

    invoke-static {v7, v13}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v7

    check-cast v7, [Ljava/lang/String;

    sget-object v13, Lq9/r;->b:Lq9/r$b;

    new-instance v13, Lq9/r$a;

    invoke-direct {v13}, Lq9/r$a;-><init>()V

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    array-length v15, v7

    const/4 v11, 0x0

    :goto_99
    if-ge v11, v15, :cond_ad

    aget-object v16, v7, v11

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/16 v17, 0x0

    invoke-static/range {v16 .. v16}, Ld7/j0;->F(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v13, v3}, Lq9/r$a;->b(Ljava/lang/Object;)V

    add-int/lit8 v11, v11, 0x1

    const/4 v3, 0x0

    goto :goto_99

    :cond_ad
    const/16 v17, 0x0

    invoke-virtual {v13}, Lq9/r$a;->c()Lq9/l0;

    move-result-object v3

    iput-object v3, v9, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters$b;->r:Lq9/r;

    :goto_b5
    sget-object v3, Lkg/g3;->m0:Lkg/g3;

    invoke-virtual {v3, v5}, Lkg/g3;->t(Z)J

    move-result-wide v12

    long-to-int v3, v12

    if-eq v3, v14, :cond_c4

    if-eq v3, v5, :cond_c1

    goto :goto_c6

    :cond_c1
    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters$b;->v:Z

    goto :goto_c6

    :cond_c4
    iput-boolean v5, v9, Lcom/google/android/exoplayer2/trackselection/TrackSelectionParameters$b;->u:Z

    :goto_c6
    if-eqz v1, :cond_e5

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v3

    if-eqz v3, :cond_e5

    const-string v7, "tun"

    iget-object v3, v3, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v3, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Integer;

    if-eqz v3, :cond_df

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_e0

    :cond_df
    const/4 v3, 0x0

    :goto_e0
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    goto :goto_e6

    :cond_e5
    const/4 v3, 0x0

    :goto_e6
    sget-object v7, Lkg/g3;->p0:Lkg/g3;

    invoke-virtual {v7, v5}, Lkg/g3;->t(Z)J

    move-result-wide v11

    long-to-int v7, v11

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    if-eqz v7, :cond_f5

    :goto_f3
    const/4 v7, 0x2

    goto :goto_f7

    :cond_f5
    const/4 v11, 0x0

    goto :goto_f3

    :goto_f7
    new-array v12, v7, [Ljava/lang/Integer;

    aput-object v3, v12, v17

    aput-object v11, v12, v5

    invoke-static {v12}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v11

    const/4 v12, 0x0

    :cond_106
    if-ge v12, v11, :cond_11f

    invoke-virtual {v3, v12}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v12, v12, 0x1

    check-cast v13, Ljava/lang/Number;

    invoke-virtual {v13}, Ljava/lang/Number;->intValue()I

    move-result v13

    if-eq v13, v5, :cond_118

    if-ne v13, v14, :cond_106

    :cond_118
    if-ne v13, v5, :cond_11c

    const/4 v3, 0x1

    goto :goto_11d

    :cond_11c
    const/4 v3, 0x0

    :goto_11d
    iput-boolean v3, v9, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;->F:Z

    :cond_11f
    new-instance v3, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    invoke-direct {v3, v9}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$c;)V

    invoke-virtual {v10, v3}, Lpg/d;->j(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    if-eqz v8, :cond_13a

    new-instance v3, Lpg/c;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    sget-object v8, Le5/g$a;->e:Le5/g$a;

    sget-object v8, Le5/g;->a:Ljava/nio/ByteBuffer;

    iput-object v8, v3, Lpg/c;->i:Ljava/nio/ByteBuffer;

    const/4 v8, 0x0

    new-array v9, v8, [B

    iput-object v9, v3, Lpg/c;->k:[B

    goto :goto_13b

    :cond_13a
    const/4 v3, 0x0

    :goto_13b
    new-instance v8, Lpg/h;

    invoke-direct {v8, v0, v4, v3}, Lpg/h;-><init>(Landroid/content/Context;ZLpg/c;)V

    if-eqz v2, :cond_144

    :goto_142
    const/4 v12, 0x2

    goto :goto_163

    :cond_144
    sget-object v2, Lkg/g3;->o0:Lkg/g3;

    invoke-virtual {v2, v5}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_14d

    goto :goto_142

    :cond_14d
    if-eqz v1, :cond_15e

    invoke-virtual {v1}, Lng/e;->q()Lah/m1;

    move-result-object v2

    if-eqz v2, :cond_15e

    iget-object v2, v2, Lah/m1;->k:Ljava/lang/Boolean;

    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    goto :goto_15f

    :cond_15e
    const/4 v2, 0x0

    :goto_15f
    if-eqz v2, :cond_162

    goto :goto_142

    :cond_162
    const/4 v12, 0x1

    :goto_163
    iput v12, v8, Lc5/l;->b:I

    iput-boolean v5, v8, Lc5/l;->c:Z

    new-instance v19, Lc7/m;

    invoke-direct/range {v19 .. v19}, Lc7/m;-><init>()V

    sget-object v2, Lqg/b;->a:[I

    if-nez v1, :cond_172

    const/4 v2, 0x1

    goto :goto_173

    :cond_172
    const/4 v2, 0x0

    :goto_173
    invoke-static {v2}, Lqg/b;->b(Z)I

    move-result v2

    sget-object v4, Lqg/b;->a:[I

    const/4 v7, 0x0

    const/4 v9, 0x4

    invoke-static {v2, v7, v9}, Luc/j;->q(III)I

    move-result v2

    invoke-static {v2, v1, v6}, Lqg/b;->a(ILng/e;Ljava/lang/String;)I

    move-result v2

    aget v2, v4, v2

    if-nez v1, :cond_189

    const/4 v4, 0x1

    goto :goto_18a

    :cond_189
    const/4 v4, 0x0

    :goto_18a
    invoke-static {v4}, Lqg/b;->b(Z)I

    move-result v4

    sget-object v11, Lqg/b;->b:[I

    invoke-static {v4, v7, v9}, Luc/j;->q(III)I

    move-result v4

    invoke-static {v4, v1, v6}, Lqg/b;->a(ILng/e;Ljava/lang/String;)I

    move-result v4

    aget v4, v11, v4

    const-string v6, "bufferForPlaybackMs"

    const-string v9, "0"

    invoke-static {v4, v6, v7, v9}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    const-string v11, "bufferForPlaybackAfterRebufferMs"

    invoke-static {v4, v11, v7, v9}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    const-string v7, "minBufferMs"

    invoke-static {v2, v7, v4, v6}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    invoke-static {v2, v7, v4, v11}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    const-string v6, "maxBufferMs"

    invoke-static {v2, v6, v2, v7}, Lc5/j;->a(ILjava/lang/String;ILjava/lang/String;)V

    new-instance v18, Lc5/j;

    move/from16 v21, v2

    move/from16 v23, v4

    move/from16 v20, v2

    move/from16 v22, v4

    invoke-direct/range {v18 .. v23}, Lc5/j;-><init>(Lc7/m;IIII)V

    move-object/from16 v2, v18

    new-instance v4, Lc7/o$a;

    invoke-direct {v4, v0}, Lc7/o$a;-><init>(Landroid/content/Context;)V

    iget-object v6, v4, Lc7/o$a;->b:Ljava/util/HashMap;

    invoke-virtual {v6}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1d1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_1eb

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide/32 v11, 0x7fffffff

    invoke-static {v11, v12}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v11

    invoke-virtual {v6, v9, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d1

    :cond_1eb
    new-instance v12, Lc7/o;

    iget-object v13, v4, Lc7/o$a;->a:Landroid/content/Context;

    iget-object v14, v4, Lc7/o$a;->b:Ljava/util/HashMap;

    iget v15, v4, Lc7/o$a;->c:I

    iget-object v6, v4, Lc7/o$a;->d:Ld7/d0;

    iget-boolean v4, v4, Lc7/o$a;->e:Z

    move/from16 v17, v4

    move-object/from16 v16, v6

    invoke-direct/range {v12 .. v17}, Lc7/o;-><init>(Landroid/content/Context;Ljava/util/HashMap;ILd7/d0;Z)V

    new-instance v4, Lc5/n1$a;

    invoke-direct {v4, v0, v8}, Lc5/n1$a;-><init>(Landroid/content/Context;Lpg/h;)V

    iget-boolean v0, v4, Lc5/n1$a;->s:Z

    xor-int/2addr v0, v5

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-object v10, v4, Lc5/n1$a;->d:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iget-boolean v0, v4, Lc5/n1$a;->s:Z

    xor-int/2addr v0, v5

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-object v2, v4, Lc5/n1$a;->f:Lc5/j;

    iget-boolean v0, v4, Lc5/n1$a;->s:Z

    xor-int/2addr v0, v5

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-object v12, v4, Lc5/n1$a;->g:Lc7/o;

    iget-boolean v0, v4, Lc5/n1$a;->s:Z

    xor-int/2addr v0, v5

    invoke-static {v0}, Ld7/a;->d(Z)V

    iput-boolean v5, v4, Lc5/n1$a;->s:Z

    new-instance v0, Lc5/n1;

    invoke-direct {v0, v4}, Lc5/n1;-><init>(Lc5/n1$a;)V

    new-instance v2, Lc5/m1;

    const-wide/32 v6, 0x2dc6c0

    invoke-direct {v2, v6, v7, v6, v7}, Lc5/m1;-><init>(JJ)V

    invoke-virtual {v0}, Lc5/n1;->i0()V

    iget-object v4, v0, Lc5/n1;->d:Lc5/i0;

    iget-object v6, v4, Lc5/i0;->A:Lc5/m1;

    invoke-virtual {v6, v2}, Lc5/m1;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_24b

    iput-object v2, v4, Lc5/i0;->A:Lc5/m1;

    iget-object v4, v4, Lc5/i0;->h:Lc5/m0;

    iget-object v4, v4, Lc5/m0;->g:Ld7/k;

    const/4 v6, 0x5

    invoke-interface {v4, v6, v2}, Ld7/k;->d(ILjava/lang/Object;)Ld7/e0$a;

    move-result-object v2

    invoke-virtual {v2}, Ld7/e0$a;->b()V

    :cond_24b
    iput-object v0, v10, Lpg/d;->i:Lc5/n1;

    if-eqz v1, :cond_26a

    const-string v2, "vt"

    invoke-virtual {v1, v2}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_26a

    const/16 v2, 0xa

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_26a

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    sub-int/2addr v1, v5

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v10, Lpg/d;->j:Ljava/lang/Integer;

    :cond_26a
    sget-object v1, Lpg/p;->a:Lcc/n;

    const-wide/16 v1, 0x0

    sput-wide v1, Lpg/p;->c:D

    new-instance v1, Lpg/e$a;

    invoke-direct {v1, v0, v10, v3}, Lpg/e$a;-><init>(Lc5/n1;Lpg/d;Lpg/c;)V

    return-object v1
.end method

.method public static b(Lc5/n1;Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)Ljava/util/List;
    .registers 16

    const/4 v0, 0x0

    if-eqz p1, :cond_26

    iget-object p1, p1, Lcom/google/android/exoplayer2/trackselection/c;->c:Lcom/google/android/exoplayer2/trackselection/c$a;

    if-nez p1, :cond_8

    goto :goto_26

    :cond_8
    iget v1, p1, Lcom/google/android/exoplayer2/trackselection/c$a;->a:I

    const/4 v2, 0x0

    :goto_b
    if-ge v2, v1, :cond_26

    iget-object v3, p1, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v3, v3, v2

    iget v4, v3, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-eqz v4, :cond_23

    if-eqz p0, :cond_23

    invoke-virtual {p0, v2}, Lc5/n1;->V(I)I

    move-result v4

    if-ne v4, p2, :cond_23

    new-instance p0, Lpg/e$c;

    invoke-direct {p0, v3}, Lpg/e$c;-><init>(Lcom/google/android/exoplayer2/source/TrackGroupArray;)V

    goto :goto_27

    :cond_23
    add-int/lit8 v2, v2, 0x1

    goto :goto_b

    :cond_26
    :goto_26
    const/4 p0, 0x0

    :goto_27
    if-nez p0, :cond_2c

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0

    :cond_2c
    iget-object p0, p0, Lpg/e$c;->a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    new-instance p1, Lcom/google/android/exoplayer2/ui/b;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-direct {p1, v1}, Lcom/google/android/exoplayer2/ui/b;-><init>(Landroid/content/res/Resources;)V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget v2, p0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    const/4 v3, 0x0

    :goto_45
    if-ge v3, v2, :cond_a3

    iget-object v4, p0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v4, v4, v3

    iget v5, v4, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    if-eqz v5, :cond_a0

    const/4 v6, 0x0

    :goto_50
    if-ge v6, v5, :cond_a0

    iget-object v7, v4, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v7, v7, v6

    invoke-virtual {p1, v7}, Lcom/google/android/exoplayer2/ui/b;->j(Lcom/google/android/exoplayer2/Format;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v7, Lcom/google/android/exoplayer2/Format;->c:Ljava/lang/String;

    iget-object v10, v7, Lcom/google/android/exoplayer2/Format;->b:Ljava/lang/String;

    new-instance v11, Lqg/d;

    mul-int/lit8 v12, v3, 0x64

    add-int/2addr v12, v6

    invoke-direct {v11, v8, v12, v9, v10}, Lqg/d;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v8, 0x1

    if-eq p2, v8, :cond_87

    const/4 v8, 0x2

    if-eq p2, v8, :cond_6d

    goto :goto_9a

    :cond_6d
    new-instance v8, Lcc/o;

    iget v9, v7, Lcom/google/android/exoplayer2/Format;->q:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v10, v7, Lcom/google/android/exoplayer2/Format;->r:I

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    iget v7, v7, Lcom/google/android/exoplayer2/Format;->s:F

    invoke-static {v7}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v7

    invoke-direct {v8, v9, v10, v7}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v8, v11, Lqg/d;->e:Lcc/o;

    goto :goto_9a

    :cond_87
    new-instance v8, Lcc/j;

    iget v9, v7, Lcom/google/android/exoplayer2/Format;->y:I

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iget v7, v7, Lcom/google/android/exoplayer2/Format;->z:I

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-direct {v8, v9, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iput-object v8, v11, Lqg/d;->f:Lcc/j;

    :goto_9a
    invoke-virtual {v1, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_50

    :cond_a0
    add-int/lit8 v3, v3, 0x1

    goto :goto_45

    :cond_a3
    return-object v1
.end method

###### Class pg.e.a (pg.e$a)
.class public final Lpg/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Lc5/n1;

.field public final b:Lpg/d;

.field public final c:Lpg/c;


# direct methods
.method public constructor <init>(Lc5/n1;Lpg/d;Lpg/c;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/e$a;->a:Lc5/n1;

    iput-object p2, p0, Lpg/e$a;->b:Lpg/d;

    iput-object p3, p0, Lpg/e$a;->c:Lpg/c;

    return-void
.end method

###### Class pg.e.b (pg.e$b)
.class public Lpg/e$b;
.super Ljava/lang/Object;

# interfaces
.implements Lc5/g1$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation


# virtual methods
.method public synthetic C(Lcom/google/android/exoplayer2/source/TrackGroupArray;Lb7/g;)V
    .registers 3

    return-void
.end method

.method public final synthetic E(I)V
    .registers 2

    return-void
.end method

.method public final H(Lc5/d1;)V
    .registers 6

    instance-of v0, p1, Lc5/m;

    if-eqz v0, :cond_41

    check-cast p1, Lc5/m;

    iget v0, p1, Lc5/m;->c:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-eqz v0, :cond_32

    if-eq v0, v2, :cond_22

    const/4 v3, 0x2

    if-eq v0, v3, :cond_12

    return-void

    :cond_12
    if-ne v0, v3, :cond_15

    const/4 v1, 0x1

    :cond_15
    invoke-static {v1}, Ld7/a;->d(Z)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Ljava/lang/RuntimeException;

    goto :goto_41

    :cond_22
    if-ne v0, v2, :cond_25

    const/4 v1, 0x1

    :cond_25
    invoke-static {v1}, Ld7/a;->d(Z)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Ljava/lang/Exception;

    goto :goto_41

    :cond_32
    if-nez v0, :cond_35

    const/4 v1, 0x1

    :cond_35
    invoke-static {v1}, Ld7/a;->d(Z)V

    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p1, Ljava/io/IOException;

    :cond_41
    :goto_41
    invoke-virtual {p1}, Ljava/lang/Throwable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-virtual {p0, p1, v0}, Lpg/e$b;->a(Ljava/lang/Exception;Ljava/lang/Throwable;)V

    return-void
.end method

.method public final synthetic J(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic L(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic P(ILc5/g1$e;Lc5/g1$e;)V
    .registers 4

    return-void
.end method

.method public final synthetic R(Lc5/t0;I)V
    .registers 3

    return-void
.end method

.method public synthetic S(IZ)V
    .registers 3

    return-void
.end method

.method public final synthetic V(Lc5/d1;)V
    .registers 2

    return-void
.end method

.method public final synthetic Z(Z)V
    .registers 2

    return-void
.end method

.method public a(Ljava/lang/Exception;Ljava/lang/Throwable;)V
    .registers 3

    const/4 p0, 0x0

    throw p0
.end method

.method public final synthetic f()V
    .registers 1

    return-void
.end method

.method public final synthetic g(I)V
    .registers 2

    return-void
.end method

.method public final synthetic h(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic i(Lc5/g1;Lc5/g1$c;)V
    .registers 3

    return-void
.end method

.method public final synthetic j(Ljava/util/List;)V
    .registers 2

    return-void
.end method

.method public final synthetic k(Lc5/u0;)V
    .registers 2

    return-void
.end method

.method public final synthetic m(Lc5/f1;)V
    .registers 2

    return-void
.end method

.method public final synthetic n(I)V
    .registers 2

    return-void
.end method

.method public final synthetic p(Z)V
    .registers 2

    return-void
.end method

.method public final synthetic t(I)V
    .registers 2

    return-void
.end method

.method public final synthetic w(Lc5/g1$a;)V
    .registers 2

    return-void
.end method

.method public final synthetic x(Lc5/q1;I)V
    .registers 3

    return-void
.end method

###### Class pg.e.c (pg.e$c)
.class public final Lpg/e$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/source/TrackGroupArray;


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/source/TrackGroupArray;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/e$c;->a:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    return-void
.end method

###### Class pg.e.d (pg.e$d)
.class public final Lpg/e$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

.field public final b:I


# direct methods
.method public constructor <init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/e$d;->a:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iput p2, p0, Lpg/e$d;->b:I

    return-void
.end method


# virtual methods
.method public final a(Landroid/app/Activity;Lpc/l;)V
    .registers 14

    iget-object v0, p0, Lpg/e$d;->a:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iget-object v5, v0, Lcom/google/android/exoplayer2/trackselection/c;->c:Lcom/google/android/exoplayer2/trackselection/c$a;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->e:Ljava/util/concurrent/atomic/AtomicReference;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicReference;->get()Ljava/lang/Object;

    move-result-object v0

    move-object v2, v0

    check-cast v2, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;

    iget v0, v5, Lcom/google/android/exoplayer2/trackselection/c$a;->a:I

    const/4 v8, 0x0

    const/4 v3, 0x0

    :goto_14
    if-ge v3, v0, :cond_c7

    iget-object v1, v5, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v1, v1, v3

    iget v4, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-eqz v4, :cond_2f

    iget-object v4, v5, Lcom/google/android/exoplayer2/trackselection/c$a;->b:[I

    aget v4, v4, v3

    iget v6, p0, Lpg/e$d;->b:I

    if-ne v4, v6, :cond_2f

    const/4 v9, 0x1

    if-eq v4, v9, :cond_32

    const/4 v6, 0x2

    if-eq v4, v6, :cond_32

    const/4 v6, 0x3

    if-eq v4, v6, :cond_32

    :cond_2f
    move-object v4, p2

    goto/16 :goto_c2

    :cond_32
    iget-object v0, v2, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->I:Landroid/util/SparseBooleanArray;

    invoke-virtual {v0, v3}, Landroid/util/SparseBooleanArray;->get(I)Z

    move-result v0

    iget-object v4, v2, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->H:Landroid/util/SparseArray;

    invoke-virtual {v4, v3}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/util/Map;

    const/4 v6, 0x0

    if-eqz v4, :cond_4a

    invoke-interface {v4, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    goto :goto_4b

    :cond_4a
    move-object v1, v6

    :goto_4b
    if-eqz v1, :cond_53

    invoke-static {v1}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    :goto_51
    move-object v10, v1

    goto :goto_56

    :cond_53
    sget-object v1, Ldc/u;->a:Ldc/u;

    goto :goto_51

    :goto_56
    new-instance v1, Landroidx/appcompat/app/g$a;

    invoke-direct {v1, p1}, Landroidx/appcompat/app/g$a;-><init>(Landroid/content/Context;)V

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v4

    const v7, 0x7f0d008f

    invoke-virtual {v4, v7, v6}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    move-result-object v4

    new-instance v6, Lpg/f;

    invoke-direct {v6, p1}, Lpg/f;-><init>(Landroid/app/Activity;)V

    const/high16 p1, 0x1040000

    invoke-virtual {v1, p1, v6}, Landroidx/appcompat/app/g$a;->setNegativeButton(ILandroid/content/DialogInterface$OnClickListener;)Landroidx/appcompat/app/g$a;

    invoke-virtual {v1, v4}, Landroidx/appcompat/app/g$a;->setView(Landroid/view/View;)Landroidx/appcompat/app/g$a;

    invoke-virtual {v1}, Landroidx/appcompat/app/g$a;->create()Landroidx/appcompat/app/g;

    move-result-object v7

    const p1, 0x7f0a076b

    invoke-virtual {v4, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer2/ui/TrackSelectionView;

    invoke-virtual {p1, v9}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->setShowDisableOption(Z)V

    invoke-virtual {p1, v8}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->setAllowMultipleOverrides(Z)V

    invoke-virtual {p1, v9}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->setAllowAdaptiveSelections(Z)V

    new-instance v1, Lpg/g;

    move-object v6, p0

    move-object v4, p2

    invoke-direct/range {v1 .. v7}, Lpg/g;-><init>(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;ILpc/l;Lcom/google/android/exoplayer2/trackselection/c$a;Lpg/e$d;Landroidx/appcompat/app/g;)V

    iput-object v5, p1, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->k:Lcom/google/android/exoplayer2/trackselection/c$a;

    iput v3, p1, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->l:I

    iput-boolean v0, p1, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->n:Z

    iput-object v1, p1, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->o:Lpg/g;

    iget-boolean p2, p1, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->h:Z

    if-eqz p2, :cond_a1

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result p2

    goto :goto_a9

    :cond_a1
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result p2

    invoke-static {p2, v9}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_a9
    if-ge v8, p2, :cond_bb

    invoke-interface {v10, v8}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    iget-object v1, p1, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->f:Landroid/util/SparseArray;

    iget v2, v0, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->a:I

    invoke-virtual {v1, v2, v0}, Landroid/util/SparseArray;->put(ILjava/lang/Object;)V

    add-int/lit8 v8, v8, 0x1

    goto :goto_a9

    :cond_bb
    invoke-virtual {p1}, Lcom/google/android/exoplayer2/ui/TrackSelectionView;->c()V

    invoke-virtual {v7}, Landroid/app/Dialog;->show()V

    return-void

    :goto_c2
    add-int/lit8 v3, v3, 0x1

    move-object p2, v4

    goto/16 :goto_14

    :cond_c7
    return-void
.end method

.method public final b()Z
    .registers 8

    iget-object v0, p0, Lpg/e$d;->a:Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;

    iget-object v0, v0, Lcom/google/android/exoplayer2/trackselection/c;->c:Lcom/google/android/exoplayer2/trackselection/c$a;

    const/4 v1, 0x0

    if-nez v0, :cond_8

    goto :goto_2b

    :cond_8
    iget v2, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->a:I

    const/4 v3, 0x0

    :goto_b
    if-ge v3, v2, :cond_2b

    iget-object v4, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v4, v4, v3

    iget v4, v4, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    if-eqz v4, :cond_28

    iget-object v4, v0, Lcom/google/android/exoplayer2/trackselection/c$a;->b:[I

    aget v4, v4, v3

    iget v5, p0, Lpg/e$d;->b:I

    if-ne v4, v5, :cond_28

    const/4 v5, 0x1

    if-eq v4, v5, :cond_27

    const/4 v6, 0x2

    if-eq v4, v6, :cond_27

    const/4 v6, 0x3

    if-eq v4, v6, :cond_27

    goto :goto_28

    :cond_27
    return v5

    :cond_28
    :goto_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_b

    :cond_2b
    :goto_2b
    return v1
.end method

###### Class pg.f (pg.f)
.class public final synthetic Lpg/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnClickListener;


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lpg/f;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/content/DialogInterface;I)V
    .registers 3

    iget-object p2, p0, Lpg/f;->a:Landroid/app/Activity;

    invoke-virtual {p2}, Landroid/app/Activity;->isFinishing()Z

    move-result p2

    if-nez p2, :cond_b

    invoke-interface {p1}, Landroid/content/DialogInterface;->cancel()V

    :cond_b
    return-void
.end method
