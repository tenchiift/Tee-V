###### Class bd.j (bd.j)
.class public final Lbd/j;
.super Ljava/lang/Object;


# direct methods
.method public static a(IILbd/a;)Lbd/b;
    .registers 5

    and-int/lit8 p1, p1, 0x2

    sget-object v0, Lbd/a;->a:Lbd/a;

    if-eqz p1, :cond_7

    move-object p2, v0

    :cond_7
    const/4 p1, -0x2

    const/4 v1, 0x1

    if-eq p0, p1, :cond_4a

    const/4 p1, -0x1

    if-eq p0, p1, :cond_38

    if-eqz p0, :cond_29

    const p1, 0x7fffffff

    if-eq p0, p1, :cond_23

    if-ne p2, v0, :cond_1d

    new-instance p1, Lbd/b;

    invoke-direct {p1, p0}, Lbd/b;-><init>(I)V

    return-object p1

    :cond_1d
    new-instance p1, Lbd/p;

    invoke-direct {p1, p0, p2}, Lbd/p;-><init>(ILbd/a;)V

    return-object p1

    :cond_23
    new-instance p0, Lbd/b;

    invoke-direct {p0, p1}, Lbd/b;-><init>(I)V

    return-object p0

    :cond_29
    if-ne p2, v0, :cond_32

    new-instance p0, Lbd/b;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lbd/b;-><init>(I)V

    return-object p0

    :cond_32
    new-instance p0, Lbd/p;

    invoke-direct {p0, v1, p2}, Lbd/p;-><init>(ILbd/a;)V

    return-object p0

    :cond_38
    if-ne p2, v0, :cond_42

    new-instance p0, Lbd/p;

    sget-object p1, Lbd/a;->b:Lbd/a;

    invoke-direct {p0, v1, p1}, Lbd/p;-><init>(ILbd/a;)V

    return-object p0

    :cond_42
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "CONFLATED capacity cannot be used with non-default onBufferOverflow"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_4a
    if-ne p2, v0, :cond_59

    new-instance p0, Lbd/b;

    sget-object p1, Lbd/g;->X8:Lbd/g$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget p1, Lbd/g$a;->b:I

    invoke-direct {p0, p1}, Lbd/b;-><init>(I)V

    return-object p0

    :cond_59
    new-instance p0, Lbd/p;

    invoke-direct {p0, v1, p2}, Lbd/p;-><init>(ILbd/a;)V

    return-object p0
.end method
