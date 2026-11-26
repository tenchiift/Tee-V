###### Class ec.b (ec.b)
.class public final Lec/b;
.super Ldc/f;

# interfaces
.implements Ljava/util/RandomAccess;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ldc/f<",
        "TE;>;",
        "Ljava/util/RandomAccess;",
        "Ljava/io/Serializable;"
    }
.end annotation


# static fields
.field public static final d:Lec/b;


# instance fields
.field public a:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TE;"
        }
    .end annotation
.end field

.field public b:I

.field public c:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lec/b;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lec/b;-><init>(I)V

    const/4 v1, 0x1

    iput-boolean v1, v0, Lec/b;->c:Z

    sput-object v0, Lec/b;->d:Lec/b;

    return-void
.end method

.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    if-ltz p1, :cond_a

    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Lec/b;->a:[Ljava/lang/Object;

    return-void

    :cond_a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "capacity must be non-negative."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static final synthetic x(Lec/b;)I
    .registers 1

    iget p0, p0, Ljava/util/AbstractList;->modCount:I

    return p0
.end method


# virtual methods
.method public final A()V
    .registers 2

    iget-boolean v0, p0, Lec/b;->c:Z

    if-nez v0, :cond_5

    return-void

    :cond_5
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final B(II)V
    .registers 6

    iget v0, p0, Lec/b;->b:I

    add-int/2addr v0, p2

    if-ltz v0, :cond_2b

    iget-object v1, p0, Lec/b;->a:[Ljava/lang/Object;

    array-length v2, v1

    if-le v0, v2, :cond_1c

    sget-object v2, Ldc/d;->Companion:Ldc/d$a;

    array-length v1, v1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v0}, Ldc/d$a;->d(II)I

    move-result v0

    iget-object v1, p0, Lec/b;->a:[Ljava/lang/Object;

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    :cond_1c
    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/b;->b:I

    add-int v2, p1, p2

    invoke-static {v2, p1, v1, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget p1, p0, Lec/b;->b:I

    add-int/2addr p1, p2

    iput p1, p0, Lec/b;->b:I

    return-void

    :cond_2b
    new-instance p1, Ljava/lang/OutOfMemoryError;

    invoke-direct {p1}, Ljava/lang/OutOfMemoryError;-><init>()V

    throw p1
.end method

.method public final C(I)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    aget-object v1, v0, p1

    add-int/lit8 v2, p1, 0x1

    iget v3, p0, Lec/b;->b:I

    invoke-static {p1, v2, v3, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object p1, p0, Lec/b;->a:[Ljava/lang/Object;

    iget v0, p0, Lec/b;->b:I

    add-int/lit8 v2, v0, -0x1

    const/4 v3, 0x0

    aput-object v3, p1, v2

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lec/b;->b:I

    return-object v1
.end method

.method public final D(II)V
    .registers 6

    if-lez p2, :cond_8

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    :cond_8
    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    add-int v1, p1, p2

    iget v2, p0, Lec/b;->b:I

    invoke-static {p1, v1, v2, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object p1, p0, Lec/b;->a:[Ljava/lang/Object;

    iget v0, p0, Lec/b;->b:I

    sub-int v1, v0, p2

    invoke-static {p1, v1, v0}, Lag/h0;->y([Ljava/lang/Object;II)V

    iget p1, p0, Lec/b;->b:I

    sub-int/2addr p1, p2

    iput p1, p0, Lec/b;->b:I

    return-void
.end method

.method public final E(IILjava/util/Collection;Z)I
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/Collection<",
            "+TE;>;Z)I"
        }
    .end annotation

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    if-ge v0, p2, :cond_20

    iget-object v2, p0, Lec/b;->a:[Ljava/lang/Object;

    add-int v3, p1, v0

    aget-object v2, v2, v3

    invoke-interface {p3, v2}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-ne v2, p4, :cond_1d

    iget-object v2, p0, Lec/b;->a:[Ljava/lang/Object;

    add-int/lit8 v4, v1, 0x1

    add-int/2addr v1, p1

    add-int/lit8 v0, v0, 0x1

    aget-object v3, v2, v3

    aput-object v3, v2, v1

    move v1, v4

    goto :goto_2

    :cond_1d
    add-int/lit8 v0, v0, 0x1

    goto :goto_2

    :cond_20
    sub-int p3, p2, v1

    iget-object p4, p0, Lec/b;->a:[Ljava/lang/Object;

    add-int/2addr p2, p1

    iget v0, p0, Lec/b;->b:I

    add-int/2addr p1, v1

    invoke-static {p1, p2, v0, p4, p4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object p1, p0, Lec/b;->a:[Ljava/lang/Object;

    iget p2, p0, Lec/b;->b:I

    sub-int p4, p2, p3

    invoke-static {p1, p4, p2}, Lag/h0;->y([Ljava/lang/Object;II)V

    if-lez p3, :cond_3c

    iget p1, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    :cond_3c
    iget p1, p0, Lec/b;->b:I

    sub-int/2addr p1, p3

    iput p1, p0, Lec/b;->b:I

    return p3
.end method

.method public final add(ILjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    invoke-virtual {p0, p1, v1}, Lec/b;->B(II)V

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    aput-object p2, v0, p1

    return-void
.end method

.method public final add(Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    iget v0, p0, Lec/b;->b:I

    iget v1, p0, Ljava/util/AbstractList;->modCount:I

    const/4 v2, 0x1

    add-int/2addr v1, v2

    iput v1, p0, Ljava/util/AbstractList;->modCount:I

    invoke-virtual {p0, v0, v2}, Lec/b;->B(II)V

    iget-object v1, p0, Lec/b;->a:[Ljava/lang/Object;

    aput-object p1, v1, v0

    return v2
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    invoke-virtual {p0, p1, p2, v0}, Lec/b;->y(ILjava/util/Collection;I)V

    if-lez v0, :cond_18

    const/4 p1, 0x1

    return p1

    :cond_18
    const/4 p1, 0x0

    return p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {p0, v1, p1, v0}, Lec/b;->y(ILjava/util/Collection;I)V

    if-lez v0, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public final clear()V
    .registers 3

    invoke-virtual {p0}, Lec/b;->A()V

    const/4 v0, 0x0

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {p0, v0, v1}, Lec/b;->D(II)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    if-eq p1, p0, :cond_28

    instance-of v0, p1, Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_27

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    iget v2, p0, Lec/b;->b:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_14

    goto :goto_27

    :cond_14
    const/4 v3, 0x0

    :goto_15
    if-ge v3, v2, :cond_28

    aget-object v4, v0, v3

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_24

    goto :goto_27

    :cond_24
    add-int/lit8 v3, v3, 0x1

    goto :goto_15

    :cond_27
    :goto_27
    return v1

    :cond_28
    const/4 p1, 0x1

    return p1
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final hashCode()I
    .registers 7

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/b;->b:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_7
    if-ge v4, v1, :cond_19

    aget-object v5, v0, v4

    mul-int/lit8 v2, v2, 0x1f

    if-eqz v5, :cond_14

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    goto :goto_15

    :cond_14
    const/4 v5, 0x0

    :goto_15
    add-int/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_7

    :cond_19
    return v2
.end method

.method public final indexOf(Ljava/lang/Object;)I
    .registers 4

    const/4 v0, 0x0

    :goto_1
    iget v1, p0, Lec/b;->b:I

    if-ge v0, v1, :cond_13

    iget-object v1, p0, Lec/b;->a:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_10

    return v0

    :cond_10
    add-int/lit8 v0, v0, 0x1

    goto :goto_1

    :cond_13
    const/4 p1, -0x1

    return p1
.end method

.method public final isEmpty()Z
    .registers 2

    iget v0, p0, Lec/b;->b:I

    if-nez v0, :cond_6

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

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lec/b;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public final lastIndexOf(Ljava/lang/Object;)I
    .registers 4

    iget v0, p0, Lec/b;->b:I

    add-int/lit8 v0, v0, -0x1

    :goto_4
    if-ltz v0, :cond_14

    iget-object v1, p0, Lec/b;->a:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_11

    return v0

    :cond_11
    add-int/lit8 v0, v0, -0x1

    goto :goto_4

    :cond_14
    const/4 p1, -0x1

    return p1
.end method

.method public final listIterator()Ljava/util/ListIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lec/b;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public final listIterator(I)Ljava/util/ListIterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "TE;>;"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    new-instance v0, Lec/b$b;

    invoke-direct {v0, p0, p1}, Lec/b$b;-><init>(Lec/b;I)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 2

    invoke-virtual {p0}, Lec/b;->A()V

    invoke-virtual {p0, p1}, Lec/b;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_c

    invoke-virtual {p0, p1}, Lec/b;->w(I)Ljava/lang/Object;

    :cond_c
    if-ltz p1, :cond_10

    const/4 p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    iget v0, p0, Lec/b;->b:I

    const/4 v1, 0x0

    invoke-virtual {p0, v1, v0, p1, v1}, Lec/b;->E(IILjava/util/Collection;Z)I

    move-result p1

    if-lez p1, :cond_e

    const/4 p1, 0x1

    return p1

    :cond_e
    return v1
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    iget v0, p0, Lec/b;->b:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, p1, v2}, Lec/b;->E(IILjava/util/Collection;Z)I

    move-result p1

    if-lez p1, :cond_e

    return v2

    :cond_e
    return v1
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    aget-object v1, v0, p1

    aput-object p2, v0, p1

    return-object v1
.end method

.method public final subList(II)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2, v1}, Ldc/d$a;->c(III)V

    new-instance v2, Lec/b$a;

    iget-object v3, p0, Lec/b;->a:[Ljava/lang/Object;

    sub-int v5, p2, p1

    const/4 v6, 0x0

    move-object v7, p0

    move v4, p1

    invoke-direct/range {v2 .. v7}, Lec/b$a;-><init>([Ljava/lang/Object;IILec/b$a;Lec/b;)V

    return-object v2
.end method

.method public final toArray()[Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lec/b;->b:I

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

    array-length v0, p1

    iget v1, p0, Lec/b;->b:I

    const/4 v2, 0x0

    if-ge v0, v1, :cond_11

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {v0, v2, v1, p1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_11
    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    invoke-static {v2, v2, v1, v0, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget v0, p0, Lec/b;->b:I

    array-length v1, p1

    if-ge v0, v1, :cond_1e

    const/4 v1, 0x0

    aput-object v1, p1, v0

    :cond_1e
    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    const/4 v1, 0x0

    iget v2, p0, Lec/b;->b:I

    invoke-static {v0, v1, v2, p0}, Lag/h0;->g([Ljava/lang/Object;IILdc/f;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v()I
    .registers 2

    iget v0, p0, Lec/b;->b:I

    return v0
.end method

.method public final w(I)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b;->b:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    invoke-virtual {p0, p1}, Lec/b;->C(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final y(ILjava/util/Collection;I)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;I)V"
        }
    .end annotation

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    invoke-virtual {p0, p1, p3}, Lec/b;->B(II)V

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    const/4 v0, 0x0

    :goto_e
    if-ge v0, p3, :cond_1d

    iget-object v1, p0, Lec/b;->a:[Ljava/lang/Object;

    add-int v2, p1, v0

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v1, v2

    add-int/lit8 v0, v0, 0x1

    goto :goto_e

    :cond_1d
    return-void
.end method

.method public final z(ILjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    invoke-virtual {p0, p1, v1}, Lec/b;->B(II)V

    iget-object v0, p0, Lec/b;->a:[Ljava/lang/Object;

    aput-object p2, v0, p1

    return-void
.end method

###### Class ec.b.a (ec.b$a)
.class public final Lec/b$a;
.super Ldc/f;

# interfaces
.implements Ljava/util/RandomAccess;
.implements Ljava/io/Serializable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lec/b$a$a;
    }
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ldc/f<",
        "TE;>;",
        "Ljava/util/RandomAccess;",
        "Ljava/io/Serializable;"
    }
.end annotation


# instance fields
.field public a:[Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "[TE;"
        }
    .end annotation
.end field

.field public final b:I

.field public c:I

.field public final d:Lec/b$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/b$a<",
            "TE;>;"
        }
    .end annotation
.end field

.field public final e:Lec/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/b<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>([Ljava/lang/Object;IILec/b$a;Lec/b;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "([TE;II",
            "Lec/b$a<",
            "TE;>;",
            "Lec/b<",
            "TE;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    iput-object p1, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iput p2, p0, Lec/b$a;->b:I

    iput p3, p0, Lec/b$a;->c:I

    iput-object p4, p0, Lec/b$a;->d:Lec/b$a;

    iput-object p5, p0, Lec/b$a;->e:Lec/b;

    invoke-static {p5}, Lec/b;->x(Lec/b;)I

    move-result p1

    iput p1, p0, Ljava/util/AbstractList;->modCount:I

    return-void
.end method

.method public static final synthetic x(Lec/b$a;)I
    .registers 1

    iget p0, p0, Ljava/util/AbstractList;->modCount:I

    return p0
.end method


# virtual methods
.method public final A()V
    .registers 3

    iget-object v0, p0, Lec/b$a;->e:Lec/b;

    invoke-static {v0}, Lec/b;->x(Lec/b;)I

    move-result v0

    iget v1, p0, Ljava/util/AbstractList;->modCount:I

    if-ne v0, v1, :cond_b

    return-void

    :cond_b
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final C()V
    .registers 2

    iget-object v0, p0, Lec/b$a;->e:Lec/b;

    iget-boolean v0, v0, Lec/b;->c:Z

    if-nez v0, :cond_7

    return-void

    :cond_7
    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

.method public final D(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    iget-object v0, p0, Lec/b$a;->d:Lec/b$a;

    if-eqz v0, :cond_f

    invoke-virtual {v0, p1}, Lec/b$a;->D(I)Ljava/lang/Object;

    move-result-object p1

    goto :goto_17

    :cond_f
    sget-object v0, Lec/b;->d:Lec/b;

    iget-object v0, p0, Lec/b$a;->e:Lec/b;

    invoke-virtual {v0, p1}, Lec/b;->C(I)Ljava/lang/Object;

    move-result-object p1

    :goto_17
    iget v0, p0, Lec/b$a;->c:I

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lec/b$a;->c:I

    return-object p1
.end method

.method public final E(II)V
    .registers 4

    if-lez p2, :cond_8

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    :cond_8
    iget-object v0, p0, Lec/b$a;->d:Lec/b$a;

    if-eqz v0, :cond_10

    invoke-virtual {v0, p1, p2}, Lec/b$a;->E(II)V

    goto :goto_17

    :cond_10
    sget-object v0, Lec/b;->d:Lec/b;

    iget-object v0, p0, Lec/b$a;->e:Lec/b;

    invoke-virtual {v0, p1, p2}, Lec/b;->D(II)V

    :goto_17
    iget p1, p0, Lec/b$a;->c:I

    sub-int/2addr p1, p2

    iput p1, p0, Lec/b$a;->c:I

    return-void
.end method

.method public final F(IILjava/util/Collection;Z)I
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II",
            "Ljava/util/Collection<",
            "+TE;>;Z)I"
        }
    .end annotation

    iget-object v0, p0, Lec/b$a;->d:Lec/b$a;

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1, p2, p3, p4}, Lec/b$a;->F(IILjava/util/Collection;Z)I

    move-result p1

    goto :goto_11

    :cond_9
    sget-object v0, Lec/b;->d:Lec/b;

    iget-object v0, p0, Lec/b$a;->e:Lec/b;

    invoke-virtual {v0, p1, p2, p3, p4}, Lec/b;->E(IILjava/util/Collection;Z)I

    move-result p1

    :goto_11
    if-lez p1, :cond_19

    iget p2, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 p2, p2, 0x1

    iput p2, p0, Ljava/util/AbstractList;->modCount:I

    :cond_19
    iget p2, p0, Lec/b$a;->c:I

    sub-int/2addr p2, p1

    iput p2, p0, Lec/b$a;->c:I

    return p1
.end method

.method public final add(ILjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    iget v0, p0, Lec/b$a;->b:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0, p2}, Lec/b$a;->z(ILjava/lang/Object;)V

    return-void
.end method

.method public final add(Ljava/lang/Object;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget v0, p0, Lec/b$a;->b:I

    iget v1, p0, Lec/b$a;->c:I

    add-int/2addr v0, v1

    invoke-virtual {p0, v0, p1}, Lec/b$a;->z(ILjava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lec/b$a;->b:I

    add-int/2addr v1, p1

    invoke-virtual {p0, v1, p2, v0}, Lec/b$a;->y(ILjava/util/Collection;I)V

    if-lez v0, :cond_1e

    const/4 p1, 0x1

    return p1

    :cond_1e
    const/4 p1, 0x0

    return p1
.end method

.method public final addAll(Ljava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v0

    iget v1, p0, Lec/b$a;->b:I

    iget v2, p0, Lec/b$a;->c:I

    add-int/2addr v1, v2

    invoke-virtual {p0, v1, p1, v0}, Lec/b$a;->y(ILjava/util/Collection;I)V

    if-lez v0, :cond_16

    const/4 p1, 0x1

    return p1

    :cond_16
    const/4 p1, 0x0

    return p1
.end method

.method public final clear()V
    .registers 3

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget v0, p0, Lec/b$a;->b:I

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {p0, v0, v1}, Lec/b$a;->E(II)V

    return-void
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8

    invoke-virtual {p0}, Lec/b$a;->A()V

    if-eq p1, p0, :cond_2e

    instance-of v0, p1, Ljava/util/List;

    const/4 v1, 0x0

    if-eqz v0, :cond_2d

    check-cast p1, Ljava/util/List;

    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v2, p0, Lec/b$a;->c:I

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v2, v3, :cond_17

    goto :goto_2d

    :cond_17
    const/4 v3, 0x0

    :goto_18
    if-ge v3, v2, :cond_2e

    iget v4, p0, Lec/b$a;->b:I

    add-int/2addr v4, v3

    aget-object v4, v0, v4

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2a

    goto :goto_2d

    :cond_2a
    add-int/lit8 v3, v3, 0x1

    goto :goto_18

    :cond_2d
    :goto_2d
    return v1

    :cond_2e
    const/4 p1, 0x1

    return p1
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/b$a;->b:I

    add-int/2addr v1, p1

    aget-object p1, v0, v1

    return-object p1
.end method

.method public final hashCode()I
    .registers 7

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/b$a;->c:I

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v4, 0x0

    :goto_a
    if-ge v4, v1, :cond_1f

    iget v5, p0, Lec/b$a;->b:I

    add-int/2addr v5, v4

    aget-object v5, v0, v5

    mul-int/lit8 v2, v2, 0x1f

    if-eqz v5, :cond_1a

    invoke-virtual {v5}, Ljava/lang/Object;->hashCode()I

    move-result v5

    goto :goto_1b

    :cond_1a
    const/4 v5, 0x0

    :goto_1b
    add-int/2addr v2, v5

    add-int/lit8 v4, v4, 0x1

    goto :goto_a

    :cond_1f
    return v2
.end method

.method public final indexOf(Ljava/lang/Object;)I
    .registers 5

    invoke-virtual {p0}, Lec/b$a;->A()V

    const/4 v0, 0x0

    :goto_4
    iget v1, p0, Lec/b$a;->c:I

    if-ge v0, v1, :cond_19

    iget-object v1, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v2, p0, Lec/b$a;->b:I

    add-int/2addr v2, v0

    aget-object v1, v1, v2

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_16

    return v0

    :cond_16
    add-int/lit8 v0, v0, 0x1

    goto :goto_4

    :cond_19
    const/4 p1, -0x1

    return p1
.end method

.method public final isEmpty()Z
    .registers 2

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget v0, p0, Lec/b$a;->c:I

    if-nez v0, :cond_9

    const/4 v0, 0x1

    return v0

    :cond_9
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

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lec/b$a;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public final lastIndexOf(Ljava/lang/Object;)I
    .registers 5

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget v0, p0, Lec/b$a;->c:I

    add-int/lit8 v0, v0, -0x1

    :goto_7
    if-ltz v0, :cond_1a

    iget-object v1, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v2, p0, Lec/b$a;->b:I

    add-int/2addr v2, v0

    aget-object v1, v1, v2

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    return v0

    :cond_17
    add-int/lit8 v0, v0, -0x1

    goto :goto_7

    :cond_1a
    const/4 p1, -0x1

    return p1
.end method

.method public final listIterator()Ljava/util/ListIterator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/ListIterator<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lec/b$a;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v0

    return-object v0
.end method

.method public final listIterator(I)Ljava/util/ListIterator;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/ListIterator<",
            "TE;>;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    new-instance v0, Lec/b$a$a;

    invoke-direct {v0, p0, p1}, Lec/b$a$a;-><init>(Lec/b$a;I)V

    return-object v0
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 2

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    invoke-virtual {p0, p1}, Lec/b$a;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_f

    invoke-virtual {p0, p1}, Lec/b$a;->w(I)Ljava/lang/Object;

    :cond_f
    if-ltz p1, :cond_13

    const/4 p1, 0x1

    return p1

    :cond_13
    const/4 p1, 0x0

    return p1
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget v0, p0, Lec/b$a;->c:I

    iget v1, p0, Lec/b$a;->b:I

    const/4 v2, 0x0

    invoke-virtual {p0, v1, v0, p1, v2}, Lec/b$a;->F(IILjava/util/Collection;Z)I

    move-result p1

    if-lez p1, :cond_13

    const/4 p1, 0x1

    return p1

    :cond_13
    return v2
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget v0, p0, Lec/b$a;->c:I

    iget v1, p0, Lec/b$a;->b:I

    const/4 v2, 0x1

    invoke-virtual {p0, v1, v0, p1, v2}, Lec/b$a;->F(IILjava/util/Collection;Z)I

    move-result p1

    if-lez p1, :cond_12

    return v2

    :cond_12
    const/4 p1, 0x0

    return p1
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/b$a;->b:I

    add-int/2addr v1, p1

    aget-object p1, v0, v1

    aput-object p2, v0, v1

    return-object p1
.end method

.method public final subList(II)Ljava/util/List;
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Ljava/util/List<",
            "TE;>;"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2, v1}, Ldc/d$a;->c(III)V

    new-instance v2, Lec/b$a;

    iget-object v3, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v0, p0, Lec/b$a;->b:I

    add-int v4, v0, p1

    sub-int v5, p2, p1

    iget-object v7, p0, Lec/b$a;->e:Lec/b;

    move-object v6, p0

    invoke-direct/range {v2 .. v7}, Lec/b$a;-><init>([Ljava/lang/Object;IILec/b$a;Lec/b;)V

    return-object v2
.end method

.method public final toArray()[Ljava/lang/Object;
    .registers 4

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/b$a;->c:I

    iget v2, p0, Lec/b$a;->b:I

    add-int/2addr v1, v2

    invoke-static {v0, v2, v1}, La8/d;->g([Ljava/lang/Object;II)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->A()V

    array-length v0, p1

    iget v1, p0, Lec/b$a;->c:I

    iget v2, p0, Lec/b$a;->b:I

    if-ge v0, v1, :cond_16

    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    add-int/2addr v1, v2

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-static {v0, v2, v1, p1}, Ljava/util/Arrays;->copyOfRange([Ljava/lang/Object;IILjava/lang/Class;)[Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_16
    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    const/4 v3, 0x0

    add-int/2addr v1, v2

    invoke-static {v3, v2, v1, v0, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget v0, p0, Lec/b$a;->c:I

    array-length v1, p1

    if-ge v0, v1, :cond_25

    const/4 v1, 0x0

    aput-object v1, p1, v0

    :cond_25
    return-object p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 4

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget-object v0, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget v1, p0, Lec/b$a;->b:I

    iget v2, p0, Lec/b$a;->c:I

    invoke-static {v0, v1, v2, p0}, Lag/h0;->g([Ljava/lang/Object;IILdc/f;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final v()I
    .registers 2

    invoke-virtual {p0}, Lec/b$a;->A()V

    iget v0, p0, Lec/b$a;->c:I

    return v0
.end method

.method public final w(I)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a;->C()V

    invoke-virtual {p0}, Lec/b$a;->A()V

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Lec/b$a;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget v0, p0, Lec/b$a;->b:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Lec/b$a;->D(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final y(ILjava/util/Collection;I)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;I)V"
        }
    .end annotation

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    iget-object v0, p0, Lec/b$a;->e:Lec/b;

    iget-object v1, p0, Lec/b$a;->d:Lec/b$a;

    if-eqz v1, :cond_10

    invoke-virtual {v1, p1, p2, p3}, Lec/b$a;->y(ILjava/util/Collection;I)V

    goto :goto_15

    :cond_10
    sget-object v1, Lec/b;->d:Lec/b;

    invoke-virtual {v0, p1, p2, p3}, Lec/b;->y(ILjava/util/Collection;I)V

    :goto_15
    iget-object p1, v0, Lec/b;->a:[Ljava/lang/Object;

    iput-object p1, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget p1, p0, Lec/b$a;->c:I

    add-int/2addr p1, p3

    iput p1, p0, Lec/b$a;->c:I

    return-void
.end method

.method public final z(ILjava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    iget-object v0, p0, Lec/b$a;->e:Lec/b;

    iget-object v1, p0, Lec/b$a;->d:Lec/b$a;

    if-eqz v1, :cond_10

    invoke-virtual {v1, p1, p2}, Lec/b$a;->z(ILjava/lang/Object;)V

    goto :goto_15

    :cond_10
    sget-object v1, Lec/b;->d:Lec/b;

    invoke-virtual {v0, p1, p2}, Lec/b;->z(ILjava/lang/Object;)V

    :goto_15
    iget-object p1, v0, Lec/b;->a:[Ljava/lang/Object;

    iput-object p1, p0, Lec/b$a;->a:[Ljava/lang/Object;

    iget p1, p0, Lec/b$a;->c:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lec/b$a;->c:I

    return-void
.end method

###### Class ec.b.a.C0218a (ec.b$a$a)
.class public final Lec/b$a$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/ListIterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "TE;>;",
        "Lqc/a;"
    }
.end annotation


# instance fields
.field public final a:Lec/b$a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/b$a<",
            "TE;>;"
        }
    .end annotation
.end field

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>(Lec/b$a;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lec/b$a<",
            "TE;>;I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lec/b$a$a;->a:Lec/b$a;

    iput p2, p0, Lec/b$a$a;->b:I

    const/4 p2, -0x1

    iput p2, p0, Lec/b$a$a;->c:I

    invoke-static {p1}, Lec/b$a;->x(Lec/b$a;)I

    move-result p1

    iput p1, p0, Lec/b$a$a;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lec/b$a$a;->a:Lec/b$a;

    iget-object v0, v0, Lec/b$a;->e:Lec/b;

    invoke-static {v0}, Lec/b;->x(Lec/b;)I

    move-result v0

    iget v1, p0, Lec/b$a$a;->d:I

    if-ne v0, v1, :cond_d

    return-void

    :cond_d
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final add(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a$a;->a()V

    iget v0, p0, Lec/b$a$a;->b:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lec/b$a$a;->b:I

    iget-object v1, p0, Lec/b$a$a;->a:Lec/b$a;

    invoke-virtual {v1, v0, p1}, Lec/b$a;->add(ILjava/lang/Object;)V

    const/4 p1, -0x1

    iput p1, p0, Lec/b$a$a;->c:I

    invoke-static {v1}, Lec/b$a;->x(Lec/b$a;)I

    move-result p1

    iput p1, p0, Lec/b$a$a;->d:I

    return-void
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lec/b$a$a;->b:I

    iget-object v1, p0, Lec/b$a$a;->a:Lec/b$a;

    iget v1, v1, Lec/b$a;->c:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final hasPrevious()Z
    .registers 2

    iget v0, p0, Lec/b$a$a;->b:I

    if-lez v0, :cond_6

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
            "()TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a$a;->a()V

    iget v0, p0, Lec/b$a$a;->b:I

    iget-object v1, p0, Lec/b$a$a;->a:Lec/b$a;

    iget v2, v1, Lec/b$a;->c:I

    if-ge v0, v2, :cond_19

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lec/b$a$a;->b:I

    iput v0, p0, Lec/b$a$a;->c:I

    iget-object v2, v1, Lec/b$a;->a:[Ljava/lang/Object;

    iget v1, v1, Lec/b$a;->b:I

    add-int/2addr v1, v0

    aget-object v0, v2, v1

    return-object v0

    :cond_19
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final nextIndex()I
    .registers 2

    iget v0, p0, Lec/b$a$a;->b:I

    return v0
.end method

.method public final previous()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a$a;->a()V

    iget v0, p0, Lec/b$a$a;->b:I

    if-lez v0, :cond_17

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lec/b$a$a;->b:I

    iput v0, p0, Lec/b$a$a;->c:I

    iget-object v1, p0, Lec/b$a$a;->a:Lec/b$a;

    iget-object v2, v1, Lec/b$a;->a:[Ljava/lang/Object;

    iget v1, v1, Lec/b$a;->b:I

    add-int/2addr v1, v0

    aget-object v0, v2, v1

    return-object v0

    :cond_17
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final previousIndex()I
    .registers 2

    iget v0, p0, Lec/b$a$a;->b:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public final remove()V
    .registers 4

    invoke-virtual {p0}, Lec/b$a$a;->a()V

    iget v0, p0, Lec/b$a$a;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1a

    iget-object v2, p0, Lec/b$a$a;->a:Lec/b$a;

    invoke-virtual {v2, v0}, Lec/b$a;->w(I)Ljava/lang/Object;

    iget v0, p0, Lec/b$a$a;->c:I

    iput v0, p0, Lec/b$a$a;->b:I

    iput v1, p0, Lec/b$a$a;->c:I

    invoke-static {v2}, Lec/b$a;->x(Lec/b$a;)I

    move-result v0

    iput v0, p0, Lec/b$a$a;->d:I

    return-void

    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Call next() or previous() before removing element from the iterator."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final set(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$a$a;->a()V

    iget v0, p0, Lec/b$a$a;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_e

    iget-object v1, p0, Lec/b$a$a;->a:Lec/b$a;

    invoke-virtual {v1, v0, p1}, Lec/b$a;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Call next() or previous() before replacing element from the iterator."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class ec.b.C0219b (ec.b$b)
.class public final Lec/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/ListIterator;
.implements Lqc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/ListIterator<",
        "TE;>;",
        "Lqc/a;"
    }
.end annotation


# instance fields
.field public final a:Lec/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lec/b<",
            "TE;>;"
        }
    .end annotation
.end field

.field public b:I

.field public c:I

.field public d:I


# direct methods
.method public constructor <init>(Lec/b;I)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lec/b<",
            "TE;>;I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lec/b$b;->a:Lec/b;

    iput p2, p0, Lec/b$b;->b:I

    const/4 p2, -0x1

    iput p2, p0, Lec/b$b;->c:I

    invoke-static {p1}, Lec/b;->x(Lec/b;)I

    move-result p1

    iput p1, p0, Lec/b$b;->d:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Lec/b$b;->a:Lec/b;

    invoke-static {v0}, Lec/b;->x(Lec/b;)I

    move-result v0

    iget v1, p0, Lec/b$b;->d:I

    if-ne v0, v1, :cond_b

    return-void

    :cond_b
    new-instance v0, Ljava/util/ConcurrentModificationException;

    invoke-direct {v0}, Ljava/util/ConcurrentModificationException;-><init>()V

    throw v0
.end method

.method public final add(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$b;->a()V

    iget v0, p0, Lec/b$b;->b:I

    add-int/lit8 v1, v0, 0x1

    iput v1, p0, Lec/b$b;->b:I

    iget-object v1, p0, Lec/b$b;->a:Lec/b;

    invoke-virtual {v1, v0, p1}, Lec/b;->add(ILjava/lang/Object;)V

    const/4 p1, -0x1

    iput p1, p0, Lec/b$b;->c:I

    invoke-static {v1}, Lec/b;->x(Lec/b;)I

    move-result p1

    iput p1, p0, Lec/b$b;->d:I

    return-void
.end method

.method public final hasNext()Z
    .registers 3

    iget v0, p0, Lec/b$b;->b:I

    iget-object v1, p0, Lec/b$b;->a:Lec/b;

    iget v1, v1, Lec/b;->b:I

    if-ge v0, v1, :cond_a

    const/4 v0, 0x1

    return v0

    :cond_a
    const/4 v0, 0x0

    return v0
.end method

.method public final hasPrevious()Z
    .registers 2

    iget v0, p0, Lec/b$b;->b:I

    if-lez v0, :cond_6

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
            "()TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$b;->a()V

    iget v0, p0, Lec/b$b;->b:I

    iget-object v1, p0, Lec/b$b;->a:Lec/b;

    iget v2, v1, Lec/b;->b:I

    if-ge v0, v2, :cond_16

    add-int/lit8 v2, v0, 0x1

    iput v2, p0, Lec/b$b;->b:I

    iput v0, p0, Lec/b$b;->c:I

    iget-object v1, v1, Lec/b;->a:[Ljava/lang/Object;

    aget-object v0, v1, v0

    return-object v0

    :cond_16
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final nextIndex()I
    .registers 2

    iget v0, p0, Lec/b$b;->b:I

    return v0
.end method

.method public final previous()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$b;->a()V

    iget v0, p0, Lec/b$b;->b:I

    if-lez v0, :cond_14

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Lec/b$b;->b:I

    iput v0, p0, Lec/b$b;->c:I

    iget-object v1, p0, Lec/b$b;->a:Lec/b;

    iget-object v1, v1, Lec/b;->a:[Ljava/lang/Object;

    aget-object v0, v1, v0

    return-object v0

    :cond_14
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final previousIndex()I
    .registers 2

    iget v0, p0, Lec/b$b;->b:I

    add-int/lit8 v0, v0, -0x1

    return v0
.end method

.method public final remove()V
    .registers 4

    invoke-virtual {p0}, Lec/b$b;->a()V

    iget v0, p0, Lec/b$b;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_1a

    iget-object v2, p0, Lec/b$b;->a:Lec/b;

    invoke-virtual {v2, v0}, Lec/b;->w(I)Ljava/lang/Object;

    iget v0, p0, Lec/b$b;->c:I

    iput v0, p0, Lec/b$b;->b:I

    iput v1, p0, Lec/b$b;->c:I

    invoke-static {v2}, Lec/b;->x(Lec/b;)I

    move-result v0

    iput v0, p0, Lec/b$b;->d:I

    return-void

    :cond_1a
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Call next() or previous() before removing element from the iterator."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final set(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Lec/b$b;->a()V

    iget v0, p0, Lec/b$b;->c:I

    const/4 v1, -0x1

    if-eq v0, v1, :cond_e

    iget-object v1, p0, Lec/b$b;->a:Lec/b;

    invoke-virtual {v1, v0, p1}, Lec/b;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Call next() or previous() before replacing element from the iterator."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
