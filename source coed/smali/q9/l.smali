###### Class q9.l (q9.l)
.class public final Lq9/l;
.super Ljava/util/AbstractMap;

# interfaces
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<K:",
        "Ljava/lang/Object;",
        "V:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/util/AbstractMap<",
        "TK;TV;>;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field public static final synthetic l:I


# instance fields
.field public transient a:[I
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field

.field public transient b:[J
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field

.field public transient c:[Ljava/lang/Object;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field

.field public transient d:[Ljava/lang/Object;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field

.field public transient e:F

.field public transient f:I

.field public transient g:I

.field public transient h:I

.field public transient i:Lq9/l$c;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field

.field public transient j:Lq9/l$a;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field

.field public transient k:Lq9/l$e;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/MonotonicNonNullDecl;
    .end annotation
.end field


# direct methods
.method public static a(Lq9/l;I)V
    .registers 6

    iget-object v0, p0, Lq9/l;->c:[Ljava/lang/Object;

    aget-object v0, v0, p1

    iget-object v1, p0, Lq9/l;->b:[J

    aget-wide v2, v1, p1

    const/16 p1, 0x20

    ushr-long v1, v2, p1

    long-to-int p1, v1

    invoke-virtual {p0, p1, v0}, Lq9/l;->m(ILjava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public static k()Lq9/l;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<K:",
            "Ljava/lang/Object;",
            "V:",
            "Ljava/lang/Object;",
            ">()",
            "Lq9/l<",
            "TK;TV;>;"
        }
    .end annotation

    new-instance v0, Lq9/l;

    invoke-direct {v0}, Ljava/util/AbstractMap;-><init>()V

    const/4 v1, 0x3

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    float-to-double v4, v3

    const/4 v6, 0x2

    invoke-static {v1, v6}, Ljava/lang/Math;->max(II)I

    move-result v6

    invoke-static {v6}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v7

    int-to-double v8, v7

    mul-double v4, v4, v8

    double-to-int v4, v4

    if-le v6, v4, :cond_20

    shl-int/lit8 v7, v7, 0x1

    if-lez v7, :cond_1e

    goto :goto_20

    :cond_1e
    const/high16 v7, 0x40000000    # 2.0f

    :cond_20
    :goto_20
    new-array v4, v7, [I

    const/4 v5, -0x1

    invoke-static {v4, v5}, Ljava/util/Arrays;->fill([II)V

    iput-object v4, v0, Lq9/l;->a:[I

    iput v3, v0, Lq9/l;->e:F

    new-array v4, v1, [Ljava/lang/Object;

    iput-object v4, v0, Lq9/l;->c:[Ljava/lang/Object;

    new-array v4, v1, [Ljava/lang/Object;

    iput-object v4, v0, Lq9/l;->d:[Ljava/lang/Object;

    new-array v1, v1, [J

    const-wide/16 v4, -0x1

    invoke-static {v1, v4, v5}, Ljava/util/Arrays;->fill([JJ)V

    iput-object v1, v0, Lq9/l;->b:[J

    int-to-float v1, v7

    mul-float v1, v1, v3

    float-to-int v1, v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    iput v1, v0, Lq9/l;->g:I

    return-object v0
.end method


# virtual methods
.method public final clear()V
    .registers 6

    iget v0, p0, Lq9/l;->f:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Lq9/l;->f:I

    iget-object v0, p0, Lq9/l;->c:[Ljava/lang/Object;

    iget v1, p0, Lq9/l;->h:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v2, v1, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    iget-object v0, p0, Lq9/l;->d:[Ljava/lang/Object;

    iget v1, p0, Lq9/l;->h:I

    invoke-static {v0, v2, v1, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    iget-object v0, p0, Lq9/l;->a:[I

    const/4 v1, -0x1

    invoke-static {v0, v1}, Ljava/util/Arrays;->fill([II)V

    iget-object v0, p0, Lq9/l;->b:[J

    const-wide/16 v3, -0x1

    invoke-static {v0, v3, v4}, Ljava/util/Arrays;->fill([JJ)V

    iput v2, p0, Lq9/l;->h:I

    return-void
.end method

.method public final containsKey(Ljava/lang/Object;)Z
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    invoke-virtual {p0, p1}, Lq9/l;->l(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    const/4 p1, 0x0

    return p1
.end method

.method public final containsValue(Ljava/lang/Object;)Z
    .registers 5
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    iget v2, p0, Lq9/l;->h:I

    if-ge v1, v2, :cond_15

    iget-object v2, p0, Lq9/l;->d:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-static {p1, v2}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    const/4 p1, 0x1

    return p1

    :cond_12
    add-int/lit8 v1, v1, 0x1

    goto :goto_2

    :cond_15
    return v0
.end method

.method public final entrySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/l;->j:Lq9/l$a;

    if-nez v0, :cond_b

    new-instance v0, Lq9/l$a;

    invoke-direct {v0, p0}, Lq9/l$a;-><init>(Lq9/l;)V

    iput-object v0, p0, Lq9/l;->j:Lq9/l$a;

    :cond_b
    return-object v0
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lq9/l;->l(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_9

    const/4 p1, 0x0

    return-object p1

    :cond_9
    iget-object v0, p0, Lq9/l;->d:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final isEmpty()Z
    .registers 2

    iget v0, p0, Lq9/l;->h:I

    if-nez v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final keySet()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "TK;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/l;->i:Lq9/l$c;

    if-nez v0, :cond_b

    new-instance v0, Lq9/l$c;

    invoke-direct {v0, p0}, Lq9/l$c;-><init>(Lq9/l;)V

    iput-object v0, p0, Lq9/l;->i:Lq9/l$c;

    :cond_b
    return-object v0
.end method

.method public final l(Ljava/lang/Object;)I
    .registers 9
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_8
    invoke-static {v0}, La4/c;->p(I)I

    move-result v0

    iget-object v1, p0, Lq9/l;->a:[I

    array-length v2, v1

    add-int/lit8 v2, v2, -0x1

    and-int/2addr v2, v0

    aget v1, v1, v2

    :goto_14
    const/4 v2, -0x1

    if-eq v1, v2, :cond_2f

    iget-object v2, p0, Lq9/l;->b:[J

    aget-wide v3, v2, v1

    const/16 v2, 0x20

    ushr-long v5, v3, v2

    long-to-int v2, v5

    if-ne v2, v0, :cond_2d

    iget-object v2, p0, Lq9/l;->c:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-static {p1, v2}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2d

    return v1

    :cond_2d
    long-to-int v1, v3

    goto :goto_14

    :cond_2f
    return v2
.end method

.method public final m(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 19
    .param p2    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation

    move-object/from16 v0, p0

    move/from16 v1, p1

    iget-object v2, v0, Lq9/l;->a:[I

    array-length v3, v2

    add-int/lit8 v3, v3, -0x1

    and-int/2addr v3, v1

    aget v2, v2, v3

    const/4 v5, -0x1

    if-ne v2, v5, :cond_12

    const/4 v15, 0x0

    goto/16 :goto_b4

    :cond_12
    const/4 v6, -0x1

    :goto_13
    iget-object v7, v0, Lq9/l;->b:[J

    aget-wide v8, v7, v2

    const/16 v7, 0x20

    ushr-long/2addr v8, v7

    long-to-int v9, v8

    if-ne v9, v1, :cond_aa

    iget-object v8, v0, Lq9/l;->c:[Ljava/lang/Object;

    aget-object v8, v8, v2

    move-object/from16 v9, p2

    invoke-static {v9, v8}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_a8

    iget-object v1, v0, Lq9/l;->d:[Ljava/lang/Object;

    aget-object v8, v1, v2

    const-wide v9, 0xffffffffL

    const-wide v11, -0x100000000L

    if-ne v6, v5, :cond_44

    iget-object v5, v0, Lq9/l;->a:[I

    iget-object v6, v0, Lq9/l;->b:[J

    aget-wide v13, v6, v2

    long-to-int v6, v13

    aput v6, v5, v3

    const/4 v15, 0x0

    goto :goto_52

    :cond_44
    iget-object v3, v0, Lq9/l;->b:[J

    aget-wide v13, v3, v6

    const/4 v15, 0x0

    aget-wide v4, v3, v2

    long-to-int v5, v4

    and-long/2addr v13, v11

    int-to-long v4, v5

    and-long/2addr v4, v9

    or-long/2addr v4, v13

    aput-wide v4, v3, v6

    :goto_52
    iget v3, v0, Lq9/l;->h:I

    add-int/lit8 v3, v3, -0x1

    const-wide/16 v4, -0x1

    if-ge v2, v3, :cond_91

    iget-object v6, v0, Lq9/l;->c:[Ljava/lang/Object;

    aget-object v13, v6, v3

    aput-object v13, v6, v2

    aget-object v13, v1, v3

    aput-object v13, v1, v2

    aput-object v15, v6, v3

    aput-object v15, v1, v3

    iget-object v1, v0, Lq9/l;->b:[J

    aget-wide v13, v1, v3

    aput-wide v13, v1, v2

    aput-wide v4, v1, v3

    ushr-long v4, v13, v7

    long-to-int v1, v4

    iget-object v4, v0, Lq9/l;->a:[I

    array-length v5, v4

    add-int/lit8 v5, v5, -0x1

    and-int/2addr v1, v5

    aget v5, v4, v1

    if-ne v5, v3, :cond_80

    aput v2, v4, v1

    goto :goto_9b

    :cond_80
    :goto_80
    iget-object v1, v0, Lq9/l;->b:[J

    aget-wide v6, v1, v5

    long-to-int v4, v6

    if-ne v4, v3, :cond_8f

    and-long v3, v6, v11

    int-to-long v6, v2

    and-long/2addr v6, v9

    or-long/2addr v3, v6

    aput-wide v3, v1, v5

    goto :goto_9b

    :cond_8f
    move v5, v4

    goto :goto_80

    :cond_91
    iget-object v3, v0, Lq9/l;->c:[Ljava/lang/Object;

    aput-object v15, v3, v2

    aput-object v15, v1, v2

    iget-object v1, v0, Lq9/l;->b:[J

    aput-wide v4, v1, v2

    :goto_9b
    iget v1, v0, Lq9/l;->h:I

    add-int/lit8 v1, v1, -0x1

    iput v1, v0, Lq9/l;->h:I

    iget v1, v0, Lq9/l;->f:I

    add-int/lit8 v1, v1, 0x1

    iput v1, v0, Lq9/l;->f:I

    return-object v8

    :cond_a8
    :goto_a8
    const/4 v15, 0x0

    goto :goto_ad

    :cond_aa
    move-object/from16 v9, p2

    goto :goto_a8

    :goto_ad
    iget-object v4, v0, Lq9/l;->b:[J

    aget-wide v6, v4, v2

    long-to-int v4, v6

    if-ne v4, v5, :cond_b5

    :goto_b4
    return-object v15

    :cond_b5
    move v6, v2

    move v2, v4

    goto/16 :goto_13
.end method

.method public final put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 21
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    iget-object v2, v0, Lq9/l;->b:[J

    iget-object v3, v0, Lq9/l;->c:[Ljava/lang/Object;

    iget-object v4, v0, Lq9/l;->d:[Ljava/lang/Object;

    const/4 v5, 0x0

    if-nez v1, :cond_f

    const/4 v6, 0x0

    goto :goto_13

    :cond_f
    invoke-virtual {v1}, Ljava/lang/Object;->hashCode()I

    move-result v6

    :goto_13
    invoke-static {v6}, La4/c;->p(I)I

    move-result v6

    iget-object v7, v0, Lq9/l;->a:[I

    array-length v8, v7

    const/4 v9, 0x1

    sub-int/2addr v8, v9

    and-int/2addr v8, v6

    iget v10, v0, Lq9/l;->h:I

    aget v11, v7, v8

    const/4 v12, -0x1

    const/16 v15, 0x20

    if-ne v11, v12, :cond_2e

    aput v10, v7, v8

    const-wide v16, 0xffffffffL

    goto :goto_56

    :cond_2e
    :goto_2e
    aget-wide v7, v2, v11

    const-wide v16, 0xffffffffL

    ushr-long v13, v7, v15

    long-to-int v14, v13

    if-ne v14, v6, :cond_47

    aget-object v13, v3, v11

    invoke-static {v1, v13}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_47

    aget-object v1, v4, v11

    aput-object p2, v4, v11

    return-object v1

    :cond_47
    long-to-int v13, v7

    if-ne v13, v12, :cond_ee

    const-wide v3, -0x100000000L

    and-long/2addr v3, v7

    int-to-long v7, v10

    and-long v7, v7, v16

    or-long/2addr v3, v7

    aput-wide v3, v2, v11

    :goto_56
    const v2, 0x7fffffff

    if-eq v10, v2, :cond_e6

    add-int/lit8 v3, v10, 0x1

    iget-object v4, v0, Lq9/l;->b:[J

    array-length v4, v4

    if-le v3, v4, :cond_90

    ushr-int/lit8 v7, v4, 0x1

    invoke-static {v9, v7}, Ljava/lang/Math;->max(II)I

    move-result v7

    add-int/2addr v7, v4

    if-gez v7, :cond_6e

    const v7, 0x7fffffff

    :cond_6e
    if-eq v7, v4, :cond_90

    iget-object v4, v0, Lq9/l;->c:[Ljava/lang/Object;

    invoke-static {v4, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lq9/l;->c:[Ljava/lang/Object;

    iget-object v4, v0, Lq9/l;->d:[Ljava/lang/Object;

    invoke-static {v4, v7}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v4

    iput-object v4, v0, Lq9/l;->d:[Ljava/lang/Object;

    iget-object v4, v0, Lq9/l;->b:[J

    array-length v8, v4

    invoke-static {v4, v7}, Ljava/util/Arrays;->copyOf([JI)[J

    move-result-object v4

    if-le v7, v8, :cond_8e

    const-wide/16 v13, -0x1

    invoke-static {v4, v8, v7, v13, v14}, Ljava/util/Arrays;->fill([JIIJ)V

    :cond_8e
    iput-object v4, v0, Lq9/l;->b:[J

    :cond_90
    iget-object v4, v0, Lq9/l;->b:[J

    int-to-long v6, v6

    shl-long/2addr v6, v15

    or-long v6, v6, v16

    aput-wide v6, v4, v10

    iget-object v4, v0, Lq9/l;->c:[Ljava/lang/Object;

    aput-object v1, v4, v10

    iget-object v1, v0, Lq9/l;->d:[Ljava/lang/Object;

    aput-object p2, v1, v10

    iput v3, v0, Lq9/l;->h:I

    iget v1, v0, Lq9/l;->g:I

    if-lt v10, v1, :cond_df

    iget-object v1, v0, Lq9/l;->a:[I

    array-length v3, v1

    mul-int/lit8 v3, v3, 0x2

    array-length v1, v1

    const/high16 v4, 0x40000000    # 2.0f

    if-lt v1, v4, :cond_b3

    iput v2, v0, Lq9/l;->g:I

    goto :goto_df

    :cond_b3
    int-to-float v1, v3

    iget v2, v0, Lq9/l;->e:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    add-int/2addr v1, v9

    new-array v2, v3, [I

    invoke-static {v2, v12}, Ljava/util/Arrays;->fill([II)V

    iget-object v4, v0, Lq9/l;->b:[J

    sub-int/2addr v3, v9

    :goto_c2
    iget v6, v0, Lq9/l;->h:I

    if-ge v5, v6, :cond_db

    aget-wide v6, v4, v5

    ushr-long/2addr v6, v15

    long-to-int v7, v6

    and-int v6, v7, v3

    aget v8, v2, v6

    aput v5, v2, v6

    int-to-long v6, v7

    shl-long/2addr v6, v15

    int-to-long v10, v8

    and-long v10, v10, v16

    or-long/2addr v6, v10

    aput-wide v6, v4, v5

    add-int/lit8 v5, v5, 0x1

    goto :goto_c2

    :cond_db
    iput v1, v0, Lq9/l;->g:I

    iput-object v2, v0, Lq9/l;->a:[I

    :cond_df
    :goto_df
    iget v1, v0, Lq9/l;->f:I

    add-int/2addr v1, v9

    iput v1, v0, Lq9/l;->f:I

    const/4 v1, 0x0

    return-object v1

    :cond_e6
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "Cannot contain more than Integer.MAX_VALUE elements!"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_ee
    move v11, v13

    goto/16 :goto_2e
.end method

.method public final remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            ")TV;"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation

    if-nez p1, :cond_4

    const/4 v0, 0x0

    goto :goto_8

    :cond_4
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_8
    invoke-static {v0}, La4/c;->p(I)I

    move-result v0

    invoke-virtual {p0, v0, p1}, Lq9/l;->m(ILjava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lq9/l;->h:I

    return v0
.end method

.method public final values()Ljava/util/Collection;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "TV;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/l;->k:Lq9/l$e;

    if-nez v0, :cond_b

    new-instance v0, Lq9/l$e;

    invoke-direct {v0, p0}, Lq9/l$e;-><init>(Lq9/l;)V

    iput-object v0, p0, Lq9/l;->k:Lq9/l$e;

    :cond_b
    return-object v0
.end method

###### Class q9.l.a (q9.l$a)
.class public final Lq9/l$a;
.super Ljava/util/AbstractSet;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "Ljava/util/Map$Entry<",
        "TK;TV;>;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lq9/l;


# direct methods
.method public constructor <init>(Lq9/l;)V
    .registers 2

    iput-object p1, p0, Lq9/l$a;->a:Lq9/l;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final clear()V
    .registers 2

    iget-object v0, p0, Lq9/l$a;->a:Lq9/l;

    invoke-virtual {v0}, Lq9/l;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 6
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-eqz v0, :cond_24

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lq9/l$a;->a:Lq9/l;

    invoke-virtual {v2, v0}, Lq9/l;->l(Ljava/lang/Object;)I

    move-result v0

    const/4 v3, -0x1

    if-eq v0, v3, :cond_24

    iget-object v2, v2, Lq9/l;->d:[Ljava/lang/Object;

    aget-object v0, v2, v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    return p1

    :cond_24
    return v1
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "Ljava/util/Map$Entry<",
            "TK;TV;>;>;"
        }
    .end annotation

    new-instance v0, Lq9/j;

    iget-object v1, p0, Lq9/l$a;->a:Lq9/l;

    invoke-direct {v0, v1}, Lq9/j;-><init>(Lq9/l;)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 5
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    instance-of v0, p1, Ljava/util/Map$Entry;

    if-eqz v0, :cond_26

    check-cast p1, Ljava/util/Map$Entry;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    iget-object v1, p0, Lq9/l$a;->a:Lq9/l;

    invoke-virtual {v1, v0}, Lq9/l;->l(Ljava/lang/Object;)I

    move-result v0

    const/4 v2, -0x1

    if-eq v0, v2, :cond_26

    iget-object v2, v1, Lq9/l;->d:[Ljava/lang/Object;

    aget-object v2, v2, v0

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v2, p1}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_26

    invoke-static {v1, v0}, Lq9/l;->a(Lq9/l;I)V

    const/4 p1, 0x1

    return p1

    :cond_26
    const/4 p1, 0x0

    return p1
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lq9/l$a;->a:Lq9/l;

    iget v0, v0, Lq9/l;->h:I

    return v0
.end method

###### Class q9.l.b (q9.l$b)
.class public abstract Lq9/l$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x401
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public final synthetic d:Lq9/l;


# direct methods
.method public constructor <init>(Lq9/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq9/l$b;->d:Lq9/l;

    iget v0, p1, Lq9/l;->f:I

    iput v0, p0, Lq9/l$b;->a:I

    invoke-virtual {p1}, Lq9/l;->isEmpty()Z

    move-result p1

    const/4 v0, -0x1

    if-eqz p1, :cond_12

    const/4 p1, -0x1

    goto :goto_13

    :cond_12
    const/4 p1, 0x0

    :goto_13
    iput p1, p0, Lq9/l$b;->b:I

    iput v0, p0, Lq9/l$b;->c:I

    return-void
.end method


# virtual methods
.method public abstract a(I)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TT;"
        }
    .end annotation
.end method

.method public final hasNext()Z
    .registers 2

    iget v0, p0, Lq9/l$b;->b:I

    if-ltz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lq9/l$b;->d:Lq9/l;

    iget v1, v0, Lq9/l;->f:I

    iget v2, p0, Lq9/l$b;->a:I

    if-ne v1, v2, :cond_29

    invoke-virtual {p0}, Lq9/l$b;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_23

    iget v1, p0, Lq9/l$b;->b:I

    iput v1, p0, Lq9/l$b;->c:I

    invoke-virtual {p0, v1}, Lq9/l$b;->a(I)Ljava/lang/Object;

    move-result-object v1

    iget v2, p0, Lq9/l$b;->b:I

    add-int/lit8 v2, v2, 0x1

    iget v0, v0, Lq9/l;->h:I

    if-ge v2, v0, :cond_1f

    goto :goto_20

    :cond_1f
    const/4 v2, -0x1

    :goto_20
    iput v2, p0, Lq9/l$b;->b:I

    return-object v1

    :cond_23
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0

    :cond_29
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 6

    iget-object v0, p0, Lq9/l$b;->d:Lq9/l;

    iget v1, v0, Lq9/l;->f:I

    iget v2, p0, Lq9/l$b;->a:I

    if-ne v1, v2, :cond_29

    iget v1, p0, Lq9/l$b;->c:I

    const/4 v3, 0x1

    if-ltz v1, :cond_f

    const/4 v4, 0x1

    goto :goto_10

    :cond_f
    const/4 v4, 0x0

    :goto_10
    if-eqz v4, :cond_21

    add-int/2addr v2, v3

    iput v2, p0, Lq9/l$b;->a:I

    invoke-static {v0, v1}, Lq9/l;->a(Lq9/l;I)V

    iget v0, p0, Lq9/l$b;->b:I

    sub-int/2addr v0, v3

    iput v0, p0, Lq9/l$b;->b:I

    const/4 v0, -0x1

    iput v0, p0, Lq9/l$b;->c:I

    return-void

    :cond_21
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "no calls to next() since the last call to remove()"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_29
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

###### Class q9.l.c (q9.l$c)
.class public final Lq9/l$c;
.super Ljava/util/AbstractSet;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractSet<",
        "TK;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lq9/l;


# direct methods
.method public constructor <init>(Lq9/l;)V
    .registers 2

    iput-object p1, p0, Lq9/l$c;->a:Lq9/l;

    invoke-direct {p0}, Ljava/util/AbstractSet;-><init>()V

    return-void
.end method


# virtual methods
.method public final clear()V
    .registers 2

    iget-object v0, p0, Lq9/l$c;->a:Lq9/l;

    invoke-virtual {v0}, Lq9/l;->clear()V

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    iget-object v0, p0, Lq9/l$c;->a:Lq9/l;

    invoke-virtual {v0, p1}, Lq9/l;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TK;>;"
        }
    .end annotation

    new-instance v0, Lq9/i;

    iget-object v1, p0, Lq9/l$c;->a:Lq9/l;

    invoke-direct {v0, v1}, Lq9/i;-><init>(Lq9/l;)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 4
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    iget-object v0, p0, Lq9/l$c;->a:Lq9/l;

    invoke-virtual {v0, p1}, Lq9/l;->l(Ljava/lang/Object;)I

    move-result p1

    const/4 v1, -0x1

    if-ne p1, v1, :cond_b

    const/4 p1, 0x0

    return p1

    :cond_b
    invoke-static {v0, p1}, Lq9/l;->a(Lq9/l;I)V

    const/4 p1, 0x1

    return p1
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lq9/l$c;->a:Lq9/l;

    iget v0, v0, Lq9/l;->h:I

    return v0
.end method

###### Class q9.l.d (q9.l$d)
.class public final Lq9/l$d;
.super Lq9/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "d"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lq9/f<",
        "TK;TV;>;"
    }
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TK;"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation
.end field

.field public b:I

.field public final synthetic c:Lq9/l;


# direct methods
.method public constructor <init>(Lq9/l;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq9/l$d;->c:Lq9/l;

    iget-object p1, p1, Lq9/l;->c:[Ljava/lang/Object;

    aget-object p1, p1, p2

    iput-object p1, p0, Lq9/l$d;->a:Ljava/lang/Object;

    iput p2, p0, Lq9/l$d;->b:I

    return-void
.end method


# virtual methods
.method public final getKey()Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TK;"
        }
    .end annotation

    iget-object v0, p0, Lq9/l$d;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final getValue()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TV;"
        }
    .end annotation

    invoke-virtual {p0}, Lq9/l$d;->k()V

    iget v0, p0, Lq9/l$d;->b:I

    const/4 v1, -0x1

    if-ne v0, v1, :cond_a

    const/4 v0, 0x0

    return-object v0

    :cond_a
    iget-object v1, p0, Lq9/l$d;->c:Lq9/l;

    iget-object v1, v1, Lq9/l;->d:[Ljava/lang/Object;

    aget-object v0, v1, v0

    return-object v0
.end method

.method public final k()V
    .registers 5

    iget v0, p0, Lq9/l$d;->b:I

    const/4 v1, -0x1

    iget-object v2, p0, Lq9/l$d;->a:Ljava/lang/Object;

    iget-object v3, p0, Lq9/l$d;->c:Lq9/l;

    if-eq v0, v1, :cond_19

    iget v1, v3, Lq9/l;->h:I

    if-ge v0, v1, :cond_19

    iget-object v1, v3, Lq9/l;->c:[Ljava/lang/Object;

    aget-object v0, v1, v0

    invoke-static {v2, v0}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_19

    :cond_18
    return-void

    :cond_19
    :goto_19
    sget v0, Lq9/l;->l:I

    invoke-virtual {v3, v2}, Lq9/l;->l(Ljava/lang/Object;)I

    move-result v0

    iput v0, p0, Lq9/l$d;->b:I

    return-void
.end method

.method public final setValue(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TV;)TV;"
        }
    .end annotation

    invoke-virtual {p0}, Lq9/l$d;->k()V

    iget v0, p0, Lq9/l$d;->b:I

    const/4 v1, -0x1

    iget-object v2, p0, Lq9/l$d;->c:Lq9/l;

    if-ne v0, v1, :cond_11

    iget-object v0, p0, Lq9/l$d;->a:Ljava/lang/Object;

    invoke-virtual {v2, v0, p1}, Lq9/l;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const/4 p1, 0x0

    return-object p1

    :cond_11
    iget-object v1, v2, Lq9/l;->d:[Ljava/lang/Object;

    aget-object v2, v1, v0

    aput-object p1, v1, v0

    return-object v2
.end method

###### Class q9.l.e (q9.l$e)
.class public final Lq9/l$e;
.super Ljava/util/AbstractCollection;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "e"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/util/AbstractCollection<",
        "TV;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lq9/l;


# direct methods
.method public constructor <init>(Lq9/l;)V
    .registers 2

    iput-object p1, p0, Lq9/l$e;->a:Lq9/l;

    invoke-direct {p0}, Ljava/util/AbstractCollection;-><init>()V

    return-void
.end method


# virtual methods
.method public final clear()V
    .registers 2

    iget-object v0, p0, Lq9/l$e;->a:Lq9/l;

    invoke-virtual {v0}, Lq9/l;->clear()V

    return-void
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TV;>;"
        }
    .end annotation

    new-instance v0, Lq9/k;

    iget-object v1, p0, Lq9/l$e;->a:Lq9/l;

    invoke-direct {v0, v1}, Lq9/k;-><init>(Lq9/l;)V

    return-object v0
.end method

.method public final size()I
    .registers 2

    iget-object v0, p0, Lq9/l$e;->a:Lq9/l;

    iget v0, v0, Lq9/l;->h:I

    return v0
.end method
