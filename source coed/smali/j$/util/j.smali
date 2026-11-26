###### Class j$.util.j (j$.util.j)
.class public final Lj$/util/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Map;
.implements Ljava/io/Serializable;
.implements Lj$/util/Map;


# static fields
.field private static final serialVersionUID:J = 0x1b73f9094b4b397bL


# instance fields
.field public final a:Ljava/util/Map;

.field public final b:Lj$/util/j;

.field public transient c:Lj$/util/l;

.field public transient d:Lj$/util/l;

.field public transient e:Lj$/util/h;


# direct methods
.method public constructor <init>(Ljava/util/Map;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/Map;

    iput-object p1, p0, Lj$/util/j;->a:Ljava/util/Map;

    iput-object p0, p0, Lj$/util/j;->b:Lj$/util/j;

    return-void
.end method

.method private writeObject(Ljava/io/ObjectOutputStream;)V
    .registers 3

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    invoke-virtual {p1}, Ljava/io/ObjectOutputStream;->defaultWriteObject()V

    monitor-exit v0

    return-void

    :catchall_8
    move-exception p1

    monitor-exit v0
    :try_end_a
    .catchall {:try_start_3 .. :try_end_a} :catchall_8

    throw p1
.end method


# virtual methods
.method public final clear()V
    .registers 3

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->clear()V

    monitor-exit v0

    return-void

    :catchall_a
    move-exception v1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw v1
.end method

.method public final compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    instance-of v2, v1, Lj$/util/Map;

    if-eqz v2, :cond_10

    check-cast v1, Lj$/util/Map;

    invoke-interface {v1, p1, p2}, Lj$/util/Map;->compute(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_3f

    :cond_10
    instance-of v2, v1, Ljava/util/concurrent/ConcurrentMap;

    if-eqz v2, :cond_3b

    check-cast v1, Ljava/util/concurrent/ConcurrentMap;

    :cond_16
    invoke-interface {v1, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    :cond_1a
    invoke-interface {p2, p1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-eqz v3, :cond_31

    if-eqz v2, :cond_29

    invoke-interface {v1, p1, v2, v3}, Ljava/util/concurrent/ConcurrentMap;->replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_2f

    :cond_29
    invoke-interface {v1, p1, v3}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_1a

    :goto_2f
    move-object p1, v3

    goto :goto_3f

    :cond_31
    if-eqz v2, :cond_39

    invoke-interface {v1, p1, v2}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_16

    :cond_39
    const/4 p1, 0x0

    goto :goto_3f

    :cond_3b
    invoke-static {v1, p1, p2}, Lj$/util/Map$-CC;->$default$compute(Ljava/util/Map;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    :goto_3f
    monitor-exit v0

    return-object p1

    :catchall_41
    move-exception p1

    monitor-exit v0
    :try_end_43
    .catchall {:try_start_3 .. :try_end_43} :catchall_41

    throw p1
.end method

.method public final computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    instance-of v2, v1, Lj$/util/Map;

    if-eqz v2, :cond_10

    check-cast v1, Lj$/util/Map;

    invoke-interface {v1, p1, p2}, Lj$/util/Map;->computeIfAbsent(Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_33

    :cond_10
    instance-of v2, v1, Ljava/util/concurrent/ConcurrentMap;

    if-eqz v2, :cond_2f

    check-cast v1, Ljava/util/concurrent/ConcurrentMap;

    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v1, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-nez v2, :cond_2d

    invoke-interface {p2, p1}, Ljava/util/function/Function;->apply(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    if-eqz p2, :cond_2d

    invoke-interface {v1, p1, p2}, Ljava/util/concurrent/ConcurrentMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-nez p1, :cond_33

    move-object p1, p2

    goto :goto_33

    :cond_2d
    move-object p1, v2

    goto :goto_33

    :cond_2f
    invoke-static {v1, p1, p2}, Lj$/util/Map$-CC;->$default$computeIfAbsent(Ljava/util/Map;Ljava/lang/Object;Ljava/util/function/Function;)Ljava/lang/Object;

    move-result-object p1

    :cond_33
    :goto_33
    monitor-exit v0

    return-object p1

    :catchall_35
    move-exception p1

    monitor-exit v0
    :try_end_37
    .catchall {:try_start_3 .. :try_end_37} :catchall_35

    throw p1
.end method

.method public final computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 7

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    instance-of v2, v1, Lj$/util/Map;

    if-eqz v2, :cond_10

    check-cast v1, Lj$/util/Map;

    invoke-interface {v1, p1, p2}, Lj$/util/Map;->computeIfPresent(Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_3a

    :cond_10
    instance-of v2, v1, Ljava/util/concurrent/ConcurrentMap;

    if-eqz v2, :cond_36

    check-cast v1, Ljava/util/concurrent/ConcurrentMap;

    invoke-static {p2}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_19
    invoke-interface {v1, p1}, Ljava/util/concurrent/ConcurrentMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_34

    invoke-interface {p2, p1, v2}, Ljava/util/function/BiFunction;->apply(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_2c

    invoke-interface {v1, p1, v2}, Ljava/util/concurrent/ConcurrentMap;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    goto :goto_32

    :cond_2c
    invoke-interface {v1, p1, v2, v3}, Ljava/util/concurrent/ConcurrentMap;->replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_19

    :goto_32
    move-object p1, v3

    goto :goto_3a

    :cond_34
    const/4 p1, 0x0

    goto :goto_3a

    :cond_36
    invoke-static {v1, p1, p2}, Lj$/util/Map$-CC;->$default$computeIfPresent(Ljava/util/Map;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    :goto_3a
    monitor-exit v0

    return-object p1

    :catchall_3c
    move-exception p1

    monitor-exit v0
    :try_end_3e
    .catchall {:try_start_3 .. :try_end_3e} :catchall_3c

    throw p1
.end method

.method public final containsKey(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final containsValue(Ljava/lang/Object;)Z
    .registers 4

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->containsValue(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final entrySet()Ljava/util/Set;
    .registers 5

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->d:Lj$/util/l;

    if-nez v1, :cond_19

    new-instance v1, Lj$/util/l;

    iget-object v2, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    iget-object v3, p0, Lj$/util/j;->b:Lj$/util/j;

    invoke-direct {v1, v2, v3}, Lj$/util/h;-><init>(Ljava/util/Collection;Ljava/lang/Object;)V

    iput-object v1, p0, Lj$/util/j;->d:Lj$/util/l;

    goto :goto_19

    :catchall_17
    move-exception v1

    goto :goto_1d

    :cond_19
    :goto_19
    iget-object v1, p0, Lj$/util/j;->d:Lj$/util/l;

    monitor-exit v0

    return-object v1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_17

    throw v1
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_4

    const/4 p1, 0x1

    return p1

    :cond_4
    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_7
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->equals(Ljava/lang/Object;)Z

    move-result p1

    monitor-exit v0

    return p1

    :catchall_f
    move-exception p1

    monitor-exit v0
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_f

    throw p1
.end method

.method public final forEach(Ljava/util/function/BiConsumer;)V
    .registers 4

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-static {v1, p1}, Lj$/util/Map$-EL;->a(Ljava/util/Map;Ljava/util/function/BiConsumer;)V

    monitor-exit v0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p1
.end method

.method public final get(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final getOrDefault(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-static {v1, p1, p2}, Lj$/util/Map$-EL;->getOrDefault(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final hashCode()I
    .registers 3

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->hashCode()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public final isEmpty()Z
    .registers 3

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public final keySet()Ljava/util/Set;
    .registers 5

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->c:Lj$/util/l;

    if-nez v1, :cond_19

    new-instance v1, Lj$/util/l;

    iget-object v2, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    iget-object v3, p0, Lj$/util/j;->b:Lj$/util/j;

    invoke-direct {v1, v2, v3}, Lj$/util/h;-><init>(Ljava/util/Collection;Ljava/lang/Object;)V

    iput-object v1, p0, Lj$/util/j;->c:Lj$/util/l;

    goto :goto_19

    :catchall_17
    move-exception v1

    goto :goto_1d

    :cond_19
    :goto_19
    iget-object v1, p0, Lj$/util/j;->c:Lj$/util/l;

    monitor-exit v0

    return-object v1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_17

    throw v1
.end method

.method public final merge(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-static {v1, p1, p2, p3}, Lj$/util/Map$-EL;->b(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Ljava/util/function/BiFunction;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final putAll(Ljava/util/Map;)V
    .registers 4

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    monitor-exit v0

    return-void

    :catchall_a
    move-exception p1

    monitor-exit v0
    :try_end_c
    .catchall {:try_start_3 .. :try_end_c} :catchall_a

    throw p1
.end method

.method public final putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-static {v1, p1, p2}, Lj$/util/Map$-EL;->putIfAbsent(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final remove(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    monitor-exit v0

    return-object p1

    :catchall_b
    move-exception p1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw p1
.end method

.method public final remove(Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 6

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    instance-of v2, v1, Lj$/util/Map;

    if-eqz v2, :cond_10

    check-cast v1, Lj$/util/Map;

    invoke-interface {v1, p1, p2}, Lj$/util/Map;->remove(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    goto :goto_14

    :cond_10
    invoke-static {v1, p1, p2}, Lj$/util/Map$-CC;->$default$remove(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    :goto_14
    monitor-exit v0

    return p1

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public final replace(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    instance-of v2, v1, Lj$/util/Map;

    if-eqz v2, :cond_10

    check-cast v1, Lj$/util/Map;

    invoke-interface {v1, p1, p2}, Lj$/util/Map;->replace(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    goto :goto_14

    :cond_10
    invoke-static {v1, p1, p2}, Lj$/util/Map$-CC;->$default$replace(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    :goto_14
    monitor-exit v0

    return-object p1

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public final replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 7

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    instance-of v2, v1, Lj$/util/Map;

    if-eqz v2, :cond_10

    check-cast v1, Lj$/util/Map;

    invoke-interface {v1, p1, p2, p3}, Lj$/util/Map;->replace(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    goto :goto_14

    :cond_10
    invoke-static {v1, p1, p2, p3}, Lj$/util/Map$-CC;->$default$replace(Ljava/util/Map;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    :goto_14
    monitor-exit v0

    return p1

    :catchall_16
    move-exception p1

    monitor-exit v0
    :try_end_18
    .catchall {:try_start_3 .. :try_end_18} :catchall_16

    throw p1
.end method

.method public final replaceAll(Ljava/util/function/BiFunction;)V
    .registers 6

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    instance-of v2, v1, Lj$/util/Map;

    if-eqz v2, :cond_f

    check-cast v1, Lj$/util/Map;

    invoke-interface {v1, p1}, Lj$/util/Map;->replaceAll(Ljava/util/function/BiFunction;)V

    goto :goto_2f

    :cond_f
    instance-of v2, v1, Ljava/util/concurrent/ConcurrentMap;

    if-eqz v2, :cond_2c

    check-cast v1, Ljava/util/concurrent/ConcurrentMap;

    invoke-static {p1}, Lj$/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v2, Lj$/util/concurrent/t;

    const/4 v3, 0x0

    invoke-direct {v2, v3, v1, p1}, Lj$/util/concurrent/t;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    instance-of p1, v1, Lj$/util/concurrent/u;

    if-eqz p1, :cond_28

    check-cast v1, Lj$/util/concurrent/u;

    invoke-interface {v1, v2}, Lj$/util/Map;->forEach(Ljava/util/function/BiConsumer;)V

    goto :goto_2f

    :cond_28
    invoke-static {v1, v2}, Lj$/com/android/tools/r8/a;->i(Ljava/util/concurrent/ConcurrentMap;Ljava/util/function/BiConsumer;)V

    goto :goto_2f

    :cond_2c
    invoke-static {v1, p1}, Lj$/util/Map$-CC;->$default$replaceAll(Ljava/util/Map;Ljava/util/function/BiFunction;)V

    :goto_2f
    monitor-exit v0

    return-void

    :catchall_31
    move-exception p1

    monitor-exit v0
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_31

    throw p1
.end method

.method public final size()I
    .registers 3

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    monitor-exit v0

    return v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    monitor-exit v0
    :try_end_d
    .catchall {:try_start_3 .. :try_end_d} :catchall_b

    throw v1
.end method

.method public final values()Ljava/util/Collection;
    .registers 5

    iget-object v0, p0, Lj$/util/j;->b:Lj$/util/j;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lj$/util/j;->e:Lj$/util/h;

    if-nez v1, :cond_19

    new-instance v1, Lj$/util/h;

    iget-object v2, p0, Lj$/util/j;->a:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    iget-object v3, p0, Lj$/util/j;->b:Lj$/util/j;

    invoke-direct {v1, v2, v3}, Lj$/util/h;-><init>(Ljava/util/Collection;Ljava/lang/Object;)V

    iput-object v1, p0, Lj$/util/j;->e:Lj$/util/h;

    goto :goto_19

    :catchall_17
    move-exception v1

    goto :goto_1d

    :cond_19
    :goto_19
    iget-object v1, p0, Lj$/util/j;->e:Lj$/util/h;

    monitor-exit v0

    return-object v1

    :goto_1d
    monitor-exit v0
    :try_end_1e
    .catchall {:try_start_3 .. :try_end_1e} :catchall_17

    throw v1
.end method
