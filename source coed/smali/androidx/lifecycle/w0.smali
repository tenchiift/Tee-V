###### Class androidx.lifecycle.w0 (androidx.lifecycle.w0)
.class public final Landroidx/lifecycle/w0;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_66

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/lifecycle/p0;

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroidx/lifecycle/p0;->c:Z

    iget-object v2, v1, Landroidx/lifecycle/p0;->a:Ljava/util/HashMap;

    if-eqz v2, :cond_3c

    monitor-enter v2

    :try_start_1e
    iget-object v3, v1, Landroidx/lifecycle/p0;->a:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_28
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_38

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4}, Landroidx/lifecycle/p0;->a(Ljava/lang/Object;)V

    goto :goto_28

    :catchall_36
    move-exception v0

    goto :goto_3a

    :cond_38
    monitor-exit v2

    goto :goto_3c

    :goto_3a
    monitor-exit v2
    :try_end_3b
    .catchall {:try_start_1e .. :try_end_3b} :catchall_36

    throw v0

    :cond_3c
    :goto_3c
    iget-object v2, v1, Landroidx/lifecycle/p0;->b:Ljava/util/LinkedHashSet;

    if-eqz v2, :cond_62

    monitor-enter v2

    :try_start_41
    iget-object v3, v1, Landroidx/lifecycle/p0;->b:Ljava/util/LinkedHashSet;

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_47
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_59

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/io/Closeable;

    invoke-static {v4}, Landroidx/lifecycle/p0;->a(Ljava/lang/Object;)V

    goto :goto_47

    :catchall_57
    move-exception v0

    goto :goto_60

    :cond_59
    monitor-exit v2
    :try_end_5a
    .catchall {:try_start_41 .. :try_end_5a} :catchall_57

    iget-object v2, v1, Landroidx/lifecycle/p0;->b:Ljava/util/LinkedHashSet;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    goto :goto_62

    :goto_60
    :try_start_60
    monitor-exit v2
    :try_end_61
    .catchall {:try_start_60 .. :try_end_61} :catchall_57

    throw v0

    :cond_62
    :goto_62
    invoke-virtual {v1}, Landroidx/lifecycle/p0;->b()V

    goto :goto_a

    :cond_66
    iget-object v0, p0, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method
