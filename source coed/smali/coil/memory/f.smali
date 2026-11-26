###### Class coil.memory.f (coil.memory.f)
.class public final Lcoil/memory/f;
.super Ljava/lang/Object;

# interfaces
.implements Lcoil/memory/h;


# instance fields
.field public final a:Ljava/util/LinkedHashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashMap<",
            "Lcoil/memory/MemoryCache$Key;",
            "Ljava/util/ArrayList<",
            "Lcoil/memory/f$a;",
            ">;>;"
        }
    .end annotation
.end field

.field public b:I


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lcoil/memory/f;->a:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final declared-synchronized a(I)V
    .registers 3

    monitor-enter p0

    const/16 v0, 0xa

    if-lt p1, v0, :cond_10

    const/16 v0, 0x14

    if-eq p1, v0, :cond_10

    :try_start_9
    invoke-virtual {p0}, Lcoil/memory/f;->e()V

    goto :goto_10

    :catchall_d
    move-exception p1

    monitor-exit p0
    :try_end_f
    .catchall {:try_start_9 .. :try_end_f} :catchall_d

    throw p1

    :cond_10
    :goto_10
    monitor-exit p0

    return-void
.end method

.method public final declared-synchronized b(Lcoil/memory/MemoryCache$Key;)Lcoil/memory/MemoryCache$b;
    .registers 8

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcoil/memory/f;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/util/ArrayList;
    :try_end_9
    .catchall {:try_start_1 .. :try_end_9} :catchall_2d

    const/4 v0, 0x0

    if-nez p1, :cond_e

    monitor-exit p0

    return-object v0

    :cond_e
    :try_start_e
    invoke-interface {p1}, Ljava/util/Collection;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_13
    if-ge v2, v1, :cond_37

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcoil/memory/f$a;

    iget-object v4, v3, Lcoil/memory/f$a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v4}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/Bitmap;

    if-eqz v4, :cond_2f

    new-instance v5, Lcoil/memory/MemoryCache$b;

    iget-object v3, v3, Lcoil/memory/f$a;->c:Ljava/util/Map;

    invoke-direct {v5, v4, v3}, Lcoil/memory/MemoryCache$b;-><init>(Landroid/graphics/Bitmap;Ljava/util/Map;)V

    goto :goto_30

    :catchall_2d
    move-exception p1

    goto :goto_46

    :cond_2f
    move-object v5, v0

    :goto_30
    if-eqz v5, :cond_34

    move-object v0, v5

    goto :goto_37

    :cond_34
    add-int/lit8 v2, v2, 0x1

    goto :goto_13

    :cond_37
    :goto_37
    iget p1, p0, Lcoil/memory/f;->b:I

    add-int/lit8 v1, p1, 0x1

    iput v1, p0, Lcoil/memory/f;->b:I

    const/16 v1, 0xa

    if-lt p1, v1, :cond_44

    invoke-virtual {p0}, Lcoil/memory/f;->e()V
    :try_end_44
    .catchall {:try_start_e .. :try_end_44} :catchall_2d

    :cond_44
    monitor-exit p0

    return-object v0

    :goto_46
    :try_start_46
    monitor-exit p0
    :try_end_47
    .catchall {:try_start_46 .. :try_end_47} :catchall_2d

    throw p1
.end method

.method public final declared-synchronized c()V
    .registers 2

    monitor-enter p0

    const/4 v0, 0x0

    :try_start_2
    iput v0, p0, Lcoil/memory/f;->b:I

    iget-object v0, p0, Lcoil/memory/f;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V
    :try_end_9
    .catchall {:try_start_2 .. :try_end_9} :catchall_b

    monitor-exit p0

    return-void

    :catchall_b
    move-exception v0

    :try_start_c
    monitor-exit p0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw v0
.end method

.method public final declared-synchronized d(Lcoil/memory/MemoryCache$Key;Landroid/graphics/Bitmap;Ljava/util/Map;I)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcoil/memory/MemoryCache$Key;",
            "Landroid/graphics/Bitmap;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    monitor-enter p0

    :try_start_1
    iget-object v0, p0, Lcoil/memory/f;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0, p1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_14

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_14

    :catchall_12
    move-exception p1

    goto :goto_5e

    :cond_14
    :goto_14
    check-cast v1, Ljava/util/ArrayList;

    invoke-static {p2}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result p1

    new-instance v0, Lcoil/memory/f$a;

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, p2}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    invoke-direct {v0, p1, v2, p3, p4}, Lcoil/memory/f$a;-><init>(ILjava/lang/ref/WeakReference;Ljava/util/Map;I)V

    invoke-interface {v1}, Ljava/util/Collection;->size()I

    move-result p3

    const/4 v2, 0x0

    :goto_29
    if-ge v2, p3, :cond_4c

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcoil/memory/f$a;

    iget v4, v3, Lcoil/memory/f$a;->d:I

    if-lt p4, v4, :cond_49

    iget p3, v3, Lcoil/memory/f$a;->a:I

    if-ne p3, p1, :cond_45

    iget-object p1, v3, Lcoil/memory/f$a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    if-ne p1, p2, :cond_45

    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->set(ILjava/lang/Object;)Ljava/lang/Object;

    goto :goto_4f

    :cond_45
    invoke-virtual {v1, v2, v0}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    goto :goto_4f

    :cond_49
    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_4c
    invoke-interface {v1, v0}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    :goto_4f
    iget p1, p0, Lcoil/memory/f;->b:I

    add-int/lit8 p2, p1, 0x1

    iput p2, p0, Lcoil/memory/f;->b:I

    const/16 p2, 0xa

    if-lt p1, p2, :cond_5c

    invoke-virtual {p0}, Lcoil/memory/f;->e()V
    :try_end_5c
    .catchall {:try_start_1 .. :try_end_5c} :catchall_12

    :cond_5c
    monitor-exit p0

    return-void

    :goto_5e
    :try_start_5e
    monitor-exit p0
    :try_end_5f
    .catchall {:try_start_5e .. :try_end_5f} :catchall_12

    throw p1
.end method

.method public final e()V
    .registers 9

    const/4 v0, 0x0

    iput v0, p0, Lcoil/memory/f;->b:I

    iget-object v1, p0, Lcoil/memory/f;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_d
    :goto_d
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_64

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/ArrayList;

    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x1

    if-gt v3, v4, :cond_3a

    invoke-static {v2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcoil/memory/f$a;

    if-eqz v2, :cond_33

    iget-object v2, v2, Lcoil/memory/f$a;->b:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_33

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    goto :goto_34

    :cond_33
    const/4 v2, 0x0

    :goto_34
    if-nez v2, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_3a
    invoke-interface {v2}, Ljava/util/Collection;->size()I

    move-result v3

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_40
    if-ge v4, v3, :cond_5a

    sub-int v6, v4, v5

    invoke-interface {v2, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lcoil/memory/f$a;

    iget-object v7, v7, Lcoil/memory/f$a;->b:Ljava/lang/ref/WeakReference;

    invoke-virtual {v7}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_57

    invoke-interface {v2, v6}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    :cond_57
    add-int/lit8 v4, v4, 0x1

    goto :goto_40

    :cond_5a
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_d

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_d

    :cond_64
    return-void
.end method

###### Class coil.memory.f.a (coil.memory.f$a)
.class public final Lcoil/memory/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final d:I


# direct methods
.method public constructor <init>(ILjava/lang/ref/WeakReference;Ljava/util/Map;I)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I",
            "Ljava/lang/ref/WeakReference<",
            "Landroid/graphics/Bitmap;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "+",
            "Ljava/lang/Object;",
            ">;I)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lcoil/memory/f$a;->a:I

    iput-object p2, p0, Lcoil/memory/f$a;->b:Ljava/lang/ref/WeakReference;

    iput-object p3, p0, Lcoil/memory/f$a;->c:Ljava/util/Map;

    iput p4, p0, Lcoil/memory/f$a;->d:I

    return-void
.end method
