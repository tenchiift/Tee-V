###### Class v.b (v.b)
.class public final Lv/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Collection;
.implements Ljava/util/Set;
.implements Lqc/b;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Collection<",
        "TE;>;",
        "Ljava/util/Set<",
        "TE;>;",
        "Lqc/b;"
    }
.end annotation


# instance fields
.field public a:[I

.field public b:[Ljava/lang/Object;

.field public c:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lw/a;->a:[I

    iput-object v0, p0, Lv/b;->a:[I

    sget-object v0, Lw/a;->b:[Ljava/lang/Object;

    iput-object v0, p0, Lv/b;->b:[Ljava/lang/Object;

    if-lez p1, :cond_15

    new-array v0, p1, [I

    iput-object v0, p0, Lv/b;->a:[I

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lv/b;->b:[Ljava/lang/Object;

    :cond_15
    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget v0, p0, Lv/b;->c:I

    iget-object v1, p0, Lv/b;->b:[Ljava/lang/Object;

    aget-object v2, v1, p1

    const/4 v3, 0x1

    if-gt v0, v3, :cond_d

    invoke-virtual {p0}, Lv/b;->clear()V

    return-object v2

    :cond_d
    add-int/lit8 v3, v0, -0x1

    iget-object v4, p0, Lv/b;->a:[I

    array-length v5, v4

    const/16 v6, 0x8

    if-le v5, v6, :cond_44

    array-length v5, v4

    div-int/lit8 v5, v5, 0x3

    if-ge v0, v5, :cond_44

    if-le v0, v6, :cond_21

    shr-int/lit8 v5, v0, 0x1

    add-int v6, v0, v5

    :cond_21
    new-array v5, v6, [I

    iput-object v5, p0, Lv/b;->a:[I

    new-array v6, v6, [Ljava/lang/Object;

    iput-object v6, p0, Lv/b;->b:[Ljava/lang/Object;

    if-lez p1, :cond_35

    const/4 v6, 0x0

    invoke-static {v4, v6, v5, v6, p1}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v5, p0, Lv/b;->b:[Ljava/lang/Object;

    const/4 v7, 0x6

    invoke-static {v6, p1, v7, v1, v5}, La8/d;->d(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_35
    if-ge p1, v3, :cond_55

    iget-object v5, p0, Lv/b;->a:[I

    add-int/lit8 v6, p1, 0x1

    invoke-static {p1, v6, v0, v4, v5}, La8/d;->a(III[I[I)V

    iget-object v4, p0, Lv/b;->b:[Ljava/lang/Object;

    invoke-static {p1, v6, v0, v1, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_55

    :cond_44
    if-ge p1, v3, :cond_50

    add-int/lit8 v1, p1, 0x1

    invoke-static {p1, v1, v0, v4, v4}, La8/d;->a(III[I[I)V

    iget-object v4, p0, Lv/b;->b:[Ljava/lang/Object;

    invoke-static {p1, v1, v0, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_50
    iget-object p1, p0, Lv/b;->b:[Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object v1, p1, v3

    :cond_55
    :goto_55
    iget p1, p0, Lv/b;->c:I

    if-ne v0, p1, :cond_5c

    iput v3, p0, Lv/b;->c:I

    return-object v2

    :cond_5c
    new-instance p1, Ljava/util/ConcurrentModificationException;

    invoke-direct {p1}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p1
.end method

.method public final add(Ljava/lang/Object;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    iget v0, p0, Lv/b;->c:I

    const/4 v1, 0x0

    if-nez p1, :cond_c

    const/4 v2, 0x0

    invoke-static {p0, v2, v1}, Lag/w;->e(Lv/b;Ljava/lang/Object;I)I

    move-result v2

    const/4 v3, 0x0

    goto :goto_17

    :cond_c
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v2

    invoke-static {p0, p1, v2}, Lag/w;->e(Lv/b;Ljava/lang/Object;I)I

    move-result v3

    move v8, v3

    move v3, v2

    move v2, v8

    :goto_17
    if-ltz v2, :cond_1a

    return v1

    :cond_1a
    not-int v2, v2

    iget-object v4, p0, Lv/b;->a:[I

    array-length v5, v4

    if-lt v0, v5, :cond_51

    const/16 v5, 0x8

    if-lt v0, v5, :cond_28

    shr-int/lit8 v5, v0, 0x1

    add-int/2addr v5, v0

    goto :goto_2d

    :cond_28
    const/4 v6, 0x4

    if-lt v0, v6, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v5, 0x4

    :goto_2d
    iget-object v6, p0, Lv/b;->b:[Ljava/lang/Object;

    new-array v7, v5, [I

    iput-object v7, p0, Lv/b;->a:[I

    new-array v5, v5, [Ljava/lang/Object;

    iput-object v5, p0, Lv/b;->b:[Ljava/lang/Object;

    iget v5, p0, Lv/b;->c:I

    if-ne v0, v5, :cond_4b

    array-length v5, v7

    if-nez v5, :cond_3f

    goto :goto_51

    :cond_3f
    array-length v5, v4

    invoke-static {v4, v1, v7, v1, v5}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v4, p0, Lv/b;->b:[Ljava/lang/Object;

    array-length v5, v6

    const/4 v7, 0x6

    invoke-static {v1, v5, v7, v6, v4}, La8/d;->d(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_51

    :cond_4b
    new-instance p1, Ljava/util/ConcurrentModificationException;

    invoke-direct {p1}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p1

    :cond_51
    :goto_51
    if-ge v2, v0, :cond_5f

    iget-object v1, p0, Lv/b;->a:[I

    add-int/lit8 v4, v2, 0x1

    invoke-static {v4, v2, v0, v1, v1}, La8/d;->a(III[I[I)V

    iget-object v1, p0, Lv/b;->b:[Ljava/lang/Object;

    invoke-static {v4, v2, v0, v1, v1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_5f
    iget v1, p0, Lv/b;->c:I

    if-ne v0, v1, :cond_73

    iget-object v0, p0, Lv/b;->a:[I

    array-length v4, v0

    if-ge v2, v4, :cond_73

    aput v3, v0, v2

    iget-object v0, p0, Lv/b;->b:[Ljava/lang/Object;

    aput-object p1, v0, v2

    const/4 p1, 0x1

    add-int/2addr v1, p1

    iput v1, p0, Lv/b;->c:I

    return p1

    :cond_73
    new-instance p1, Ljava/util/ConcurrentModificationException;

    invoke-direct {p1}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    iget v0, p0, Lv/b;->c:I

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    add-int/2addr v1, v0

    iget v0, p0, Lv/b;->c:I

    iget-object v2, p0, Lv/b;->a:[I

    array-length v3, v2

    const/4 v4, 0x0

    if-ge v3, v1, :cond_26

    iget-object v3, p0, Lv/b;->b:[Ljava/lang/Object;

    new-array v5, v1, [I

    iput-object v5, p0, Lv/b;->a:[I

    new-array v1, v1, [Ljava/lang/Object;

    iput-object v1, p0, Lv/b;->b:[Ljava/lang/Object;

    if-lez v0, :cond_26

    invoke-static {v2, v4, v5, v4, v0}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    iget-object v1, p0, Lv/b;->b:[Ljava/lang/Object;

    iget v2, p0, Lv/b;->c:I

    const/4 v5, 0x6

    invoke-static {v4, v2, v5, v3, v1}, La8/d;->d(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_26
    iget v1, p0, Lv/b;->c:I

    if-ne v1, v0, :cond_3f

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_3e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lv/b;->add(Ljava/lang/Object;)Z

    move-result v0

    or-int/2addr v4, v0

    goto :goto_2e

    :cond_3e
    return v4

    :cond_3f
    new-instance p1, Ljava/util/ConcurrentModificationException;

    invoke-direct {p1}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw p1
.end method

.method public final clear()V
    .registers 2

    iget v0, p0, Lv/b;->c:I

    if-eqz v0, :cond_f

    sget-object v0, Lw/a;->a:[I

    iput-object v0, p0, Lv/b;->a:[I

    sget-object v0, Lw/a;->b:[Ljava/lang/Object;

    iput-object v0, p0, Lv/b;->b:[Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Lv/b;->c:I

    :cond_f
    iget v0, p0, Lv/b;->c:I

    if-nez v0, :cond_14

    return-void

    :cond_14
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_9

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lag/w;->e(Lv/b;Ljava/lang/Object;I)I

    move-result p1

    goto :goto_11

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {p0, p1, v1}, Lag/w;->e(Lv/b;Ljava/lang/Object;I)I

    move-result p1

    :goto_11
    if-ltz p1, :cond_15

    const/4 p1, 0x1

    return p1

    :cond_15
    return v0
.end method

.method public final containsAll(Ljava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_4
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_16

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {p0, v0}, Lv/b;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_4

    const/4 p1, 0x0

    return p1

    :cond_16
    const/4 p1, 0x1

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Ljava/util/Set;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    iget v1, p0, Lv/b;->c:I

    move-object v3, p1

    check-cast v3, Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    if-eq v1, v3, :cond_15

    return v2

    :cond_15
    :try_start_15
    iget v1, p0, Lv/b;->c:I

    const/4 v3, 0x0

    :goto_18
    if-ge v3, v1, :cond_2b

    iget-object v4, p0, Lv/b;->b:[Ljava/lang/Object;

    aget-object v4, v4, v3

    move-object v5, p1

    check-cast v5, Ljava/util/Set;

    invoke-interface {v5, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4
    :try_end_25
    .catch Ljava/lang/NullPointerException; {:try_start_15 .. :try_end_25} :catch_2c
    .catch Ljava/lang/ClassCastException; {:try_start_15 .. :try_end_25} :catch_2c

    if-nez v4, :cond_28

    return v2

    :cond_28
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_2b
    return v0

    :catch_2c
    :cond_2c
    return v2
.end method

.method public final hashCode()I
    .registers 6

    iget-object v0, p0, Lv/b;->a:[I

    iget v1, p0, Lv/b;->c:I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    if-ge v2, v1, :cond_e

    aget v4, v0, v2

    add-int/2addr v3, v4

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_e
    return v3
.end method

.method public final isEmpty()Z
    .registers 2

    iget v0, p0, Lv/b;->c:I

    if-gtz v0, :cond_6

    const/4 v0, 0x1

    return v0

    :cond_6
    const/4 v0, 0x0

    return v0
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Iterator<",
            "TE;>;"
        }
    .end annotation

    new-instance v0, Lv/b$a;

    invoke-direct {v0, p0}, Lv/b$a;-><init>(Lv/b;)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x0

    if-nez p1, :cond_9

    const/4 p1, 0x0

    invoke-static {p0, p1, v0}, Lag/w;->e(Lv/b;Ljava/lang/Object;I)I

    move-result p1

    goto :goto_11

    :cond_9
    invoke-virtual {p1}, Ljava/lang/Object;->hashCode()I

    move-result v1

    invoke-static {p0, p1, v1}, Lag/w;->e(Lv/b;Ljava/lang/Object;I)I

    move-result p1

    :goto_11
    if-ltz p1, :cond_18

    invoke-virtual {p0, p1}, Lv/b;->a(I)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1

    :cond_18
    return v0
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x0

    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_15

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {p0, v1}, Lv/b;->remove(Ljava/lang/Object;)Z

    move-result v1

    or-int/2addr v0, v1

    goto :goto_5

    :cond_15
    return v0
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+",
            "Ljava/lang/Object;",
            ">;)Z"
        }
    .end annotation

    iget v0, p0, Lv/b;->c:I

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    const/4 v2, 0x0

    :goto_5
    const/4 v3, -0x1

    if-ge v3, v0, :cond_1c

    move-object v3, p1

    check-cast v3, Ljava/lang/Iterable;

    iget-object v4, p0, Lv/b;->b:[Ljava/lang/Object;

    aget-object v4, v4, v0

    invoke-static {v3, v4}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_19

    invoke-virtual {p0, v0}, Lv/b;->a(I)Ljava/lang/Object;

    const/4 v2, 0x1

    :cond_19
    add-int/lit8 v0, v0, -0x1

    goto :goto_5

    :cond_1c
    return v2
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lv/b;->c:I

    return v0
.end method

.method public final toArray()[Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lv/b;->b:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lv/b;->c:I

    invoke-static {v0, v1, v2}, La8/d;->g([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    iget v0, p0, Lv/b;->c:I

    array-length v1, p1

    if-ge v1, v0, :cond_14

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, v0}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    goto :goto_1a

    :cond_14
    array-length v1, p1

    if-le v1, v0, :cond_1a

    const/4 v1, 0x0

    aput-object v1, p1, v0

    :cond_1a
    :goto_1a
    iget-object v0, p0, Lv/b;->b:[Ljava/lang/Object;

    iget v1, p0, Lv/b;->c:I

    const/4 v2, 0x0

    invoke-static {v2, v2, v1, v0, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    invoke-virtual {p0}, Lv/b;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    const-string v0, "{}"

    return-object v0

    :cond_9
    iget v0, p0, Lv/b;->c:I

    mul-int/lit8 v0, v0, 0xe

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(I)V

    const/16 v0, 0x7b

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    iget v0, p0, Lv/b;->c:I

    const/4 v2, 0x0

    :goto_1a
    if-ge v2, v0, :cond_35

    if-lez v2, :cond_23

    const-string v3, ", "

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_23
    iget-object v3, p0, Lv/b;->b:[Ljava/lang/Object;

    aget-object v3, v3, v2

    if-eq v3, p0, :cond_2d

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    goto :goto_32

    :cond_2d
    const-string v3, "(this Set)"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_32
    add-int/lit8 v2, v2, 0x1

    goto :goto_1a

    :cond_35
    const/16 v0, 0x7d

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class v.b.a (v.b$a)
.class public final Lv/b$a;
.super Lv/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lv/c<",
        "TE;>;"
    }
.end annotation


# instance fields
.field public final synthetic d:Lv/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/b<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lv/b;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    iput-object p1, p0, Lv/b$a;->d:Lv/b;

    iget p1, p1, Lv/b;->c:I

    invoke-direct {p0, p1}, Lv/c;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final a(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget-object v0, p0, Lv/b$a;->d:Lv/b;

    iget-object v0, v0, Lv/b;->b:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final b(I)V
    .registers 3

    iget-object v0, p0, Lv/b$a;->d:Lv/b;

    invoke-virtual {v0, p1}, Lv/b;->a(I)Ljava/lang/Object;

    return-void
.end method
