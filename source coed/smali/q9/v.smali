###### Class q9.v (q9.v)
.class public abstract Lq9/v;
.super Lq9/p;

# interfaces
.implements Ljava/util/Set;


# static fields
.field public static final synthetic c:I


# instance fields
.field public transient b:Lq9/r;
    .annotation build Lcom/google/j2objc/annotations/RetainedWith;
    .end annotation

    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lq9/p;-><init>()V

    return-void
.end method

.method public static G(I)I
    .registers 7

    const/4 v0, 0x2

    invoke-static {p0, v0}, Ljava/lang/Math;->max(II)I

    move-result p0

    const v0, 0x2ccccccc

    const/4 v1, 0x1

    if-ge p0, v0, :cond_23

    add-int/lit8 v0, p0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v0

    shl-int/2addr v0, v1

    :goto_12
    int-to-double v1, v0

    const-wide v3, 0x3fe6666666666666L    # 0.7

    mul-double v1, v1, v3

    int-to-double v3, p0

    cmpg-double v5, v1, v3

    if-gez v5, :cond_22

    shl-int/lit8 v0, v0, 0x1

    goto :goto_12

    :cond_22
    return v0

    :cond_23
    const/high16 v0, 0x40000000    # 2.0f

    if-ge p0, v0, :cond_28

    goto :goto_29

    :cond_28
    const/4 v1, 0x0

    :goto_29
    if-eqz v1, :cond_2c

    return v0

    :cond_2c
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string v0, "collection too large"

    invoke-direct {p0, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static varargs H(I[Ljava/lang/Object;)Lq9/v;
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(I[",
            "Ljava/lang/Object;",
            ")",
            "Lq9/v<",
            "TE;>;"
        }
    .end annotation

    if-eqz p0, :cond_7c

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p0, v1, :cond_74

    invoke-static {p0}, Lq9/v;->G(I)I

    move-result v2

    new-array v8, v2, [Ljava/lang/Object;

    add-int/lit8 v5, v2, -0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v6, 0x0

    :goto_11
    if-ge v3, p0, :cond_46

    aget-object v7, p1, v3

    if-eqz v7, :cond_3a

    invoke-virtual {v7}, Ljava/lang/Object;->hashCode()I

    move-result v9

    invoke-static {v9}, La4/c;->p(I)I

    move-result v10

    :goto_1f
    and-int v11, v10, v5

    aget-object v12, v8, v11

    if-nez v12, :cond_2e

    add-int/lit8 v10, v6, 0x1

    aput-object v7, p1, v6

    aput-object v7, v8, v11

    add-int/2addr v4, v9

    move v6, v10

    goto :goto_34

    :cond_2e
    invoke-virtual {v12, v7}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_37

    :goto_34
    add-int/lit8 v3, v3, 0x1

    goto :goto_11

    :cond_37
    add-int/lit8 v10, v10, 0x1

    goto :goto_1f

    :cond_3a
    new-instance p0, Ljava/lang/NullPointerException;

    const-string p1, "at index "

    invoke-static {v3, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/lang/NullPointerException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_46
    const/4 v3, 0x0

    invoke-static {p1, v6, p0, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    if-ne v6, v1, :cond_54

    aget-object p0, p1, v0

    new-instance p1, Lq9/t0;

    invoke-direct {p1, p0, v4}, Lq9/t0;-><init>(Ljava/lang/Object;I)V

    return-object p1

    :cond_54
    invoke-static {v6}, Lq9/v;->G(I)I

    move-result p0

    div-int/lit8 v2, v2, 0x2

    if-ge p0, v2, :cond_61

    invoke-static {v6, p1}, Lq9/v;->H(I[Ljava/lang/Object;)Lq9/v;

    move-result-object p0

    return-object p0

    :cond_61
    array-length p0, p1

    shr-int/lit8 v0, p0, 0x1

    shr-int/lit8 p0, p0, 0x2

    add-int/2addr v0, p0

    if-ge v6, v0, :cond_6d

    invoke-static {p1, v6}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object p1

    :cond_6d
    move-object v7, p1

    new-instance v3, Lq9/n0;

    invoke-direct/range {v3 .. v8}, Lq9/n0;-><init>(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object v3

    :cond_74
    aget-object p0, p1, v0

    new-instance p1, Lq9/t0;

    invoke-direct {p1, p0}, Lq9/t0;-><init>(Ljava/lang/Object;)V

    return-object p1

    :cond_7c
    sget-object p0, Lq9/n0;->i:Lq9/n0;

    return-object p0
.end method


# virtual methods
.method public K()Lq9/r;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    sget-object v0, Lq9/p;->a:[Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lq9/p;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    sget-object v1, Lq9/r;->b:Lq9/r$b;

    array-length v1, v0

    invoke-static {v1, v0}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    return-object v0
.end method

.method public O()Z
    .registers 2

    instance-of v0, p0, Lq9/n0;

    return v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    if-ne p1, p0, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    instance-of v0, p1, Lq9/v;

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lq9/v;->O()Z

    move-result v0

    if-eqz v0, :cond_23

    move-object v0, p1

    check-cast v0, Lq9/v;

    invoke-virtual {v0}, Lq9/v;->O()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-virtual {p0}, Lq9/v;->hashCode()I

    move-result v0

    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    if-eq v0, v1, :cond_23

    const/4 p1, 0x0

    return p1

    :cond_23
    if-ne p0, p1, :cond_26

    goto :goto_3c

    :cond_26
    instance-of v0, p1, Ljava/util/Set;

    if-eqz v0, :cond_3e

    check-cast p1, Ljava/util/Set;

    :try_start_2c
    invoke-interface {p0}, Ljava/util/Set;->size()I

    move-result v0

    invoke-interface {p1}, Ljava/util/Set;->size()I

    move-result v1

    if-ne v0, v1, :cond_3e

    invoke-interface {p0, p1}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result p1
    :try_end_3a
    .catch Ljava/lang/NullPointerException; {:try_start_2c .. :try_end_3a} :catch_3e
    .catch Ljava/lang/ClassCastException; {:try_start_2c .. :try_end_3a} :catch_3e

    if-eqz p1, :cond_3e

    :goto_3c
    const/4 p1, 0x1

    goto :goto_3f

    :catch_3e
    :cond_3e
    const/4 p1, 0x0

    :goto_3f
    return p1
.end method

.method public hashCode()I
    .registers 2

    invoke-static {p0}, Lq9/s0;->a(Ljava/util/Set;)I

    move-result v0

    return v0
.end method

.method public u()Lq9/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/v;->b:Lq9/r;

    if-nez v0, :cond_a

    invoke-virtual {p0}, Lq9/v;->K()Lq9/r;

    move-result-object v0

    iput-object v0, p0, Lq9/v;->b:Lq9/r;

    :cond_a
    return-object v0
.end method
