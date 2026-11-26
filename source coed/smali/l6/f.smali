###### Class l6.f (l6.f)
.class public final Ll6/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ll6/h;

.field public final b:Lc7/i;

.field public final c:Lc7/i;

.field public final d:Lcom/google/android/gms/internal/cast/h;

.field public final e:[Landroid/net/Uri;

.field public final f:[Lcom/google/android/exoplayer2/Format;

.field public final g:Lm6/i;

.field public final h:Lcom/google/android/exoplayer2/source/TrackGroup;

.field public final i:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;"
        }
    .end annotation
.end field

.field public final j:Lbg/g;

.field public k:Z

.field public l:[B

.field public m:Lg6/b;

.field public n:Landroid/net/Uri;

.field public o:Z

.field public p:Lcom/google/android/exoplayer2/trackselection/b;

.field public q:J

.field public r:Z


# direct methods
.method public constructor <init>(Ll6/h;Lm6/i;[Landroid/net/Uri;[Lcom/google/android/exoplayer2/Format;Ll6/g;Lc7/c0;Lcom/google/android/gms/internal/cast/h;Ljava/util/List;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ll6/h;",
            "Lm6/i;",
            "[",
            "Landroid/net/Uri;",
            "[",
            "Lcom/google/android/exoplayer2/Format;",
            "Ll6/g;",
            "Lc7/c0;",
            "Lcom/google/android/gms/internal/cast/h;",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/f;->a:Ll6/h;

    iput-object p2, p0, Ll6/f;->g:Lm6/i;

    iput-object p3, p0, Ll6/f;->e:[Landroid/net/Uri;

    iput-object p4, p0, Ll6/f;->f:[Lcom/google/android/exoplayer2/Format;

    iput-object p7, p0, Ll6/f;->d:Lcom/google/android/gms/internal/cast/h;

    iput-object p8, p0, Ll6/f;->i:Ljava/util/List;

    new-instance p1, Lbg/g;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance p2, Ll6/e;

    const/high16 p7, 0x3f800000    # 1.0f

    const/4 p8, 0x0

    const/4 v0, 0x5

    invoke-direct {p2, v0, p7, p8}, Ljava/util/LinkedHashMap;-><init>(IFZ)V

    iput-object p2, p1, Lbg/g;->a:Ljava/lang/Object;

    iput-object p1, p0, Ll6/f;->j:Lbg/g;

    sget-object p1, Ld7/j0;->f:[B

    iput-object p1, p0, Ll6/f;->l:[B

    const-wide p1, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide p1, p0, Ll6/f;->q:J

    invoke-interface {p5}, Ll6/g;->a()Lc7/i;

    move-result-object p1

    iput-object p1, p0, Ll6/f;->b:Lc7/i;

    if-eqz p6, :cond_37

    invoke-interface {p1, p6}, Lc7/i;->h(Lc7/c0;)V

    :cond_37
    invoke-interface {p5}, Ll6/g;->a()Lc7/i;

    move-result-object p1

    iput-object p1, p0, Ll6/f;->c:Lc7/i;

    new-instance p1, Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-direct {p1, p4}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    iput-object p1, p0, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    const/4 p2, 0x0

    const/4 p5, 0x0

    :goto_4b
    array-length p6, p3

    if-ge p5, p6, :cond_60

    aget-object p6, p4, p5

    iget p6, p6, Lcom/google/android/exoplayer2/Format;->e:I

    and-int/lit16 p6, p6, 0x4000

    if-nez p6, :cond_5d

    invoke-static {p5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p6

    invoke-virtual {p1, p6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_5d
    add-int/lit8 p5, p5, 0x1

    goto :goto_4b

    :cond_60
    new-instance p3, Ll6/f$d;

    iget-object p4, p0, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    invoke-static {p1}, Ls9/a;->b(Ljava/util/Collection;)[I

    move-result-object p1

    invoke-direct {p3, p4, p1}, Lb7/b;-><init>(Lcom/google/android/exoplayer2/source/TrackGroup;[I)V

    aget p1, p1, p2

    iget-object p2, p4, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object p1, p2, p1

    invoke-virtual {p3, p1}, Lb7/b;->m(Lcom/google/android/exoplayer2/Format;)I

    move-result p1

    iput p1, p3, Ll6/f$d;->g:I

    iput-object p3, p0, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    return-void
.end method


# virtual methods
.method public final a(Ll6/i;J)[Li6/n;
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v8, -0x1

    if-nez v1, :cond_9

    const/4 v9, -0x1

    goto :goto_12

    :cond_9
    iget-object v2, v0, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v3, v1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v2, v3}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(Lcom/google/android/exoplayer2/Format;)I

    move-result v2

    move v9, v2

    :goto_12
    iget-object v2, v0, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v2}, Lb7/f;->length()I

    move-result v10

    new-array v11, v10, [Li6/n;

    const/4 v12, 0x0

    const/4 v13, 0x0

    :goto_1c
    if-ge v13, v10, :cond_e6

    iget-object v2, v0, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v2, v13}, Lb7/f;->e(I)I

    move-result v2

    iget-object v3, v0, Ll6/f;->e:[Landroid/net/Uri;

    aget-object v3, v3, v2

    iget-object v4, v0, Ll6/f;->g:Lm6/i;

    invoke-interface {v4, v3}, Lm6/i;->h(Landroid/net/Uri;)Z

    move-result v5

    if-nez v5, :cond_36

    sget-object v2, Li6/n;->a:Li6/n$a;

    aput-object v2, v11, v13

    goto/16 :goto_dd

    :cond_36
    invoke-interface {v4, v12, v3}, Lm6/i;->g(ZLandroid/net/Uri;)Lm6/e;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-wide v5, v3, Lm6/e;->h:J

    invoke-interface {v4}, Lm6/i;->c()J

    move-result-wide v14

    sub-long/2addr v5, v14

    if-eq v2, v9, :cond_4b

    const/4 v2, 0x1

    :goto_47
    move-wide v4, v5

    move-wide/from16 v6, p2

    goto :goto_4d

    :cond_4b
    const/4 v2, 0x0

    goto :goto_47

    :goto_4d
    invoke-virtual/range {v0 .. v7}, Ll6/f;->c(Ll6/i;ZLm6/e;JJ)Landroid/util/Pair;

    move-result-object v2

    iget-object v0, v2, Landroid/util/Pair;->first:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Long;

    invoke-virtual {v0}, Ljava/lang/Long;->longValue()J

    move-result-wide v0

    iget-object v2, v2, Landroid/util/Pair;->second:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    new-instance v6, Ll6/f$c;

    iget-wide v14, v3, Lm6/e;->k:J

    iget-object v7, v3, Lm6/e;->s:Lq9/r;

    iget-object v12, v3, Lm6/e;->r:Lq9/r;

    sub-long/2addr v0, v14

    long-to-int v1, v0

    if-ltz v1, :cond_d4

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    if-ge v0, v1, :cond_74

    goto :goto_d4

    :cond_74
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v14

    if-ge v1, v14, :cond_b0

    if-eq v2, v8, :cond_a4

    invoke-interface {v12, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lm6/e$c;

    if-nez v2, :cond_8d

    invoke-virtual {v0, v14}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_a2

    :cond_8d
    iget-object v15, v14, Lm6/e$c;->m:Lq9/r;

    invoke-interface {v15}, Ljava/util/List;->size()I

    move-result v15

    if-ge v2, v15, :cond_a2

    iget-object v14, v14, Lm6/e$c;->m:Lq9/r;

    invoke-interface {v14}, Ljava/util/List;->size()I

    move-result v15

    invoke-interface {v14, v2, v15}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_a2
    :goto_a2
    add-int/lit8 v1, v1, 0x1

    :cond_a4
    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v2

    invoke-interface {v12, v1, v2}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    const/4 v2, 0x0

    :cond_b0
    iget-wide v14, v3, Lm6/e;->n:J

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v1, v14, v16

    if-eqz v1, :cond_cf

    if-ne v2, v8, :cond_be

    const/4 v2, 0x0

    :cond_be
    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    if-ge v2, v1, :cond_cf

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {v7, v2, v1}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    :cond_cf
    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    goto :goto_d8

    :cond_d4
    :goto_d4
    sget-object v0, Lq9/r;->b:Lq9/r$b;

    sget-object v0, Lq9/l0;->e:Lq9/l0;

    :goto_d8
    invoke-direct {v6, v4, v5, v0}, Ll6/f$c;-><init>(JLjava/util/List;)V

    aput-object v6, v11, v13

    :goto_dd
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const/4 v12, 0x0

    goto/16 :goto_1c

    :cond_e6
    return-object v11
.end method

.method public final b(Ll6/i;)I
    .registers 10

    iget v0, p1, Ll6/i;->o:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_6

    goto :goto_60

    :cond_6
    iget-object v1, p0, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v2, p1, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v1, v2}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(Lcom/google/android/exoplayer2/Format;)I

    move-result v1

    iget-object v2, p0, Ll6/f;->e:[Landroid/net/Uri;

    aget-object v1, v2, v1

    iget-object v2, p0, Ll6/f;->g:Lm6/i;

    const/4 v3, 0x0

    invoke-interface {v2, v3, v1}, Lm6/i;->g(ZLandroid/net/Uri;)Lm6/e;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v2, v1, Lm6/e;->r:Lq9/r;

    iget-wide v4, p1, Li6/m;->j:J

    iget-wide v6, v1, Lm6/e;->k:J

    sub-long/2addr v4, v6

    long-to-int v5, v4

    if-gez v5, :cond_27

    goto :goto_60

    :cond_27
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-ge v5, v4, :cond_36

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm6/e$c;

    iget-object v2, v2, Lm6/e$c;->m:Lq9/r;

    goto :goto_38

    :cond_36
    iget-object v2, v1, Lm6/e;->s:Lq9/r;

    :goto_38
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v4

    if-lt v0, v4, :cond_3f

    goto :goto_62

    :cond_3f
    invoke-interface {v2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/e$a;

    iget-boolean v2, v0, Lm6/e$a;->m:Z

    if-eqz v2, :cond_4a

    return v3

    :cond_4a
    iget-object v1, v1, Lm6/f;->a:Ljava/lang/String;

    iget-object v0, v0, Lm6/e$d;->a:Ljava/lang/String;

    invoke-static {v1, v0}, Ld7/h0;->c(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    iget-object p1, p1, Li6/e;->b:Lc7/l;

    iget-object p1, p1, Lc7/l;->a:Landroid/net/Uri;

    invoke-static {v0, p1}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_62

    :goto_60
    const/4 p1, 0x1

    return p1

    :cond_62
    :goto_62
    const/4 p1, 0x2

    return p1
.end method

.method public final c(Ll6/i;ZLm6/e;JJ)Landroid/util/Pair;
    .registers 16
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ll6/i;",
            "Z",
            "Lm6/e;",
            "JJ)",
            "Landroid/util/Pair<",
            "Ljava/lang/Long;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation

    const/4 v0, 0x1

    const/4 v1, -0x1

    if-eqz p1, :cond_36

    iget-wide v2, p1, Li6/m;->j:J

    iget v4, p1, Ll6/i;->o:I

    if-eqz p2, :cond_b

    goto :goto_36

    :cond_b
    iget-boolean p2, p1, Ll6/i;->H:Z

    if-eqz p2, :cond_28

    new-instance p2, Landroid/util/Pair;

    if-ne v4, v1, :cond_17

    invoke-virtual {p1}, Li6/m;->c()J

    move-result-wide v2

    :cond_17
    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    if-ne v4, v1, :cond_1e

    goto :goto_20

    :cond_1e
    add-int/lit8 v1, v4, 0x1

    :goto_20
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p2, p1, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p2

    :cond_28
    new-instance p1, Landroid/util/Pair;

    invoke-static {v2, v3}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :cond_36
    :goto_36
    iget-wide v2, p3, Lm6/e;->u:J

    iget-object p2, p3, Lm6/e;->s:Lq9/r;

    iget-wide v4, p3, Lm6/e;->k:J

    iget-object v6, p3, Lm6/e;->r:Lq9/r;

    add-long/2addr v2, p4

    if-eqz p1, :cond_48

    iget-boolean v7, p0, Ll6/f;->o:Z

    if-eqz v7, :cond_46

    goto :goto_48

    :cond_46
    iget-wide p6, p1, Li6/e;->g:J

    :cond_48
    :goto_48
    iget-boolean p3, p3, Lm6/e;->o:Z

    if-nez p3, :cond_64

    cmp-long p3, p6, v2

    if-ltz p3, :cond_64

    new-instance p1, Landroid/util/Pair;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result p2

    int-to-long p2, p2

    add-long/2addr v4, p2

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :cond_64
    sub-long/2addr p6, p4

    invoke-static {p6, p7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p3

    iget-object p4, p0, Ll6/f;->g:Lm6/i;

    invoke-interface {p4}, Lm6/i;->j()Z

    move-result p4

    const/4 p5, 0x0

    if-eqz p4, :cond_76

    if-nez p1, :cond_75

    goto :goto_76

    :cond_75
    const/4 v0, 0x0

    :cond_76
    :goto_76
    invoke-static {v6, p3, v0}, Ld7/j0;->e(Ljava/util/List;Ljava/lang/Long;Z)I

    move-result p1

    int-to-long p3, p1

    add-long/2addr p3, v4

    if-ltz p1, :cond_b7

    invoke-interface {v6, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lm6/e$c;

    iget-wide v2, p1, Lm6/e$d;->e:J

    iget-wide v4, p1, Lm6/e$d;->c:J

    add-long/2addr v2, v4

    cmp-long v0, p6, v2

    if-gez v0, :cond_90

    iget-object p1, p1, Lm6/e$c;->m:Lq9/r;

    goto :goto_91

    :cond_90
    move-object p1, p2

    :goto_91
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-ge p5, v0, :cond_b7

    invoke-interface {p1, p5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/e$a;

    iget-wide v2, v0, Lm6/e$d;->e:J

    iget-wide v4, v0, Lm6/e$d;->c:J

    add-long/2addr v2, v4

    cmp-long v4, p6, v2

    if-gez v4, :cond_b4

    iget-boolean p6, v0, Lm6/e$a;->l:Z

    if-eqz p6, :cond_b7

    if-ne p1, p2, :cond_af

    const-wide/16 p1, 0x1

    goto :goto_b1

    :cond_af
    const-wide/16 p1, 0x0

    :goto_b1
    add-long/2addr p3, p1

    move v1, p5

    goto :goto_b7

    :cond_b4
    add-int/lit8 p5, p5, 0x1

    goto :goto_91

    :cond_b7
    :goto_b7
    new-instance p1, Landroid/util/Pair;

    invoke-static {p3, p4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p3

    invoke-direct {p1, p2, p3}, Landroid/util/Pair;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1
.end method

.method public final d(Landroid/net/Uri;I)Ll6/f$a;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v2, p1

    const/4 v1, 0x0

    if-nez v2, :cond_8

    return-object v1

    :cond_8
    iget-object v3, v0, Ll6/f;->j:Lbg/g;

    iget-object v4, v3, Lbg/g;->a:Ljava/lang/Object;

    check-cast v4, Ll6/e;

    invoke-virtual {v4, v2}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [B

    if-eqz v4, :cond_21

    iget-object v3, v3, Lbg/g;->a:Ljava/lang/Object;

    check-cast v3, Ll6/e;

    invoke-virtual {v3, v2, v4}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [B

    return-object v1

    :cond_21
    sget-object v5, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    new-instance v1, Lc7/l;

    const/4 v3, 0x1

    const/4 v4, 0x0

    const-wide/16 v6, 0x0

    const-wide/16 v8, -0x1

    const/4 v10, 0x0

    const/4 v11, 0x1

    invoke-direct/range {v1 .. v11}, Lc7/l;-><init>(Landroid/net/Uri;I[BLjava/util/Map;JJLjava/lang/String;I)V

    new-instance v6, Ll6/f$a;

    iget-object v2, v0, Ll6/f;->f:[Lcom/google/android/exoplayer2/Format;

    aget-object v10, v2, p2

    iget-object v2, v0, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v2}, Lcom/google/android/exoplayer2/trackselection/b;->p()I

    move-result v11

    iget-object v2, v0, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v2}, Lcom/google/android/exoplayer2/trackselection/b;->g()Ljava/lang/Object;

    move-result-object v12

    iget-object v2, v0, Ll6/f;->l:[B

    const-wide v13, -0x7fffffffffffffffL    # -4.9E-324

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v7, v0, Ll6/f;->c:Lc7/i;

    const/4 v9, 0x3

    move-object v8, v1

    invoke-direct/range {v6 .. v16}, Li6/e;-><init>(Lc7/i;Lc7/l;ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;JJ)V

    if-nez v2, :cond_59

    sget-object v2, Ld7/j0;->f:[B

    :cond_59
    iput-object v2, v6, Li6/k;->j:[B

    return-object v6
.end method

###### Class l6.f.a (l6.f$a)
.class public final Ll6/f$a;
.super Li6/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public l:[B

###### Class l6.f.b (l6.f$b)
.class public final Ll6/f$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public a:Li6/e;

.field public b:Z

.field public c:Landroid/net/Uri;

###### Class l6.f.c (l6.f$c)
.class public final Ll6/f$c;
.super Li6/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final e:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lm6/e$d;",
            ">;"
        }
    .end annotation
.end field

.field public final f:J


# direct methods
.method public constructor <init>(JLjava/util/List;)V
    .registers 8

    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    int-to-long v0, v0

    const-wide/16 v2, 0x0

    invoke-direct {p0, v2, v3, v0, v1}, Li6/b;-><init>(JJ)V

    iput-wide p1, p0, Ll6/f$c;->f:J

    iput-object p3, p0, Ll6/f$c;->e:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a()J
    .registers 5

    invoke-virtual {p0}, Li6/b;->c()V

    iget-wide v0, p0, Li6/b;->d:J

    long-to-int v1, v0

    iget-object v0, p0, Ll6/f$c;->e:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/e$d;

    iget-wide v0, v0, Lm6/e$d;->e:J

    iget-wide v2, p0, Ll6/f$c;->f:J

    add-long/2addr v2, v0

    return-wide v2
.end method

.method public final b()J
    .registers 6

    invoke-virtual {p0}, Li6/b;->c()V

    iget-wide v0, p0, Li6/b;->d:J

    long-to-int v1, v0

    iget-object v0, p0, Ll6/f$c;->e:Ljava/util/List;

    invoke-interface {v0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/e$d;

    iget-wide v1, p0, Ll6/f$c;->f:J

    iget-wide v3, v0, Lm6/e$d;->e:J

    add-long/2addr v1, v3

    iget-wide v3, v0, Lm6/e$d;->c:J

    add-long/2addr v1, v3

    return-wide v1
.end method

###### Class l6.f.d (l6.f$d)
.class public final Ll6/f$d;
.super Lb7/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public g:I


# virtual methods
.method public final a()I
    .registers 2

    iget v0, p0, Ll6/f$d;->g:I

    return v0
.end method

.method public final g()Ljava/lang/Object;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final j(JJLjava/util/List;[Li6/n;)V
    .registers 7

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iget p3, p0, Ll6/f$d;->g:I

    invoke-virtual {p0, p3, p1, p2}, Lb7/b;->d(IJ)Z

    move-result p3

    if-nez p3, :cond_d

    return-void

    :cond_d
    iget p3, p0, Lb7/b;->b:I

    add-int/lit8 p3, p3, -0x1

    :goto_11
    if-ltz p3, :cond_1f

    invoke-virtual {p0, p3, p1, p2}, Lb7/b;->d(IJ)Z

    move-result p4

    if-nez p4, :cond_1c

    iput p3, p0, Ll6/f$d;->g:I

    return-void

    :cond_1c
    add-int/lit8 p3, p3, -0x1

    goto :goto_11

    :cond_1f
    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1}, Ljava/lang/IllegalStateException;-><init>()V

    throw p1
.end method

.method public final p()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class l6.f.e (l6.f$e)
.class public final Ll6/f$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:Lm6/e$d;

.field public final b:J

.field public final c:I

.field public final d:Z


# direct methods
.method public constructor <init>(Lm6/e$d;JI)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/f$e;->a:Lm6/e$d;

    iput-wide p2, p0, Ll6/f$e;->b:J

    iput p4, p0, Ll6/f$e;->c:I

    instance-of p2, p1, Lm6/e$a;

    if-eqz p2, :cond_15

    check-cast p1, Lm6/e$a;

    iget-boolean p1, p1, Lm6/e$a;->m:Z

    if-eqz p1, :cond_15

    const/4 p1, 0x1

    goto :goto_16

    :cond_15
    const/4 p1, 0x0

    :goto_16
    iput-boolean p1, p0, Ll6/f$e;->d:Z

    return-void
.end method
