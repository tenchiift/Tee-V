###### Class com.google.android.gms.internal.cast.d5 (com.google.android.gms.internal.cast.d5)
.class public final Lcom/google/android/gms/internal/cast/d5;
.super Lcom/google/android/gms/internal/cast/x4;


# virtual methods
.method public final a(Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)V
    .registers 3
    .param p2    # Lcom/google/android/gms/internal/cast/j5;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param

    iput-object p2, p1, Lcom/google/android/gms/internal/cast/j5;->b:Lcom/google/android/gms/internal/cast/j5;

    return-void
.end method

.method public final b(Lcom/google/android/gms/internal/cast/j5;Ljava/lang/Thread;)V
    .registers 3

    iput-object p2, p1, Lcom/google/android/gms/internal/cast/j5;->a:Ljava/lang/Thread;

    return-void
.end method

.method public final c(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/a5;Lcom/google/android/gms/internal/cast/a5;)Z
    .registers 5
    .param p2    # Lcom/google/android/gms/internal/cast/a5;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cast/k5<",
            "*>;",
            "Lcom/google/android/gms/internal/cast/a5;",
            "Lcom/google/android/gms/internal/cast/a5;",
            ")Z"
        }
    .end annotation

    monitor-enter p1

    :try_start_1
    iget-object v0, p1, Lcom/google/android/gms/internal/cast/k5;->b:Lcom/google/android/gms/internal/cast/a5;

    if-ne v0, p2, :cond_c

    iput-object p3, p1, Lcom/google/android/gms/internal/cast/k5;->b:Lcom/google/android/gms/internal/cast/a5;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_a
    move-exception p2

    goto :goto_f

    :cond_c
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p2
.end method

.method public final d(Lcom/google/android/gms/internal/cast/k5;Ljava/lang/Object;Ljava/lang/Object;)Z
    .registers 5
    .param p2    # Ljava/lang/Object;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cast/k5<",
            "*>;",
            "Ljava/lang/Object;",
            "Ljava/lang/Object;",
            ")Z"
        }
    .end annotation

    monitor-enter p1

    :try_start_1
    iget-object v0, p1, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    if-ne v0, p2, :cond_c

    iput-object p3, p1, Lcom/google/android/gms/internal/cast/k5;->a:Ljava/lang/Object;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_a
    move-exception p2

    goto :goto_f

    :cond_c
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p2
.end method

.method public final e(Lcom/google/android/gms/internal/cast/k5;Lcom/google/android/gms/internal/cast/j5;Lcom/google/android/gms/internal/cast/j5;)Z
    .registers 5
    .param p2    # Lcom/google/android/gms/internal/cast/j5;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param
    .param p3    # Lcom/google/android/gms/internal/cast/j5;
        .annotation runtime Ljavax/annotation/CheckForNull;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/google/android/gms/internal/cast/k5<",
            "*>;",
            "Lcom/google/android/gms/internal/cast/j5;",
            "Lcom/google/android/gms/internal/cast/j5;",
            ")Z"
        }
    .end annotation

    monitor-enter p1

    :try_start_1
    iget-object v0, p1, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    if-ne v0, p2, :cond_c

    iput-object p3, p1, Lcom/google/android/gms/internal/cast/k5;->c:Lcom/google/android/gms/internal/cast/j5;

    monitor-exit p1

    const/4 p1, 0x1

    return p1

    :catchall_a
    move-exception p2

    goto :goto_f

    :cond_c
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :goto_f
    monitor-exit p1
    :try_end_10
    .catchall {:try_start_1 .. :try_end_10} :catchall_a

    throw p2
.end method
