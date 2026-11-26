###### Class k7.a1 (k7.a1)
.class public final Lk7/a1;
.super Lk7/d$a;


# instance fields
.field public final synthetic a:Lk7/b;


# direct methods
.method public constructor <init>(Lk7/b;)V
    .registers 2

    iput-object p1, p0, Lk7/a1;->a:Lk7/b;

    invoke-direct {p0}, Lk7/d$a;-><init>()V

    return-void
.end method


# virtual methods
.method public final d()V
    .registers 7

    iget-object v0, p0, Lk7/a1;->a:Lk7/b;

    invoke-virtual {v0}, Lk7/b;->d()J

    move-result-wide v1

    iget-wide v3, v0, Lk7/b;->b:J

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1c

    iput-wide v1, v0, Lk7/b;->b:J

    invoke-virtual {v0}, Lk7/b;->b()V

    iget-wide v1, v0, Lk7/b;->b:J

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-eqz v5, :cond_1c

    invoke-virtual {v0}, Lk7/b;->c()V

    :cond_1c
    return-void
.end method

.method public final e([I)V
    .registers 4

    invoke-static {p1}, Lo7/a;->c([I)Ljava/util/ArrayList;

    move-result-object p1

    iget-object v0, p0, Lk7/a1;->a:Lk7/b;

    iget-object v1, v0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_f

    return-void

    :cond_f
    invoke-virtual {v0}, Lk7/b;->f()V

    iget-object v1, v0, Lk7/b;->f:Lk7/z0;

    invoke-virtual {v1}, Landroid/util/LruCache;->evictAll()V

    iget-object v1, v0, Lk7/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput-object p1, v0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-static {v0}, Lk7/b;->a(Lk7/b;)V

    iget-object p1, v0, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_27
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_37

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/b$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_27

    :cond_37
    invoke-virtual {v0}, Lk7/b;->e()V

    return-void
.end method

.method public final l(I[I)V
    .registers 6

    iget-object v0, p0, Lk7/a1;->a:Lk7/b;

    if-nez p1, :cond_b

    iget-object p1, v0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p1

    goto :goto_18

    :cond_b
    iget-object v1, v0, Lk7/b;->e:Landroid/util/SparseIntArray;

    const/4 v2, -0x1

    invoke-virtual {v1, p1, v2}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    if-ne p1, v2, :cond_18

    invoke-virtual {v0}, Lk7/b;->c()V

    return-void

    :cond_18
    :goto_18
    invoke-virtual {v0}, Lk7/b;->f()V

    iget-object v1, v0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-static {p2}, Lo7/a;->c([I)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {v1, p1, p2}, Ljava/util/ArrayList;->addAll(ILjava/util/Collection;)Z

    invoke-static {v0}, Lk7/b;->a(Lk7/b;)V

    iget-object p1, v0, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lk7/b$a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_2d

    :cond_3d
    invoke-virtual {v0}, Lk7/b;->e()V

    return-void
.end method

.method public final n([Lcom/google/android/gms/cast/MediaQueueItem;)V
    .registers 14

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Lk7/a1;->a:Lk7/b;

    iget-object v2, v1, Lk7/b;->e:Landroid/util/SparseIntArray;

    iget-object v3, v1, Lk7/b;->g:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    array-length v4, p1

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_11
    const/4 v7, -0x1

    if-ge v6, v4, :cond_35

    aget-object v8, p1, v6

    iget v9, v8, Lcom/google/android/gms/cast/MediaQueueItem;->b:I

    iget-object v10, v1, Lk7/b;->f:Lk7/z0;

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-virtual {v10, v11, v8}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {v2, v9, v7}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    if-ne v8, v7, :cond_2b

    invoke-virtual {v1}, Lk7/b;->c()V

    return-void

    :cond_2b
    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_11

    :cond_35
    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    :cond_39
    :goto_39
    if-ge v5, p1, :cond_55

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v5, v5, 0x1

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    invoke-virtual {v2, v4, v7}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    if-eq v4, v7, :cond_39

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_39

    :cond_55
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-static {p1}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-virtual {v1}, Lk7/b;->f()V

    invoke-static {p1}, Lo7/a;->e(Ljava/util/AbstractCollection;)[I

    iget-object p1, v1, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_7c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk7/b$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_6c

    :cond_7c
    invoke-virtual {v1}, Lk7/b;->e()V

    return-void
.end method

.method public final p([I)V
    .registers 10

    iget-object v0, p0, Lk7/a1;->a:Lk7/b;

    iget-object v1, v0, Lk7/b;->e:Landroid/util/SparseIntArray;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    array-length v3, p1

    const/4 v4, 0x0

    :goto_b
    if-ge v4, v3, :cond_30

    aget v5, p1, v4

    iget-object v6, v0, Lk7/b;->f:Lk7/z0;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    invoke-virtual {v6, v7}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    const/4 v6, -0x1

    invoke-virtual {v1, v5, v6}, Landroid/util/SparseIntArray;->get(II)I

    move-result v7

    if-ne v7, v6, :cond_23

    invoke-virtual {v0}, Lk7/b;->c()V

    return-void

    :cond_23
    invoke-virtual {v1, v5}, Landroid/util/SparseIntArray;->delete(I)V

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v4, v4, 0x1

    goto :goto_b

    :cond_30
    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_37

    return-void

    :cond_37
    invoke-static {v2}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-virtual {v0}, Lk7/b;->f()V

    iget-object v1, v0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-static {p1}, Lo7/a;->c([I)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->removeAll(Ljava/util/Collection;)Z

    invoke-static {v0}, Lk7/b;->a(Lk7/b;)V

    invoke-static {v2}, Lo7/a;->e(Ljava/util/AbstractCollection;)[I

    iget-object p1, v0, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_52
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_62

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/b$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_52

    :cond_62
    invoke-virtual {v0}, Lk7/b;->e()V

    return-void
.end method

.method public final q(ILjava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 12

    iget-object v0, p0, Lk7/a1;->a:Lk7/b;

    iget-object v1, v0, Lk7/b;->e:Landroid/util/SparseIntArray;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    const/4 v4, -0x1

    if-nez p1, :cond_13

    iget-object p1, v0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    goto :goto_3c

    :cond_13
    invoke-virtual {p3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_29

    iget-object p1, v0, Lk7/b;->a:Lo7/b;

    new-array v5, v3, [Ljava/lang/Object;

    iget-object v6, p1, Lo7/b;->a:Ljava/lang/String;

    const-string v7, "Received a Queue Reordered message with an empty reordered items IDs list."

    invoke-virtual {p1, v7, v5}, Lo7/b;->d(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v6, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_3c

    :cond_29
    invoke-virtual {v1, p1, v4}, Landroid/util/SparseIntArray;->get(II)I

    move-result p1

    if-ne p1, v4, :cond_3c

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    invoke-virtual {v1, p1, v4}, Landroid/util/SparseIntArray;->get(II)I

    :cond_3c
    :goto_3c
    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p1

    :goto_40
    if-ge v3, p1, :cond_60

    invoke-virtual {p3, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Ljava/lang/Integer;

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    invoke-virtual {v1, v5, v4}, Landroid/util/SparseIntArray;->get(II)I

    move-result v5

    if-ne v5, v4, :cond_58

    invoke-virtual {v0}, Lk7/b;->c()V

    return-void

    :cond_58
    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_40

    :cond_60
    invoke-virtual {v0}, Lk7/b;->f()V

    iput-object p2, v0, Lk7/b;->d:Ljava/util/ArrayList;

    invoke-static {v0}, Lk7/b;->a(Lk7/b;)V

    iget-object p1, v0, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_6e
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_7e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lk7/b$a;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_6e

    :cond_7e
    invoke-virtual {v0}, Lk7/b;->e()V

    return-void
.end method

.method public final r([I)V
    .registers 9

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    array-length v1, p1

    const/4 v2, 0x0

    :goto_7
    iget-object v3, p0, Lk7/a1;->a:Lk7/b;

    if-ge v2, v1, :cond_2d

    aget v4, p1, v2

    iget-object v5, v3, Lk7/b;->f:Lk7/z0;

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/util/LruCache;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v5, v3, Lk7/b;->e:Landroid/util/SparseIntArray;

    const/4 v6, -0x1

    invoke-virtual {v5, v4, v6}, Landroid/util/SparseIntArray;->get(II)I

    move-result v4

    if-ne v4, v6, :cond_23

    invoke-virtual {v3}, Lk7/b;->c()V

    return-void

    :cond_23
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_2d
    invoke-static {v0}, Ljava/util/Collections;->sort(Ljava/util/List;)V

    invoke-virtual {v3}, Lk7/b;->f()V

    invoke-static {v0}, Lo7/a;->e(Ljava/util/AbstractCollection;)[I

    iget-object p1, v3, Lk7/b;->m:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_3c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_4c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lk7/b$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_3c

    :cond_4c
    invoke-virtual {v3}, Lk7/b;->e()V

    return-void
.end method

.method public final s()V
    .registers 2

    iget-object v0, p0, Lk7/a1;->a:Lk7/b;

    invoke-virtual {v0}, Lk7/b;->c()V

    return-void
.end method
