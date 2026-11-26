###### Class u2.c (u2.c)
.class public abstract Lu2/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Ll2/b;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ll2/b;

    invoke-direct {v0}, Ll2/b;-><init>()V

    iput-object v0, p0, Lu2/c;->a:Ll2/b;

    return-void
.end method

.method public static a(Ll2/j;Ljava/lang/String;)V
    .registers 9

    iget-object v0, p0, Ll2/j;->c:Landroidx/work/impl/WorkDatabase;

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->n()Lt2/q;

    move-result-object v1

    invoke-virtual {v0}, Landroidx/work/impl/WorkDatabase;->i()Lo7/k;

    move-result-object v0

    new-instance v2, Ljava/util/LinkedList;

    invoke-direct {v2}, Ljava/util/LinkedList;-><init>()V

    invoke-virtual {v2, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    :goto_12
    invoke-virtual {v2}, Ljava/util/AbstractCollection;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3e

    invoke-virtual {v2}, Ljava/util/LinkedList;->remove()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object v4, v1

    check-cast v4, Lt2/z;

    invoke-virtual {v4, v3}, Lt2/z;->f(Ljava/lang/String;)Lk2/p;

    move-result-object v5

    sget-object v6, Lk2/p;->c:Lk2/p;

    if-eq v5, v6, :cond_36

    sget-object v6, Lk2/p;->d:Lk2/p;

    if-eq v5, v6, :cond_36

    sget-object v5, Lk2/p;->f:Lk2/p;

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v5, v6}, Lt2/z;->o(Lk2/p;[Ljava/lang/String;)I

    :cond_36
    invoke-virtual {v0, v3}, Lo7/k;->b(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/LinkedList;->addAll(Ljava/util/Collection;)Z

    goto :goto_12

    :cond_3e
    iget-object v0, p0, Ll2/j;->f:Ll2/c;

    iget-object v1, v0, Ll2/c;->k:Ljava/lang/Object;

    monitor-enter v1

    :try_start_43
    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v2

    sget-object v3, Ll2/c;->l:Ljava/lang/String;

    const/4 v3, 0x0

    new-array v4, v3, [Ljava/lang/Throwable;

    invoke-virtual {v2, v4}, Lk2/k;->a([Ljava/lang/Throwable;)V

    iget-object v2, v0, Ll2/c;->i:Ljava/util/HashSet;

    invoke-virtual {v2, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    iget-object v2, v0, Ll2/c;->f:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll2/m;

    if-eqz v2, :cond_5f

    const/4 v3, 0x1

    :cond_5f
    if-nez v2, :cond_6c

    iget-object v2, v0, Ll2/c;->g:Ljava/util/HashMap;

    invoke-virtual {v2, p1}, Ljava/util/HashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ll2/m;

    goto :goto_6c

    :catchall_6a
    move-exception p0

    goto :goto_8c

    :cond_6c
    :goto_6c
    invoke-static {p1, v2}, Ll2/c;->b(Ljava/lang/String;Ll2/m;)Z

    if-eqz v3, :cond_74

    invoke-virtual {v0}, Ll2/c;->i()V

    :cond_74
    monitor-exit v1
    :try_end_75
    .catchall {:try_start_43 .. :try_end_75} :catchall_6a

    iget-object p0, p0, Ll2/j;->e:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_7b
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_8b

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ll2/d;

    invoke-interface {v0, p1}, Ll2/d;->a(Ljava/lang/String;)V

    goto :goto_7b

    :cond_8b
    return-void

    :goto_8c
    :try_start_8c
    monitor-exit v1
    :try_end_8d
    .catchall {:try_start_8c .. :try_end_8d} :catchall_6a

    throw p0
.end method


# virtual methods
.method public abstract b()V
.end method

.method public final run()V
    .registers 4

    iget-object v0, p0, Lu2/c;->a:Ll2/b;

    :try_start_2
    invoke-virtual {p0}, Lu2/c;->b()V

    sget-object v1, Lk2/n;->a:Lk2/n$a$c;

    invoke-virtual {v0, v1}, Ll2/b;->a(Lk2/n$a;)V
    :try_end_a
    .catchall {:try_start_2 .. :try_end_a} :catchall_b

    return-void

    :catchall_b
    move-exception v1

    new-instance v2, Lk2/n$a$a;

    invoke-direct {v2, v1}, Lk2/n$a$a;-><init>(Ljava/lang/Throwable;)V

    invoke-virtual {v0, v2}, Ll2/b;->a(Lk2/n$a;)V

    return-void
.end method
