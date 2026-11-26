###### Class pg.d (pg.d)
.class public final Lpg/d;
.super Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;


# instance fields
.field public i:Lc5/n1;

.field public j:Ljava/lang/Integer;

.field public volatile k:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public volatile l:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public volatile m:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# virtual methods
.method public final h(Lcom/google/android/exoplayer2/source/TrackGroupArray;[[IILcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Z)Landroid/util/Pair;
    .registers 22
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/exoplayer2/source/TrackGroupArray;",
            "[[II",
            "Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;",
            "Z)",
            "Landroid/util/Pair<",
            "Lcom/google/android/exoplayer2/trackselection/b$a;",
            "Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$a;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-super/range {p0 .. p5}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->h(Lcom/google/android/exoplayer2/source/TrackGroupArray;[[IILcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;Z)Landroid/util/Pair;

    move-result-object v2

    const/4 v3, 0x0

    if-nez v2, :cond_c

    return-object v3

    :cond_c
    iget-object v4, v0, Lpg/d;->m:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_16

    goto/16 :goto_90

    :cond_16
    iget-object v4, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v4, Lcom/google/android/exoplayer2/trackselection/b$a;

    iget v5, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_1f
    if-ge v7, v5, :cond_3b

    iget-object v9, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v9, v9, v7

    iget-object v10, v4, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-virtual {v9, v10}, Lcom/google/android/exoplayer2/source/TrackGroup;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_35

    iget-object v4, v4, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    aget v4, v4, v6

    add-int/2addr v8, v4

    add-int/lit8 v8, v8, 0x1

    goto :goto_3c

    :cond_35
    iget v9, v9, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    add-int/2addr v8, v9

    add-int/lit8 v7, v7, 0x1

    goto :goto_1f

    :cond_3b
    const/4 v8, -0x1

    :goto_3c
    iget-object v4, v0, Lpg/d;->m:Ljava/util/Set;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_49

    goto :goto_90

    :cond_49
    iget v4, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    move-object v5, v3

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_4e
    if-ge v7, v4, :cond_8c

    iget-object v9, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v9, v9, v7

    iget v10, v9, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    const/4 v11, 0x0

    :goto_57
    if-ge v11, v10, :cond_89

    add-int/lit8 v8, v8, 0x1

    iget-object v12, v0, Lpg/d;->m:Ljava/util/Set;

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-interface {v12, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_86

    iget-object v12, v9, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v12, v12, v11

    new-instance v13, Landroid/util/Pair;

    new-instance v14, Lcom/google/android/exoplayer2/trackselection/b$a;

    filled-new-array {v11}, [I

    move-result-object v15

    invoke-direct {v14, v9, v15, v6}, Lcom/google/android/exoplayer2/trackselection/b$a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V

    iget-object v15, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    invoke-direct {v13, v14, v15}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    if-nez v5, :cond_7e

    move-object v5, v13

    :cond_7e
    if-nez v3, :cond_86

    iget v12, v12, Lcom/google/android/exoplayer2/Format;->y:I

    const/4 v14, 0x2

    if-gt v12, v14, :cond_86

    move-object v3, v13

    :cond_86
    add-int/lit8 v11, v11, 0x1

    goto :goto_57

    :cond_89
    add-int/lit8 v7, v7, 0x1

    goto :goto_4e

    :cond_8c
    if-nez v3, :cond_92

    if-nez v5, :cond_91

    :goto_90
    return-object v2

    :cond_91
    return-object v5

    :cond_92
    return-object v3
.end method

.method public final i(Lcom/google/android/exoplayer2/source/TrackGroupArray;[[IILcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lcom/google/android/exoplayer2/trackselection/b$a;
    .registers 12

    invoke-super {p0, p1, p2, p3, p4}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->i(Lcom/google/android/exoplayer2/source/TrackGroupArray;[[IILcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)Lcom/google/android/exoplayer2/trackselection/b$a;

    move-result-object p1

    const/4 p2, 0x0

    if-nez p1, :cond_8

    return-object p2

    :cond_8
    iget-object p3, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget p3, p3, Lcom/google/android/exoplayer2/source/TrackGroup;->a:I

    const/4 p4, 0x1

    if-le p3, p4, :cond_cc

    iget-object p3, p0, Lpg/d;->k:Ljava/util/Set;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    const/4 p4, 0x0

    if-eqz p3, :cond_20

    iget-object p3, p0, Lpg/d;->l:Ljava/util/Set;

    invoke-interface {p3}, Ljava/util/Collection;->isEmpty()Z

    move-result p3

    if-nez p3, :cond_78

    :cond_20
    iget-object p3, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p3

    const/4 v2, 0x0

    :goto_29
    if-ge v2, v1, :cond_71

    aget v3, p3, v2

    iget-object v4, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v4, v4, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v4, v4, v3

    iget v5, v4, Lcom/google/android/exoplayer2/Format;->q:I

    iget v4, v4, Lcom/google/android/exoplayer2/Format;->r:I

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v5, "x"

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    sget-object v5, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v4, v5}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Lpg/d;->k:Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    iget-object v5, p0, Lpg/d;->l:Ljava/util/Set;

    add-int/lit8 v6, v3, 0x1

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-interface {v5, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v5

    if-nez v4, :cond_6e

    if-nez v5, :cond_6e

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_6e
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_71
    invoke-static {v0}, Ldc/s;->w0(Ljava/util/ArrayList;)[I

    move-result-object p3

    array-length v0, p3

    if-nez v0, :cond_9e

    :cond_78
    iget-object p3, p0, Lpg/d;->j:Ljava/lang/Integer;

    if-eqz p3, :cond_cc

    invoke-virtual {p3}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-ltz v0, :cond_88

    iget-object v1, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    array-length v1, v1

    if-ge v0, v1, :cond_88

    move-object p2, p3

    :cond_88
    if-eqz p2, :cond_cc

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    new-instance p3, Lcom/google/android/exoplayer2/trackselection/b$a;

    iget-object v0, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object p1, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->b:[I

    aget p1, p1, p2

    filled-new-array {p1}, [I

    move-result-object p1

    invoke-direct {p3, v0, p1, p4}, Lcom/google/android/exoplayer2/trackselection/b$a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V

    return-object p3

    :cond_9e
    iget-object v0, p0, Lpg/d;->j:Ljava/lang/Integer;

    if-eqz v0, :cond_bf

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v1

    invoke-static {v1, p3}, Ldc/k;->s(I[I)Z

    move-result v1

    if-eqz v1, :cond_ad

    move-object p2, v0

    :cond_ad
    if-eqz p2, :cond_bf

    invoke-virtual {p2}, Ljava/lang/Number;->intValue()I

    move-result p2

    new-instance p3, Lcom/google/android/exoplayer2/trackselection/b$a;

    iget-object p1, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    filled-new-array {p2}, [I

    move-result-object p2

    invoke-direct {p3, p1, p2, p4}, Lcom/google/android/exoplayer2/trackselection/b$a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V

    return-object p3

    :cond_bf
    new-instance p2, Lcom/google/android/exoplayer2/trackselection/b$a;

    iget-object p1, p1, Lcom/google/android/exoplayer2/trackselection/b$a;->a:Lcom/google/android/exoplayer2/source/TrackGroup;

    array-length v0, p3

    invoke-static {p3, v0}, Ljava/util/Arrays;->copyOf([II)[I

    move-result-object p3

    invoke-direct {p2, p1, p3, p4}, Lcom/google/android/exoplayer2/trackselection/b$a;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[II)V

    return-object p2

    :cond_cc
    return-object p1
.end method

.method public final j(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V
    .registers 9

    invoke-super {p0, p1}, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector;->j(Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lpg/d;->j:Ljava/lang/Integer;

    iget-object v1, p0, Lpg/d;->i:Lc5/n1;

    if-nez v1, :cond_b

    goto :goto_5c

    :cond_b
    invoke-virtual {v1}, Lc5/n1;->i0()V

    iget-object v2, v1, Lc5/n1;->d:Lc5/i0;

    iget-object v2, v2, Lc5/i0;->d:[Lc5/j1;

    array-length v2, v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_15
    const/4 v5, 0x2

    if-ge v4, v2, :cond_26

    invoke-virtual {v1, v4}, Lc5/n1;->V(I)I

    move-result v6

    if-ne v6, v5, :cond_23

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    goto :goto_27

    :cond_23
    add-int/lit8 v4, v4, 0x1

    goto :goto_15

    :cond_26
    move-object v1, v0

    :goto_27
    if-nez v1, :cond_2a

    goto :goto_5c

    :cond_2a
    iget-object v2, p0, Lcom/google/android/exoplayer2/trackselection/c;->c:Lcom/google/android/exoplayer2/trackselection/c$a;

    if-nez v2, :cond_2f

    goto :goto_5c

    :cond_2f
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    iget-object v2, v2, Lcom/google/android/exoplayer2/trackselection/c$a;->c:[Lcom/google/android/exoplayer2/source/TrackGroupArray;

    aget-object v1, v2, v1

    iget-object p1, p1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$Parameters;->H:Landroid/util/SparseArray;

    invoke-virtual {p1, v5}, Landroid/util/SparseArray;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    if-eqz p1, :cond_48

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;

    goto :goto_49

    :cond_48
    move-object p1, v0

    :goto_49
    if-eqz p1, :cond_5c

    iget-object p1, p1, Lcom/google/android/exoplayer2/trackselection/DefaultTrackSelector$SelectionOverride;->b:[I

    if-nez p1, :cond_50

    goto :goto_5c

    :cond_50
    array-length v1, p1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_5a

    aget p1, p1, v3

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    :cond_5a
    iput-object v0, p0, Lpg/d;->j:Ljava/lang/Integer;

    :cond_5c
    :goto_5c
    return-void
.end method
