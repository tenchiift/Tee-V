###### Class t7.c (t7.c)
.class public abstract Lt7/c;
.super Lt7/a;

# interfaces
.implements Lr7/a$e;


# instance fields
.field public final y:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/Scope;",
            ">;"
        }
    .end annotation
.end field

.field public final z:Landroid/accounts/Account;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/os/Looper;ILt7/b;Lcom/google/android/gms/common/api/internal/d;Lcom/google/android/gms/common/api/internal/i;)V
    .registers 16

    sget-object v1, Lt7/d;->a:Ljava/lang/Object;

    monitor-enter v1

    :try_start_3
    sget-object v2, Lt7/d;->b:Lt7/q0;

    if-nez v2, :cond_19

    new-instance v2, Lt7/q0;

    invoke-virtual {p1}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v3

    invoke-virtual {p1}, Landroid/content/Context;->getMainLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-direct {v2, v3, v4}, Lt7/q0;-><init>(Landroid/content/Context;Landroid/os/Looper;)V

    sput-object v2, Lt7/d;->b:Lt7/q0;

    goto :goto_19

    :catchall_17
    move-exception v0

    goto :goto_5f

    :cond_19
    :goto_19
    monitor-exit v1
    :try_end_1a
    .catchall {:try_start_3 .. :try_end_1a} :catchall_17

    sget-object v4, Lt7/d;->b:Lt7/q0;

    sget-object v1, Lq7/c;->c:Ljava/lang/Object;

    invoke-static {p5}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-static {p6}, Lt7/g;->f(Ljava/lang/Object;)V

    new-instance v6, Lt7/p;

    invoke-direct {v6, p5}, Lt7/p;-><init>(Lcom/google/android/gms/common/api/internal/d;)V

    new-instance v7, Lt7/q;

    invoke-direct {v7, p6}, Lt7/q;-><init>(Lcom/google/android/gms/common/api/internal/i;)V

    iget-object v8, p4, Lt7/b;->e:Ljava/lang/String;

    move-object v1, p0

    move-object v2, p1

    move-object v3, p2

    move v5, p3

    invoke-direct/range {v1 .. v8}, Lt7/a;-><init>(Landroid/content/Context;Landroid/os/Looper;Lt7/q0;ILt7/p;Lt7/q;Ljava/lang/String;)V

    iget-object v1, p4, Lt7/b;->a:Landroid/accounts/Account;

    iput-object v1, p0, Lt7/c;->z:Landroid/accounts/Account;

    iget-object v0, p4, Lt7/b;->c:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_41
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_5c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/google/android/gms/common/api/Scope;

    invoke-interface {v0, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_54

    goto :goto_41

    :cond_54
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Expanding scopes is not permitted, use implied scopes instead"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_5c
    iput-object v0, p0, Lt7/c;->y:Ljava/util/Set;

    return-void

    :goto_5f
    :try_start_5f
    monitor-exit v1
    :try_end_60
    .catchall {:try_start_5f .. :try_end_60} :catchall_17

    throw v0
.end method


# virtual methods
.method public final i()Ljava/util/Set;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lcom/google/android/gms/common/api/Scope;",
            ">;"
        }
    .end annotation

    invoke-virtual {p0}, Lt7/a;->f()Z

    move-result v0

    if-eqz v0, :cond_9

    iget-object v0, p0, Lt7/c;->y:Ljava/util/Set;

    return-object v0

    :cond_9
    sget-object v0, Ljava/util/Collections;->EMPTY_SET:Ljava/util/Set;

    return-object v0
.end method

.method public final r()Landroid/accounts/Account;
    .registers 2

    iget-object v0, p0, Lt7/c;->z:Landroid/accounts/Account;

    return-object v0
.end method
