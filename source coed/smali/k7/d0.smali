###### Class k7.d0 (k7.d0)
.class public abstract Lk7/d0;
.super Lcom/google/android/gms/common/api/internal/BasePendingResult;


# instance fields
.field public k:Lk7/b0;

.field public final l:Z

.field public final synthetic m:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;Z)V
    .registers 3

    iput-object p1, p0, Lk7/d0;->m:Lk7/d;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;-><init>(I)V

    iput-boolean p2, p0, Lk7/d0;->l:Z

    return-void
.end method


# virtual methods
.method public final synthetic b(Lcom/google/android/gms/common/api/Status;)Lr7/h;
    .registers 3

    new-instance v0, Lk7/c0;

    invoke-direct {v0, p1}, Lk7/c0;-><init>(Lcom/google/android/gms/common/api/Status;)V

    return-object v0
.end method

.method public abstract k()V
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo7/l;
        }
    .end annotation
.end method

.method public final l()Lo7/o;
    .registers 2

    iget-object v0, p0, Lk7/d0;->k:Lk7/b0;

    if-nez v0, :cond_b

    new-instance v0, Lk7/b0;

    invoke-direct {v0, p0}, Lk7/b0;-><init>(Lk7/d0;)V

    iput-object v0, p0, Lk7/d0;->k:Lk7/b0;

    :cond_b
    iget-object v0, p0, Lk7/d0;->k:Lk7/b0;

    return-object v0
.end method

.method public final m()V
    .registers 4

    iget-boolean v0, p0, Lk7/d0;->l:Z

    if-nez v0, :cond_34

    iget-object v0, p0, Lk7/d0;->m:Lk7/d;

    iget-object v0, v0, Lk7/d;->g:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_c
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$b;

    invoke-interface {v1}, Lk7/d$b;->e()V

    goto :goto_c

    :cond_1c
    iget-object v0, p0, Lk7/d0;->m:Lk7/d;

    iget-object v0, v0, Lk7/d;->h:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_24
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_34

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lk7/d$a;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_24

    :cond_34
    :try_start_34
    iget-object v0, p0, Lk7/d0;->m:Lk7/d;

    iget-object v0, v0, Lk7/d;->a:Ljava/lang/Object;

    monitor-enter v0
    :try_end_39
    .catch Lo7/l; {:try_start_34 .. :try_end_39} :catch_41

    :try_start_39
    invoke-virtual {p0}, Lk7/d0;->k()V

    monitor-exit v0

    return-void

    :catchall_3e
    move-exception v1

    monitor-exit v0
    :try_end_40
    .catchall {:try_start_39 .. :try_end_40} :catchall_3e

    :try_start_40
    throw v1
    :try_end_41
    .catch Lo7/l; {:try_start_40 .. :try_end_41} :catch_41

    :catch_41
    new-instance v0, Lcom/google/android/gms/common/api/Status;

    const/16 v1, 0x834

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    new-instance v1, Lk7/c0;

    invoke-direct {v1, v0}, Lk7/c0;-><init>(Lcom/google/android/gms/common/api/Status;)V

    invoke-virtual {p0, v1}, Lcom/google/android/gms/common/api/internal/BasePendingResult;->f(Lr7/h;)V

    return-void
.end method
