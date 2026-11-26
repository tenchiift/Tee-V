###### Class ec.a (ec.a)
.class public abstract Lec/a;
.super Ldc/g;


# virtual methods
.method public final contains(Ljava/lang/Object;)Z
    .registers 5

    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Ljava/util/Map$Entry;

    move-object v0, p0

    check-cast v0, Lec/d;

    iget-object v0, v0, Lec/d;->a:Lec/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lec/c;->s(Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_1b

    return v1

    :cond_1b
    iget-object v0, v0, Lec/c;->b:[Ljava/lang/Object;

    aget-object v0, v0, v2

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public final remove(Ljava/lang/Object;)Z
    .registers 6

    instance-of v0, p1, Ljava/util/Map$Entry;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    check-cast p1, Ljava/util/Map$Entry;

    move-object v0, p0

    check-cast v0, Lec/d;

    iget-object v0, v0, Lec/d;->a:Lec/c;

    invoke-virtual {v0}, Lec/c;->p()V

    invoke-interface {p1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v0, v2}, Lec/c;->s(Ljava/lang/Object;)I

    move-result v2

    if-gez v2, :cond_1b

    goto :goto_29

    :cond_1b
    iget-object v3, v0, Lec/c;->b:[Ljava/lang/Object;

    aget-object v3, v3, v2

    invoke-interface {p1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object p1

    invoke-static {v3, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2a

    :goto_29
    return v1

    :cond_2a
    invoke-virtual {v0, v2}, Lec/c;->w(I)V

    const/4 p1, 0x1

    return p1
.end method
