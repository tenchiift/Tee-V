###### Class q9.c (q9.c)
.class public abstract Lq9/c;
.super Lq9/e;


# virtual methods
.method public final k()Ljava/util/Map;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "TK;",
            "Ljava/util/Collection<",
            "TV;>;>;"
        }
    .end annotation

    iget-object v0, p0, Lq9/g;->c:Ljava/util/Map;

    if-nez v0, :cond_29

    move-object v0, p0

    check-cast v0, Lq9/h0;

    iget-object v1, v0, Lq9/e;->d:Ljava/util/Map;

    instance-of v2, v1, Ljava/util/NavigableMap;

    if-eqz v2, :cond_15

    new-instance v2, Lq9/e$d;

    check-cast v1, Ljava/util/NavigableMap;

    invoke-direct {v2, v0, v1}, Lq9/e$d;-><init>(Lq9/h0;Ljava/util/NavigableMap;)V

    goto :goto_26

    :cond_15
    instance-of v2, v1, Ljava/util/SortedMap;

    if-eqz v2, :cond_21

    new-instance v2, Lq9/e$g;

    check-cast v1, Ljava/util/SortedMap;

    invoke-direct {v2, v0, v1}, Lq9/e$g;-><init>(Lq9/h0;Ljava/util/SortedMap;)V

    goto :goto_26

    :cond_21
    new-instance v2, Lq9/e$a;

    invoke-direct {v2, v0, v1}, Lq9/e$a;-><init>(Lq9/h0;Ljava/util/Map;)V

    :goto_26
    iput-object v2, p0, Lq9/g;->c:Ljava/util/Map;

    return-object v2

    :cond_29
    return-object v0
.end method
