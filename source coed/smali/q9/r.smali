###### Class q9.r (q9.r)
.class public abstract Lq9/r;
.super Lq9/p;

# interfaces
.implements Ljava/util/List;
.implements Ljava/util/RandomAccess;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/p<",
        "TE;>;",
        "Ljava/util/List<",
        "TE;>;",
        "Ljava/util/RandomAccess;"
    }
.end annotation


# static fields
.field public static final b:Lq9/r$b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lq9/r$b;

    sget-object v1, Lq9/l0;->e:Lq9/l0;

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lq9/r$b;-><init>(Lq9/r;I)V

    sput-object v0, Lq9/r;->b:Lq9/r$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lq9/p;-><init>()V

    return-void
.end method

.method public static G(I[Ljava/lang/Object;)Lq9/l0;
    .registers 3

    if-nez p0, :cond_5

    sget-object p0, Lq9/l0;->e:Lq9/l0;

    return-object p0

    :cond_5
    new-instance v0, Lq9/l0;

    invoke-direct {v0, p0, p1}, Lq9/l0;-><init>(I[Ljava/lang/Object;)V

    return-object v0
.end method

.method public static H(Ljava/util/Collection;)Lq9/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E:",
            "Ljava/lang/Object;",
            ">(",
            "Ljava/util/Collection<",
            "+TE;>;)",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    instance-of v0, p0, Lq9/p;

    if-eqz v0, :cond_1c

    check-cast p0, Lq9/p;

    invoke-virtual {p0}, Lq9/p;->u()Lq9/r;

    move-result-object p0

    invoke-virtual {p0}, Lq9/p;->E()Z

    move-result v0

    if-eqz v0, :cond_1b

    sget-object v0, Lq9/p;->a:[Ljava/lang/Object;

    invoke-virtual {p0, v0}, Lq9/p;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    array-length v0, p0

    invoke-static {v0, p0}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object p0

    :cond_1b
    return-object p0

    :cond_1c
    invoke-interface {p0}, Ljava/util/Collection;->toArray()[Ljava/lang/Object;

    move-result-object p0

    invoke-static {p0}, La1/h;->e([Ljava/lang/Object;)V

    array-length v0, p0

    invoke-static {v0, p0}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object p0

    return-object p0
.end method

.method public static J(Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;Ljava/lang/Long;)Lq9/l0;
    .registers 8

    const/4 v0, 0x5

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const/4 p0, 0x1

    aput-object p1, v1, p0

    const/4 p0, 0x2

    aput-object p2, v1, p0

    const/4 p0, 0x3

    aput-object p3, v1, p0

    const/4 p0, 0x4

    aput-object p4, v1, p0

    invoke-static {v1}, La1/h;->e([Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object p0

    return-object p0
.end method

.method public static K(Ljava/lang/Object;)Lq9/l0;
    .registers 4

    const/4 v0, 0x1

    new-array v1, v0, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    invoke-static {v1}, La1/h;->e([Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final F()Lq9/v0;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/v0<",
            "TE;>;"
        }
    .end annotation

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public final I(I)Lq9/r$b;
    .registers 3

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    invoke-static {p1, v0}, Lp9/g;->c(II)V

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object p1, Lq9/r;->b:Lq9/r$b;

    return-object p1

    :cond_10
    new-instance v0, Lq9/r$b;

    invoke-direct {v0, p0, p1}, Lq9/r$b;-><init>(Lq9/r;I)V

    return-object v0
.end method

.method public L(II)Lq9/r;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    invoke-static {p1, p2, v0}, Lp9/g;->d(III)V

    sub-int/2addr p2, p1

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    if-ne p2, v0, :cond_f

    return-object p0

    :cond_f
    if-nez p2, :cond_14

    sget-object p1, Lq9/l0;->e:Lq9/l0;

    return-object p1

    :cond_14
    new-instance v0, Lq9/r$c;

    invoke-direct {v0, p0, p1, p2}, Lq9/r$c;-><init>(Lq9/r;II)V

    return-object v0
.end method

.method public final add(ILjava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 2
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    invoke-virtual {p0, p1}, Lq9/r;->indexOf(Ljava/lang/Object;)I

    move-result p1

    if-ltz p1, :cond_8

    const/4 p1, 0x1

    return p1

    :cond_8
    const/4 p1, 0x0

    return p1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 8
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    goto :goto_30

    :cond_4
    instance-of v1, p1, Ljava/util/List;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    goto :goto_54

    :cond_a
    check-cast p1, Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-eq v1, v3, :cond_17

    goto :goto_54

    :cond_17
    instance-of v3, p1, Ljava/util/RandomAccess;

    if-eqz v3, :cond_31

    const/4 v3, 0x0

    :goto_1c
    if-ge v3, v1, :cond_30

    invoke-interface {p0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    invoke-interface {p1, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_2d

    goto :goto_54

    :cond_2d
    add-int/lit8 v3, v3, 0x1

    goto :goto_1c

    :cond_30
    :goto_30
    return v0

    :cond_31
    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_39
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_55

    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-nez v3, :cond_46

    goto :goto_54

    :cond_46
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v3, v4}, Lp9/e;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_39

    :goto_54
    return v2

    :cond_55
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    xor-int/2addr p1, v0

    return p1
.end method

.method public final hashCode()I
    .registers 5

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x1

    const/4 v2, 0x0

    :goto_6
    if-ge v2, v0, :cond_18

    mul-int/lit8 v1, v1, 0x1f

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Object;->hashCode()I

    move-result v3

    add-int/2addr v3, v1

    not-int v1, v3

    not-int v1, v1

    add-int/lit8 v2, v2, 0x1

    goto :goto_6

    :cond_18
    return v1
.end method

.method public final indexOf(Ljava/lang/Object;)I
    .registers 6
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_19

    invoke-interface {p0, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_16

    return v2

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_9

    :cond_19
    return v0
.end method

.method public iterator()Ljava/util/Iterator;
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public final lastIndexOf(Ljava/lang/Object;)I
    .registers 5
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param

    const/4 v0, -0x1

    if-nez p1, :cond_4

    return v0

    :cond_4
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    :goto_a
    if-ltz v1, :cond_1a

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {p1, v2}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_17

    return v1

    :cond_17
    add-int/lit8 v1, v1, -0x1

    goto :goto_a

    :cond_1a
    return v0
.end method

.method public listIterator()Ljava/util/ListIterator;
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public bridge synthetic listIterator(I)Ljava/util/ListIterator;
    .registers 2

    invoke-virtual {p0, p1}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object p1

    return-object p1
.end method

.method public final remove(I)Ljava/lang/Object;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)TE;"
        }
    .end annotation

    .annotation runtime Ljava/lang/Deprecated;
    .end annotation

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public bridge synthetic subList(II)Ljava/util/List;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lq9/r;->L(II)Lq9/r;

    move-result-object p1

    return-object p1
.end method

.method public final u()Lq9/r;
    .registers 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    return-object p0
.end method

.method public v(I[Ljava/lang/Object;)I
    .registers 7

    invoke-virtual {p0}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_5
    if-ge v1, v0, :cond_12

    add-int v2, p1, v1

    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    aput-object v3, p2, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_5

    :cond_12
    add-int/2addr p1, v0

    return p1
.end method

###### Class q9.r.a (q9.r$a)
.class public final Lq9/r$a;
.super Lq9/p$a;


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
        "Lq9/p$a<",
        "TE;>;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "initialCapacity"

    const/4 v1, 0x4

    invoke-static {v1, v0}, La4/b;->g(ILjava/lang/String;)V

    new-array v0, v1, [Ljava/lang/Object;

    iput-object v0, p0, Lq9/p$a;->a:[Ljava/lang/Object;

    const/4 v0, 0x0

    iput v0, p0, Lq9/p$a;->b:I

    return-void
.end method


# virtual methods
.method public final b(Ljava/lang/Object;)V
    .registers 6

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Lq9/p$a;->b:I

    add-int/lit8 v0, v0, 0x1

    iget-object v1, p0, Lq9/p$a;->a:[Ljava/lang/Object;

    array-length v2, v1

    const/4 v3, 0x0

    if-ge v2, v0, :cond_1b

    array-length v2, v1

    invoke-static {v2, v0}, Lq9/p$b;->a(II)I

    move-result v0

    invoke-static {v1, v0}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v0

    iput-object v0, p0, Lq9/p$a;->a:[Ljava/lang/Object;

    iput-boolean v3, p0, Lq9/p$a;->c:Z

    goto :goto_29

    :cond_1b
    iget-boolean v0, p0, Lq9/p$a;->c:Z

    if-eqz v0, :cond_29

    invoke-virtual {v1}, [Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/Object;

    iput-object v0, p0, Lq9/p$a;->a:[Ljava/lang/Object;

    iput-boolean v3, p0, Lq9/p$a;->c:Z

    :cond_29
    :goto_29
    iget-object v0, p0, Lq9/p$a;->a:[Ljava/lang/Object;

    iget v1, p0, Lq9/p$a;->b:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lq9/p$a;->b:I

    aput-object p1, v0, v1

    return-void
.end method

.method public final c()Lq9/l0;
    .registers 3

    const/4 v0, 0x1

    iput-boolean v0, p0, Lq9/p$a;->c:Z

    iget-object v0, p0, Lq9/p$a;->a:[Ljava/lang/Object;

    iget v1, p0, Lq9/p$a;->b:I

    invoke-static {v1, v0}, Lq9/r;->G(I[Ljava/lang/Object;)Lq9/l0;

    move-result-object v0

    return-object v0
.end method

###### Class q9.r.b (q9.r$b)
.class public final Lq9/r$b;
.super Lq9/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/a<",
        "TE;>;"
    }
.end annotation


# instance fields
.field public final c:Lq9/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lq9/r;I)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lq9/r<",
            "TE;>;I)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/AbstractCollection;->size()I

    move-result v0

    invoke-direct {p0, v0, p2}, Lq9/a;-><init>(II)V

    iput-object p1, p0, Lq9/r$b;->c:Lq9/r;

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

    iget-object v0, p0, Lq9/r$b;->c:Lq9/r;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

###### Class q9.r.c (q9.r$c)
.class public final Lq9/r$c;
.super Lq9/r;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lq9/r<",
        "TE;>;"
    }
.end annotation


# instance fields
.field public final transient c:I

.field public final transient d:I

.field public final synthetic e:Lq9/r;


# direct methods
.method public constructor <init>(Lq9/r;II)V
    .registers 4

    iput-object p1, p0, Lq9/r$c;->e:Lq9/r;

    invoke-direct {p0}, Lq9/r;-><init>()V

    iput p2, p0, Lq9/r$c;->c:I

    iput p3, p0, Lq9/r$c;->d:I

    return-void
.end method


# virtual methods
.method public final A()I
    .registers 3

    iget-object v0, p0, Lq9/r$c;->e:Lq9/r;

    invoke-virtual {v0}, Lq9/p;->C()I

    move-result v0

    iget v1, p0, Lq9/r$c;->c:I

    add-int/2addr v0, v1

    iget v1, p0, Lq9/r$c;->d:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final C()I
    .registers 3

    iget-object v0, p0, Lq9/r$c;->e:Lq9/r;

    invoke-virtual {v0}, Lq9/p;->C()I

    move-result v0

    iget v1, p0, Lq9/r$c;->c:I

    add-int/2addr v0, v1

    return v0
.end method

.method public final E()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final L(II)Lq9/r;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(II)",
            "Lq9/r<",
            "TE;>;"
        }
    .end annotation

    iget v0, p0, Lq9/r$c;->d:I

    invoke-static {p1, p2, v0}, Lp9/g;->d(III)V

    iget v0, p0, Lq9/r$c;->c:I

    add-int/2addr p1, v0

    add-int/2addr p2, v0

    iget-object v0, p0, Lq9/r$c;->e:Lq9/r;

    invoke-virtual {v0, p1, p2}, Lq9/r;->L(II)Lq9/r;

    move-result-object p1

    return-object p1
.end method

.method public final get(I)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    iget v0, p0, Lq9/r$c;->d:I

    invoke-static {p1, v0}, Lp9/g;->b(II)V

    iget v0, p0, Lq9/r$c;->c:I

    add-int/2addr p1, v0

    iget-object v0, p0, Lq9/r$c;->e:Lq9/r;

    invoke-interface {v0, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final iterator()Ljava/util/Iterator;
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public final listIterator()Ljava/util/ListIterator;
    .registers 2

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object v0

    return-object v0
.end method

.method public final bridge synthetic listIterator(I)Ljava/util/ListIterator;
    .registers 2

    invoke-virtual {p0, p1}, Lq9/r;->I(I)Lq9/r$b;

    move-result-object p1

    return-object p1
.end method

.method public final size()I
    .registers 2

    iget v0, p0, Lq9/r$c;->d:I

    return v0
.end method

.method public final bridge synthetic subList(II)Ljava/util/List;
    .registers 3

    invoke-virtual {p0, p1, p2}, Lq9/r$c;->L(II)Lq9/r;

    move-result-object p1

    return-object p1
.end method

.method public final x()[Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Lq9/r$c;->e:Lq9/r;

    invoke-virtual {v0}, Lq9/p;->x()[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method
