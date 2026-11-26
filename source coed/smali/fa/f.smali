###### Class fa.f (fa.f)
.class public final Lfa/f;
.super Lcom/huawei/hmf/tasks/Task;


# instance fields
.field public final a:Ljava/lang/Object;

.field public b:Z

.field public c:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TTResult;"
        }
    .end annotation
.end field

.field public d:Ljava/lang/Exception;

.field public e:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lfa/f;->a:Ljava/lang/Object;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lfa/f;->e:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final a()Ljava/lang/Exception;
    .registers 3

    iget-object v0, p0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lfa/f;->d:Ljava/lang/Exception;

    monitor-exit v0

    return-object v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public final b()Ljava/lang/Object;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TTResult;"
        }
    .end annotation

    iget-object v0, p0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lfa/f;->d:Ljava/lang/Exception;

    if-nez v1, :cond_d

    iget-object v1, p0, Lfa/f;->c:Ljava/lang/Object;

    monitor-exit v0

    return-object v1

    :catchall_b
    move-exception v1

    goto :goto_15

    :cond_d
    new-instance v1, Ljava/lang/RuntimeException;

    iget-object v2, p0, Lfa/f;->d:Ljava/lang/Exception;

    invoke-direct {v1, v2}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v1

    :goto_15
    monitor-exit v0
    :try_end_16
    .catchall {:try_start_3 .. :try_end_16} :catchall_b

    throw v1
.end method

.method public final c()Z
    .registers 3

    iget-object v0, p0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lfa/f;->b:Z

    monitor-exit v0

    return v1

    :catchall_7
    move-exception v1

    monitor-exit v0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_7

    throw v1
.end method

.method public final d()Z
    .registers 3

    iget-object v0, p0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-boolean v1, p0, Lfa/f;->b:Z

    if-eqz v1, :cond_f

    iget-object v1, p0, Lfa/f;->d:Ljava/lang/Exception;

    if-nez v1, :cond_f

    const/4 v1, 0x1

    goto :goto_10

    :catchall_d
    move-exception v1

    goto :goto_12

    :cond_f
    const/4 v1, 0x0

    :goto_10
    monitor-exit v0

    return v1

    :goto_12
    monitor-exit v0
    :try_end_13
    .catchall {:try_start_3 .. :try_end_13} :catchall_d

    throw v1
.end method

.method public final e(Lea/a;)V
    .registers 5

    iget-object v0, p0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    invoke-virtual {p0}, Lfa/f;->c()Z

    move-result v1

    if-nez v1, :cond_11

    iget-object v2, p0, Lfa/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :catchall_f
    move-exception p1

    goto :goto_18

    :cond_11
    :goto_11
    monitor-exit v0
    :try_end_12
    .catchall {:try_start_3 .. :try_end_12} :catchall_f

    if-eqz v1, :cond_17

    invoke-interface {p1, p0}, Lea/a;->a(Lfa/f;)V

    :cond_17
    return-void

    :goto_18
    :try_start_18
    monitor-exit v0
    :try_end_19
    .catchall {:try_start_18 .. :try_end_19} :catchall_f

    throw p1
.end method

.method public final f()V
    .registers 6

    iget-object v0, p0, Lfa/f;->a:Ljava/lang/Object;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Lfa/f;->e:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_a
    if-ge v3, v2, :cond_23

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lea/a;
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_18

    :try_start_14
    invoke-interface {v4, p0}, Lea/a;->a(Lfa/f;)V
    :try_end_17
    .catch Ljava/lang/RuntimeException; {:try_start_14 .. :try_end_17} :catch_21
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_17} :catch_1a
    .catchall {:try_start_14 .. :try_end_17} :catchall_18

    goto :goto_a

    :catchall_18
    move-exception v1

    goto :goto_28

    :catch_1a
    move-exception v1

    :try_start_1b
    new-instance v2, Ljava/lang/RuntimeException;

    invoke-direct {v2, v1}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/Throwable;)V

    throw v2

    :catch_21
    move-exception v1

    throw v1

    :cond_23
    const/4 v1, 0x0

    iput-object v1, p0, Lfa/f;->e:Ljava/util/ArrayList;

    monitor-exit v0

    return-void

    :goto_28
    monitor-exit v0
    :try_end_29
    .catchall {:try_start_1b .. :try_end_29} :catchall_18

    throw v1
.end method
