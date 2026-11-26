###### Class l6.j (l6.j)
.class public final Ll6/j;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/o;
.implements Lg6/b0$a;
.implements Lm6/i$a;


# instance fields
.field public final a:Ll6/h;

.field public final b:Lm6/i;

.field public final c:Ll6/g;

.field public final d:Lc7/c0;

.field public final e:Lcom/google/android/exoplayer2/drm/e;

.field public final f:Lcom/google/android/exoplayer2/drm/d$a;

.field public final g:Lc7/w;

.field public final h:Lg6/u$a;

.field public final i:Lc7/m;

.field public final j:Ljava/util/IdentityHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/IdentityHashMap<",
            "Lg6/a0;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final k:Lcom/google/android/gms/internal/cast/h;

.field public final l:La1/h;

.field public final m:I

.field public n:Lg6/o$a;

.field public o:I

.field public p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

.field public q:[Ll6/l;

.field public r:[Ll6/l;

.field public s:I

.field public t:Lcom/google/android/exoplayer2/ui/b;


# direct methods
.method public constructor <init>(Ll6/h;Lm6/b;Ll6/c;Lc7/c0;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;Lc7/m;La1/h;I)V
    .registers 12

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/j;->a:Ll6/h;

    iput-object p2, p0, Ll6/j;->b:Lm6/i;

    iput-object p3, p0, Ll6/j;->c:Ll6/g;

    iput-object p4, p0, Ll6/j;->d:Lc7/c0;

    iput-object p5, p0, Ll6/j;->e:Lcom/google/android/exoplayer2/drm/e;

    iput-object p6, p0, Ll6/j;->f:Lcom/google/android/exoplayer2/drm/d$a;

    iput-object p7, p0, Ll6/j;->g:Lc7/w;

    iput-object p8, p0, Ll6/j;->h:Lg6/u$a;

    iput-object p9, p0, Ll6/j;->i:Lc7/m;

    iput-object p10, p0, Ll6/j;->l:La1/h;

    iput p11, p0, Ll6/j;->m:I

    const/4 p1, 0x0

    new-array p2, p1, [Lg6/b0;

    invoke-virtual {p10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p3, Lcom/google/android/exoplayer2/ui/b;

    invoke-direct {p3, p2}, Lcom/google/android/exoplayer2/ui/b;-><init>(Ljava/lang/Object;)V

    iput-object p3, p0, Ll6/j;->t:Lcom/google/android/exoplayer2/ui/b;

    new-instance p2, Ljava/util/IdentityHashMap;

    invoke-direct {p2}, Ljava/util/IdentityHashMap;-><init>()V

    iput-object p2, p0, Ll6/j;->j:Ljava/util/IdentityHashMap;

    new-instance p2, Lcom/google/android/gms/internal/cast/h;

    const/4 p3, 0x3

    invoke-direct {p2, p3}, Lcom/google/android/gms/internal/cast/h;-><init>(I)V

    iput-object p2, p0, Ll6/j;->k:Lcom/google/android/gms/internal/cast/h;

    new-array p2, p1, [Ll6/l;

    iput-object p2, p0, Ll6/j;->q:[Ll6/l;

    new-array p1, p1, [Ll6/l;

    iput-object p1, p0, Ll6/j;->r:[Ll6/l;

    return-void
.end method


# virtual methods
.method public final a(Lg6/b0;)V
    .registers 2

    check-cast p1, Ll6/l;

    iget-object p1, p0, Ll6/j;->n:Lg6/o$a;

    invoke-interface {p1, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final b(Landroid/net/Uri;Lc7/w$c;Z)Z
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Ll6/j;->q:[Ll6/l;

    array-length v3, v2

    const/4 v6, 0x0

    const/4 v7, 0x1

    :goto_9
    if-ge v6, v3, :cond_8c

    aget-object v8, v2, v6

    iget-object v9, v8, Ll6/l;->c:Ll6/f;

    iget-object v10, v9, Ll6/f;->e:[Landroid/net/Uri;

    invoke-static {v10, v1}, Ld7/j0;->m([Ljava/lang/Object;Ljava/lang/Comparable;)Z

    move-result v11

    if-nez v11, :cond_1c

    move-object/from16 v14, p2

    :goto_19
    const/4 v4, 0x1

    goto/16 :goto_87

    :cond_1c
    if-nez p3, :cond_38

    iget-object v8, v8, Ll6/l;->h:Lc7/w;

    iget-object v13, v9, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-static {v13}, Lcom/google/android/exoplayer2/trackselection/d;->a(Lcom/google/android/exoplayer2/trackselection/b;)Lc7/w$a;

    move-result-object v13

    check-cast v8, Lc7/s;

    move-object/from16 v14, p2

    invoke-virtual {v8, v13, v14}, Lc7/s;->a(Lc7/w$a;Lc7/w$c;)Lc7/w$b;

    move-result-object v8

    if-eqz v8, :cond_3a

    iget v13, v8, Lc7/w$b;->a:I

    const/4 v15, 0x2

    if-ne v13, v15, :cond_3a

    iget-wide v4, v8, Lc7/w$b;->b:J

    goto :goto_3f

    :cond_38
    move-object/from16 v14, p2

    :cond_3a
    const-wide v4, -0x7fffffffffffffffL    # -4.9E-324

    :goto_3f
    const/4 v8, 0x0

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    :goto_45
    array-length v11, v10

    const/4 v12, -0x1

    if-ge v8, v11, :cond_55

    aget-object v11, v10, v8

    invoke-virtual {v11, v1}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_52

    goto :goto_56

    :cond_52
    add-int/lit8 v8, v8, 0x1

    goto :goto_45

    :cond_55
    const/4 v8, -0x1

    :goto_56
    if-ne v8, v12, :cond_59

    goto :goto_81

    :cond_59
    iget-object v10, v9, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v10, v8}, Lb7/f;->h(I)I

    move-result v8

    if-ne v8, v12, :cond_62

    goto :goto_81

    :cond_62
    iget-boolean v10, v9, Ll6/f;->r:Z

    iget-object v11, v9, Ll6/f;->n:Landroid/net/Uri;

    invoke-virtual {v1, v11}, Landroid/net/Uri;->equals(Ljava/lang/Object;)Z

    move-result v11

    or-int/2addr v10, v11

    iput-boolean v10, v9, Ll6/f;->r:Z

    cmp-long v10, v4, v16

    if-eqz v10, :cond_81

    iget-object v10, v9, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    invoke-interface {v10, v8, v4, v5}, Lcom/google/android/exoplayer2/trackselection/b;->c(IJ)Z

    move-result v8

    if-eqz v8, :cond_86

    iget-object v8, v9, Ll6/f;->g:Lm6/i;

    invoke-interface {v8, v1, v4, v5}, Lm6/i;->k(Landroid/net/Uri;J)Z

    move-result v8

    if-eqz v8, :cond_86

    :cond_81
    :goto_81
    cmp-long v8, v4, v16

    if-eqz v8, :cond_86

    goto :goto_19

    :cond_86
    const/4 v4, 0x0

    :goto_87
    and-int/2addr v7, v4

    add-int/lit8 v6, v6, 0x1

    goto/16 :goto_9

    :cond_8c
    iget-object v1, v0, Ll6/j;->n:Lg6/o$a;

    invoke-interface {v1, v0}, Lg6/b0$a;->a(Lg6/b0;)V

    return v7
.end method

.method public final c(J)J
    .registers 7

    iget-object v0, p0, Ll6/j;->r:[Ll6/l;

    array-length v1, v0

    if-lez v1, :cond_25

    const/4 v1, 0x0

    aget-object v0, v0, v1

    invoke-virtual {v0, p1, p2, v1}, Ll6/l;->E(JZ)Z

    move-result v0

    const/4 v1, 0x1

    :goto_d
    iget-object v2, p0, Ll6/j;->r:[Ll6/l;

    array-length v3, v2

    if-ge v1, v3, :cond_1a

    aget-object v2, v2, v1

    invoke-virtual {v2, p1, p2, v0}, Ll6/l;->E(JZ)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_1a
    if-eqz v0, :cond_25

    iget-object v0, p0, Ll6/j;->k:Lcom/google/android/gms/internal/cast/h;

    iget-object v0, v0, Lcom/google/android/gms/internal/cast/h;->a:Ljava/lang/Object;

    check-cast v0, Landroid/util/SparseArray;

    invoke-virtual {v0}, Landroid/util/SparseArray;->clear()V

    :cond_25
    return-wide p1
.end method

.method public final d()V
    .registers 9

    iget-object v0, p0, Ll6/j;->q:[Ll6/l;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_38

    aget-object v3, v0, v2

    iget-object v4, v3, Ll6/l;->i:Lc7/x;

    iget-object v5, v3, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_13

    goto :goto_35

    :cond_13
    invoke-static {v5}, Lq9/w;->b(Ljava/lang/Iterable;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ll6/i;

    iget-object v6, v3, Ll6/l;->c:Ll6/f;

    invoke-virtual {v6, v5}, Ll6/f;->b(Ll6/i;)I

    move-result v6

    const/4 v7, 0x1

    if-ne v6, v7, :cond_25

    iput-boolean v7, v5, Ll6/i;->K:Z

    goto :goto_35

    :cond_25
    const/4 v5, 0x2

    if-ne v6, v5, :cond_35

    iget-boolean v3, v3, Ll6/l;->S:Z

    if-nez v3, :cond_35

    invoke-virtual {v4}, Lc7/x;->d()Z

    move-result v3

    if-eqz v3, :cond_35

    invoke-virtual {v4}, Lc7/x;->b()V

    :cond_35
    :goto_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_38
    iget-object v0, p0, Ll6/j;->n:Lg6/o$a;

    invoke-interface {v0, p0}, Lg6/b0$a;->a(Lg6/b0;)V

    return-void
.end method

.method public final f(JLc5/m1;)J
    .registers 4

    return-wide p1
.end method

.method public final g()J
    .registers 3

    iget-object v0, p0, Ll6/j;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->g()J

    move-result-wide v0

    return-wide v0
.end method

.method public final h(Lg6/o$a;J)V
    .registers 22

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iput-object v1, v0, Ll6/j;->n:Lg6/o$a;

    iget-object v1, v0, Ll6/j;->b:Lm6/i;

    invoke-interface {v1, v0}, Lm6/i;->i(Ll6/j;)V

    invoke-interface {v1}, Lm6/i;->e()Lm6/d;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v9, v1, Lm6/d;->g:Ljava/util/List;

    iget-object v2, v1, Lm6/d;->e:Ljava/util/List;

    sget-object v6, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    iget-object v10, v1, Lm6/d;->h:Ljava/util/List;

    const/4 v11, 0x0

    iput v11, v0, Ll6/j;->o:I

    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    if-nez v3, :cond_e1

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    new-array v4, v3, [I

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_36
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v15

    const/16 p1, 0x0

    const/4 v11, 0x2

    if-ge v5, v15, :cond_6c

    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lm6/d$b;

    iget-object v15, v15, Lm6/d$b;->b:Lcom/google/android/exoplayer2/Format;

    iget v14, v15, Lcom/google/android/exoplayer2/Format;->r:I

    iget-object v15, v15, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    if-gtz v14, :cond_64

    invoke-static {v11, v15}, Ld7/j0;->r(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_54

    goto :goto_64

    :cond_54
    const/4 v14, 0x1

    invoke-static {v14, v15}, Ld7/j0;->r(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_60

    aput v14, v4, v5

    add-int/lit8 v8, v8, 0x1

    goto :goto_68

    :cond_60
    const/4 v11, -0x1

    aput v11, v4, v5

    goto :goto_68

    :cond_64
    :goto_64
    aput v11, v4, v5

    add-int/lit8 v7, v7, 0x1

    :goto_68
    add-int/lit8 v5, v5, 0x1

    const/4 v11, 0x0

    goto :goto_36

    :cond_6c
    if-lez v7, :cond_71

    const/4 v3, 0x1

    :goto_6f
    const/4 v5, 0x0

    goto :goto_7b

    :cond_71
    if-ge v8, v3, :cond_78

    sub-int/2addr v3, v8

    move v7, v3

    const/4 v3, 0x0

    const/4 v5, 0x1

    goto :goto_7b

    :cond_78
    move v7, v3

    const/4 v3, 0x0

    goto :goto_6f

    :goto_7b
    new-array v8, v7, [Landroid/net/Uri;

    move v14, v3

    new-array v3, v7, [Lcom/google/android/exoplayer2/Format;

    new-array v15, v7, [I

    const/4 v7, 0x0

    const/16 v16, 0x0

    :goto_85
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v11

    if-ge v7, v11, :cond_b2

    if-eqz v14, :cond_92

    aget v11, v4, v7

    const/4 v0, 0x2

    if-ne v11, v0, :cond_ad

    :cond_92
    if-eqz v5, :cond_99

    aget v0, v4, v7

    const/4 v11, 0x1

    if-eq v0, v11, :cond_ad

    :cond_99
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lm6/d$b;

    iget-object v11, v0, Lm6/d$b;->a:Landroid/net/Uri;

    aput-object v11, v8, v16

    iget-object v0, v0, Lm6/d$b;->b:Lcom/google/android/exoplayer2/Format;

    aput-object v0, v3, v16

    add-int/lit8 v0, v16, 0x1

    aput v7, v15, v16

    move/from16 v16, v0

    :cond_ad
    add-int/lit8 v7, v7, 0x1

    move-object/from16 v0, p0

    goto :goto_85

    :cond_b2
    aget-object v0, v3, p1

    iget-object v0, v0, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    const/4 v2, 0x2

    invoke-static {v2, v0}, Ld7/j0;->q(ILjava/lang/String;)I

    move-result v2

    const/4 v11, 0x1

    invoke-static {v11, v0}, Ld7/j0;->q(ILjava/lang/String;)I

    move-result v0

    if-gt v0, v11, :cond_c5

    if-gt v2, v11, :cond_c5

    add-int/2addr v2, v0

    :cond_c5
    if-nez v14, :cond_cb

    if-lez v0, :cond_cb

    const/4 v0, 0x1

    goto :goto_cc

    :cond_cb
    const/4 v0, 0x0

    :goto_cc
    iget-object v4, v1, Lm6/d;->j:Lcom/google/android/exoplayer2/Format;

    iget-object v5, v1, Lm6/d;->k:Ljava/util/List;

    move v1, v0

    move-object v2, v8

    move-object/from16 v0, p0

    move-wide/from16 v7, p2

    invoke-virtual/range {v0 .. v8}, Ll6/j;->j(I[Landroid/net/Uri;[Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Ll6/l;

    move-result-object v1

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v13, v15}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_e3

    :cond_e1
    const/16 p1, 0x0

    :goto_e3
    new-instance v11, Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v11, v0}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v14, Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v14, v0}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v15, Ljava/util/ArrayList;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v0

    invoke-direct {v15, v0}, Ljava/util/ArrayList;-><init>(I)V

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    :goto_104
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_195

    invoke-interface {v9, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lm6/d$a;

    iget-object v2, v2, Lm6/d$a;->c:Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_11f

    move-object/from16 v16, v0

    move/from16 v17, v1

    move-object/from16 v0, p0

    goto :goto_18d

    :cond_11f
    invoke-virtual {v11}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v14}, Ljava/util/ArrayList;->clear()V

    invoke-virtual {v15}, Ljava/util/ArrayList;->clear()V

    const/4 v3, 0x0

    :goto_129
    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v4

    if-ge v3, v4, :cond_15f

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/d$a;

    iget-object v4, v4, Lm6/d$a;->c:Ljava/lang/String;

    sget v5, Ld7/j0;->a:I

    invoke-virtual {v2, v4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_15c

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lm6/d$a;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v15, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v5, v4, Lm6/d$a;->a:Landroid/net/Uri;

    iget-object v4, v4, Lm6/d$a;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v11, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v4, v4, Lcom/google/android/exoplayer2/Format;->i:Ljava/lang/String;

    const/4 v5, 0x1

    invoke-static {v5, v4}, Ld7/j0;->q(ILjava/lang/String;)I

    :cond_15c
    add-int/lit8 v3, v3, 0x1

    goto :goto_129

    :cond_15f
    const/4 v3, 0x0

    new-array v2, v3, [Landroid/net/Uri;

    sget v4, Ld7/j0;->a:I

    invoke-virtual {v11, v2}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Landroid/net/Uri;

    new-array v4, v3, [Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v14, v4}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Lcom/google/android/exoplayer2/Format;

    const/4 v4, 0x0

    sget-object v5, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    move v7, v1

    const/4 v1, 0x1

    move-object/from16 v16, v0

    move/from16 v17, v7

    move-object/from16 v0, p0

    move-wide/from16 v7, p2

    invoke-virtual/range {v0 .. v8}, Ll6/j;->j(I[Landroid/net/Uri;[Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Ll6/l;

    move-result-object v1

    invoke-static {v15}, Ls9/a;->b(Ljava/util/Collection;)[I

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_18d
    add-int/lit8 v1, v17, 0x1

    move-object/from16 v0, v16

    const/16 p1, 0x0

    goto/16 :goto_104

    :cond_195
    move-object/from16 v0, p0

    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v1

    iput v1, v0, Ll6/j;->s:I

    const/4 v9, 0x0

    :goto_19e
    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v1

    if-ge v9, v1, :cond_213

    invoke-interface {v10, v9}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lm6/d$a;

    iget-object v2, v1, Lm6/d$a;->a:Landroid/net/Uri;

    iget-object v11, v1, Lm6/d$a;->b:Lcom/google/android/exoplayer2/Format;

    move-object v1, v2

    const/4 v14, 0x1

    new-array v2, v14, [Landroid/net/Uri;

    const/4 v15, 0x0

    aput-object v1, v2, v15

    new-array v3, v14, [Lcom/google/android/exoplayer2/Format;

    aput-object v11, v3, v15

    const/4 v4, 0x0

    sget-object v5, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    const/4 v1, 0x3

    move-wide/from16 v7, p2

    invoke-virtual/range {v0 .. v8}, Ll6/j;->j(I[Landroid/net/Uri;[Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Ll6/l;

    move-result-object v1

    filled-new-array {v9}, [I

    move-result-object v2

    invoke-virtual {v13, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v2, Lcom/google/android/exoplayer2/source/TrackGroup;

    new-array v3, v14, [Lcom/google/android/exoplayer2/Format;

    aput-object v11, v3, v15

    invoke-direct {v2, v3}, Lcom/google/android/exoplayer2/source/TrackGroup;-><init>([Lcom/google/android/exoplayer2/Format;)V

    new-array v3, v14, [Lcom/google/android/exoplayer2/source/TrackGroup;

    aput-object v2, v3, v15

    new-array v2, v15, [I

    invoke-virtual {v1, v3}, Ll6/l;->v([Lcom/google/android/exoplayer2/source/TrackGroup;)Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move-result-object v3

    iput-object v3, v1, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    iput-object v3, v1, Ll6/l;->I:Ljava/util/Set;

    array-length v3, v2

    const/4 v4, 0x0

    :goto_1eb
    if-ge v4, v3, :cond_1fd

    aget v5, v2, v4

    iget-object v7, v1, Ll6/l;->I:Ljava/util/Set;

    iget-object v8, v1, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v8, v8, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v5, v8, v5

    invoke-interface {v7, v5}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_1eb

    :cond_1fd
    const/4 v15, 0x0

    iput v15, v1, Ll6/l;->K:I

    iget-object v2, v1, Ll6/l;->q:Landroid/os/Handler;

    iget-object v3, v1, Ll6/l;->b:Ll6/j;

    new-instance v4, Lc5/o1;

    const/4 v5, 0x5

    invoke-direct {v4, v3, v5}, Lc5/o1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v2, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    const/4 v14, 0x1

    iput-boolean v14, v1, Ll6/l;->C:Z

    add-int/lit8 v9, v9, 0x1

    goto :goto_19e

    :cond_213
    const/4 v15, 0x0

    new-array v1, v15, [Ll6/l;

    invoke-virtual {v12, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ll6/l;

    iput-object v1, v0, Ll6/j;->q:[Ll6/l;

    new-array v1, v15, [[I

    invoke-virtual {v13, v1}, Ljava/util/ArrayList;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [[I

    iget-object v1, v0, Ll6/j;->q:[Ll6/l;

    array-length v2, v1

    iput v2, v0, Ll6/j;->o:I

    aget-object v2, v1, v15

    iget-object v2, v2, Ll6/l;->c:Ll6/f;

    const/4 v14, 0x1

    iput-boolean v14, v2, Ll6/f;->k:Z

    array-length v2, v1

    const/4 v11, 0x0

    :goto_234
    if-ge v11, v2, :cond_244

    aget-object v3, v1, v11

    iget-boolean v4, v3, Ll6/l;->C:Z

    if-nez v4, :cond_241

    iget-wide v4, v3, Ll6/l;->O:J

    invoke-virtual {v3, v4, v5}, Ll6/l;->o(J)Z

    :cond_241
    add-int/lit8 v11, v11, 0x1

    goto :goto_234

    :cond_244
    iget-object v1, v0, Ll6/j;->q:[Ll6/l;

    iput-object v1, v0, Ll6/j;->r:[Ll6/l;

    return-void
.end method

.method public final i()J
    .registers 3

    iget-object v0, p0, Ll6/j;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->i()J

    move-result-wide v0

    return-wide v0
.end method

.method public final isLoading()Z
    .registers 2

    iget-object v0, p0, Ll6/j;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0}, Lcom/google/android/exoplayer2/ui/b;->isLoading()Z

    move-result v0

    return v0
.end method

.method public final j(I[Landroid/net/Uri;[Lcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/Format;Ljava/util/List;Ljava/util/Map;J)Ll6/l;
    .registers 23
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I[",
            "Landroid/net/Uri;",
            "[",
            "Lcom/google/android/exoplayer2/Format;",
            "Lcom/google/android/exoplayer2/Format;",
            "Ljava/util/List<",
            "Lcom/google/android/exoplayer2/Format;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/google/android/exoplayer2/drm/DrmInitData;",
            ">;J)",
            "Ll6/l;"
        }
    .end annotation

    new-instance v0, Ll6/f;

    iget-object v6, p0, Ll6/j;->d:Lc7/c0;

    iget-object v7, p0, Ll6/j;->k:Lcom/google/android/gms/internal/cast/h;

    iget-object v1, p0, Ll6/j;->a:Ll6/h;

    iget-object v2, p0, Ll6/j;->b:Lm6/i;

    iget-object v5, p0, Ll6/j;->c:Ll6/g;

    move-object/from16 v3, p2

    move-object/from16 v4, p3

    move-object/from16 v8, p5

    invoke-direct/range {v0 .. v8}, Ll6/f;-><init>(Ll6/h;Lm6/i;[Landroid/net/Uri;[Lcom/google/android/exoplayer2/Format;Ll6/g;Lc7/c0;Lcom/google/android/gms/internal/cast/h;Ljava/util/List;)V

    new-instance v1, Ll6/l;

    iget-object v12, p0, Ll6/j;->h:Lg6/u$a;

    iget v13, p0, Ll6/j;->m:I

    iget-object v5, p0, Ll6/j;->i:Lc7/m;

    iget-object v9, p0, Ll6/j;->e:Lcom/google/android/exoplayer2/drm/e;

    iget-object v10, p0, Ll6/j;->f:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v11, p0, Ll6/j;->g:Lc7/w;

    move-object v2, p0

    move-object/from16 v8, p4

    move-object/from16 v4, p6

    move-wide/from16 v6, p7

    move-object v3, v0

    move-object v0, v1

    move v1, p1

    invoke-direct/range {v0 .. v13}, Ll6/l;-><init>(ILl6/j;Ll6/f;Ljava/util/Map;Lc7/m;JLcom/google/android/exoplayer2/Format;Lcom/google/android/exoplayer2/drm/e;Lcom/google/android/exoplayer2/drm/d$a;Lc7/w;Lg6/u$a;I)V

    return-object v0
.end method

.method public final k()J
    .registers 3

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    return-wide v0
.end method

.method public final l([Lcom/google/android/exoplayer2/trackselection/b;[Z[Lg6/a0;[ZJ)J
    .registers 45

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p3

    move-wide/from16 v3, p5

    array-length v5, v1

    new-array v5, v5, [I

    array-length v6, v1

    new-array v6, v6, [I

    const/4 v8, 0x0

    :goto_f
    array-length v9, v1

    iget-object v10, v0, Ll6/j;->j:Ljava/util/IdentityHashMap;

    const/4 v11, -0x1

    if-ge v8, v9, :cond_4d

    aget-object v9, v2, v8

    if-nez v9, :cond_1b

    const/4 v9, -0x1

    goto :goto_25

    :cond_1b
    invoke-virtual {v10, v9}, Ljava/util/IdentityHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Integer;

    invoke-virtual {v9}, Ljava/lang/Integer;->intValue()I

    move-result v9

    :goto_25
    aput v9, v5, v8

    aput v11, v6, v8

    aget-object v9, v1, v8

    if-eqz v9, :cond_4a

    invoke-interface {v9}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v9

    const/4 v10, 0x0

    :goto_32
    iget-object v12, v0, Ll6/j;->q:[Ll6/l;

    array-length v13, v12

    if-ge v10, v13, :cond_4a

    aget-object v12, v12, v10

    invoke-virtual {v12}, Ll6/l;->u()V

    iget-object v12, v12, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v12, v9}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(Lcom/google/android/exoplayer2/source/TrackGroup;)I

    move-result v12

    if-eq v12, v11, :cond_47

    aput v10, v6, v8

    goto :goto_4a

    :cond_47
    add-int/lit8 v10, v10, 0x1

    goto :goto_32

    :cond_4a
    :goto_4a
    add-int/lit8 v8, v8, 0x1

    goto :goto_f

    :cond_4d
    invoke-virtual {v10}, Ljava/util/IdentityHashMap;->clear()V

    array-length v8, v1

    new-array v9, v8, [Lg6/a0;

    array-length v12, v1

    new-array v13, v12, [Lg6/a0;

    array-length v14, v1

    new-array v15, v14, [Lcom/google/android/exoplayer2/trackselection/b;

    const/16 v16, 0x0

    iget-object v7, v0, Ll6/j;->q:[Ll6/l;

    array-length v7, v7

    new-array v7, v7, [Ll6/l;

    move-object/from16 v17, v5

    move-object/from16 v19, v6

    const/4 v5, 0x0

    const/4 v11, 0x0

    const/16 v18, 0x0

    :goto_68
    iget-object v6, v0, Ll6/j;->q:[Ll6/l;

    array-length v6, v6

    if-ge v11, v6, :cond_288

    move-object/from16 v20, v13

    const/4 v6, 0x0

    :goto_70
    array-length v13, v1

    move-object/from16 v21, v15

    if-ge v6, v13, :cond_8e

    aget v13, v17, v6

    if-ne v13, v11, :cond_7c

    aget-object v13, v2, v6

    goto :goto_7d

    :cond_7c
    const/4 v13, 0x0

    :goto_7d
    aput-object v13, v20, v6

    aget v13, v19, v6

    if-ne v13, v11, :cond_86

    aget-object v15, v1, v6

    goto :goto_87

    :cond_86
    const/4 v15, 0x0

    :goto_87
    aput-object v15, v21, v6

    add-int/lit8 v6, v6, 0x1

    move-object/from16 v15, v21

    goto :goto_70

    :cond_8e
    iget-object v6, v0, Ll6/j;->q:[Ll6/l;

    aget-object v6, v6, v11

    iget-object v13, v6, Ll6/l;->i:Lc7/x;

    const/16 v22, 0x0

    iget-object v15, v6, Ll6/l;->c:Ll6/f;

    move-object/from16 v23, v13

    iget-object v13, v6, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {v6}, Ll6/l;->u()V

    move-object/from16 v24, v13

    iget v13, v6, Ll6/l;->D:I

    move/from16 v26, v5

    move/from16 v25, v13

    const/4 v13, 0x0

    :goto_a8
    if-ge v13, v14, :cond_fb

    aget-object v27, v20, v13

    const/16 v28, 0x1

    move-object/from16 v5, v27

    check-cast v5, Ll6/k;

    if-eqz v5, :cond_bf

    aget-object v27, v21, v13

    if-eqz v27, :cond_bc

    aget-boolean v27, p2, v13

    if-nez v27, :cond_bf

    :cond_bc
    move/from16 v27, v13

    goto :goto_c5

    :cond_bf
    move-object/from16 v29, v7

    move/from16 v27, v13

    const/4 v7, -0x1

    goto :goto_f6

    :goto_c5
    iget v13, v6, Ll6/l;->D:I

    add-int/lit8 v13, v13, -0x1

    iput v13, v6, Ll6/l;->D:I

    iget v13, v5, Ll6/k;->c:I

    move-object/from16 v29, v7

    const/4 v7, -0x1

    if-eq v13, v7, :cond_f4

    iget-object v7, v5, Ll6/k;->b:Ll6/l;

    iget v13, v5, Ll6/k;->a:I

    invoke-virtual {v7}, Ll6/l;->u()V

    move/from16 v28, v13

    iget-object v13, v7, Ll6/l;->J:[I

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v13, v7, Ll6/l;->J:[I

    aget v13, v13, v28

    move/from16 v28, v13

    iget-object v13, v7, Ll6/l;->M:[Z

    aget-boolean v13, v13, v28

    invoke-static {v13}, Ld7/a;->d(Z)V

    iget-object v7, v7, Ll6/l;->M:[Z

    aput-boolean v16, v7, v28

    const/4 v7, -0x1

    iput v7, v5, Ll6/k;->c:I

    :cond_f4
    aput-object v22, v20, v27

    :goto_f6
    add-int/lit8 v13, v27, 0x1

    move-object/from16 v7, v29

    goto :goto_a8

    :cond_fb
    move-object/from16 v29, v7

    const/4 v7, -0x1

    const/16 v28, 0x1

    if-nez v18, :cond_108

    iget-boolean v5, v6, Ll6/l;->R:Z

    if-eqz v5, :cond_10c

    if-nez v25, :cond_10a

    :cond_108
    move v5, v8

    goto :goto_116

    :cond_10a
    move v5, v8

    goto :goto_114

    :cond_10c
    move v5, v8

    iget-wide v7, v6, Ll6/l;->O:J

    cmp-long v13, v3, v7

    if-eqz v13, :cond_114

    goto :goto_116

    :cond_114
    :goto_114
    const/4 v7, 0x0

    goto :goto_117

    :goto_116
    const/4 v7, 0x1

    :goto_117
    iget-object v8, v15, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    move/from16 v25, v5

    move-object v5, v8

    const/4 v13, 0x0

    :goto_11d
    if-ge v13, v14, :cond_17c

    move/from16 v27, v7

    aget-object v7, v21, v13

    if-nez v7, :cond_12c

    move/from16 v30, v13

    move/from16 v37, v14

    :cond_129
    move/from16 v7, v27

    goto :goto_175

    :cond_12c
    move/from16 v30, v13

    iget-object v13, v6, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    move/from16 v37, v14

    invoke-interface {v7}, Lb7/f;->i()Lcom/google/android/exoplayer2/source/TrackGroup;

    move-result-object v14

    invoke-virtual {v13, v14}, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a(Lcom/google/android/exoplayer2/source/TrackGroup;)I

    move-result v13

    iget v14, v6, Ll6/l;->K:I

    if-ne v13, v14, :cond_141

    iput-object v7, v15, Ll6/f;->p:Lcom/google/android/exoplayer2/trackselection/b;

    move-object v5, v7

    :cond_141
    aget-object v7, v20, v30

    if-nez v7, :cond_129

    iget v7, v6, Ll6/l;->D:I

    add-int/lit8 v7, v7, 0x1

    iput v7, v6, Ll6/l;->D:I

    new-instance v7, Ll6/k;

    invoke-direct {v7, v6, v13}, Ll6/k;-><init>(Ll6/l;I)V

    aput-object v7, v20, v30

    aput-boolean v28, p4, v30

    iget-object v14, v6, Ll6/l;->J:[I

    if-eqz v14, :cond_129

    invoke-virtual {v7}, Ll6/k;->c()V

    if-nez v27, :cond_129

    iget-object v7, v6, Ll6/l;->u:[Ll6/l$b;

    iget-object v14, v6, Ll6/l;->J:[I

    aget v13, v14, v13

    aget-object v7, v7, v13

    const/4 v13, 0x1

    invoke-virtual {v7, v3, v4, v13}, Lg6/z;->E(JZ)Z

    move-result v14

    if-nez v14, :cond_174

    invoke-virtual {v7}, Lg6/z;->q()I

    move-result v7

    if-eqz v7, :cond_174

    const/4 v7, 0x1

    goto :goto_175

    :cond_174
    const/4 v7, 0x0

    :goto_175
    add-int/lit8 v13, v30, 0x1

    move/from16 v14, v37

    const/16 v28, 0x1

    goto :goto_11d

    :cond_17c
    move/from16 v27, v7

    move/from16 v37, v14

    iget v7, v6, Ll6/l;->D:I

    if-nez v7, :cond_1b2

    move-object/from16 v7, v22

    iput-object v7, v15, Ll6/f;->m:Lg6/b;

    iput-object v7, v6, Ll6/l;->F:Lcom/google/android/exoplayer2/Format;

    const/4 v13, 0x1

    iput-boolean v13, v6, Ll6/l;->Q:Z

    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->clear()V

    invoke-virtual/range {v23 .. v23}, Lc7/x;->d()Z

    move-result v5

    if-eqz v5, :cond_1ac

    iget-boolean v5, v6, Ll6/l;->B:Z

    if-eqz v5, :cond_1a8

    iget-object v5, v6, Ll6/l;->u:[Ll6/l$b;

    array-length v7, v5

    const/4 v8, 0x0

    :goto_19e
    if-ge v8, v7, :cond_1a8

    aget-object v13, v5, v8

    invoke-virtual {v13}, Lg6/z;->i()V

    add-int/lit8 v8, v8, 0x1

    goto :goto_19e

    :cond_1a8
    invoke-virtual/range {v23 .. v23}, Lc7/x;->b()V

    goto :goto_1af

    :cond_1ac
    invoke-virtual {v6}, Ll6/l;->D()V

    :cond_1af
    :goto_1af
    move/from16 v7, v27

    goto :goto_20d

    :cond_1b2
    invoke-virtual/range {v24 .. v24}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_1f1

    invoke-static {v5, v8}, Ld7/j0;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_1f1

    iget-boolean v7, v6, Ll6/l;->R:Z

    if-nez v7, :cond_1ef

    const-wide/16 v7, 0x0

    cmp-long v13, v3, v7

    if-gez v13, :cond_1c9

    neg-long v7, v3

    :cond_1c9
    move-wide/from16 v31, v7

    invoke-virtual {v6}, Ll6/l;->y()Ll6/i;

    move-result-object v7

    invoke-virtual {v15, v7, v3, v4}, Ll6/f;->a(Ll6/i;J)[Li6/n;

    move-result-object v36

    const-wide v33, -0x7fffffffffffffffL    # -4.9E-324

    iget-object v8, v6, Ll6/l;->n:Ljava/util/List;

    move-object/from16 v30, v5

    move-object/from16 v35, v8

    invoke-interface/range {v30 .. v36}, Lcom/google/android/exoplayer2/trackselection/b;->j(JJLjava/util/List;[Li6/n;)V

    iget-object v5, v15, Ll6/f;->h:Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v7, v7, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v5, v7}, Lcom/google/android/exoplayer2/source/TrackGroup;->a(Lcom/google/android/exoplayer2/Format;)I

    move-result v5

    invoke-interface/range {v30 .. v30}, Lcom/google/android/exoplayer2/trackselection/b;->n()I

    move-result v7

    if-eq v7, v5, :cond_1f1

    :cond_1ef
    const/4 v13, 0x1

    goto :goto_1f3

    :cond_1f1
    const/4 v13, 0x1

    goto :goto_1f9

    :goto_1f3
    iput-boolean v13, v6, Ll6/l;->Q:Z

    const/4 v5, 0x1

    const/16 v27, 0x1

    goto :goto_1fb

    :goto_1f9
    move/from16 v5, v18

    :goto_1fb
    if-eqz v27, :cond_1af

    invoke-virtual {v6, v3, v4, v5}, Ll6/l;->E(JZ)Z

    const/4 v5, 0x0

    :goto_201
    if-ge v5, v12, :cond_1af

    aget-object v7, v20, v5

    if-eqz v7, :cond_209

    aput-boolean v13, p4, v5

    :cond_209
    add-int/lit8 v5, v5, 0x1

    const/4 v13, 0x1

    goto :goto_201

    :goto_20d
    iget-object v5, v6, Ll6/l;->r:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ljava/util/ArrayList;->clear()V

    const/4 v8, 0x0

    :goto_213
    if-ge v8, v12, :cond_221

    aget-object v13, v20, v8

    if-eqz v13, :cond_21e

    check-cast v13, Ll6/k;

    invoke-virtual {v5, v13}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_21e
    add-int/lit8 v8, v8, 0x1

    goto :goto_213

    :cond_221
    const/4 v13, 0x1

    iput-boolean v13, v6, Ll6/l;->R:Z

    const/4 v5, 0x0

    const/4 v13, 0x0

    :goto_226
    array-length v8, v1

    if-ge v5, v8, :cond_24c

    aget-object v8, v20, v5

    aget v14, v19, v5

    if-ne v14, v11, :cond_23d

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    aput-object v8, v9, v5

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v13

    invoke-virtual {v10, v8, v13}, Ljava/util/IdentityHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v13, 0x1

    goto :goto_249

    :cond_23d
    aget v14, v17, v5

    if-ne v14, v11, :cond_249

    if-nez v8, :cond_245

    const/4 v8, 0x1

    goto :goto_246

    :cond_245
    const/4 v8, 0x0

    :goto_246
    invoke-static {v8}, Ld7/a;->d(Z)V

    :cond_249
    :goto_249
    add-int/lit8 v5, v5, 0x1

    goto :goto_226

    :cond_24c
    if-eqz v13, :cond_278

    aput-object v6, v29, v26

    add-int/lit8 v5, v26, 0x1

    if-nez v26, :cond_26e

    const/4 v13, 0x1

    iput-boolean v13, v15, Ll6/f;->k:Z

    if-nez v7, :cond_262

    iget-object v7, v0, Ll6/j;->r:[Ll6/l;

    array-length v8, v7

    if-eqz v8, :cond_262

    aget-object v7, v7, v16

    if-eq v6, v7, :cond_27a

    :cond_262
    iget-object v6, v0, Ll6/j;->k:Lcom/google/android/gms/internal/cast/h;

    iget-object v6, v6, Lcom/google/android/gms/internal/cast/h;->a:Ljava/lang/Object;

    check-cast v6, Landroid/util/SparseArray;

    invoke-virtual {v6}, Landroid/util/SparseArray;->clear()V

    const/16 v18, 0x1

    goto :goto_27a

    :cond_26e
    const/4 v13, 0x1

    iget v6, v0, Ll6/j;->s:I

    if-ge v11, v6, :cond_274

    goto :goto_275

    :cond_274
    const/4 v13, 0x0

    :goto_275
    iput-boolean v13, v15, Ll6/f;->k:Z

    goto :goto_27a

    :cond_278
    move/from16 v5, v26

    :cond_27a
    :goto_27a
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v13, v20

    move-object/from16 v15, v21

    move/from16 v8, v25

    move-object/from16 v7, v29

    move/from16 v14, v37

    goto/16 :goto_68

    :cond_288
    move/from16 v26, v5

    move-object/from16 v29, v7

    move v5, v8

    const/4 v6, 0x0

    invoke-static {v9, v6, v2, v6, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move/from16 v5, v26

    move-object/from16 v1, v29

    invoke-static {v5, v1}, Ld7/j0;->G(I[Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ll6/l;

    iput-object v1, v0, Ll6/j;->r:[Ll6/l;

    iget-object v2, v0, Ll6/j;->l:La1/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Lcom/google/android/exoplayer2/ui/b;

    invoke-direct {v2, v1}, Lcom/google/android/exoplayer2/ui/b;-><init>(Ljava/lang/Object;)V

    iput-object v2, v0, Ll6/j;->t:Lcom/google/android/exoplayer2/ui/b;

    return-wide v3
.end method

.method public final m()V
    .registers 12

    iget v0, p0, Ll6/j;->o:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ll6/j;->o:I

    if-lez v0, :cond_9

    return-void

    :cond_9
    iget-object v0, p0, Ll6/j;->q:[Ll6/l;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_f
    if-ge v3, v1, :cond_1e

    aget-object v5, v0, v3

    invoke-virtual {v5}, Ll6/l;->u()V

    iget-object v5, v5, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v5, v5, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    add-int/2addr v4, v5

    add-int/lit8 v3, v3, 0x1

    goto :goto_f

    :cond_1e
    new-array v0, v4, [Lcom/google/android/exoplayer2/source/TrackGroup;

    iget-object v1, p0, Ll6/j;->q:[Ll6/l;

    array-length v3, v1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_25
    if-ge v4, v3, :cond_47

    aget-object v6, v1, v4

    invoke-virtual {v6}, Ll6/l;->u()V

    iget-object v7, v6, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v7, v7, Lcom/google/android/exoplayer2/source/TrackGroupArray;->a:I

    const/4 v8, 0x0

    :goto_31
    if-ge v8, v7, :cond_44

    add-int/lit8 v9, v5, 0x1

    invoke-virtual {v6}, Ll6/l;->u()V

    iget-object v10, v6, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v10, v10, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v10, v10, v8

    aput-object v10, v0, v5

    add-int/lit8 v8, v8, 0x1

    move v5, v9

    goto :goto_31

    :cond_44
    add-int/lit8 v4, v4, 0x1

    goto :goto_25

    :cond_47
    new-instance v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-direct {v1, v0}, Lcom/google/android/exoplayer2/source/TrackGroupArray;-><init>([Lcom/google/android/exoplayer2/source/TrackGroup;)V

    iput-object v1, p0, Ll6/j;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v0, p0, Ll6/j;->n:Lg6/o$a;

    invoke-interface {v0, p0}, Lg6/o$a;->e(Lg6/o;)V

    return-void
.end method

.method public final n()V
    .registers 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Ll6/j;->q:[Ll6/l;

    array-length v1, v0

    const/4 v2, 0x0

    :goto_4
    if-ge v2, v1, :cond_1f

    aget-object v3, v0, v2

    invoke-virtual {v3}, Ll6/l;->C()V

    iget-boolean v4, v3, Ll6/l;->S:Z

    if-eqz v4, :cond_1c

    iget-boolean v3, v3, Ll6/l;->C:Z

    if-eqz v3, :cond_14

    goto :goto_1c

    :cond_14
    const-string v0, "Loading finished before preparation is complete."

    const/4 v1, 0x0

    invoke-static {v1, v0}, Lc5/c1;->a(Ljava/lang/RuntimeException;Ljava/lang/String;)Lc5/c1;

    move-result-object v0

    throw v0

    :cond_1c
    :goto_1c
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    :cond_1f
    return-void
.end method

.method public final o(J)Z
    .registers 8

    iget-object v0, p0, Ll6/j;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    if-nez v0, :cond_1a

    iget-object p1, p0, Ll6/j;->q:[Ll6/l;

    array-length p2, p1

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_9
    if-ge v1, p2, :cond_19

    aget-object v2, p1, v1

    iget-boolean v3, v2, Ll6/l;->C:Z

    if-nez v3, :cond_16

    iget-wide v3, v2, Ll6/l;->O:J

    invoke-virtual {v2, v3, v4}, Ll6/l;->o(J)Z

    :cond_16
    add-int/lit8 v1, v1, 0x1

    goto :goto_9

    :cond_19
    return v0

    :cond_1a
    iget-object v0, p0, Ll6/j;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/ui/b;->o(J)Z

    move-result p1

    return p1
.end method

.method public final q()Lcom/google/android/exoplayer2/source/TrackGroupArray;
    .registers 2

    iget-object v0, p0, Ll6/j;->p:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-object v0
.end method

.method public final s(JZ)V
    .registers 13

    iget-object v0, p0, Ll6/j;->r:[Ll6/l;

    array-length v1, v0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_5
    if-ge v3, v1, :cond_2b

    aget-object v4, v0, v3

    iget-boolean v5, v4, Ll6/l;->B:Z

    if-eqz v5, :cond_28

    invoke-virtual {v4}, Ll6/l;->A()Z

    move-result v5

    if-eqz v5, :cond_14

    goto :goto_28

    :cond_14
    iget-object v5, v4, Ll6/l;->u:[Ll6/l$b;

    array-length v5, v5

    const/4 v6, 0x0

    :goto_18
    if-ge v6, v5, :cond_28

    iget-object v7, v4, Ll6/l;->u:[Ll6/l$b;

    aget-object v7, v7, v6

    iget-object v8, v4, Ll6/l;->M:[Z

    aget-boolean v8, v8, v6

    invoke-virtual {v7, p1, p2, p3, v8}, Lg6/z;->h(JZZ)V

    add-int/lit8 v6, v6, 0x1

    goto :goto_18

    :cond_28
    :goto_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_5

    :cond_2b
    return-void
.end method

.method public final t(J)V
    .registers 4

    iget-object v0, p0, Ll6/j;->t:Lcom/google/android/exoplayer2/ui/b;

    invoke-virtual {v0, p1, p2}, Lcom/google/android/exoplayer2/ui/b;->t(J)V

    return-void
.end method
