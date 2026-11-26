###### Class wc.q (wc.q)
.class public Lwc/q;
.super Lwc/m;


# direct methods
.method public static A(Ldc/r;I)Lwc/h;
    .registers 3

    if-ltz p1, :cond_16

    if-nez p1, :cond_5

    return-object p0

    :cond_5
    instance-of v0, p0, Lwc/d;

    if-eqz v0, :cond_10

    check-cast p0, Lwc/d;

    invoke-interface {p0, p1}, Lwc/d;->a(I)Lwc/h;

    move-result-object p0

    return-object p0

    :cond_10
    new-instance v0, Lwc/c;

    invoke-direct {v0, p0, p1}, Lwc/c;-><init>(Lwc/h;I)V

    return-object v0

    :cond_16
    const-string p0, "Requested element count "

    const-string v0, " is less than zero."

    invoke-static {p1, p0, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static B(Lwc/h;Lpc/l;)Lwc/f;
    .registers 4

    new-instance v0, Lwc/f;

    const/4 v1, 0x1

    invoke-direct {v0, p0, v1, p1}, Lwc/f;-><init>(Lwc/h;ZLpc/l;)V

    return-object v0
.end method

.method public static C(Lwc/h;Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, ""

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-interface {p0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v2, 0x0

    :goto_f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    const/4 v4, 0x1

    add-int/2addr v2, v4

    if-le v2, v4, :cond_20

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    :cond_20
    const/4 v4, 0x0

    invoke-static {v0, v3, v4}, Lh3/k;->a(Ljava/lang/Appendable;Ljava/lang/Object;Lpc/l;)V

    goto :goto_f

    :cond_25
    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/CharSequence;)Ljava/lang/Appendable;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static D(Lwc/h;Lpc/l;)Lwc/f;
    .registers 4

    new-instance v0, Lwc/t;

    invoke-direct {v0, p0, p1}, Lwc/t;-><init>(Lwc/h;Lpc/l;)V

    new-instance p0, Lsh/s1;

    const/4 p1, 0x4

    invoke-direct {p0, p1}, Lsh/s1;-><init>(I)V

    new-instance p1, Lwc/f;

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, p0}, Lwc/f;-><init>(Lwc/h;ZLpc/l;)V

    return-object p1
.end method

.method public static E(Lwc/h;I)Lwc/h;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lwc/h<",
            "+TT;>;I)",
            "Lwc/h<",
            "TT;>;"
        }
    .end annotation

    if-ltz p1, :cond_18

    if-nez p1, :cond_7

    sget-object p0, Lwc/e;->a:Lwc/e;

    return-object p0

    :cond_7
    instance-of v0, p0, Lwc/d;

    if-eqz v0, :cond_12

    check-cast p0, Lwc/d;

    invoke-interface {p0, p1}, Lwc/d;->b(I)Lwc/h;

    move-result-object p0

    return-object p0

    :cond_12
    new-instance v0, Lwc/s;

    invoke-direct {v0, p0, p1}, Lwc/s;-><init>(Lwc/h;I)V

    return-object v0

    :cond_18
    const-string p0, "Requested element count "

    const-string v0, " is less than zero."

    invoke-static {p1, p0, v0}, Landroidx/appcompat/widget/q;->d(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static F(Lwc/h;)Ljava/util/List;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lwc/h<",
            "+TT;>;)",
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation

    invoke-interface {p0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-nez v0, :cond_d

    sget-object p0, Ldc/u;->a:Ldc/u;

    return-object p0

    :cond_d
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_1c

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_1c
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_24
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_32

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_24

    :cond_32
    return-object v1
.end method

.method public static final G(Lwc/h;)Ljava/util/ArrayList;
    .registers 3

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_9
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_17
    return-object v0
.end method

.method public static z(Lwc/h;Ljava/lang/Object;)Z
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(",
            "Lwc/h<",
            "+TT;>;TT;)Z"
        }
    .end annotation

    invoke-interface {p0}, Lwc/h;->iterator()Ljava/util/Iterator;

    move-result-object p0

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_6
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    if-ltz v1, :cond_1c

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_22

    :cond_19
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_1c
    invoke-static {}, Ldc/l;->N()V

    const/4 p0, 0x0

    throw p0

    :cond_21
    const/4 v1, -0x1

    :goto_22
    if-ltz v1, :cond_26

    const/4 p0, 0x1

    return p0

    :cond_26
    return v0
.end method
