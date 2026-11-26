###### Class g6.a (g6.a)
.class public abstract Lg6/a;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/q;


# instance fields
.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Lg6/q$b;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Ljava/util/HashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashSet<",
            "Lg6/q$b;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lg6/u$a;

.field public final d:Lcom/google/android/exoplayer2/drm/d$a;

.field public e:Landroid/os/Looper;

.field public f:Lc5/q1;


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v0, p0, Lg6/a;->a:Ljava/util/ArrayList;

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(I)V

    iput-object v0, p0, Lg6/a;->b:Ljava/util/HashSet;

    new-instance v0, Lg6/u$a;

    invoke-direct {v0}, Lg6/u$a;-><init>()V

    iput-object v0, p0, Lg6/a;->c:Lg6/u$a;

    new-instance v0, Lcom/google/android/exoplayer2/drm/d$a;

    invoke-direct {v0}, Lcom/google/android/exoplayer2/drm/d$a;-><init>()V

    iput-object v0, p0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    return-void
.end method


# virtual methods
.method public final a(Landroid/os/Handler;Lg6/u;)V
    .registers 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lg6/a;->c:Lg6/u$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lg6/u$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lg6/u$a$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p1, v1, Lg6/u$a$a;->a:Landroid/os/Handler;

    iput-object p2, v1, Lg6/u$a$a;->b:Lg6/u;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final b(Lg6/u;)V
    .registers 6

    iget-object v0, p0, Lg6/a;->c:Lg6/u$a;

    iget-object v0, v0, Lg6/u$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lg6/u$a$a;

    iget-object v3, v2, Lg6/u$a$a;->b:Lg6/u;

    if-ne v3, p1, :cond_8

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_1c
    return-void
.end method

.method public final e(Lg6/q$b;Lc7/c0;)V
    .registers 6

    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Lg6/a;->e:Landroid/os/Looper;

    if-eqz v1, :cond_d

    if-ne v1, v0, :cond_b

    goto :goto_d

    :cond_b
    const/4 v1, 0x0

    goto :goto_e

    :cond_d
    :goto_d
    const/4 v1, 0x1

    :goto_e
    invoke-static {v1}, Ld7/a;->b(Z)V

    iget-object v1, p0, Lg6/a;->f:Lc5/q1;

    iget-object v2, p0, Lg6/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v2, p0, Lg6/a;->e:Landroid/os/Looper;

    if-nez v2, :cond_27

    iput-object v0, p0, Lg6/a;->e:Landroid/os/Looper;

    iget-object v0, p0, Lg6/a;->b:Ljava/util/HashSet;

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, p2}, Lg6/a;->s(Lc7/c0;)V

    return-void

    :cond_27
    if-eqz v1, :cond_2f

    invoke-virtual {p0, p1}, Lg6/a;->h(Lg6/q$b;)V

    invoke-interface {p1, p0, v1}, Lg6/q$b;->a(Lg6/a;Lc5/q1;)V

    :cond_2f
    return-void
.end method

.method public final f(Lg6/q$b;)V
    .registers 3

    iget-object v0, p0, Lg6/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_19

    const/4 p1, 0x0

    iput-object p1, p0, Lg6/a;->e:Landroid/os/Looper;

    iput-object p1, p0, Lg6/a;->f:Lc5/q1;

    iget-object p1, p0, Lg6/a;->b:Ljava/util/HashSet;

    invoke-virtual {p1}, Ljava/util/HashSet;->clear()V

    invoke-virtual {p0}, Lg6/a;->u()V

    return-void

    :cond_19
    invoke-virtual {p0, p1}, Lg6/a;->g(Lg6/q$b;)V

    return-void
.end method

.method public final g(Lg6/q$b;)V
    .registers 4

    iget-object v0, p0, Lg6/a;->b:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    if-nez v1, :cond_14

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_14

    invoke-virtual {p0}, Lg6/a;->q()V

    :cond_14
    return-void
.end method

.method public final h(Lg6/q$b;)V
    .registers 4

    iget-object v0, p0, Lg6/a;->e:Landroid/os/Looper;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lg6/a;->b:Ljava/util/HashSet;

    invoke-virtual {v0}, Ljava/util/HashSet;->isEmpty()Z

    move-result v1

    invoke-virtual {v0, p1}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    if-eqz v1, :cond_13

    invoke-virtual {p0}, Lg6/a;->r()V

    :cond_13
    return-void
.end method

.method public final i(Landroid/os/Handler;Lcom/google/android/exoplayer2/drm/d;)V
    .registers 5

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v1, Lcom/google/android/exoplayer2/drm/d$a$a;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    iput-object p1, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->a:Landroid/os/Handler;

    iput-object p2, v1, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    invoke-virtual {v0, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method public final j(Lcom/google/android/exoplayer2/drm/d;)V
    .registers 6

    iget-object v0, p0, Lg6/a;->d:Lcom/google/android/exoplayer2/drm/d$a;

    iget-object v0, v0, Lcom/google/android/exoplayer2/drm/d$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_8
    :goto_8
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lcom/google/android/exoplayer2/drm/d$a$a;

    iget-object v3, v2, Lcom/google/android/exoplayer2/drm/d$a$a;->b:Lcom/google/android/exoplayer2/drm/d;

    if-ne v3, p1, :cond_8

    invoke-virtual {v0, v2}, Ljava/util/concurrent/CopyOnWriteArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_8

    :cond_1c
    return-void
.end method

.method public final o(Lg6/q$a;)Lg6/u$a;
    .registers 8

    new-instance v0, Lg6/u$a;

    iget-object v1, p0, Lg6/a;->c:Lg6/u$a;

    iget-object v1, v1, Lg6/u$a;->c:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 v2, 0x0

    const-wide/16 v4, 0x0

    move-object v3, p1

    invoke-direct/range {v0 .. v5}, Lg6/u$a;-><init>(Ljava/util/concurrent/CopyOnWriteArrayList;ILg6/q$a;J)V

    return-object v0
.end method

.method public q()V
    .registers 1

    return-void
.end method

.method public r()V
    .registers 1

    return-void
.end method

.method public abstract s(Lc7/c0;)V
.end method

.method public final t(Lc5/q1;)V
    .registers 6

    iput-object p1, p0, Lg6/a;->f:Lc5/q1;

    iget-object v0, p0, Lg6/a;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_9
    if-ge v2, v1, :cond_17

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lg6/q$b;

    invoke-interface {v3, p0, p1}, Lg6/q$b;->a(Lg6/a;Lc5/q1;)V

    goto :goto_9

    :cond_17
    return-void
.end method

.method public abstract u()V
.end method
