###### Class ag.z (ag.z)
.class public final Lag/z;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<Key:",
        "Ljava/lang/Object;",
        "Value:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation


# instance fields
.field public volatile a:I

.field public volatile b:Ljava/lang/Object;

.field public c:Ljava/util/HashMap;


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    sget-object p1, Ldc/v;->a:Ldc/v;

    iput-object p1, p0, Lag/z;->b:Ljava/lang/Object;

    return-void
.end method

.method public constructor <init>(Ljava/util/Map;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "TKey;+TValue;>;)V"
        }
    .end annotation

    const/4 v0, 0x3

    invoke-direct {p0, v0}, Lag/z;-><init>(I)V

    invoke-virtual {p0, p1}, Lag/z;->g(Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public final declared-synchronized a()V
    .registers 2

    monitor-enter p0

    :try_start_1
    iget v0, p0, Lag/z;->a:I
    :try_end_3
    .catchall {:try_start_1 .. :try_end_3} :catchall_13

    if-nez v0, :cond_7

    monitor-exit p0

    return-void

    :cond_7
    :try_start_7
    sget-object v0, Ldc/v;->a:Ldc/v;

    iput-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    const/4 v0, 0x0

    iput-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    const/4 v0, 0x0

    iput v0, p0, Lag/z;->a:I
    :try_end_11
    .catchall {:try_start_7 .. :try_end_11} :catchall_13

    monitor-exit p0

    return-void

    :catchall_13
    move-exception v0

    :try_start_14
    monitor-exit p0
    :try_end_15
    .catchall {:try_start_14 .. :try_end_15} :catchall_13

    throw v0
.end method

.method public final b(Lpc/l;)Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-TValue;",
            "Ljava/lang/Boolean;",
            ">;)",
            "Ljava/util/List<",
            "TValue;>;"
        }
    .end annotation

    iget v0, p0, Lag/z;->a:I

    if-nez v0, :cond_7

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1

    :cond_7
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v0, :cond_35

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1a
    :goto_1a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_1a

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1a

    :cond_34
    return-object v1

    :cond_35
    monitor-enter p0

    :try_start_36
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_47
    :goto_47
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_63

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {p1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_47

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_60
    .catchall {:try_start_36 .. :try_end_60} :catchall_61

    goto :goto_47

    :catchall_61
    move-exception p1

    goto :goto_65

    :cond_63
    monitor-exit p0

    return-object v1

    :goto_65
    monitor-exit p0

    throw p1
.end method

.method public final c(Lpc/l;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/l<",
            "-",
            "Lag/z<",
            "TKey;TValue;>.a;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    iget v0, p0, Lag/z;->a:I

    if-nez v0, :cond_5

    goto :goto_2e

    :cond_5
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v0, :cond_2f

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v2, Lag/z$a;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lag/z$a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_11

    :cond_2e
    :goto_2e
    return-void

    :cond_2f
    monitor-enter p0

    :try_start_30
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_59

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    new-instance v2, Lag/z$a;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-direct {v2, v3, v1}, Lag/z$a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {p1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3a

    :catchall_57
    move-exception p1

    goto :goto_5d

    :cond_59
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_5b
    .catchall {:try_start_30 .. :try_end_5b} :catchall_57

    monitor-exit p0

    return-void

    :goto_5d
    monitor-exit p0

    throw p1
.end method

.method public final d(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TKey;)TValue;"
        }
    .end annotation

    iget v0, p0, Lag/z;->a:I

    if-nez v0, :cond_6

    const/4 p1, 0x0

    return-object p1

    :cond_6
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v0, :cond_f

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1

    :cond_f
    monitor-enter p0

    :try_start_10
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_16
    .catchall {:try_start_10 .. :try_end_16} :catchall_18

    monitor-exit p0

    return-object p1

    :catchall_18
    move-exception p1

    monitor-exit p0

    throw p1
.end method

.method public final e()Ljava/util/List;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lag/z<",
            "TKey;TValue;>.a;>;"
        }
    .end annotation

    iget v0, p0, Lag/z;->a:I

    if-nez v0, :cond_7

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0

    :cond_7
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v0, :cond_3a

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_1c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    new-instance v3, Lag/z$a;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Lag/z$a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1c

    :cond_39
    return-object v1

    :cond_3a
    monitor-enter p0

    :try_start_3b
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-direct {v1, v2}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4e
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    new-instance v3, Lag/z$a;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    invoke-direct {v3, v4, v2}, Lag/z$a;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_6a
    .catchall {:try_start_3b .. :try_end_6a} :catchall_6b

    goto :goto_4e

    :catchall_6b
    move-exception v0

    goto :goto_6f

    :cond_6d
    monitor-exit p0

    return-object v1

    :goto_6f
    monitor-exit p0

    throw v0
.end method

.method public final declared-synchronized f(Ljava/lang/Object;Lpc/a;)Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TKey;",
            "Lpc/a<",
            "+TValue;>;)TValue;"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v0, :cond_48

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_42

    if-eqz v1, :cond_d

    monitor-exit p0

    return-object v1

    :cond_d
    :try_start_d
    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1e

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    goto :goto_2d

    :cond_1e
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    move-object v0, v2

    :goto_2d
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I

    iget p1, p0, Lag/z;->a:I

    const/16 v1, 0x10

    if-le p1, v1, :cond_44

    iput-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    const/4 p1, 0x0

    iput-object p1, p0, Lag/z;->b:Ljava/lang/Object;

    goto :goto_46

    :catchall_42
    move-exception p1

    goto :goto_61

    :cond_44
    iput-object v0, p0, Lag/z;->b:Ljava/lang/Object;
    :try_end_46
    .catchall {:try_start_d .. :try_end_46} :catchall_42

    :goto_46
    monitor-exit p0

    return-object p2

    :cond_48
    :try_start_48
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1
    :try_end_4e
    .catchall {:try_start_48 .. :try_end_4e} :catchall_42

    if-eqz v1, :cond_52

    monitor-exit p0

    return-object v1

    :cond_52
    :try_start_52
    invoke-interface {p2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object p2

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I
    :try_end_5f
    .catchall {:try_start_52 .. :try_end_5f} :catchall_42

    monitor-exit p0

    return-object p2

    :goto_61
    :try_start_61
    monitor-exit p0
    :try_end_62
    .catchall {:try_start_61 .. :try_end_62} :catchall_42

    throw p1
.end method

.method public final declared-synchronized g(Ljava/util/Map;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "TKey;+TValue;>;)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_33

    if-eqz v0, :cond_9

    monitor-exit p0

    return-void

    :cond_9
    :try_start_9
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v0, :cond_38

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    invoke-interface {p1}, Ljava/util/Map;->size()I

    move-result v2

    add-int/2addr v1, v2

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {v2}, Ljava/util/HashMap;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I

    iget p1, p0, Lag/z;->a:I

    const/16 v0, 0x10

    if-le p1, v0, :cond_35

    iput-object v2, p0, Lag/z;->c:Ljava/util/HashMap;

    const/4 p1, 0x0

    iput-object p1, p0, Lag/z;->b:Ljava/lang/Object;

    goto :goto_60

    :catchall_33
    move-exception p1

    goto :goto_62

    :cond_35
    iput-object v2, p0, Lag/z;->b:Ljava/lang/Object;

    goto :goto_60

    :cond_38
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_42
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_5a

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    invoke-interface {v0, v2, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_42

    :cond_5a
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I
    :try_end_60
    .catchall {:try_start_9 .. :try_end_60} :catchall_33

    :goto_60
    monitor-exit p0

    return-void

    :goto_62
    :try_start_62
    monitor-exit p0
    :try_end_63
    .catchall {:try_start_62 .. :try_end_63} :catchall_33

    throw p1
.end method

.method public final declared-synchronized h(Ljava/util/ArrayList;)V
    .registers 6

    monitor-enter p0

    :try_start_1
    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_5
    .catchall {:try_start_1 .. :try_end_5} :catchall_2a

    if-eqz v0, :cond_9

    monitor-exit p0

    return-void

    :cond_9
    :try_start_9
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    const/4 v1, 0x0

    if-eqz v0, :cond_35

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v2

    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3, v2}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {v3, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_1e
    if-ge v1, v0, :cond_2c

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    invoke-virtual {v3, v2}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1e

    :catchall_2a
    move-exception p1

    goto :goto_4f

    :cond_2c
    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I

    iput-object v3, p0, Lag/z;->b:Ljava/lang/Object;

    goto :goto_4d

    :cond_35
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_3b
    if-ge v1, v2, :cond_47

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    invoke-interface {v0, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3b

    :cond_47
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I
    :try_end_4d
    .catchall {:try_start_9 .. :try_end_4d} :catchall_2a

    :goto_4d
    monitor-exit p0

    return-void

    :goto_4f
    :try_start_4f
    monitor-exit p0
    :try_end_50
    .catchall {:try_start_4f .. :try_end_50} :catchall_2a

    throw p1
.end method

.method public final declared-synchronized i(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TKey;TValue;)V"
        }
    .end annotation

    monitor-enter p0

    if-nez p2, :cond_b

    :try_start_3
    iget v0, p0, Lag/z;->a:I
    :try_end_5
    .catchall {:try_start_3 .. :try_end_5} :catchall_9

    if-nez v0, :cond_b

    monitor-exit p0

    return-void

    :catchall_9
    move-exception p1

    goto :goto_5c

    :cond_b
    :try_start_b
    iget-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    if-eqz v0, :cond_49

    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1c

    new-instance v0, Ljava/util/HashMap;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    goto :goto_2b

    :cond_1c
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v1

    add-int/lit8 v1, v1, 0x1

    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2, v1}, Ljava/util/HashMap;-><init>(I)V

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    move-object v0, v2

    :goto_2b
    if-nez p2, :cond_31

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_34

    :cond_31
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_34
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I

    iget p1, p0, Lag/z;->a:I

    const/16 p2, 0x10

    if-le p1, p2, :cond_46

    iput-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    const/4 p1, 0x0

    iput-object p1, p0, Lag/z;->b:Ljava/lang/Object;

    goto :goto_5a

    :cond_46
    iput-object v0, p0, Lag/z;->b:Ljava/lang/Object;

    goto :goto_5a

    :cond_49
    iget-object v0, p0, Lag/z;->c:Ljava/util/HashMap;

    if-nez p2, :cond_51

    invoke-interface {v0, p1}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_54

    :cond_51
    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_54
    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result p1

    iput p1, p0, Lag/z;->a:I
    :try_end_5a
    .catchall {:try_start_b .. :try_end_5a} :catchall_9

    :goto_5a
    monitor-exit p0

    return-void

    :goto_5c
    :try_start_5c
    monitor-exit p0
    :try_end_5d
    .catchall {:try_start_5c .. :try_end_5d} :catchall_9

    throw p1
.end method

###### Class ag.z.a (ag.z$a)
.class public final Lag/z$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TKey;"
        }
    .end annotation
.end field

.field public final b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TValue;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lag/z$a;->a:Ljava/lang/Object;

    iput-object p2, p0, Lag/z$a;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lag/z$a;->a:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, "="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lag/z$a;->b:Ljava/lang/Object;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
