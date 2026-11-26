###### Class c5.a (c5.a)
.class public abstract Lc5/a;
.super Lc5/q1;


# static fields
.field public static final synthetic d:I


# instance fields
.field public final b:I

.field public final c:Lg6/c0;


# direct methods
.method public constructor <init>(Lg6/c0;)V
    .registers 2

    invoke-direct {p0}, Lc5/q1;-><init>()V

    iput-object p1, p0, Lc5/a;->c:Lg6/c0;

    invoke-interface {p1}, Lg6/c0;->getLength()I

    move-result p1

    iput p1, p0, Lc5/a;->b:I

    return-void
.end method


# virtual methods
.method public final a(Z)I
    .registers 7

    iget v0, p0, Lc5/a;->b:I

    const/4 v1, -0x1

    if-nez v0, :cond_6

    goto :goto_23

    :cond_6
    if-eqz p1, :cond_f

    iget-object v0, p0, Lc5/a;->c:Lg6/c0;

    invoke-interface {v0}, Lg6/c0;->f()I

    move-result v0

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :cond_10
    :goto_10
    move-object v2, p0

    check-cast v2, Lc5/i1;

    iget-object v3, v2, Lc5/i1;->i:[Lc5/q1;

    aget-object v4, v3, v0

    invoke-virtual {v4}, Lc5/q1;->p()Z

    move-result v4

    if-eqz v4, :cond_24

    invoke-virtual {p0, v0, p1}, Lc5/a;->q(IZ)I

    move-result v0

    if-ne v0, v1, :cond_10

    :goto_23
    return v1

    :cond_24
    iget-object v1, v2, Lc5/i1;->h:[I

    aget v1, v1, v0

    aget-object v0, v3, v0

    invoke-virtual {v0, p1}, Lc5/q1;->a(Z)I

    move-result p1

    add-int/2addr p1, v1

    return p1
.end method

.method public final b(Ljava/lang/Object;)I
    .registers 6

    instance-of v0, p1, Landroid/util/Pair;

    const/4 v1, -0x1

    if-nez v0, :cond_6

    goto :goto_2c

    :cond_6
    check-cast p1, Landroid/util/Pair;

    iget-object v0, p1, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object p1, p1, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v2, p0

    check-cast v2, Lc5/i1;

    iget-object v3, v2, Lc5/i1;->k:Ljava/util/HashMap;

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_1b

    const/4 v0, -0x1

    goto :goto_1f

    :cond_1b
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_1f
    if-ne v0, v1, :cond_22

    goto :goto_2c

    :cond_22
    iget-object v3, v2, Lc5/i1;->i:[Lc5/q1;

    aget-object v3, v3, v0

    invoke-virtual {v3, p1}, Lc5/q1;->b(Ljava/lang/Object;)I

    move-result p1

    if-ne p1, v1, :cond_2d

    :goto_2c
    return v1

    :cond_2d
    iget-object v1, v2, Lc5/i1;->g:[I

    aget v0, v1, v0

    add-int/2addr v0, p1

    return v0
.end method

.method public final c(Z)I
    .registers 8

    const/4 v0, -0x1

    iget v1, p0, Lc5/a;->b:I

    if-nez v1, :cond_6

    goto :goto_2d

    :cond_6
    iget-object v2, p0, Lc5/a;->c:Lg6/c0;

    if-eqz p1, :cond_f

    invoke-interface {v2}, Lg6/c0;->d()I

    move-result v1

    goto :goto_11

    :cond_f
    add-int/lit8 v1, v1, -0x1

    :cond_11
    :goto_11
    move-object v3, p0

    check-cast v3, Lc5/i1;

    iget-object v4, v3, Lc5/i1;->i:[Lc5/q1;

    aget-object v5, v4, v1

    invoke-virtual {v5}, Lc5/q1;->p()Z

    move-result v5

    if-eqz v5, :cond_2e

    if-eqz p1, :cond_25

    invoke-interface {v2, v1}, Lg6/c0;->b(I)I

    move-result v1

    goto :goto_2b

    :cond_25
    if-lez v1, :cond_2a

    add-int/lit8 v1, v1, -0x1

    goto :goto_2b

    :cond_2a
    const/4 v1, -0x1

    :goto_2b
    if-ne v1, v0, :cond_11

    :goto_2d
    return v0

    :cond_2e
    iget-object v0, v3, Lc5/i1;->h:[I

    aget v0, v0, v1

    aget-object v1, v4, v1

    invoke-virtual {v1, p1}, Lc5/q1;->c(Z)I

    move-result p1

    add-int/2addr p1, v0

    return p1
.end method

.method public final e(IIZ)I
    .registers 11

    move-object v0, p0

    check-cast v0, Lc5/i1;

    add-int/lit8 v1, p1, 0x1

    iget-object v2, v0, Lc5/i1;->h:[I

    invoke-static {v1, v2}, Ld7/j0;->c(I[I)I

    move-result v1

    aget v3, v2, v1

    iget-object v0, v0, Lc5/i1;->i:[Lc5/q1;

    aget-object v4, v0, v1

    sub-int/2addr p1, v3

    const/4 v5, 0x2

    if-ne p2, v5, :cond_17

    const/4 v6, 0x0

    goto :goto_18

    :cond_17
    move v6, p2

    :goto_18
    invoke-virtual {v4, p1, v6, p3}, Lc5/q1;->e(IIZ)I

    move-result p1

    const/4 v4, -0x1

    if-eq p1, v4, :cond_21

    add-int/2addr v3, p1

    return v3

    :cond_21
    invoke-virtual {p0, v1, p3}, Lc5/a;->q(IZ)I

    move-result p1

    :goto_25
    if-eq p1, v4, :cond_34

    aget-object v1, v0, p1

    invoke-virtual {v1}, Lc5/q1;->p()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-virtual {p0, p1, p3}, Lc5/a;->q(IZ)I

    move-result p1

    goto :goto_25

    :cond_34
    if-eq p1, v4, :cond_40

    aget p2, v2, p1

    aget-object p1, v0, p1

    invoke-virtual {p1, p3}, Lc5/q1;->a(Z)I

    move-result p1

    add-int/2addr p1, p2

    return p1

    :cond_40
    if-ne p2, v5, :cond_47

    invoke-virtual {p0, p3}, Lc5/a;->a(Z)I

    move-result p1

    return p1

    :cond_47
    return v4
.end method

.method public final f(ILc5/q1$b;Z)Lc5/q1$b;
    .registers 9

    move-object v0, p0

    check-cast v0, Lc5/i1;

    add-int/lit8 v1, p1, 0x1

    iget-object v2, v0, Lc5/i1;->g:[I

    invoke-static {v1, v2}, Ld7/j0;->c(I[I)I

    move-result v1

    iget-object v3, v0, Lc5/i1;->h:[I

    aget v3, v3, v1

    aget v2, v2, v1

    iget-object v4, v0, Lc5/i1;->i:[Lc5/q1;

    aget-object v4, v4, v1

    sub-int/2addr p1, v2

    invoke-virtual {v4, p1, p2, p3}, Lc5/q1;->f(ILc5/q1$b;Z)Lc5/q1$b;

    iget p1, p2, Lc5/q1$b;->c:I

    add-int/2addr p1, v3

    iput p1, p2, Lc5/q1$b;->c:I

    if-eqz p3, :cond_2f

    iget-object p1, v0, Lc5/i1;->j:[Ljava/lang/Object;

    aget-object p1, p1, v1

    iget-object p3, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    invoke-virtual {p3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, p3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    iput-object p1, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    :cond_2f
    return-object p2
.end method

.method public final g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;
    .registers 7

    move-object v0, p1

    check-cast v0, Landroid/util/Pair;

    iget-object v1, v0, Landroid/util/Pair;->first:Ljava/lang/Object;

    iget-object v0, v0, Landroid/util/Pair;->second:Ljava/lang/Object;

    move-object v2, p0

    check-cast v2, Lc5/i1;

    iget-object v3, v2, Lc5/i1;->k:Ljava/util/HashMap;

    invoke-virtual {v3, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    if-nez v1, :cond_16

    const/4 v1, -0x1

    goto :goto_1a

    :cond_16
    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    :goto_1a
    iget-object v3, v2, Lc5/i1;->h:[I

    aget v3, v3, v1

    iget-object v2, v2, Lc5/i1;->i:[Lc5/q1;

    aget-object v1, v2, v1

    invoke-virtual {v1, v0, p2}, Lc5/q1;->g(Ljava/lang/Object;Lc5/q1$b;)Lc5/q1$b;

    iget v0, p2, Lc5/q1$b;->c:I

    add-int/2addr v0, v3

    iput v0, p2, Lc5/q1$b;->c:I

    iput-object p1, p2, Lc5/q1$b;->b:Ljava/lang/Object;

    return-object p2
.end method

.method public final k(IIZ)I
    .registers 11

    move-object v0, p0

    check-cast v0, Lc5/i1;

    add-int/lit8 v1, p1, 0x1

    iget-object v2, v0, Lc5/i1;->h:[I

    invoke-static {v1, v2}, Ld7/j0;->c(I[I)I

    move-result v1

    aget v3, v2, v1

    iget-object v0, v0, Lc5/i1;->i:[Lc5/q1;

    aget-object v4, v0, v1

    sub-int/2addr p1, v3

    const/4 v5, 0x2

    if-ne p2, v5, :cond_17

    const/4 v6, 0x0

    goto :goto_18

    :cond_17
    move v6, p2

    :goto_18
    invoke-virtual {v4, p1, v6, p3}, Lc5/q1;->k(IIZ)I

    move-result p1

    const/4 v4, -0x1

    if-eq p1, v4, :cond_21

    add-int/2addr v3, p1

    return v3

    :cond_21
    iget-object p1, p0, Lc5/a;->c:Lg6/c0;

    if-eqz p3, :cond_2a

    invoke-interface {p1, v1}, Lg6/c0;->b(I)I

    move-result v1

    goto :goto_30

    :cond_2a
    if-lez v1, :cond_2f

    :goto_2c
    add-int/lit8 v1, v1, -0x1

    goto :goto_30

    :cond_2f
    const/4 v1, -0x1

    :goto_30
    if-eq v1, v4, :cond_44

    aget-object v3, v0, v1

    invoke-virtual {v3}, Lc5/q1;->p()Z

    move-result v3

    if-eqz v3, :cond_44

    if-eqz p3, :cond_41

    invoke-interface {p1, v1}, Lg6/c0;->b(I)I

    move-result v1

    goto :goto_30

    :cond_41
    if-lez v1, :cond_2f

    goto :goto_2c

    :cond_44
    if-eq v1, v4, :cond_50

    aget p1, v2, v1

    aget-object p2, v0, v1

    invoke-virtual {p2, p3}, Lc5/q1;->c(Z)I

    move-result p2

    add-int/2addr p2, p1

    return p2

    :cond_50
    if-ne p2, v5, :cond_57

    invoke-virtual {p0, p3}, Lc5/a;->c(Z)I

    move-result p1

    return p1

    :cond_57
    return v4
.end method

.method public final l(I)Ljava/lang/Object;
    .registers 6

    move-object v0, p0

    check-cast v0, Lc5/i1;

    add-int/lit8 v1, p1, 0x1

    iget-object v2, v0, Lc5/i1;->g:[I

    invoke-static {v1, v2}, Ld7/j0;->c(I[I)I

    move-result v1

    aget v2, v2, v1

    iget-object v3, v0, Lc5/i1;->i:[Lc5/q1;

    aget-object v3, v3, v1

    sub-int/2addr p1, v2

    invoke-virtual {v3, p1}, Lc5/q1;->l(I)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, v0, Lc5/i1;->j:[Ljava/lang/Object;

    aget-object v0, v0, v1

    invoke-static {v0, p1}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    return-object p1
.end method

.method public final m(ILc5/q1$c;J)Lc5/q1$c;
    .registers 10

    move-object v0, p0

    check-cast v0, Lc5/i1;

    add-int/lit8 v1, p1, 0x1

    iget-object v2, v0, Lc5/i1;->h:[I

    invoke-static {v1, v2}, Ld7/j0;->c(I[I)I

    move-result v1

    aget v2, v2, v1

    iget-object v3, v0, Lc5/i1;->g:[I

    aget v3, v3, v1

    iget-object v4, v0, Lc5/i1;->i:[Lc5/q1;

    aget-object v4, v4, v1

    sub-int/2addr p1, v2

    invoke-virtual {v4, p1, p2, p3, p4}, Lc5/q1;->m(ILc5/q1$c;J)Lc5/q1$c;

    iget-object p1, v0, Lc5/i1;->j:[Ljava/lang/Object;

    aget-object p1, p1, v1

    sget-object p3, Lc5/q1$c;->r:Ljava/lang/Object;

    iget-object p4, p2, Lc5/q1$c;->a:Ljava/lang/Object;

    invoke-virtual {p3, p4}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_28

    goto :goto_2e

    :cond_28
    iget-object p3, p2, Lc5/q1$c;->a:Ljava/lang/Object;

    invoke-static {p1, p3}, Landroid/util/Pair;->create(Ljava/lang/Object;Ljava/lang/Object;)Landroid/util/Pair;

    move-result-object p1

    :goto_2e
    iput-object p1, p2, Lc5/q1$c;->a:Ljava/lang/Object;

    iget p1, p2, Lc5/q1$c;->o:I

    add-int/2addr p1, v3

    iput p1, p2, Lc5/q1$c;->o:I

    iget p1, p2, Lc5/q1$c;->p:I

    add-int/2addr p1, v3

    iput p1, p2, Lc5/q1$c;->p:I

    return-object p2
.end method

.method public final q(IZ)I
    .registers 3

    if-eqz p2, :cond_9

    iget-object p2, p0, Lc5/a;->c:Lg6/c0;

    invoke-interface {p2, p1}, Lg6/c0;->c(I)I

    move-result p1

    return p1

    :cond_9
    iget p2, p0, Lc5/a;->b:I

    add-int/lit8 p2, p2, -0x1

    if-ge p1, p2, :cond_12

    add-int/lit8 p1, p1, 0x1

    return p1

    :cond_12
    const/4 p1, -0x1

    return p1
.end method
