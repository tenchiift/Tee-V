###### Class v.f (v.f)
.class public Lv/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:Lw/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lw/b<",
            "TK;TV;>;"
        }
    .end annotation
.end field

.field public final c:Landroidx/lifecycle/s;

.field public d:I

.field public e:I

.field public f:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lv/f;->a:I

    if-lez p1, :cond_16

    new-instance p1, Lw/b;

    invoke-direct {p1}, Lw/b;-><init>()V

    iput-object p1, p0, Lv/f;->b:Lw/b;

    new-instance p1, Landroidx/lifecycle/s;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lv/f;->c:Landroidx/lifecycle/s;

    return-void

    :cond_16
    const-string p1, "maxSize <= 0"

    invoke-static {p1}, Ljd/a;->h(Ljava/lang/String;)V

    const/4 p1, 0x0

    throw p1
.end method


# virtual methods
.method public a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    return-void
.end method

.method public final b(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;)TV;"
        }
    .end annotation

    iget-object v0, p0, Lv/f;->c:Landroidx/lifecycle/s;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lv/f;->b:Lw/b;

    iget-object v1, v1, Lw/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_17

    iget v1, p0, Lv/f;->e:I

    add-int/lit8 v1, v1, 0x1

    iput v1, p0, Lv/f;->e:I
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_15

    monitor-exit v0

    return-object p1

    :catchall_15
    move-exception p1

    goto :goto_20

    :cond_17
    :try_start_17
    iget p1, p0, Lv/f;->f:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lv/f;->f:I
    :try_end_1d
    .catchall {:try_start_17 .. :try_end_1d} :catchall_15

    monitor-exit v0

    const/4 p1, 0x0

    return-object p1

    :goto_20
    monitor-exit v0

    throw p1
.end method

.method public final c(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)TV;"
        }
    .end annotation

    iget-object v0, p0, Lv/f;->c:Landroidx/lifecycle/s;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lv/f;->d:I

    invoke-virtual {p0, p1, p2}, Lv/f;->e(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v2

    add-int/2addr v1, v2

    iput v1, p0, Lv/f;->d:I

    iget-object v1, p0, Lv/f;->b:Lw/b;

    iget-object v1, v1, Lw/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1, p2}, Ljava/util/AbstractMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_22

    iget v2, p0, Lv/f;->d:I

    invoke-virtual {p0, p1, v1}, Lv/f;->e(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, p0, Lv/f;->d:I

    goto :goto_22

    :catchall_20
    move-exception p1

    goto :goto_30

    :cond_22
    :goto_22
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_24
    .catchall {:try_start_3 .. :try_end_24} :catchall_20

    monitor-exit v0

    if-eqz v1, :cond_2a

    invoke-virtual {p0, p1, v1, p2}, Lv/f;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_2a
    iget p1, p0, Lv/f;->a:I

    invoke-virtual {p0, p1}, Lv/f;->g(I)V

    return-object v1

    :goto_30
    monitor-exit v0

    throw p1
.end method

.method public final d(Lcoil/memory/MemoryCache$Key;)V
    .registers 6

    iget-object v0, p0, Lv/f;->c:Landroidx/lifecycle/s;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lv/f;->b:Lw/b;

    iget-object v1, v1, Lw/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1, p1}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-eqz v1, :cond_19

    iget v2, p0, Lv/f;->d:I

    invoke-virtual {p0, p1, v1}, Lv/f;->e(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v3

    sub-int/2addr v2, v3

    iput v2, p0, Lv/f;->d:I

    goto :goto_19

    :catchall_17
    move-exception p1

    goto :goto_23

    :cond_19
    :goto_19
    sget-object v2, Lcc/r;->a:Lcc/r;
    :try_end_1b
    .catchall {:try_start_3 .. :try_end_1b} :catchall_17

    monitor-exit v0

    if-eqz v1, :cond_22

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v1, v0}, Lv/f;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_22
    return-void

    :goto_23
    monitor-exit v0

    throw p1
.end method

.method public final e(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)I"
        }
    .end annotation

    invoke-virtual {p0, p1, p2}, Lv/f;->f(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v0

    if-ltz v0, :cond_7

    return v0

    :cond_7
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Negative size: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const/16 p1, 0x3d

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public f(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TK;TV;)I"
        }
    .end annotation

    const/4 p1, 0x1

    return p1
.end method

.method public final g(I)V
    .registers 7

    :goto_0
    iget-object v0, p0, Lv/f;->c:Landroidx/lifecycle/s;

    monitor-enter v0

    :try_start_3
    iget v1, p0, Lv/f;->d:I

    if-ltz v1, :cond_59

    iget-object v1, p0, Lv/f;->b:Lw/b;

    iget-object v1, v1, Lw/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_18

    iget v1, p0, Lv/f;->d:I

    if-nez v1, :cond_59

    goto :goto_18

    :catchall_16
    move-exception p1

    goto :goto_61

    :cond_18
    :goto_18
    iget v1, p0, Lv/f;->d:I

    if-le v1, p1, :cond_57

    iget-object v1, p0, Lv/f;->b:Lw/b;

    iget-object v1, v1, Lw/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/AbstractMap;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_27

    goto :goto_57

    :cond_27
    iget-object v1, p0, Lv/f;->b:Lw/b;

    iget-object v1, v1, Lw/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-static {v1}, Ldc/s;->d0(Ljava/util/Set;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;
    :try_end_35
    .catchall {:try_start_3 .. :try_end_35} :catchall_16

    if-nez v1, :cond_39

    monitor-exit v0

    return-void

    :cond_39
    :try_start_39
    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    iget-object v3, p0, Lv/f;->b:Lw/b;

    iget-object v3, v3, Lw/b;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/AbstractMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget v3, p0, Lv/f;->d:I

    invoke-virtual {p0, v2, v1}, Lv/f;->e(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result v4

    sub-int/2addr v3, v4

    iput v3, p0, Lv/f;->d:I
    :try_end_51
    .catchall {:try_start_39 .. :try_end_51} :catchall_16

    monitor-exit v0

    const/4 v0, 0x0

    invoke-virtual {p0, v2, v1, v0}, Lv/f;->a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_0

    :cond_57
    :goto_57
    monitor-exit v0

    return-void

    :cond_59
    :try_start_59
    const-string p1, "LruCache.sizeOf() is reporting inconsistent results!"

    new-instance v1, Ljava/lang/IllegalStateException;

    invoke-direct {v1, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1
    :try_end_61
    .catchall {:try_start_59 .. :try_end_61} :catchall_16

    :goto_61
    monitor-exit v0

    throw p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    const-string v0, "LruCache[maxSize="

    iget-object v1, p0, Lv/f;->c:Landroidx/lifecycle/s;

    monitor-enter v1

    :try_start_5
    iget v2, p0, Lv/f;->e:I

    iget v3, p0, Lv/f;->f:I

    add-int/2addr v3, v2

    if-eqz v3, :cond_12

    mul-int/lit8 v2, v2, 0x64

    div-int/2addr v2, v3

    goto :goto_13

    :catchall_10
    move-exception v0

    goto :goto_44

    :cond_12
    const/4 v2, 0x0

    :goto_13
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v0, p0, Lv/f;->a:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",hits="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lv/f;->e:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",misses="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v0, p0, Lv/f;->f:I

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ",hitRate="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "%]"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0
    :try_end_42
    .catchall {:try_start_5 .. :try_end_42} :catchall_10

    monitor-exit v1

    return-object v0

    :goto_44
    monitor-exit v1

    throw v0
.end method
