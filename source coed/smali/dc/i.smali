###### Class dc.i (dc.i)
.class public final Ldc/i;
.super Ldc/f;


# static fields
.field public static final d:[Ljava/lang/Object;


# instance fields
.field public a:I

.field public b:[Ljava/lang/Object;

.field public c:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    sput-object v0, Ldc/i;->d:[Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/util/AbstractList;-><init>()V

    sget-object v0, Ldc/i;->d:[Ljava/lang/Object;

    iput-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final A(I)I
    .registers 3

    if-gez p1, :cond_6

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v0, v0

    add-int/2addr p1, v0

    :cond_6
    return p1
.end method

.method public final B(II)V
    .registers 6

    const/4 v0, 0x0

    if-ge p1, p2, :cond_9

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {v1, p1, p2, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    return-void

    :cond_9
    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v2, v1

    invoke-static {v1, p1, v2, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    const/4 v1, 0x0

    invoke-static {p1, v1, p2, v0}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    return-void
.end method

.method public final C(I)I
    .registers 4

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v1, v0

    if-lt p1, v1, :cond_7

    array-length v0, v0

    sub-int/2addr p1, v0

    :cond_7
    return p1
.end method

.method public final E()V
    .registers 2

    iget v0, p0, Ljava/util/AbstractList;->modCount:I

    add-int/lit8 v0, v0, 0x1

    iput v0, p0, Ljava/util/AbstractList;->modCount:I

    return-void
.end method

.method public final add(ILjava/lang/Object;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)V"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Ldc/i;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    iget v0, p0, Ldc/i;->c:I

    if-ne p1, v0, :cond_12

    invoke-virtual {p0, p2}, Ldc/i;->addLast(Ljava/lang/Object;)V

    return-void

    :cond_12
    if-nez p1, :cond_18

    invoke-virtual {p0, p2}, Ldc/i;->addFirst(Ljava/lang/Object;)V

    return-void

    :cond_18
    invoke-virtual {p0}, Ldc/i;->E()V

    iget v0, p0, Ldc/i;->c:I

    const/4 v1, 0x1

    add-int/2addr v0, v1

    invoke-virtual {p0, v0}, Ldc/i;->y(I)V

    iget v0, p0, Ldc/i;->a:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ldc/i;->C(I)I

    move-result v0

    iget v2, p0, Ldc/i;->c:I

    add-int/lit8 v3, v2, 0x1

    shr-int/2addr v3, v1

    const/4 v4, 0x0

    if-ge p1, v3, :cond_71

    if-nez v0, :cond_38

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length p1, p1

    sub-int/2addr p1, v1

    goto :goto_3a

    :cond_38
    add-int/lit8 p1, v0, -0x1

    :goto_3a
    iget v0, p0, Ldc/i;->a:I

    if-nez v0, :cond_43

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v2, v2

    sub-int/2addr v2, v1

    goto :goto_45

    :cond_43
    add-int/lit8 v2, v0, -0x1

    :goto_45
    if-lt p1, v0, :cond_55

    iget-object v3, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v4, v3, v0

    aput-object v4, v3, v2

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v5, p1, 0x1

    invoke-static {v0, v4, v5, v3, v3}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_6a

    :cond_55
    iget-object v3, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v5, v0, -0x1

    array-length v6, v3

    invoke-static {v5, v0, v6, v3, v3}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v3, v0

    sub-int/2addr v3, v1

    aget-object v5, v0, v4

    aput-object v5, v0, v3

    add-int/lit8 v3, p1, 0x1

    invoke-static {v4, v1, v3, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :goto_6a
    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    aput-object p2, v0, p1

    iput v2, p0, Ldc/i;->a:I

    goto :goto_9a

    :cond_71
    iget p1, p0, Ldc/i;->a:I

    add-int/2addr v2, p1

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result p1

    if-ge v0, p1, :cond_82

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v3, v0, 0x1

    invoke-static {v3, v0, p1, v2, v2}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_96

    :cond_82
    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {v1, v4, p1, v2, v2}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v2, p1

    sub-int/2addr v2, v1

    aget-object v2, p1, v2

    aput-object v2, p1, v4

    add-int/lit8 v2, v0, 0x1

    array-length v3, p1

    sub-int/2addr v3, v1

    invoke-static {v2, v0, v3, p1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :goto_96
    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    aput-object p2, p1, v0

    :goto_9a
    iget p1, p0, Ldc/i;->c:I

    add-int/2addr p1, v1

    iput p1, p0, Ldc/i;->c:I

    return-void
.end method

.method public final add(Ljava/lang/Object;)Z
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)Z"
        }
    .end annotation

    invoke-virtual {p0, p1}, Ldc/i;->addLast(Ljava/lang/Object;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final addAll(ILjava/util/Collection;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;)Z"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Ldc/i;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->b(II)V

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    return v1

    :cond_12
    iget v0, p0, Ldc/i;->c:I

    if-ne p1, v0, :cond_1b

    invoke-virtual {p0, p2}, Ldc/i;->addAll(Ljava/util/Collection;)Z

    move-result p1

    return p1

    :cond_1b
    invoke-virtual {p0}, Ldc/i;->E()V

    iget v0, p0, Ldc/i;->c:I

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0, v2}, Ldc/i;->y(I)V

    iget v0, p0, Ldc/i;->a:I

    iget v2, p0, Ldc/i;->c:I

    add-int/2addr v2, v0

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result v0

    iget v2, p0, Ldc/i;->a:I

    add-int/2addr v2, p1

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result v2

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result v3

    iget v4, p0, Ldc/i;->c:I

    const/4 v5, 0x1

    add-int/2addr v4, v5

    shr-int/2addr v4, v5

    if-ge p1, v4, :cond_94

    iget p1, p0, Ldc/i;->a:I

    sub-int v0, p1, v3

    if-lt v2, p1, :cond_6d

    if-ltz v0, :cond_51

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {v0, p1, v2, v1, v1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_89

    :cond_51
    iget-object v4, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v6, v4

    add-int/2addr v0, v6

    sub-int v6, v2, p1

    array-length v7, v4

    sub-int/2addr v7, v0

    if-lt v7, v6, :cond_5f

    invoke-static {v0, p1, v2, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_89

    :cond_5f
    add-int v6, p1, v7

    invoke-static {v0, p1, v6, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    iget v4, p0, Ldc/i;->a:I

    add-int/2addr v4, v7

    invoke-static {v1, v4, v2, p1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_89

    :cond_6d
    iget-object v4, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v6, v4

    invoke-static {v0, p1, v6, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    if-lt v3, v2, :cond_7d

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v4, p1

    sub-int/2addr v4, v3

    invoke-static {v4, v1, v2, p1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_89

    :cond_7d
    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v4, p1

    sub-int/2addr v4, v3

    invoke-static {v4, v1, v3, p1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {v1, v3, v2, p1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :goto_89
    iput v0, p0, Ldc/i;->a:I

    sub-int/2addr v2, v3

    invoke-virtual {p0, v2}, Ldc/i;->A(I)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Ldc/i;->x(ILjava/util/Collection;)V

    return v5

    :cond_94
    add-int p1, v2, v3

    if-ge v2, v0, :cond_b8

    add-int/2addr v3, v0

    iget-object v4, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v6, v4

    if-gt v3, v6, :cond_a2

    invoke-static {p1, v2, v0, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_d6

    :cond_a2
    array-length v6, v4

    if-lt p1, v6, :cond_ab

    array-length v1, v4

    sub-int/2addr p1, v1

    invoke-static {p1, v2, v0, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_d6

    :cond_ab
    array-length v6, v4

    sub-int/2addr v3, v6

    sub-int v3, v0, v3

    invoke-static {v1, v3, v0, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {p1, v2, v3, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_d6

    :cond_b8
    iget-object v4, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {v3, v1, v0, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v4, v0

    if-lt p1, v4, :cond_c9

    array-length v1, v0

    sub-int/2addr p1, v1

    array-length v1, v0

    invoke-static {p1, v2, v1, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_d6

    :cond_c9
    array-length v4, v0

    sub-int/2addr v4, v3

    array-length v6, v0

    invoke-static {v1, v4, v6, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v1, v0

    sub-int/2addr v1, v3

    invoke-static {p1, v2, v1, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :goto_d6
    invoke-virtual {p0, v2, p2}, Ldc/i;->x(ILjava/util/Collection;)V

    return v5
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

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_8

    const/4 p1, 0x0

    return p1

    :cond_8
    invoke-virtual {p0}, Ldc/i;->E()V

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v0

    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ldc/i;->y(I)V

    iget v0, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result v0

    invoke-virtual {p0, v0, p1}, Ldc/i;->x(ILjava/util/Collection;)V

    const/4 p1, 0x1

    return p1
.end method

.method public final addFirst(Ljava/lang/Object;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Ldc/i;->E()V

    iget v0, p0, Ldc/i;->c:I

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ldc/i;->y(I)V

    iget v0, p0, Ldc/i;->a:I

    if-nez v0, :cond_11

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v0, v0

    :cond_11
    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ldc/i;->a:I

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    aput-object p1, v1, v0

    iget p1, p0, Ldc/i;->c:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldc/i;->c:I

    return-void
.end method

.method public final addLast(Ljava/lang/Object;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TE;)V"
        }
    .end annotation

    invoke-virtual {p0}, Ldc/i;->E()V

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v0

    add-int/lit8 v0, v0, 0x1

    invoke-virtual {p0, v0}, Ldc/i;->y(I)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    iget v1, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v2

    add-int/2addr v2, v1

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result v1

    aput-object p1, v0, v1

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result p1

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Ldc/i;->c:I

    return-void
.end method

.method public final clear()V
    .registers 3

    invoke-interface {p0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_19

    invoke-virtual {p0}, Ldc/i;->E()V

    iget v0, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result v0

    iget v1, p0, Ldc/i;->a:I

    invoke-virtual {p0, v1, v0}, Ldc/i;->B(II)V

    :cond_19
    const/4 v0, 0x0

    iput v0, p0, Ldc/i;->a:I

    iput v0, p0, Ldc/i;->c:I

    return-void
.end method

.method public final contains(Ljava/lang/Object;)Z
    .registers 3

    invoke-virtual {p0, p1}, Ldc/i;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_9

    const/4 p1, 0x1

    return p1

    :cond_9
    const/4 p1, 0x0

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

    iget v1, p0, Ldc/i;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    iget v1, p0, Ldc/i;->a:I

    add-int/2addr v1, p1

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result p1

    aget-object p1, v0, p1

    return-object p1
.end method

.method public final indexOf(Ljava/lang/Object;)I
    .registers 6

    iget v0, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result v0

    iget v1, p0, Ldc/i;->a:I

    if-ge v1, v0, :cond_22

    :goto_f
    if-ge v1, v0, :cond_50

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1f

    iget p1, p0, Ldc/i;->a:I

    :goto_1d
    sub-int/2addr v1, p1

    return v1

    :cond_1f
    add-int/lit8 v1, v1, 0x1

    goto :goto_f

    :cond_22
    if-lt v1, v0, :cond_50

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v2, v2

    :goto_27
    if-ge v1, v2, :cond_39

    iget-object v3, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v3, v3, v1

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_36

    iget p1, p0, Ldc/i;->a:I

    goto :goto_1d

    :cond_36
    add-int/lit8 v1, v1, 0x1

    goto :goto_27

    :cond_39
    const/4 v1, 0x0

    :goto_3a
    if-ge v1, v0, :cond_50

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v2, v2, v1

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4d

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length p1, p1

    add-int/2addr v1, p1

    iget p1, p0, Ldc/i;->a:I

    goto :goto_1d

    :cond_4d
    add-int/lit8 v1, v1, 0x1

    goto :goto_3a

    :cond_50
    const/4 p1, -0x1

    return p1
.end method

.method public final isEmpty()Z
    .registers 2

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v0

    if-nez v0, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public final lastIndexOf(Ljava/lang/Object;)I
    .registers 6

    iget v0, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result v0

    iget v1, p0, Ldc/i;->a:I

    const/4 v2, -0x1

    if-ge v1, v0, :cond_27

    add-int/lit8 v0, v0, -0x1

    if-gt v1, v0, :cond_5c

    :goto_14
    iget-object v3, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v3, v3, v0

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_22

    iget p1, p0, Ldc/i;->a:I

    :goto_20
    sub-int/2addr v0, p1

    return v0

    :cond_22
    if-eq v0, v1, :cond_5c

    add-int/lit8 v0, v0, -0x1

    goto :goto_14

    :cond_27
    if-le v1, v0, :cond_5c

    add-int/lit8 v0, v0, -0x1

    :goto_2b
    if-ge v2, v0, :cond_41

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v1, v1, v0

    invoke-static {p1, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3e

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length p1, p1

    add-int/2addr v0, p1

    iget p1, p0, Ldc/i;->a:I

    goto :goto_20

    :cond_3e
    add-int/lit8 v0, v0, -0x1

    goto :goto_2b

    :cond_41
    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    iget v1, p0, Ldc/i;->a:I

    if-gt v1, v0, :cond_5c

    :goto_4a
    iget-object v3, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v3, v3, v0

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_57

    iget p1, p0, Ldc/i;->a:I

    goto :goto_20

    :cond_57
    if-eq v0, v1, :cond_5c

    add-int/lit8 v0, v0, -0x1

    goto :goto_4a

    :cond_5c
    return v2
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 3

    invoke-virtual {p0, p1}, Ldc/i;->indexOf(Ljava/lang/Object;)I

    move-result p1

    const/4 v0, -0x1

    if-ne p1, v0, :cond_9

    const/4 p1, 0x0

    return p1

    :cond_9
    invoke-virtual {p0, p1}, Ldc/i;->w(I)Ljava/lang/Object;

    const/4 p1, 0x1

    return p1
.end method

.method public final removeAll(Ljava/util/Collection;)Z
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Ldc/i;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8c

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v0, v0

    if-nez v0, :cond_e

    goto/16 :goto_8c

    :cond_e
    iget v0, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result v0

    iget v2, p0, Ldc/i;->a:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge v2, v0, :cond_3e

    move v5, v2

    :goto_20
    if-ge v2, v0, :cond_38

    iget-object v6, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v6, v6, v2

    invoke-interface {p1, v6}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_34

    iget-object v7, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v8, v5, 0x1

    aput-object v6, v7, v5

    move v5, v8

    goto :goto_35

    :cond_34
    const/4 v1, 0x1

    :goto_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_38
    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {p1, v5, v0, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_7e

    :cond_3e
    iget-object v5, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v5, v5

    move v6, v2

    const/4 v7, 0x0

    :goto_43
    if-ge v2, v5, :cond_5d

    iget-object v8, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v9, v8, v2

    aput-object v3, v8, v2

    invoke-interface {p1, v9}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_59

    iget-object v8, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v10, v6, 0x1

    aput-object v9, v8, v6

    move v6, v10

    goto :goto_5a

    :cond_59
    const/4 v7, 0x1

    :goto_5a
    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    :cond_5d
    invoke-virtual {p0, v6}, Ldc/i;->C(I)I

    move-result v2

    move v5, v2

    :goto_62
    if-ge v1, v0, :cond_7d

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v6, v2, v1

    aput-object v3, v2, v1

    invoke-interface {p1, v6}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_79

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    aput-object v6, v2, v5

    invoke-virtual {p0, v5}, Ldc/i;->z(I)I

    move-result v5

    goto :goto_7a

    :cond_79
    const/4 v7, 0x1

    :goto_7a
    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    :cond_7d
    move v1, v7

    :goto_7e
    if-eqz v1, :cond_8c

    invoke-virtual {p0}, Ldc/i;->E()V

    iget p1, p0, Ldc/i;->a:I

    sub-int/2addr v5, p1

    invoke-virtual {p0, v5}, Ldc/i;->A(I)I

    move-result p1

    iput p1, p0, Ldc/i;->c:I

    :cond_8c
    :goto_8c
    return v1
.end method

.method public final removeFirst()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    invoke-virtual {p0}, Ldc/i;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_21

    invoke-virtual {p0}, Ldc/i;->E()V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    iget v1, p0, Ldc/i;->a:I

    aget-object v2, v0, v1

    const/4 v3, 0x0

    aput-object v3, v0, v1

    invoke-virtual {p0, v1}, Ldc/i;->z(I)I

    move-result v0

    iput v0, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ldc/i;->c:I

    return-object v2

    :cond_21
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "ArrayDeque is empty."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final removeLast()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TE;"
        }
    .end annotation

    invoke-virtual {p0}, Ldc/i;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_26

    invoke-virtual {p0}, Ldc/i;->E()V

    iget v0, p0, Ldc/i;->a:I

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result v0

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v2, v1, v0

    const/4 v3, 0x0

    aput-object v3, v1, v0

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    iput v0, p0, Ldc/i;->c:I

    return-object v2

    :cond_26
    new-instance v0, Ljava/util/NoSuchElementException;

    const-string v1, "ArrayDeque is empty."

    invoke-direct {v0, v1}, Ljava/util/NoSuchElementException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method public final removeRange(II)V
    .registers 10

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Ldc/i;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p2, v1}, Ldc/d$a;->c(III)V

    sub-int v0, p2, p1

    if-nez v0, :cond_f

    return-void

    :cond_f
    iget v1, p0, Ldc/i;->c:I

    if-ne v0, v1, :cond_17

    invoke-virtual {p0}, Ldc/i;->clear()V

    return-void

    :cond_17
    const/4 v1, 0x1

    if-ne v0, v1, :cond_1e

    invoke-virtual {p0, p1}, Ldc/i;->w(I)Ljava/lang/Object;

    return-void

    :cond_1e
    invoke-virtual {p0}, Ldc/i;->E()V

    iget v2, p0, Ldc/i;->c:I

    sub-int/2addr v2, p2

    if-ge p1, v2, :cond_69

    add-int/lit8 v2, p1, -0x1

    iget v3, p0, Ldc/i;->a:I

    add-int/2addr v3, v2

    invoke-virtual {p0, v3}, Ldc/i;->C(I)I

    move-result v2

    sub-int/2addr p2, v1

    iget v1, p0, Ldc/i;->a:I

    add-int/2addr v1, p2

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result p2

    :goto_37
    if-lez p1, :cond_5a

    add-int/lit8 v1, v2, 0x1

    add-int/lit8 v3, p2, 0x1

    invoke-static {v1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    invoke-static {p1, v3}, Ljava/lang/Math;->min(II)I

    move-result v3

    iget-object v4, p0, Ldc/i;->b:[Ljava/lang/Object;

    sub-int/2addr p2, v3

    add-int/lit8 v5, p2, 0x1

    sub-int/2addr v2, v3

    add-int/lit8 v6, v2, 0x1

    invoke-static {v5, v6, v1, v4, v4}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    invoke-virtual {p0, v2}, Ldc/i;->A(I)I

    move-result v2

    invoke-virtual {p0, p2}, Ldc/i;->A(I)I

    move-result p2

    sub-int/2addr p1, v3

    goto :goto_37

    :cond_5a
    iget p1, p0, Ldc/i;->a:I

    add-int/2addr p1, v0

    invoke-virtual {p0, p1}, Ldc/i;->C(I)I

    move-result p1

    iget p2, p0, Ldc/i;->a:I

    invoke-virtual {p0, p2, p1}, Ldc/i;->B(II)V

    iput p1, p0, Ldc/i;->a:I

    goto :goto_ad

    :cond_69
    iget v1, p0, Ldc/i;->a:I

    add-int/2addr v1, p2

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result v1

    iget v2, p0, Ldc/i;->a:I

    add-int/2addr v2, p1

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result p1

    iget v2, p0, Ldc/i;->c:I

    :goto_79
    sub-int/2addr v2, p2

    if-lez v2, :cond_9b

    iget-object p2, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v3, p2

    sub-int/2addr v3, v1

    array-length p2, p2

    sub-int/2addr p2, p1

    invoke-static {v3, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    invoke-static {v2, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    iget-object v3, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int v4, v1, p2

    invoke-static {p1, v1, v4, v3, v3}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    invoke-virtual {p0, v4}, Ldc/i;->C(I)I

    move-result v1

    add-int/2addr p1, p2

    invoke-virtual {p0, p1}, Ldc/i;->C(I)I

    move-result p1

    goto :goto_79

    :cond_9b
    iget p1, p0, Ldc/i;->a:I

    iget p2, p0, Ldc/i;->c:I

    add-int/2addr p2, p1

    invoke-virtual {p0, p2}, Ldc/i;->C(I)I

    move-result p1

    sub-int p2, p1, v0

    invoke-virtual {p0, p2}, Ldc/i;->A(I)I

    move-result p2

    invoke-virtual {p0, p2, p1}, Ldc/i;->B(II)V

    :goto_ad
    iget p1, p0, Ldc/i;->c:I

    sub-int/2addr p1, v0

    iput p1, p0, Ldc/i;->c:I

    return-void
.end method

.method public final retainAll(Ljava/util/Collection;)Z
    .registers 13
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "*>;)Z"
        }
    .end annotation

    invoke-virtual {p0}, Ldc/i;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8c

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v0, v0

    if-nez v0, :cond_e

    goto/16 :goto_8c

    :cond_e
    iget v0, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v2

    add-int/2addr v2, v0

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result v0

    iget v2, p0, Ldc/i;->a:I

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-ge v2, v0, :cond_3e

    move v5, v2

    :goto_20
    if-ge v2, v0, :cond_38

    iget-object v6, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v6, v6, v2

    invoke-interface {p1, v6}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_34

    iget-object v7, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v8, v5, 0x1

    aput-object v6, v7, v5

    move v5, v8

    goto :goto_35

    :cond_34
    const/4 v1, 0x1

    :goto_35
    add-int/lit8 v2, v2, 0x1

    goto :goto_20

    :cond_38
    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-static {p1, v5, v0, v3}, Ljava/util/Arrays;->fill([Ljava/lang/Object;IILjava/lang/Object;)V

    goto :goto_7e

    :cond_3e
    iget-object v5, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v5, v5

    move v6, v2

    const/4 v7, 0x0

    :goto_43
    if-ge v2, v5, :cond_5d

    iget-object v8, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v9, v8, v2

    aput-object v3, v8, v2

    invoke-interface {p1, v9}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_59

    iget-object v8, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v10, v6, 0x1

    aput-object v9, v8, v6

    move v6, v10

    goto :goto_5a

    :cond_59
    const/4 v7, 0x1

    :goto_5a
    add-int/lit8 v2, v2, 0x1

    goto :goto_43

    :cond_5d
    invoke-virtual {p0, v6}, Ldc/i;->C(I)I

    move-result v2

    move v5, v2

    :goto_62
    if-ge v1, v0, :cond_7d

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v6, v2, v1

    aput-object v3, v2, v1

    invoke-interface {p1, v6}, Ljava/util/Collection;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_79

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    aput-object v6, v2, v5

    invoke-virtual {p0, v5}, Ldc/i;->z(I)I

    move-result v5

    goto :goto_7a

    :cond_79
    const/4 v7, 0x1

    :goto_7a
    add-int/lit8 v1, v1, 0x1

    goto :goto_62

    :cond_7d
    move v1, v7

    :goto_7e
    if-eqz v1, :cond_8c

    invoke-virtual {p0}, Ldc/i;->E()V

    iget p1, p0, Ldc/i;->a:I

    sub-int/2addr v5, p1

    invoke-virtual {p0, v5}, Ldc/i;->A(I)I

    move-result p1

    iput p1, p0, Ldc/i;->c:I

    :cond_8c
    :goto_8c
    return v1
.end method

.method public final set(ILjava/lang/Object;)Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(ITE;)TE;"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Ldc/i;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    iget v0, p0, Ldc/i;->a:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ldc/i;->C(I)I

    move-result p1

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v1, v0, p1

    aput-object p2, v0, p1

    return-object v1
.end method

.method public final toArray()[Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-virtual {p0, v0}, Ldc/i;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    return-object v0
.end method

.method public final toArray([Ljava/lang/Object;)[Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">([TT;)[TT;"
        }
    .end annotation

    array-length v0, p1

    iget v1, p0, Ldc/i;->c:I

    if-lt v0, v1, :cond_6

    goto :goto_14

    :cond_6
    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object p1

    invoke-static {p1, v1}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    :goto_14
    iget v0, p0, Ldc/i;->a:I

    iget v1, p0, Ldc/i;->c:I

    add-int/2addr v1, v0

    invoke-virtual {p0, v1}, Ldc/i;->C(I)I

    move-result v0

    iget v1, p0, Ldc/i;->a:I

    if-ge v1, v0, :cond_28

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    const/4 v3, 0x2

    invoke-static {v1, v0, v3, v2, p1}, La8/d;->d(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_40

    :cond_28
    invoke-virtual {p0}, Ldc/i;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_40

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    iget v2, p0, Ldc/i;->a:I

    array-length v3, v1

    const/4 v4, 0x0

    invoke-static {v4, v2, v3, v1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v2, v1

    iget v3, p0, Ldc/i;->a:I

    sub-int/2addr v2, v3

    invoke-static {v2, v4, v0, v1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :cond_40
    :goto_40
    iget v0, p0, Ldc/i;->c:I

    array-length v1, p1

    if-ge v0, v1, :cond_48

    const/4 v1, 0x0

    aput-object v1, p1, v0

    :cond_48
    return-object p1
.end method

.method public final v()I
    .registers 2

    iget v0, p0, Ldc/i;->c:I

    return v0
.end method

.method public final w(I)Ljava/lang/Object;
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)TE;"
        }
    .end annotation

    sget-object v0, Ldc/d;->Companion:Ldc/d$a;

    iget v1, p0, Ldc/i;->c:I

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v1}, Ldc/d$a;->a(II)V

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v0

    const/4 v1, 0x1

    sub-int/2addr v0, v1

    if-ne p1, v0, :cond_17

    invoke-virtual {p0}, Ldc/i;->removeLast()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_17
    if-nez p1, :cond_1e

    invoke-virtual {p0}, Ldc/i;->removeFirst()Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_1e
    invoke-virtual {p0}, Ldc/i;->E()V

    iget v0, p0, Ldc/i;->a:I

    add-int/2addr v0, p1

    invoke-virtual {p0, v0}, Ldc/i;->C(I)I

    move-result v0

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    aget-object v3, v2, v0

    iget v4, p0, Ldc/i;->c:I

    shr-int/2addr v4, v1

    const/4 v5, 0x0

    const/4 v6, 0x0

    if-ge p1, v4, :cond_5e

    iget p1, p0, Ldc/i;->a:I

    if-lt v0, p1, :cond_3d

    add-int/lit8 v4, p1, 0x1

    invoke-static {v4, p1, v0, v2, v2}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_51

    :cond_3d
    invoke-static {v1, v6, v0, v2, v2}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v0, p1

    sub-int/2addr v0, v1

    aget-object v0, p1, v0

    aput-object v0, p1, v6

    iget v0, p0, Ldc/i;->a:I

    add-int/lit8 v2, v0, 0x1

    array-length v4, p1

    sub-int/2addr v4, v1

    invoke-static {v2, v0, v4, p1, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :goto_51
    iget-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    iget v0, p0, Ldc/i;->a:I

    aput-object v5, p1, v0

    invoke-virtual {p0, v0}, Ldc/i;->z(I)I

    move-result p1

    iput p1, p0, Ldc/i;->a:I

    goto :goto_8f

    :cond_5e
    iget p1, p0, Ldc/i;->a:I

    invoke-virtual {p0}, Ldc/i;->v()I

    move-result v2

    sub-int/2addr v2, v1

    add-int/2addr v2, p1

    invoke-virtual {p0, v2}, Ldc/i;->C(I)I

    move-result p1

    if-gt v0, p1, :cond_76

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v4, v0, 0x1

    add-int/lit8 v6, p1, 0x1

    invoke-static {v0, v4, v6, v2, v2}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    goto :goto_8b

    :cond_76
    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    add-int/lit8 v4, v0, 0x1

    array-length v7, v2

    invoke-static {v0, v4, v7, v2, v2}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v2, v0

    sub-int/2addr v2, v1

    aget-object v4, v0, v6

    aput-object v4, v0, v2

    add-int/lit8 v2, p1, 0x1

    invoke-static {v6, v1, v2, v0, v0}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    :goto_8b
    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    aput-object v5, v0, p1

    :goto_8f
    iget p1, p0, Ldc/i;->c:I

    sub-int/2addr p1, v1

    iput p1, p0, Ldc/i;->c:I

    return-object v3
.end method

.method public final x(ILjava/util/Collection;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/util/Collection<",
            "+TE;>;)V"
        }
    .end annotation

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    iget-object v1, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v1, v1

    :goto_7
    if-ge p1, v1, :cond_1a

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1a

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v2, p1

    add-int/lit8 p1, p1, 0x1

    goto :goto_7

    :cond_1a
    iget p1, p0, Ldc/i;->a:I

    const/4 v1, 0x0

    :goto_1d
    if-ge v1, p1, :cond_30

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_30

    iget-object v2, p0, Ldc/i;->b:[Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    aput-object v3, v2, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_1d

    :cond_30
    iget p1, p0, Ldc/i;->c:I

    invoke-interface {p2}, Ljava/util/Collection;->size()I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p0, Ldc/i;->c:I

    return-void
.end method

.method public final y(I)V
    .registers 6

    if-ltz p1, :cond_3a

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v1, v0

    if-gt p1, v1, :cond_8

    return-void

    :cond_8
    sget-object v1, Ldc/i;->d:[Ljava/lang/Object;

    if-ne v0, v1, :cond_17

    const/16 v0, 0xa

    if-ge p1, v0, :cond_12

    const/16 p1, 0xa

    :cond_12
    new-array p1, p1, [Ljava/lang/Object;

    iput-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    return-void

    :cond_17
    sget-object v1, Ldc/d;->Companion:Ldc/d$a;

    array-length v0, v0

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, p1}, Ldc/d$a;->d(II)I

    move-result p1

    new-array p1, p1, [Ljava/lang/Object;

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    iget v1, p0, Ldc/i;->a:I

    array-length v2, v0

    const/4 v3, 0x0

    invoke-static {v3, v1, v2, v0, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v1, v0

    iget v2, p0, Ldc/i;->a:I

    sub-int/2addr v1, v2

    invoke-static {v1, v3, v2, v0, p1}, La8/d;->b(III[Ljava/lang/Object;[Ljava/lang/Object;)V

    iput v3, p0, Ldc/i;->a:I

    iput-object p1, p0, Ldc/i;->b:[Ljava/lang/Object;

    return-void

    :cond_3a
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Deque is too big."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final z(I)I
    .registers 3

    iget-object v0, p0, Ldc/i;->b:[Ljava/lang/Object;

    array-length v0, v0

    add-int/lit8 v0, v0, -0x1

    if-ne p1, v0, :cond_9

    const/4 p1, 0x0

    return p1

    :cond_9
    add-int/lit8 p1, p1, 0x1

    return p1
.end method
