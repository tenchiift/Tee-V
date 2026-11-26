###### Class androidx.lifecycle.i (androidx.lifecycle.i)
.class public final Landroidx/lifecycle/i;
.super Ljava/lang/Object;


# direct methods
.method public static final a(Landroidx/lifecycle/p0;Ly1/c;Landroidx/lifecycle/k;)V
    .registers 5

    const-string v0, "androidx.lifecycle.savedstate.vm.tag"

    iget-object v1, p0, Landroidx/lifecycle/p0;->a:Ljava/util/HashMap;

    if-nez v1, :cond_8

    const/4 p0, 0x0

    goto :goto_10

    :cond_8
    monitor-enter v1

    :try_start_9
    iget-object p0, p0, Landroidx/lifecycle/p0;->a:Ljava/util/HashMap;

    invoke-virtual {p0, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    monitor-exit v1
    :try_end_10
    .catchall {:try_start_9 .. :try_end_10} :catchall_50

    :goto_10
    check-cast p0, Landroidx/lifecycle/h0;

    if-eqz p0, :cond_4f

    iget-boolean v0, p0, Landroidx/lifecycle/h0;->c:Z

    if-nez v0, :cond_4f

    if-nez v0, :cond_47

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/lifecycle/h0;->c:Z

    invoke-virtual {p2, p0}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    iget-object v0, p0, Landroidx/lifecycle/h0;->a:Ljava/lang/String;

    iget-object p0, p0, Landroidx/lifecycle/h0;->b:Landroidx/lifecycle/f0;

    iget-object p0, p0, Landroidx/lifecycle/f0;->e:Ly1/c$b;

    invoke-virtual {p1, v0, p0}, Ly1/c;->c(Ljava/lang/String;Ly1/c$b;)V

    invoke-virtual {p2}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object p0

    sget-object v0, Landroidx/lifecycle/k$b;->b:Landroidx/lifecycle/k$b;

    if-eq p0, v0, :cond_43

    sget-object v0, Landroidx/lifecycle/k$b;->d:Landroidx/lifecycle/k$b;

    invoke-virtual {p0, v0}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result p0

    if-eqz p0, :cond_3a

    goto :goto_43

    :cond_3a
    new-instance p0, Landroidx/lifecycle/j;

    invoke-direct {p0, p2, p1}, Landroidx/lifecycle/j;-><init>(Landroidx/lifecycle/k;Ly1/c;)V

    invoke-virtual {p2, p0}, Landroidx/lifecycle/k;->a(Landroidx/lifecycle/q;)V

    return-void

    :cond_43
    :goto_43
    invoke-virtual {p1}, Ly1/c;->d()V

    return-void

    :cond_47
    const-string p0, "Already attached to lifecycleOwner"

    new-instance p1, Ljava/lang/IllegalStateException;

    invoke-direct {p1, p0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4f
    return-void

    :catchall_50
    move-exception p0

    :try_start_51
    monitor-exit v1
    :try_end_52
    .catchall {:try_start_51 .. :try_end_52} :catchall_50

    throw p0
.end method

###### Class androidx.lifecycle.i.a (androidx.lifecycle.i$a)
.class public final Landroidx/lifecycle/i$a;
.super Ljava/lang/Object;

# interfaces
.implements Ly1/c$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(Ly1/e;)V
    .registers 7

    instance-of v0, p1, Landroidx/lifecycle/x0;

    if-eqz v0, :cond_4e

    move-object v0, p1

    check-cast v0, Landroidx/lifecycle/x0;

    invoke-interface {v0}, Landroidx/lifecycle/x0;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object v0

    invoke-interface {p1}, Ly1/e;->getSavedStateRegistry()Ly1/c;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    new-instance v2, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-direct {v2, v3}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_21
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/p0;

    invoke-interface {p1}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v4

    invoke-static {v3, v1, v4}, Landroidx/lifecycle/i;->a(Landroidx/lifecycle/p0;Ly1/c;Landroidx/lifecycle/k;)V

    goto :goto_21

    :cond_3b
    new-instance p1, Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object v0

    invoke-direct {p1, v0}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {p1}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_4d

    invoke-virtual {v1}, Ly1/c;->d()V

    :cond_4d
    return-void

    :cond_4e
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Internal error: OnRecreation should be registered only on components that implement ViewModelStoreOwner"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
