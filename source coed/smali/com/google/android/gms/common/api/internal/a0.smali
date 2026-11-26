###### Class com.google.android.gms.common.api.internal.a0 (com.google.android.gms.common.api.internal.a0)
.class public final Lcom/google/android/gms/common/api/internal/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/d$a;
.implements Lr7/d$b;


# instance fields
.field public final a:Ljava/util/LinkedList;

.field public final b:Lr7/a$e;
    .annotation runtime Lorg/checkerframework/checker/initialization/qual/NotOnlyInitialized;
    .end annotation
.end field

.field public final c:Lcom/google/android/gms/common/api/internal/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/android/gms/common/api/internal/a<",
            "TO;>;"
        }
    .end annotation
.end field

.field public final d:Lcom/google/android/gms/common/api/internal/q;

.field public final e:Ljava/util/HashSet;

.field public final f:Ljava/util/HashMap;

.field public final g:I

.field public final h:Lcom/google/android/gms/common/api/internal/q0;

.field public i:Z

.field public final j:Ljava/util/ArrayList;

.field public k:Lcom/google/android/gms/common/ConnectionResult;

.field public l:I

.field public final synthetic m:Lcom/google/android/gms/common/api/internal/e;


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/internal/e;Lr7/c;)V
    .registers 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr7/c<",
            "TO;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    new-instance v0, Ljava/util/LinkedList;

    invoke-direct {v0}, Ljava/util/LinkedList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->a:Ljava/util/LinkedList;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->e:Ljava/util/HashSet;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->f:Ljava/util/HashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->j:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->k:Lcom/google/android/gms/common/ConnectionResult;

    const/4 v1, 0x0

    iput v1, p0, Lcom/google/android/gms/common/api/internal/a0;->l:I

    iget-object v1, p1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v4

    invoke-virtual {p2}, Lr7/c;->a()Lt7/b$a;

    move-result-object v1

    new-instance v5, Lt7/b;

    iget-object v2, v1, Lt7/b$a;->a:Landroid/accounts/Account;

    iget-object v3, v1, Lt7/b$a;->b:Lv/b;

    iget-object v6, v1, Lt7/b$a;->c:Ljava/lang/String;

    iget-object v1, v1, Lt7/b$a;->d:Ljava/lang/String;

    invoke-direct {v5, v2, v3, v6, v1}, Lt7/b;-><init>(Landroid/accounts/Account;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p2, Lr7/c;->c:Lr7/a;

    iget-object v2, v1, Lr7/a;->a:Lr7/a$a;

    invoke-static {v2}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v3, p2, Lr7/c;->a:Landroid/content/Context;

    iget-object v6, p2, Lr7/c;->d:Lr7/a$c;

    move-object v8, p0

    move-object v7, p0

    invoke-virtual/range {v2 .. v8}, Lr7/a$a;->b(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lr7/d$a;Lr7/d$b;)Lr7/a$e;

    move-result-object v1

    iget-object v2, p2, Lr7/c;->b:Ljava/lang/String;

    if-eqz v2, :cond_5c

    instance-of v3, v1, Lt7/a;

    if-eqz v3, :cond_5c

    move-object v3, v1

    check-cast v3, Lt7/a;

    iput-object v2, v3, Lt7/a;->s:Ljava/lang/String;

    :cond_5c
    iput-object v1, v7, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    iget-object v2, p2, Lr7/c;->e:Lcom/google/android/gms/common/api/internal/a;

    iput-object v2, v7, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    new-instance v2, Lcom/google/android/gms/common/api/internal/q;

    invoke-direct {v2}, Lcom/google/android/gms/common/api/internal/q;-><init>()V

    iput-object v2, v7, Lcom/google/android/gms/common/api/internal/a0;->d:Lcom/google/android/gms/common/api/internal/q;

    iget v2, p2, Lr7/c;->g:I

    iput v2, v7, Lcom/google/android/gms/common/api/internal/a0;->g:I

    invoke-interface {v1}, Lr7/a$e;->f()Z

    move-result v1

    if-eqz v1, :cond_90

    iget-object v0, p1, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    new-instance v1, Lcom/google/android/gms/common/api/internal/q0;

    invoke-virtual {p2}, Lr7/c;->a()Lt7/b$a;

    move-result-object p2

    new-instance v2, Lt7/b;

    iget-object v3, p2, Lt7/b$a;->a:Landroid/accounts/Account;

    iget-object v4, p2, Lt7/b$a;->b:Lv/b;

    iget-object v5, p2, Lt7/b$a;->c:Ljava/lang/String;

    iget-object p2, p2, Lt7/b$a;->d:Ljava/lang/String;

    invoke-direct {v2, v3, v4, v5, p2}, Lt7/b;-><init>(Landroid/accounts/Account;Ljava/util/Set;Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {v1, v0, p1, v2}, Lcom/google/android/gms/common/api/internal/q0;-><init>(Landroid/content/Context;Lf8/f;Lt7/b;)V

    iput-object v1, v7, Lcom/google/android/gms/common/api/internal/a0;->h:Lcom/google/android/gms/common/api/internal/q0;

    return-void

    :cond_90
    iput-object v0, v7, Lcom/google/android/gms/common/api/internal/a0;->h:Lcom/google/android/gms/common/api/internal/q0;

    return-void
.end method


# virtual methods
.method public final U0(I)V
    .registers 5

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v0, v2, :cond_12

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->g(I)V

    return-void

    :cond_12
    new-instance v0, Lcom/google/android/gms/common/api/internal/x;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2, p0}, Lcom/google/android/gms/common/api/internal/x;-><init>(IILjava/lang/Object;)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public final a([Lcom/google/android/gms/common/Feature;)Lcom/google/android/gms/common/Feature;
    .registers 11

    if-eqz p1, :cond_4c

    array-length v0, p1

    if-nez v0, :cond_6

    goto :goto_4c

    :cond_6
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v0}, Lr7/a$e;->o()[Lcom/google/android/gms/common/Feature;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_11

    new-array v0, v1, [Lcom/google/android/gms/common/Feature;

    :cond_11
    array-length v2, v0

    new-instance v3, Lv/a;

    invoke-direct {v3, v2}, Lv/g;-><init>(I)V

    const/4 v4, 0x0

    :goto_18
    if-ge v4, v2, :cond_2c

    aget-object v5, v0, v4

    iget-object v6, v5, Lcom/google/android/gms/common/Feature;->a:Ljava/lang/String;

    invoke-virtual {v5}, Lcom/google/android/gms/common/Feature;->f()J

    move-result-wide v7

    invoke-static {v7, v8}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v5

    invoke-virtual {v3, v6, v5}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v4, v4, 0x1

    goto :goto_18

    :cond_2c
    array-length v0, p1

    :goto_2d
    if-ge v1, v0, :cond_4c

    aget-object v2, p1, v1

    iget-object v4, v2, Lcom/google/android/gms/common/Feature;->a:Ljava/lang/String;

    invoke-virtual {v3, v4}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/Long;

    if-eqz v4, :cond_4b

    invoke-virtual {v4}, Ljava/lang/Long;->longValue()J

    move-result-wide v4

    invoke-virtual {v2}, Lcom/google/android/gms/common/Feature;->f()J

    move-result-wide v6

    cmp-long v8, v4, v6

    if-gez v8, :cond_48

    goto :goto_4b

    :cond_48
    add-int/lit8 v1, v1, 0x1

    goto :goto_2d

    :cond_4b
    :goto_4b
    return-object v2

    :cond_4c
    :goto_4c
    const/4 p1, 0x0

    return-object p1
.end method

.method public final b(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->e:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_24

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/internal/y0;

    sget-object v1, Lcom/google/android/gms/common/ConnectionResult;->e:Lcom/google/android/gms/common/ConnectionResult;

    invoke-static {p1, v1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {p1}, Lr7/a$e;->d()Ljava/lang/String;

    :cond_1f
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p1, 0x0

    throw p1

    :cond_24
    invoke-virtual {v0}, Ljava/util/HashSet;->clear()V

    return-void
.end method

.method public final c(Lcom/google/android/gms/common/api/Status;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    const/4 v0, 0x0

    const/4 v1, 0x0

    invoke-virtual {p0, p1, v0, v1}, Lcom/google/android/gms/common/api/internal/a0;->d(Lcom/google/android/gms/common/api/Status;Ljava/lang/Exception;Z)V

    return-void
.end method

.method public final d(Lcom/google/android/gms/common/api/Status;Ljava/lang/Exception;Z)V
    .registers 8

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    const/4 v0, 0x1

    const/4 v1, 0x0

    if-eqz p1, :cond_d

    const/4 v2, 0x0

    goto :goto_e

    :cond_d
    const/4 v2, 0x1

    :goto_e
    if-eqz p2, :cond_11

    const/4 v0, 0x0

    :cond_11
    if-eq v2, v0, :cond_3a

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->a:Ljava/util/LinkedList;

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_19
    :goto_19
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/android/gms/common/api/internal/x0;

    if-eqz p3, :cond_2c

    iget v2, v1, Lcom/google/android/gms/common/api/internal/x0;->a:I

    const/4 v3, 0x2

    if-ne v2, v3, :cond_19

    :cond_2c
    if-eqz p1, :cond_32

    invoke-virtual {v1, p1}, Lcom/google/android/gms/common/api/internal/x0;->a(Lcom/google/android/gms/common/api/Status;)V

    goto :goto_35

    :cond_32
    invoke-virtual {v1, p2}, Lcom/google/android/gms/common/api/internal/x0;->b(Ljava/lang/Exception;)V

    :goto_35
    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto :goto_19

    :cond_39
    return-void

    :cond_3a
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Status XOR exception should be null"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final e()V
    .registers 7

    new-instance v0, Ljava/util/ArrayList;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->a:Ljava/util/LinkedList;

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_c
    if-ge v3, v2, :cond_29

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcom/google/android/gms/common/api/internal/x0;

    iget-object v5, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v5}, Lr7/a$e;->m()Z

    move-result v5

    if-nez v5, :cond_1d

    goto :goto_29

    :cond_1d
    invoke-virtual {p0, v4}, Lcom/google/android/gms/common/api/internal/a0;->i(Lcom/google/android/gms/common/api/internal/x0;)Z

    move-result v5

    if-eqz v5, :cond_26

    invoke-virtual {v1, v4}, Ljava/util/LinkedList;->remove(Ljava/lang/Object;)Z

    :cond_26
    add-int/lit8 v3, v3, 0x1

    goto :goto_c

    :cond_29
    :goto_29
    return-void
.end method

.method public final e1(Lcom/google/android/gms/common/ConnectionResult;)V
    .registers 3

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/common/api/internal/a0;->n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V

    return-void
.end method

.method public final f()V
    .registers 5

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v2, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v2}, Lt7/g;->a(Landroid/os/Handler;)V

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/a0;->k:Lcom/google/android/gms/common/ConnectionResult;

    sget-object v2, Lcom/google/android/gms/common/ConnectionResult;->e:Lcom/google/android/gms/common/ConnectionResult;

    invoke-virtual {p0, v2}, Lcom/google/android/gms/common/api/internal/a0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    iget-boolean v2, p0, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    if-eqz v2, :cond_26

    const/16 v2, 0xb

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    const/16 v2, 0x9

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    :cond_26
    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->f:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_30
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_66

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/gms/common/api/internal/k0;

    iget-object v3, v2, Lcom/google/android/gms/common/api/internal/k0;->a:Lcom/google/android/gms/common/api/internal/m0;

    iget-object v3, v3, Lcom/google/android/gms/common/api/internal/j;->b:[Lcom/google/android/gms/common/Feature;

    invoke-virtual {p0, v3}, Lcom/google/android/gms/common/api/internal/a0;->a([Lcom/google/android/gms/common/Feature;)Lcom/google/android/gms/common/Feature;

    move-result-object v3

    if-eqz v3, :cond_4a

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_30

    :cond_4a
    :try_start_4a
    iget-object v2, v2, Lcom/google/android/gms/common/api/internal/k0;->a:Lcom/google/android/gms/common/api/internal/m0;

    new-instance v3, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v3}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    iget-object v2, v2, Lcom/google/android/gms/common/api/internal/m0;->c:Lcom/google/android/gms/common/api/internal/k;

    iget-object v2, v2, Lcom/google/android/gms/common/api/internal/k;->a:Lcd/a0;

    invoke-virtual {v2, v0, v3}, Lcd/a0;->accept(Ljava/lang/Object;Ljava/lang/Object;)V
    :try_end_58
    .catch Landroid/os/DeadObjectException; {:try_start_4a .. :try_end_58} :catch_5d
    .catch Landroid/os/RemoteException; {:try_start_4a .. :try_end_58} :catch_59

    goto :goto_30

    :catch_59
    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_30

    :catch_5d
    const/4 v1, 0x3

    invoke-virtual {p0, v1}, Lcom/google/android/gms/common/api/internal/a0;->U0(I)V

    const-string v1, "DeadObjectException thrown while calling register listener method."

    invoke-interface {v0, v1}, Lr7/a$e;->a(Ljava/lang/String;)V

    :cond_66
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/a0;->e()V

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/a0;->h()V

    return-void
.end method

.method public final g(I)V
    .registers 9

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    iget-object v2, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v2}, Lt7/g;->a(Landroid/os/Handler;)V

    const/4 v2, 0x0

    iput-object v2, p0, Lcom/google/android/gms/common/api/internal/a0;->k:Lcom/google/android/gms/common/ConnectionResult;

    const/4 v2, 0x1

    iput-boolean v2, p0, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v3}, Lr7/a$e;->p()Ljava/lang/String;

    move-result-object v3

    iget-object v4, p0, Lcom/google/android/gms/common/api/internal/a0;->d:Lcom/google/android/gms/common/api/internal/q;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "The connection to Google Play services was lost"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    if-ne p1, v2, :cond_29

    const-string p1, " due to service disconnection."

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_31

    :cond_29
    const/4 v6, 0x3

    if-ne p1, v6, :cond_31

    const-string p1, " due to dead object exception."

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_31
    :goto_31
    if-eqz v3, :cond_3b

    const-string p1, " Last reason for disconnect: "

    invoke-virtual {v5, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_3b
    new-instance p1, Lcom/google/android/gms/common/api/Status;

    const/16 v3, 0x14

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {p1, v3, v5}, Lcom/google/android/gms/common/api/Status;-><init>(ILjava/lang/String;)V

    invoke-virtual {v4, v2, p1}, Lcom/google/android/gms/common/api/internal/q;->a(ZLcom/google/android/gms/common/api/Status;)V

    const/16 p1, 0x9

    iget-object v2, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-static {v1, p1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    sget-object v3, Lcom/google/android/gms/common/api/internal/e;->o:Lcom/google/android/gms/common/api/Status;

    const-wide/16 v3, 0x1388

    invoke-virtual {v1, p1, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    const/16 p1, 0xb

    invoke-static {v1, p1, v2}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/32 v2, 0x1d4c0

    invoke-virtual {v1, p1, v2, v3}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object p1, v0, Lcom/google/android/gms/common/api/internal/e;->g:Lt7/r;

    iget-object p1, p1, Lt7/r;->a:Landroid/util/SparseIntArray;

    invoke-virtual {p1}, Landroid/util/SparseIntArray;->clear()V

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->f:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_75
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_85

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/google/android/gms/common/api/internal/k0;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_75

    :cond_85
    return-void
.end method

.method public final h()V
    .registers 6

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/16 v2, 0xc

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    invoke-virtual {v1, v2, v3}, Landroid/os/Handler;->obtainMessage(ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v2

    iget-wide v3, v0, Lcom/google/android/gms/common/api/internal/e;->a:J

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void
.end method

.method public final i(Lcom/google/android/gms/common/api/internal/x0;)Z
    .registers 11

    instance-of v0, p1, Lcom/google/android/gms/common/api/internal/g0;

    const-string v1, "DeadObjectException thrown while running ApiCallRunner."

    const/4 v2, 0x1

    if-nez v0, :cond_1d

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->d:Lcom/google/android/gms/common/api/internal/q;

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v3}, Lr7/a$e;->f()Z

    move-result v4

    invoke-virtual {p1, v0, v4}, Lcom/google/android/gms/common/api/internal/x0;->d(Lcom/google/android/gms/common/api/internal/q;Z)V

    :try_start_12
    invoke-virtual {p1, p0}, Lcom/google/android/gms/common/api/internal/x0;->c(Lcom/google/android/gms/common/api/internal/a0;)V
    :try_end_15
    .catch Landroid/os/DeadObjectException; {:try_start_12 .. :try_end_15} :catch_16

    return v2

    :catch_16
    invoke-virtual {p0, v2}, Lcom/google/android/gms/common/api/internal/a0;->U0(I)V

    invoke-interface {v3, v1}, Lr7/a$e;->a(Ljava/lang/String;)V

    return v2

    :cond_1d
    move-object v0, p1

    check-cast v0, Lcom/google/android/gms/common/api/internal/g0;

    invoke-virtual {v0, p0}, Lcom/google/android/gms/common/api/internal/g0;->g(Lcom/google/android/gms/common/api/internal/a0;)[Lcom/google/android/gms/common/Feature;

    move-result-object v3

    invoke-virtual {p0, v3}, Lcom/google/android/gms/common/api/internal/a0;->a([Lcom/google/android/gms/common/Feature;)Lcom/google/android/gms/common/Feature;

    move-result-object v3

    if-nez v3, :cond_40

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->d:Lcom/google/android/gms/common/api/internal/q;

    iget-object v3, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v3}, Lr7/a$e;->f()Z

    move-result v4

    invoke-virtual {p1, v0, v4}, Lcom/google/android/gms/common/api/internal/x0;->d(Lcom/google/android/gms/common/api/internal/q;Z)V

    :try_start_35
    invoke-virtual {p1, p0}, Lcom/google/android/gms/common/api/internal/x0;->c(Lcom/google/android/gms/common/api/internal/a0;)V
    :try_end_38
    .catch Landroid/os/DeadObjectException; {:try_start_35 .. :try_end_38} :catch_39

    return v2

    :catch_39
    invoke-virtual {p0, v2}, Lcom/google/android/gms/common/api/internal/a0;->U0(I)V

    invoke-interface {v3, v1}, Lr7/a$e;->a(Ljava/lang/String;)V

    return v2

    :cond_40
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p1

    iget-object v1, v3, Lcom/google/android/gms/common/Feature;->a:Ljava/lang/String;

    invoke-virtual {v3}, Lcom/google/android/gms/common/Feature;->f()J

    move-result-wide v4

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v6

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    add-int/lit8 v6, v6, 0x4d

    add-int/2addr v6, v7

    invoke-direct {v8, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v6, " could not execute call because it requires feature ("

    const-string v7, ", "

    invoke-static {v8, p1, v6, v1, v7}, La0/f;->d(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v8, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {v8, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "GoogleApiManager"

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-boolean p1, p1, Lcom/google/android/gms/common/api/internal/e;->n:Z

    if-eqz p1, :cond_f0

    invoke-virtual {v0, p0}, Lcom/google/android/gms/common/api/internal/g0;->f(Lcom/google/android/gms/common/api/internal/a0;)Z

    move-result p1

    if-eqz p1, :cond_f0

    new-instance p1, Lcom/google/android/gms/common/api/internal/b0;

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-direct {p1, v0, v3}, Lcom/google/android/gms/common/api/internal/b0;-><init>(Lcom/google/android/gms/common/api/internal/a;Lcom/google/android/gms/common/Feature;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->indexOf(Ljava/lang/Object;)I

    move-result v0

    const-wide/16 v1, 0x1388

    const/16 v3, 0xf

    if-ltz v0, :cond_b8

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->j:Ljava/util/ArrayList;

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lcom/google/android/gms/common/api/internal/b0;

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v0, v3, p1}, Landroid/os/Handler;->removeMessages(ILjava/lang/Object;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0, v3, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    sget-object v3, Lcom/google/android/gms/common/api/internal/e;->o:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    goto :goto_ee

    :cond_b8
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->j:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0, v3, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object v3

    sget-object v4, Lcom/google/android/gms/common/api/internal/e;->o:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {v0, v3, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/16 v1, 0x10

    invoke-static {v0, v1, p1}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p1

    const-wide/32 v1, 0x1d4c0

    invoke-virtual {v0, p1, v1, v2}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    new-instance p1, Lcom/google/android/gms/common/ConnectionResult;

    const/4 v0, 0x2

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->j(Lcom/google/android/gms/common/ConnectionResult;)Z

    move-result v0

    if-nez v0, :cond_ee

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget v1, p0, Lcom/google/android/gms/common/api/internal/a0;->g:I

    invoke-virtual {v0, p1, v1}, Lcom/google/android/gms/common/api/internal/e;->b(Lcom/google/android/gms/common/ConnectionResult;I)Z

    :cond_ee
    :goto_ee
    const/4 p1, 0x0

    return p1

    :cond_f0
    new-instance p1, Lr7/j;

    invoke-direct {p1, v3}, Lr7/j;-><init>(Lcom/google/android/gms/common/Feature;)V

    invoke-virtual {v0, p1}, Lcom/google/android/gms/common/api/internal/x0;->b(Ljava/lang/Exception;)V

    return v2
.end method

.method public final j(Lcom/google/android/gms/common/ConnectionResult;)Z
    .registers 3

    sget-object p1, Lcom/google/android/gms/common/api/internal/e;->q:Ljava/lang/Object;

    monitor-enter p1

    :try_start_3
    monitor-exit p1

    const/4 p1, 0x0

    return p1

    :catchall_6
    move-exception v0

    monitor-exit p1
    :try_end_8
    .catchall {:try_start_3 .. :try_end_8} :catchall_6

    throw v0
.end method

.method public final k(Z)Z
    .registers 6

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v0}, Lr7/a$e;->m()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_37

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->f:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->size()I

    move-result v1

    if-nez v1, :cond_37

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->d:Lcom/google/android/gms/common/api/internal/q;

    iget-object v3, v1, Lcom/google/android/gms/common/api/internal/q;->a:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_32

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/q;->b:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_2b

    goto :goto_32

    :cond_2b
    const-string p1, "Timing out service connection."

    invoke-interface {v0, p1}, Lr7/a$e;->a(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1

    :cond_32
    :goto_32
    if-eqz p1, :cond_37

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/a0;->h()V

    :cond_37
    return v2
.end method

.method public final l()V
    .registers 12

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v1}, Lt7/g;->a(Landroid/os/Handler;)V

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v1}, Lr7/a$e;->m()Z

    move-result v2

    if-nez v2, :cond_10a

    invoke-interface {v1}, Lr7/a$e;->c()Z

    move-result v2

    if-eqz v2, :cond_17

    goto/16 :goto_10a

    :cond_17
    const/16 v2, 0xa

    :try_start_19
    iget-object v3, v0, Lcom/google/android/gms/common/api/internal/e;->g:Lt7/r;

    iget-object v4, v0, Lcom/google/android/gms/common/api/internal/e;->e:Landroid/content/Context;

    iget-object v5, v3, Lt7/r;->a:Landroid/util/SparseIntArray;

    invoke-static {v4}, Lt7/g;->f(Ljava/lang/Object;)V

    invoke-interface {v1}, Lr7/a$e;->e()Z

    move-result v6

    const/4 v7, 0x0

    if-nez v6, :cond_2a

    goto :goto_5d

    :cond_2a
    invoke-interface {v1}, Lr7/a$e;->n()I

    move-result v6

    iget-object v8, v3, Lt7/r;->a:Landroid/util/SparseIntArray;

    const/4 v9, -0x1

    invoke-virtual {v8, v6, v9}, Landroid/util/SparseIntArray;->get(II)I

    move-result v8

    if-eq v8, v9, :cond_39

    move v7, v8

    goto :goto_5d

    :cond_39
    const/4 v8, 0x0

    :goto_3a
    invoke-virtual {v5}, Landroid/util/SparseIntArray;->size()I

    move-result v10

    if-ge v8, v10, :cond_50

    invoke-virtual {v5, v8}, Landroid/util/SparseIntArray;->keyAt(I)I

    move-result v10

    if-le v10, v6, :cond_4d

    invoke-virtual {v5, v10}, Landroid/util/SparseIntArray;->get(I)I

    move-result v10

    if-nez v10, :cond_4d

    goto :goto_51

    :cond_4d
    add-int/lit8 v8, v8, 0x1

    goto :goto_3a

    :cond_50
    const/4 v7, -0x1

    :goto_51
    if-ne v7, v9, :cond_5a

    iget-object v3, v3, Lt7/r;->b:Lq7/c;

    invoke-virtual {v3, v6, v4}, Lq7/d;->b(ILandroid/content/Context;)I

    move-result v3

    move v7, v3

    :cond_5a
    invoke-virtual {v5, v6, v7}, Landroid/util/SparseIntArray;->put(II)V

    :goto_5d
    if-eqz v7, :cond_a0

    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    const/4 v3, 0x0

    invoke-direct {v0, v7, v3}, Lcom/google/android/gms/common/ConnectionResult;-><init>(ILandroid/app/PendingIntent;)V

    const-string v4, "GoogleApiManager"

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lcom/google/android/gms/common/ConnectionResult;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, 0x23

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v7

    add-int/2addr v6, v7

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7, v6}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v6, "The service for "

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " is not available: "

    invoke-virtual {v7, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    invoke-virtual {p0, v0, v3}, Lcom/google/android/gms/common/api/internal/a0;->n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V
    :try_end_9d
    .catch Ljava/lang/IllegalStateException; {:try_start_19 .. :try_end_9d} :catch_9e

    return-void

    :catch_9e
    move-exception v0

    goto :goto_102

    :cond_a0
    new-instance v3, Lcom/google/android/gms/common/api/internal/d0;

    iget-object v4, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-direct {v3, v0, v1, v4}, Lcom/google/android/gms/common/api/internal/d0;-><init>(Lcom/google/android/gms/common/api/internal/e;Lr7/a$e;Lcom/google/android/gms/common/api/internal/a;)V

    invoke-interface {v1}, Lr7/a$e;->f()Z

    move-result v0

    if-eqz v0, :cond_f4

    iget-object v9, p0, Lcom/google/android/gms/common/api/internal/a0;->h:Lcom/google/android/gms/common/api/internal/q0;

    invoke-static {v9}, Lt7/g;->f(Ljava/lang/Object;)V

    iget-object v0, v9, Lcom/google/android/gms/common/api/internal/q0;->b:Landroid/os/Handler;

    iget-object v7, v9, Lcom/google/android/gms/common/api/internal/q0;->e:Lt7/b;

    iget-object v4, v9, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    if-eqz v4, :cond_bd

    invoke-interface {v4}, Lr7/a$e;->l()V

    :cond_bd
    invoke-static {v9}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iput-object v4, v7, Lt7/b;->g:Ljava/lang/Integer;

    iget-object v4, v9, Lcom/google/android/gms/common/api/internal/q0;->c:Ll8/b;

    iget-object v5, v9, Lcom/google/android/gms/common/api/internal/q0;->a:Landroid/content/Context;

    invoke-virtual {v0}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v6

    iget-object v8, v7, Lt7/b;->f:Ll8/a;

    move-object v10, v9

    invoke-virtual/range {v4 .. v10}, Ll8/b;->b(Landroid/content/Context;Landroid/os/Looper;Lt7/b;Ljava/lang/Object;Lr7/d$a;Lr7/d$b;)Lr7/a$e;

    move-result-object v4

    iput-object v4, v9, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    iput-object v3, v9, Lcom/google/android/gms/common/api/internal/q0;->g:Lcom/google/android/gms/common/api/internal/d0;

    iget-object v4, v9, Lcom/google/android/gms/common/api/internal/q0;->d:Ljava/util/Set;

    if-eqz v4, :cond_eb

    invoke-interface {v4}, Ljava/util/Set;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_e5

    goto :goto_eb

    :cond_e5
    iget-object v0, v9, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    invoke-interface {v0}, Ll8/f;->g()V

    goto :goto_f4

    :cond_eb
    :goto_eb
    new-instance v4, Lcom/google/android/gms/common/api/internal/o0;

    const/4 v5, 0x0

    invoke-direct {v4, v9, v5}, Lcom/google/android/gms/common/api/internal/o0;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v0, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f4
    :goto_f4
    :try_start_f4
    invoke-interface {v1, v3}, Lr7/a$e;->b(Lt7/a$c;)V
    :try_end_f7
    .catch Ljava/lang/SecurityException; {:try_start_f4 .. :try_end_f7} :catch_f8

    return-void

    :catch_f8
    move-exception v0

    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v1, v2}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/common/api/internal/a0;->n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V

    return-void

    :goto_102
    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    invoke-direct {v1, v2}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-virtual {p0, v1, v0}, Lcom/google/android/gms/common/api/internal/a0;->n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V

    :cond_10a
    :goto_10a
    return-void
.end method

.method public final m(Lcom/google/android/gms/common/api/internal/g0;)V
    .registers 4

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v0}, Lr7/a$e;->m()Z

    move-result v0

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->a:Ljava/util/LinkedList;

    if-eqz v0, :cond_1f

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->i(Lcom/google/android/gms/common/api/internal/x0;)Z

    move-result v0

    if-eqz v0, :cond_1b

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/a0;->h()V

    return-void

    :cond_1b
    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    return-void

    :cond_1f
    invoke-virtual {v1, p1}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->k:Lcom/google/android/gms/common/ConnectionResult;

    if-eqz p1, :cond_33

    iget v0, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    if-eqz v0, :cond_33

    iget-object v0, p1, Lcom/google/android/gms/common/ConnectionResult;->c:Landroid/app/PendingIntent;

    if-eqz v0, :cond_33

    const/4 v0, 0x0

    invoke-virtual {p0, p1, v0}, Lcom/google/android/gms/common/api/internal/a0;->n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V

    return-void

    :cond_33
    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/a0;->l()V

    return-void
.end method

.method public final n(Lcom/google/android/gms/common/ConnectionResult;Ljava/lang/RuntimeException;)V
    .registers 9

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->h:Lcom/google/android/gms/common/api/internal/q0;

    if-eqz v0, :cond_12

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/q0;->f:Ll8/f;

    if-eqz v0, :cond_12

    invoke-interface {v0}, Lr7/a$e;->l()V

    :cond_12
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->k:Lcom/google/android/gms/common/ConnectionResult;

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/e;->g:Lt7/r;

    iget-object v1, v1, Lt7/r;->a:Landroid/util/SparseIntArray;

    invoke-virtual {v1}, Landroid/util/SparseIntArray;->clear()V

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    instance-of v1, v1, Lv7/d;

    const/4 v2, 0x1

    if-eqz v1, :cond_47

    iget v1, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    const/16 v3, 0x18

    if-eq v1, v3, :cond_47

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iput-boolean v2, v1, Lcom/google/android/gms/common/api/internal/e;->b:Z

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/16 v3, 0x13

    invoke-virtual {v1, v3}, Landroid/os/Handler;->obtainMessage(I)Landroid/os/Message;

    move-result-object v3

    const-wide/32 v4, 0x493e0

    invoke-virtual {v1, v3, v4, v5}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    :cond_47
    iget v1, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    const/4 v3, 0x4

    if-ne v1, v3, :cond_52

    sget-object p1, Lcom/google/android/gms/common/api/internal/e;->p:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->c(Lcom/google/android/gms/common/api/Status;)V

    return-void

    :cond_52
    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->a:Ljava/util/LinkedList;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_5d

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->k:Lcom/google/android/gms/common/ConnectionResult;

    return-void

    :cond_5d
    if-eqz p2, :cond_6b

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {p1}, Lt7/g;->a(Landroid/os/Handler;)V

    const/4 p1, 0x0

    invoke-virtual {p0, v0, p2, p1}, Lcom/google/android/gms/common/api/internal/a0;->d(Lcom/google/android/gms/common/api/Status;Ljava/lang/Exception;Z)V

    return-void

    :cond_6b
    iget-object p2, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-boolean p2, p2, Lcom/google/android/gms/common/api/internal/e;->n:Z

    if-eqz p2, :cond_bc

    iget-object p2, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-static {p2, p1}, Lcom/google/android/gms/common/api/internal/e;->c(Lcom/google/android/gms/common/api/internal/a;Lcom/google/android/gms/common/ConnectionResult;)Lcom/google/android/gms/common/api/Status;

    move-result-object p2

    invoke-virtual {p0, p2, v0, v2}, Lcom/google/android/gms/common/api/internal/a0;->d(Lcom/google/android/gms/common/api/Status;Ljava/lang/Exception;Z)V

    iget-object p2, p0, Lcom/google/android/gms/common/api/internal/a0;->a:Ljava/util/LinkedList;

    invoke-interface {p2}, Ljava/util/Collection;->isEmpty()Z

    move-result p2

    if-eqz p2, :cond_83

    goto :goto_bb

    :cond_83
    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->j(Lcom/google/android/gms/common/ConnectionResult;)Z

    move-result p2

    if-eqz p2, :cond_8a

    goto :goto_bb

    :cond_8a
    iget-object p2, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget v0, p0, Lcom/google/android/gms/common/api/internal/a0;->g:I

    invoke-virtual {p2, p1, v0}, Lcom/google/android/gms/common/api/internal/e;->b(Lcom/google/android/gms/common/ConnectionResult;I)Z

    move-result p2

    if-nez p2, :cond_bb

    iget p2, p1, Lcom/google/android/gms/common/ConnectionResult;->b:I

    const/16 v0, 0x12

    if-ne p2, v0, :cond_9c

    iput-boolean v2, p0, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    :cond_9c
    iget-boolean p2, p0, Lcom/google/android/gms/common/api/internal/a0;->i:Z

    if-eqz p2, :cond_b2

    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object p1, p1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    const/16 p2, 0x9

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-static {p1, p2, v0}, Landroid/os/Message;->obtain(Landroid/os/Handler;ILjava/lang/Object;)Landroid/os/Message;

    move-result-object p2

    const-wide/16 v0, 0x1388

    invoke-virtual {p1, p2, v0, v1}, Landroid/os/Handler;->sendMessageDelayed(Landroid/os/Message;J)Z

    return-void

    :cond_b2
    iget-object p2, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-static {p2, p1}, Lcom/google/android/gms/common/api/internal/e;->c(Lcom/google/android/gms/common/api/internal/a;Lcom/google/android/gms/common/ConnectionResult;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->c(Lcom/google/android/gms/common/api/Status;)V

    :cond_bb
    :goto_bb
    return-void

    :cond_bc
    iget-object p2, p0, Lcom/google/android/gms/common/api/internal/a0;->c:Lcom/google/android/gms/common/api/internal/a;

    invoke-static {p2, p1}, Lcom/google/android/gms/common/api/internal/e;->c(Lcom/google/android/gms/common/api/internal/a;Lcom/google/android/gms/common/ConnectionResult;)Lcom/google/android/gms/common/api/Status;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/google/android/gms/common/api/internal/a0;->c(Lcom/google/android/gms/common/api/Status;)V

    return-void
.end method

.method public final o()V
    .registers 7

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-static {v0}, Lt7/g;->a(Landroid/os/Handler;)V

    sget-object v0, Lcom/google/android/gms/common/api/internal/e;->o:Lcom/google/android/gms/common/api/Status;

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/internal/a0;->c(Lcom/google/android/gms/common/api/Status;)V

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->d:Lcom/google/android/gms/common/api/internal/q;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-virtual {v1, v2, v0}, Lcom/google/android/gms/common/api/internal/q;->a(ZLcom/google/android/gms/common/api/Status;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->f:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    new-array v1, v2, [Lcom/google/android/gms/common/api/internal/h$a;

    invoke-interface {v0, v1}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/google/android/gms/common/api/internal/h$a;

    array-length v1, v0

    :goto_24
    if-ge v2, v1, :cond_38

    aget-object v3, v0, v2

    new-instance v4, Lcom/google/android/gms/common/api/internal/w0;

    new-instance v5, Lcom/google/android/gms/tasks/TaskCompletionSource;

    invoke-direct {v5}, Lcom/google/android/gms/tasks/TaskCompletionSource;-><init>()V

    invoke-direct {v4, v3, v5}, Lcom/google/android/gms/common/api/internal/w0;-><init>(Lcom/google/android/gms/common/api/internal/h$a;Lcom/google/android/gms/tasks/TaskCompletionSource;)V

    invoke-virtual {p0, v4}, Lcom/google/android/gms/common/api/internal/a0;->m(Lcom/google/android/gms/common/api/internal/g0;)V

    add-int/lit8 v2, v2, 0x1

    goto :goto_24

    :cond_38
    new-instance v0, Lcom/google/android/gms/common/ConnectionResult;

    const/4 v1, 0x4

    invoke-direct {v0, v1}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-virtual {p0, v0}, Lcom/google/android/gms/common/api/internal/a0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/a0;->b:Lr7/a$e;

    invoke-interface {v0}, Lr7/a$e;->m()Z

    move-result v1

    if-eqz v1, :cond_51

    new-instance v1, Lcom/google/android/gms/common/api/internal/z;

    invoke-direct {v1, p0}, Lcom/google/android/gms/common/api/internal/z;-><init>(Ljava/lang/Object;)V

    invoke-interface {v0, v1}, Lr7/a$e;->k(Lcom/google/android/gms/common/api/internal/z;)V

    :cond_51
    return-void
.end method

.method public final onConnected()V
    .registers 4

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lcom/google/android/gms/common/api/internal/a0;->m:Lcom/google/android/gms/common/api/internal/e;

    iget-object v1, v1, Lcom/google/android/gms/common/api/internal/e;->m:Lf8/f;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v2

    if-ne v0, v2, :cond_12

    invoke-virtual {p0}, Lcom/google/android/gms/common/api/internal/a0;->f()V

    return-void

    :cond_12
    new-instance v0, Lcom/google/android/gms/common/api/internal/w;

    const/4 v2, 0x0

    invoke-direct {v0, p0, v2}, Lcom/google/android/gms/common/api/internal/w;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
