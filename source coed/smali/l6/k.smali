###### Class l6.k (l6.k)
.class public final Ll6/k;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/a0;


# instance fields
.field public final a:I

.field public final b:Ll6/l;

.field public c:I


# direct methods
.method public constructor <init>(Ll6/l;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ll6/k;->b:Ll6/l;

    iput p2, p0, Ll6/k;->a:I

    const/4 p1, -0x1

    iput p1, p0, Ll6/k;->c:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget v0, p0, Ll6/k;->c:I

    const/4 v1, -0x2

    iget-object v2, p0, Ll6/k;->b:Ll6/l;

    if-eq v0, v1, :cond_1c

    const/4 v1, -0x1

    if-ne v0, v1, :cond_e

    invoke-virtual {v2}, Ll6/l;->C()V

    return-void

    :cond_e
    const/4 v1, -0x3

    if-eq v0, v1, :cond_1b

    invoke-virtual {v2}, Ll6/l;->C()V

    iget-object v1, v2, Ll6/l;->u:[Ll6/l$b;

    aget-object v0, v1, v0

    invoke-virtual {v0}, Lg6/z;->w()V

    :cond_1b
    return-void

    :cond_1c
    new-instance v0, Ll6/m;

    invoke-virtual {v2}, Ll6/l;->u()V

    iget-object v1, v2, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget v2, p0, Ll6/k;->a:I

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v1, v1, v2

    const/4 v2, 0x0

    iget-object v1, v1, Lcom/google/android/exoplayer2/source/TrackGroup;->b:[Lcom/google/android/exoplayer2/Format;

    aget-object v1, v1, v2

    iget-object v1, v1, Lcom/google/android/exoplayer2/Format;->l:Ljava/lang/String;

    const-string v2, "Unable to bind a sample queue to TrackGroup with mime type "

    const-string v3, "."

    invoke-static {v2, v1, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final b(Lc5/p0;Lf5/g;I)I
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-object/from16 v2, p2

    iget v3, v0, Ll6/k;->c:I

    const/4 v4, -0x3

    if-ne v3, v4, :cond_11

    const/4 v1, 0x4

    invoke-virtual {v2, v1}, Lf5/a;->c(I)V

    const/4 v1, -0x4

    return v1

    :cond_11
    invoke-virtual {v0}, Ll6/k;->d()Z

    move-result v3

    if-eqz v3, :cond_db

    iget v3, v0, Ll6/k;->c:I

    iget-object v5, v0, Ll6/k;->b:Ll6/l;

    iget-object v6, v5, Ll6/l;->m:Ljava/util/ArrayList;

    invoke-virtual {v5}, Ll6/l;->A()Z

    move-result v7

    if-eqz v7, :cond_25

    goto/16 :goto_db

    :cond_25
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    const/4 v8, 0x0

    if-nez v7, :cond_7c

    const/4 v7, 0x0

    :goto_2d
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    add-int/lit8 v9, v9, -0x1

    if-ge v7, v9, :cond_5a

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ll6/i;

    iget v9, v9, Ll6/i;->k:I

    iget-object v10, v5, Ll6/l;->u:[Ll6/l$b;

    array-length v10, v10

    const/4 v11, 0x0

    :goto_41
    if-ge v11, v10, :cond_57

    iget-object v12, v5, Ll6/l;->M:[Z

    aget-boolean v12, v12, v11

    if-eqz v12, :cond_54

    iget-object v12, v5, Ll6/l;->u:[Ll6/l$b;

    aget-object v12, v12, v11

    invoke-virtual {v12}, Lg6/z;->y()I

    move-result v12

    if-ne v12, v9, :cond_54

    goto :goto_5a

    :cond_54
    add-int/lit8 v11, v11, 0x1

    goto :goto_41

    :cond_57
    add-int/lit8 v7, v7, 0x1

    goto :goto_2d

    :cond_5a
    :goto_5a
    invoke-static {v6, v8, v7}, Ld7/j0;->J(Ljava/util/ArrayList;II)V

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ll6/i;

    iget-object v11, v7, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    iget-object v9, v5, Ll6/l;->F:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v11, v9}, Lcom/google/android/exoplayer2/Format;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7a

    iget-object v9, v5, Ll6/l;->j:Lg6/u$a;

    iget v10, v5, Ll6/l;->a:I

    iget v12, v7, Li6/e;->e:I

    iget-object v13, v7, Li6/e;->f:Ljava/lang/Object;

    iget-wide v14, v7, Li6/e;->g:J

    invoke-virtual/range {v9 .. v15}, Lg6/u$a;->b(ILcom/google/android/exoplayer2/Format;ILjava/lang/Object;J)V

    :cond_7a
    iput-object v11, v5, Ll6/l;->F:Lcom/google/android/exoplayer2/Format;

    :cond_7c
    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_8d

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ll6/i;

    iget-boolean v7, v7, Ll6/i;->K:Z

    if-nez v7, :cond_8d

    goto :goto_db

    :cond_8d
    iget-object v4, v5, Ll6/l;->u:[Ll6/l$b;

    aget-object v4, v4, v3

    iget-boolean v7, v5, Ll6/l;->S:Z

    move/from16 v9, p3

    invoke-virtual {v4, v1, v2, v9, v7}, Lg6/z;->z(Lc5/p0;Lf5/g;IZ)I

    move-result v2

    const/4 v4, -0x5

    if-ne v2, v4, :cond_da

    iget-object v4, v1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v7, v5, Ll6/l;->A:I

    if-ne v3, v7, :cond_d8

    iget-object v7, v5, Ll6/l;->u:[Ll6/l$b;

    aget-object v3, v7, v3

    invoke-virtual {v3}, Lg6/z;->y()I

    move-result v3

    :goto_ad
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v8, v7, :cond_c0

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ll6/i;

    iget v7, v7, Ll6/i;->k:I

    if-eq v7, v3, :cond_c0

    add-int/lit8 v8, v8, 0x1

    goto :goto_ad

    :cond_c0
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v8, v3, :cond_cf

    invoke-virtual {v6, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ll6/i;

    iget-object v3, v3, Li6/e;->d:Lcom/google/android/exoplayer2/Format;

    goto :goto_d4

    :cond_cf
    iget-object v3, v5, Ll6/l;->E:Lcom/google/android/exoplayer2/Format;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :goto_d4
    invoke-virtual {v4, v3}, Lcom/google/android/exoplayer2/Format;->e(Lcom/google/android/exoplayer2/Format;)Lcom/google/android/exoplayer2/Format;

    move-result-object v4

    :cond_d8
    iput-object v4, v1, Lc5/p0;->b:Lcom/google/android/exoplayer2/Format;

    :cond_da
    return v2

    :cond_db
    :goto_db
    return v4
.end method

.method public final c()V
    .registers 7

    iget v0, p0, Ll6/k;->c:I

    const/4 v1, 0x1

    const/4 v2, -0x1

    if-ne v0, v2, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Ld7/a;->b(Z)V

    iget-object v0, p0, Ll6/k;->b:Ll6/l;

    invoke-virtual {v0}, Ll6/l;->u()V

    iget-object v3, v0, Ll6/l;->J:[I

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v3, v0, Ll6/l;->J:[I

    iget v4, p0, Ll6/k;->a:I

    aget v3, v3, v4

    const/4 v5, -0x2

    if-ne v3, v2, :cond_31

    iget-object v1, v0, Ll6/l;->I:Ljava/util/Set;

    iget-object v0, v0, Ll6/l;->H:Lcom/google/android/exoplayer2/source/TrackGroupArray;

    iget-object v0, v0, Lcom/google/android/exoplayer2/source/TrackGroupArray;->b:[Lcom/google/android/exoplayer2/source/TrackGroup;

    aget-object v0, v0, v4

    invoke-interface {v1, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2f

    const/4 v3, -0x3

    goto :goto_3a

    :cond_2f
    :goto_2f
    const/4 v3, -0x2

    goto :goto_3a

    :cond_31
    iget-object v0, v0, Ll6/l;->M:[Z

    aget-boolean v2, v0, v3

    if-eqz v2, :cond_38

    goto :goto_2f

    :cond_38
    aput-boolean v1, v0, v3

    :goto_3a
    iput v3, p0, Ll6/k;->c:I

    return-void
.end method

.method public final d()Z
    .registers 3

    iget v0, p0, Ll6/k;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_d

    const/4 v1, -0x3

    if-eq v0, v1, :cond_d

    const/4 v1, -0x2

    if-eq v0, v1, :cond_d

    const/4 v0, 0x1

    return v0

    :cond_d
    const/4 v0, 0x0

    return v0
.end method

.method public final e(J)I
    .registers 7

    invoke-virtual {p0}, Ll6/k;->d()Z

    move-result v0

    if-eqz v0, :cond_5c

    iget v0, p0, Ll6/k;->c:I

    iget-object v1, p0, Ll6/k;->b:Ll6/l;

    invoke-virtual {v1}, Ll6/l;->A()Z

    move-result v2

    if-eqz v2, :cond_11

    goto :goto_5c

    :cond_11
    iget-object v2, v1, Ll6/l;->u:[Ll6/l$b;

    aget-object v2, v2, v0

    iget-boolean v3, v1, Ll6/l;->S:Z

    invoke-virtual {v2, p1, p2, v3}, Lg6/z;->s(JZ)I

    move-result p1

    iget-object p2, v1, Ll6/l;->m:Ljava/util/ArrayList;

    if-eqz p2, :cond_2c

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_26

    goto :goto_42

    :cond_26
    const/4 v1, 0x1

    invoke-static {v1, p2}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object p2

    goto :goto_43

    :cond_2c
    invoke-virtual {p2}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_42

    :cond_36
    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_36

    move-object p2, v1

    goto :goto_43

    :cond_42
    :goto_42
    const/4 p2, 0x0

    :goto_43
    check-cast p2, Ll6/i;

    if-eqz p2, :cond_58

    iget-boolean v1, p2, Ll6/i;->K:Z

    if-nez v1, :cond_58

    invoke-virtual {v2}, Lg6/z;->q()I

    move-result v1

    invoke-virtual {p2, v0}, Ll6/i;->g(I)I

    move-result p2

    sub-int/2addr p2, v1

    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result p1

    :cond_58
    invoke-virtual {v2, p1}, Lg6/z;->F(I)V

    return p1

    :cond_5c
    :goto_5c
    const/4 p1, 0x0

    return p1
.end method

.method public final isReady()Z
    .registers 4

    iget v0, p0, Ll6/k;->c:I

    const/4 v1, -0x3

    if-eq v0, v1, :cond_24

    invoke-virtual {p0}, Ll6/k;->d()Z

    move-result v0

    if-eqz v0, :cond_22

    iget v0, p0, Ll6/k;->c:I

    iget-object v1, p0, Ll6/k;->b:Ll6/l;

    invoke-virtual {v1}, Ll6/l;->A()Z

    move-result v2

    if-nez v2, :cond_22

    iget-object v2, v1, Ll6/l;->u:[Ll6/l$b;

    aget-object v0, v2, v0

    iget-boolean v1, v1, Ll6/l;->S:Z

    invoke-virtual {v0, v1}, Lg6/z;->u(Z)Z

    move-result v0

    if-eqz v0, :cond_22

    goto :goto_24

    :cond_22
    const/4 v0, 0x0

    return v0

    :cond_24
    :goto_24
    const/4 v0, 0x1

    return v0
.end method
