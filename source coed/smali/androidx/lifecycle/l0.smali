###### Class androidx.lifecycle.l0 (androidx.lifecycle.l0)
.class public final Landroidx/lifecycle/l0;
.super Landroidx/lifecycle/v0;

# interfaces
.implements Landroidx/lifecycle/s0;


# instance fields
.field public final a:Landroid/app/Application;

.field public final b:Landroidx/lifecycle/r0;

.field public final c:Landroid/os/Bundle;

.field public final d:Landroidx/lifecycle/k;

.field public final e:Ly1/c;


# direct methods
.method public constructor <init>(Landroid/app/Application;Ly1/e;Landroid/os/Bundle;)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "LambdaLast"
        }
    .end annotation

    invoke-direct {p0}, Landroidx/lifecycle/v0;-><init>()V

    invoke-interface {p2}, Ly1/e;->getSavedStateRegistry()Ly1/c;

    move-result-object v0

    iput-object v0, p0, Landroidx/lifecycle/l0;->e:Ly1/c;

    invoke-interface {p2}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object p2

    iput-object p2, p0, Landroidx/lifecycle/l0;->d:Landroidx/lifecycle/k;

    iput-object p3, p0, Landroidx/lifecycle/l0;->c:Landroid/os/Bundle;

    iput-object p1, p0, Landroidx/lifecycle/l0;->a:Landroid/app/Application;

    if-eqz p1, :cond_23

    sget-object p2, Landroidx/lifecycle/r0;->c:Landroidx/lifecycle/r0;

    if-nez p2, :cond_20

    new-instance p2, Landroidx/lifecycle/r0;

    invoke-direct {p2, p1}, Landroidx/lifecycle/r0;-><init>(Landroid/app/Application;)V

    sput-object p2, Landroidx/lifecycle/r0;->c:Landroidx/lifecycle/r0;

    :cond_20
    sget-object p1, Landroidx/lifecycle/r0;->c:Landroidx/lifecycle/r0;

    goto :goto_29

    :cond_23
    new-instance p1, Landroidx/lifecycle/r0;

    const/4 p2, 0x0

    invoke-direct {p1, p2}, Landroidx/lifecycle/r0;-><init>(Landroid/app/Application;)V

    :goto_29
    iput-object p1, p0, Landroidx/lifecycle/l0;->b:Landroidx/lifecycle/r0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Class;Lm1/b;)Landroidx/lifecycle/p0;
    .registers 8

    iget-object v0, p2, Lm1/a;->a:Ljava/util/LinkedHashMap;

    sget-object v1, Landroidx/lifecycle/t0;->a:Landroidx/lifecycle/t0;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_78

    sget-object v2, Landroidx/lifecycle/i0;->a:Landroidx/lifecycle/i0$b;

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_67

    sget-object v2, Landroidx/lifecycle/i0;->b:Landroidx/lifecycle/i0$c;

    invoke-virtual {v0, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eqz v2, :cond_67

    sget-object v1, Landroidx/lifecycle/q0;->a:Landroidx/lifecycle/q0;

    invoke-virtual {v0, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Application;

    const-class v1, Landroidx/lifecycle/a;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_35

    if-eqz v0, :cond_35

    sget-object v2, Landroidx/lifecycle/m0;->a:Ljava/util/List;

    invoke-static {p1, v2}, Landroidx/lifecycle/m0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    goto :goto_3b

    :cond_35
    sget-object v2, Landroidx/lifecycle/m0;->b:Ljava/util/List;

    invoke-static {p1, v2}, Landroidx/lifecycle/m0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    :goto_3b
    if-nez v2, :cond_44

    iget-object v0, p0, Landroidx/lifecycle/l0;->b:Landroidx/lifecycle/r0;

    invoke-virtual {v0, p1, p2}, Landroidx/lifecycle/r0;->a(Ljava/lang/Class;Lm1/b;)Landroidx/lifecycle/p0;

    move-result-object p1

    return-object p1

    :cond_44
    const/4 v3, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_5a

    if-eqz v0, :cond_5a

    invoke-static {p2}, Landroidx/lifecycle/i0;->a(Lm1/b;)Landroidx/lifecycle/f0;

    move-result-object p2

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, v4

    aput-object p2, v1, v3

    invoke-static {p1, v2, v1}, Landroidx/lifecycle/m0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/p0;

    move-result-object p1

    return-object p1

    :cond_5a
    invoke-static {p2}, Landroidx/lifecycle/i0;->a(Lm1/b;)Landroidx/lifecycle/f0;

    move-result-object p2

    new-array v0, v3, [Ljava/lang/Object;

    aput-object p2, v0, v4

    invoke-static {p1, v2, v0}, Landroidx/lifecycle/m0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/p0;

    move-result-object p1

    return-object p1

    :cond_67
    iget-object p2, p0, Landroidx/lifecycle/l0;->d:Landroidx/lifecycle/k;

    if-eqz p2, :cond_70

    invoke-virtual {p0, p1, v1}, Landroidx/lifecycle/l0;->d(Ljava/lang/Class;Ljava/lang/String;)Landroidx/lifecycle/p0;

    move-result-object p1

    return-object p1

    :cond_70
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "SAVED_STATE_REGISTRY_OWNER_KEY andVIEW_MODEL_STORE_OWNER_KEY must be provided in the creation extras tosuccessfully create a ViewModel."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_78
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "VIEW_MODEL_KEY must always be provided by ViewModelProvider"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b(Ljava/lang/Class;)Landroidx/lifecycle/p0;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Landroidx/lifecycle/p0;",
            ">(",
            "Ljava/lang/Class<",
            "TT;>;)TT;"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {p0, p1, v0}, Landroidx/lifecycle/l0;->d(Ljava/lang/Class;Ljava/lang/String;)Landroidx/lifecycle/p0;

    move-result-object p1

    return-object p1

    :cond_b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Local and anonymous classes can not be ViewModels"

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final c(Landroidx/lifecycle/p0;)V
    .registers 4

    iget-object v0, p0, Landroidx/lifecycle/l0;->d:Landroidx/lifecycle/k;

    if-eqz v0, :cond_9

    iget-object v1, p0, Landroidx/lifecycle/l0;->e:Ly1/c;

    invoke-static {p1, v1, v0}, Landroidx/lifecycle/i;->a(Landroidx/lifecycle/p0;Ly1/c;Landroidx/lifecycle/k;)V

    :cond_9
    return-void
.end method

.method public final d(Ljava/lang/Class;Ljava/lang/String;)Landroidx/lifecycle/p0;
    .registers 11

    iget-object v0, p0, Landroidx/lifecycle/l0;->d:Landroidx/lifecycle/k;

    if-eqz v0, :cond_c2

    const-class v1, Landroidx/lifecycle/a;

    invoke-virtual {v1, p1}, Ljava/lang/Class;->isAssignableFrom(Ljava/lang/Class;)Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v2, p0, Landroidx/lifecycle/l0;->a:Landroid/app/Application;

    if-eqz v2, :cond_17

    sget-object v2, Landroidx/lifecycle/m0;->a:Ljava/util/List;

    invoke-static {p1, v2}, Landroidx/lifecycle/m0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    goto :goto_1d

    :cond_17
    sget-object v2, Landroidx/lifecycle/m0;->b:Ljava/util/List;

    invoke-static {p1, v2}, Landroidx/lifecycle/m0;->a(Ljava/lang/Class;Ljava/util/List;)Ljava/lang/reflect/Constructor;

    move-result-object v2

    :goto_1d
    if-nez v2, :cond_3c

    iget-object p2, p0, Landroidx/lifecycle/l0;->a:Landroid/app/Application;

    if-eqz p2, :cond_2a

    iget-object p2, p0, Landroidx/lifecycle/l0;->b:Landroidx/lifecycle/r0;

    invoke-virtual {p2, p1}, Landroidx/lifecycle/r0;->b(Ljava/lang/Class;)Landroidx/lifecycle/p0;

    move-result-object p1

    return-object p1

    :cond_2a
    sget-object p2, Landroidx/lifecycle/u0;->a:Landroidx/lifecycle/u0;

    if-nez p2, :cond_35

    new-instance p2, Landroidx/lifecycle/u0;

    invoke-direct {p2}, Ljava/lang/Object;-><init>()V

    sput-object p2, Landroidx/lifecycle/u0;->a:Landroidx/lifecycle/u0;

    :cond_35
    sget-object p2, Landroidx/lifecycle/u0;->a:Landroidx/lifecycle/u0;

    invoke-virtual {p2, p1}, Landroidx/lifecycle/u0;->b(Ljava/lang/Class;)Landroidx/lifecycle/p0;

    move-result-object p1

    return-object p1

    :cond_3c
    iget-object v3, p0, Landroidx/lifecycle/l0;->e:Ly1/c;

    iget-object v4, p0, Landroidx/lifecycle/l0;->c:Landroid/os/Bundle;

    invoke-virtual {v3, p2}, Ly1/c;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    sget-object v6, Landroidx/lifecycle/f0;->f:[Ljava/lang/Class;

    invoke-static {v5, v4}, Landroidx/lifecycle/f0$a;->a(Landroid/os/Bundle;Landroid/os/Bundle;)Landroidx/lifecycle/f0;

    move-result-object v4

    new-instance v5, Landroidx/lifecycle/h0;

    invoke-direct {v5, p2, v4}, Landroidx/lifecycle/h0;-><init>(Ljava/lang/String;Landroidx/lifecycle/f0;)V

    iget-boolean v6, v5, Landroidx/lifecycle/h0;->c:Z

    if-nez v6, :cond_ba

    const/4 v6, 0x1

    iput-boolean v6, v5, Landroidx/lifecycle/h0;->c:Z

    invoke-virtual {v0, v5}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    iget-object v7, v4, Landroidx/lifecycle/f0;->e:Ly1/c$b;

    invoke-virtual {v3, p2, v7}, Ly1/c;->c(Ljava/lang/String;Ly1/c$b;)V

    invoke-virtual {v0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object p2

    sget-object v7, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    if-eq p2, v7, :cond_78

    sget-object v7, Landroidx/lifecycle/k$b;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {p2, v7}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result p2

    if-eqz p2, :cond_6f

    goto :goto_78

    :cond_6f
    new-instance p2, Landroidx/lifecycle/j;

    invoke-direct {p2, v0, v3}, Landroidx/lifecycle/j;-><init>(Landroidx/lifecycle/k;Ly1/c;)V

    invoke-virtual {v0, p2}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    goto :goto_7b

    :cond_78
    :goto_78
    invoke-virtual {v3}, Ly1/c;->d()V

    :goto_7b
    const/4 p2, 0x0

    if-eqz v1, :cond_8e

    iget-object v0, p0, Landroidx/lifecycle/l0;->a:Landroid/app/Application;

    if-eqz v0, :cond_8e

    const/4 v1, 0x2

    new-array v1, v1, [Ljava/lang/Object;

    aput-object v0, v1, p2

    aput-object v4, v1, v6

    invoke-static {p1, v2, v1}, Landroidx/lifecycle/m0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/p0;

    move-result-object p1

    goto :goto_96

    :cond_8e
    new-array v0, v6, [Ljava/lang/Object;

    aput-object v4, v0, p2

    invoke-static {p1, v2, v0}, Landroidx/lifecycle/m0;->b(Ljava/lang/Class;Ljava/lang/reflect/Constructor;[Ljava/lang/Object;)Landroidx/lifecycle/p0;

    move-result-object p1

    :goto_96
    const-string p2, "androidx.lifecycle.savedstate.vm.tag"

    iget-object v0, p1, Landroidx/lifecycle/p0;->a:Ljava/util/HashMap;

    monitor-enter v0

    :try_start_9b
    iget-object v1, p1, Landroidx/lifecycle/p0;->a:Ljava/util/HashMap;

    invoke-virtual {v1, p2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_ab

    iget-object v2, p1, Landroidx/lifecycle/p0;->a:Ljava/util/HashMap;

    invoke-virtual {v2, p2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_ab

    :catchall_a9
    move-exception p1

    goto :goto_b8

    :cond_ab
    :goto_ab
    monitor-exit v0
    :try_end_ac
    .catchall {:try_start_9b .. :try_end_ac} :catchall_a9

    if-nez v1, :cond_af

    goto :goto_b0

    :cond_af
    move-object v5, v1

    :goto_b0
    iget-boolean p2, p1, Landroidx/lifecycle/p0;->c:Z

    if-eqz p2, :cond_b7

    invoke-static {v5}, Landroidx/lifecycle/p0;->a(Ljava/lang/Object;)V

    :cond_b7
    return-object p1

    :goto_b8
    :try_start_b8
    monitor-exit v0
    :try_end_b9
    .catchall {:try_start_b8 .. :try_end_b9} :catchall_a9

    throw p1

    :cond_ba
    const-string p1, "Already attached to lifecycleOwner"

    new-instance p2, Ljava/lang/IllegalStateException;

    invoke-direct {p2, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_c2
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "SavedStateViewModelFactory constructed with empty constructor supports only calls to create(modelClass: Class<T>, extras: CreationExtras)."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
