###### Class j$.util.stream.o (j$.util.stream.o)
.class public final Lj$/util/stream/o;
.super Lj$/util/stream/c5;


# direct methods
.method public static U0(Lj$/util/stream/w3;Lj$/util/Spliterator;)Lj$/util/stream/l2;
    .registers 8

    new-instance v4, Lj$/time/format/b;

    const/16 v0, 0x11

    invoke-direct {v4, v0}, Lj$/time/format/b;-><init>(I)V

    new-instance v3, Lj$/time/format/b;

    const/16 v0, 0x12

    invoke-direct {v3, v0}, Lj$/time/format/b;-><init>(I)V

    new-instance v2, Lj$/time/format/b;

    const/16 v0, 0x13

    invoke-direct {v2, v0}, Lj$/time/format/b;-><init>(I)V

    invoke-static {v4}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v3}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-static {v2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v0, Lj$/util/stream/b4;

    sget-object v1, Lj$/util/stream/a7;->REFERENCE:Lj$/util/stream/a7;

    const/4 v5, 0x3

    invoke-direct/range {v0 .. v5}, Lj$/util/stream/b4;-><init>(Lj$/util/stream/a7;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, p0, p1}, Lj$/util/stream/w3;->i(Lj$/util/stream/w3;Lj$/util/Spliterator;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/util/Collection;

    new-instance p1, Lj$/util/stream/l2;

    invoke-direct {p1, p0}, Lj$/util/stream/l2;-><init>(Ljava/util/Collection;)V

    return-object p1
.end method


# virtual methods
.method public final N0(Lj$/util/stream/w3;Lj$/util/Spliterator;Ljava/util/function/IntFunction;)Lj$/util/stream/h2;
    .registers 8

    sget-object v0, Lj$/util/stream/z6;->DISTINCT:Lj$/util/stream/z6;

    move-object v1, p1

    check-cast v1, Lj$/util/stream/a;

    iget v2, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v2}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    const/4 v2, 0x0

    if-eqz v0, :cond_13

    invoke-virtual {p1, p2, v2, p3}, Lj$/util/stream/w3;->j0(Lj$/util/Spliterator;ZLjava/util/function/IntFunction;)Lj$/util/stream/h2;

    move-result-object p1

    return-object p1

    :cond_13
    sget-object p3, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v0, v1, Lj$/util/stream/a;->m:I

    invoke-virtual {p3, v0}, Lj$/util/stream/z6;->l(I)Z

    move-result p3

    if-eqz p3, :cond_22

    invoke-static {p1, p2}, Lj$/util/stream/o;->U0(Lj$/util/stream/w3;Lj$/util/Spliterator;)Lj$/util/stream/l2;

    move-result-object p1

    return-object p1

    :cond_22
    new-instance p3, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {p3, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>(Z)V

    new-instance v0, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {v0}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    new-instance v1, Lj$/util/concurrent/t;

    const/4 v3, 0x4

    invoke-direct {v1, v3, p3, v0}, Lj$/util/concurrent/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v3, Lj$/util/stream/q0;

    invoke-direct {v3, v1, v2}, Lj$/util/stream/q0;-><init>(Ljava/util/function/Consumer;Z)V

    invoke-virtual {v3, p1, p2}, Lj$/util/stream/r0;->a(Lj$/util/stream/w3;Lj$/util/Spliterator;)V

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-virtual {p3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_51

    new-instance p2, Ljava/util/HashSet;

    invoke-direct {p2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const/4 p1, 0x0

    invoke-virtual {p2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    move-object p1, p2

    :cond_51
    new-instance p2, Lj$/util/stream/l2;

    invoke-direct {p2, p1}, Lj$/util/stream/l2;-><init>(Ljava/util/Collection;)V

    return-object p2
.end method

.method public final O0(Lj$/util/stream/a;Lj$/util/Spliterator;)Lj$/util/Spliterator;
    .registers 5

    sget-object v0, Lj$/util/stream/z6;->DISTINCT:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_f

    invoke-virtual {p1, p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    return-object p1

    :cond_f
    sget-object v0, Lj$/util/stream/z6;->ORDERED:Lj$/util/stream/z6;

    iget v1, p1, Lj$/util/stream/a;->m:I

    invoke-virtual {v0, v1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_22

    invoke-static {p1, p2}, Lj$/util/stream/o;->U0(Lj$/util/stream/w3;Lj$/util/Spliterator;)Lj$/util/stream/l2;

    move-result-object p1

    invoke-virtual {p1}, Lj$/util/stream/l2;->spliterator()Lj$/util/Spliterator;

    move-result-object p1

    return-object p1

    :cond_22
    new-instance v0, Lj$/util/stream/i7;

    invoke-virtual {p1, p2}, Lj$/util/stream/a;->H0(Lj$/util/Spliterator;)Lj$/util/Spliterator;

    move-result-object p1

    new-instance p2, Lj$/util/concurrent/ConcurrentHashMap;

    invoke-direct {p2}, Lj$/util/concurrent/ConcurrentHashMap;-><init>()V

    invoke-direct {v0, p1, p2}, Lj$/util/stream/i7;-><init>(Lj$/util/Spliterator;Lj$/util/concurrent/ConcurrentHashMap;)V

    return-object v0
.end method

.method public final Q0(ILj$/util/stream/m5;)Lj$/util/stream/m5;
    .registers 4

    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lj$/util/stream/z6;->DISTINCT:Lj$/util/stream/z6;

    invoke-virtual {v0, p1}, Lj$/util/stream/z6;->l(I)Z

    move-result v0

    if-eqz v0, :cond_c

    return-object p2

    :cond_c
    sget-object v0, Lj$/util/stream/z6;->SORTED:Lj$/util/stream/z6;

    invoke-virtual {v0, p1}, Lj$/util/stream/z6;->l(I)Z

    move-result p1

    if-eqz p1, :cond_1a

    new-instance p1, Lj$/util/stream/m;

    invoke-direct {p1, p2}, Lj$/util/stream/m;-><init>(Lj$/util/stream/m5;)V

    return-object p1

    :cond_1a
    new-instance p1, Lj$/util/stream/n;

    invoke-direct {p1, p2}, Lj$/util/stream/n;-><init>(Lj$/util/stream/m5;)V

    return-object p1
.end method
