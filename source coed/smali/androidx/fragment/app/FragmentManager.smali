###### Class androidx.fragment.app.FragmentManager (androidx.fragment.app.FragmentManager)
.class public abstract Landroidx/fragment/app/FragmentManager;
.super Ljava/lang/Object;


# instance fields
.field public final A:Landroidx/fragment/app/FragmentManager$e;

.field public B:Lg/g;

.field public C:Lg/g;

.field public D:Lg/g;

.field public E:Ljava/util/ArrayDeque;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayDeque<",
            "Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;",
            ">;"
        }
    .end annotation
.end field

.field public F:Z

.field public G:Z

.field public H:Z

.field public I:Z

.field public J:Z

.field public K:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/a;",
            ">;"
        }
    .end annotation
.end field

.field public L:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;"
        }
    .end annotation
.end field

.field public M:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/c;",
            ">;"
        }
    .end annotation
.end field

.field public N:Lj1/q;

.field public final O:Landroidx/fragment/app/FragmentManager$f;

.field public final a:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/FragmentManager$l;",
            ">;"
        }
    .end annotation
.end field

.field public b:Z

.field public final c:Lj1/s;

.field public d:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/a;",
            ">;"
        }
    .end annotation
.end field

.field public e:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/c;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Lj1/i;

.field public g:Le/u;

.field public h:Landroidx/fragment/app/a;

.field public final i:Landroidx/fragment/app/FragmentManager$b;

.field public final j:Ljava/util/concurrent/atomic/AtomicInteger;

.field public final k:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroidx/fragment/app/BackStackState;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/os/Bundle;",
            ">;"
        }
    .end annotation
.end field

.field public final m:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/FragmentManager$k;",
            ">;"
        }
    .end annotation
.end field

.field public final n:Lj1/j;

.field public final o:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Lj1/r;",
            ">;"
        }
    .end annotation
.end field

.field public final p:Lj1/k;

.field public final q:Lj1/l;

.field public final r:Lj1/m;

.field public final s:Lj1/n;

.field public final t:Landroidx/fragment/app/FragmentManager$c;

.field public u:I

.field public v:Lj1/h;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lj1/h<",
            "*>;"
        }
    .end annotation
.end field

.field public w:Lk7/c;

.field public x:Landroidx/fragment/app/c;

.field public y:Landroidx/fragment/app/c;

.field public final z:Landroidx/fragment/app/FragmentManager$d;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    new-instance v0, Lj1/s;

    invoke-direct {v0}, Lj1/s;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    new-instance v0, Lj1/i;

    invoke-direct {v0, p0}, Lj1/i;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->f:Lj1/i;

    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    new-instance v0, Landroidx/fragment/app/FragmentManager$b;

    invoke-direct {v0, p0}, Landroidx/fragment/app/FragmentManager$b;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->i:Landroidx/fragment/app/FragmentManager$b;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicInteger;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->k:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->l:Ljava/util/Map;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedMap(Ljava/util/Map;)Ljava/util/Map;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->m:Ljava/util/ArrayList;

    new-instance v0, Lj1/j;

    invoke-direct {v0, p0}, Lj1/j;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->n:Lj1/j;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->o:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Lj1/k;

    invoke-direct {v0, p0}, Lj1/k;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->p:Lj1/k;

    new-instance v0, Lj1/l;

    invoke-direct {v0, p0}, Lj1/l;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->q:Lj1/l;

    new-instance v0, Lj1/m;

    invoke-direct {v0, p0}, Lj1/m;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->r:Lj1/m;

    new-instance v0, Lj1/n;

    invoke-direct {v0, p0}, Lj1/n;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->s:Lj1/n;

    new-instance v0, Landroidx/fragment/app/FragmentManager$c;

    invoke-direct {v0, p0}, Landroidx/fragment/app/FragmentManager$c;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->t:Landroidx/fragment/app/FragmentManager$c;

    const/4 v0, -0x1

    iput v0, p0, Landroidx/fragment/app/FragmentManager;->u:I

    new-instance v0, Landroidx/fragment/app/FragmentManager$d;

    invoke-direct {v0, p0}, Landroidx/fragment/app/FragmentManager$d;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->z:Landroidx/fragment/app/FragmentManager$d;

    new-instance v0, Landroidx/fragment/app/FragmentManager$e;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->A:Landroidx/fragment/app/FragmentManager$e;

    new-instance v0, Ljava/util/ArrayDeque;

    invoke-direct {v0}, Ljava/util/ArrayDeque;-><init>()V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->E:Ljava/util/ArrayDeque;

    new-instance v0, Landroidx/fragment/app/FragmentManager$f;

    invoke-direct {v0, p0}, Landroidx/fragment/app/FragmentManager$f;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->O:Landroidx/fragment/app/FragmentManager$f;

    return-void
.end method

.method public static G(Landroidx/fragment/app/a;)Ljava/util/HashSet;
    .registers 5

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    const/4 v1, 0x0

    :goto_6
    iget-object v2, p0, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-ge v1, v2, :cond_24

    iget-object v2, p0, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/g$a;

    iget-object v2, v2, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v2, :cond_21

    iget-boolean v3, p0, Landroidx/fragment/app/g;->g:Z

    if-eqz v3, :cond_21

    invoke-virtual {v0, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    :cond_21
    add-int/lit8 v1, v1, 0x1

    goto :goto_6

    :cond_24
    return-object v0
.end method

.method public static L(I)Z
    .registers 2

    const-string v0, "FragmentManager"

    invoke-static {v0, p0}, Landroid/util/Log;->isLoggable(Ljava/lang/String;I)Z

    move-result p0

    if-eqz p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static M(Landroidx/fragment/app/c;)Z
    .registers 6

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object p0, p0, Landroidx/fragment/app/c;->v:Lj1/p;

    iget-object p0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {p0}, Lj1/s;->e()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_12
    if-ge v3, v0, :cond_26

    invoke-virtual {p0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/fragment/app/c;

    if-eqz v4, :cond_22

    invoke-static {v4}, Landroidx/fragment/app/FragmentManager;->M(Landroidx/fragment/app/c;)Z

    move-result v2

    :cond_22
    if-eqz v2, :cond_12

    const/4 p0, 0x1

    return p0

    :cond_26
    return v1
.end method

.method public static O(Landroidx/fragment/app/c;)Z
    .registers 2

    if-nez p0, :cond_3

    goto :goto_13

    :cond_3
    iget-boolean v0, p0, Landroidx/fragment/app/c;->D:Z

    if-eqz v0, :cond_15

    iget-object v0, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_13

    iget-object p0, p0, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    invoke-static {p0}, Landroidx/fragment/app/FragmentManager;->O(Landroidx/fragment/app/c;)Z

    move-result p0

    if-eqz p0, :cond_15

    :cond_13
    :goto_13
    const/4 p0, 0x1

    return p0

    :cond_15
    const/4 p0, 0x0

    return p0
.end method

.method public static P(Landroidx/fragment/app/c;)Z
    .registers 3

    if-nez p0, :cond_3

    goto :goto_15

    :cond_3
    iget-object v0, p0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object v1, v0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    invoke-virtual {p0, v1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_17

    iget-object p0, v0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    invoke-static {p0}, Landroidx/fragment/app/FragmentManager;->P(Landroidx/fragment/app/c;)Z

    move-result p0

    if-eqz p0, :cond_17

    :goto_15
    const/4 p0, 0x1

    return p0

    :cond_17
    const/4 p0, 0x0

    return p0
.end method

.method public static e0(Landroidx/fragment/app/c;)V
    .registers 3

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "show: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    iget-boolean v0, p0, Landroidx/fragment/app/c;->A:Z

    if-eqz v0, :cond_27

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/c;->A:Z

    iget-boolean v0, p0, Landroidx/fragment/app/c;->K:Z

    xor-int/lit8 v0, v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/c;->K:Z

    :cond_27
    return-void
.end method


# virtual methods
.method public final A(Z)Z
    .registers 10

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->z(Z)V

    const/4 p1, 0x0

    const/4 v0, 0x0

    :goto_5
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    iget-object v3, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    monitor-enter v3

    :try_start_c
    iget-object v4, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_19

    monitor-exit v3
    :try_end_15
    .catchall {:try_start_c .. :try_end_15} :catchall_17

    const/4 v6, 0x0

    goto :goto_44

    :catchall_17
    move-exception p1

    goto :goto_7f

    :cond_19
    :try_start_19
    iget-object v4, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :goto_21
    if-ge v5, v4, :cond_35

    iget-object v7, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v7, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/fragment/app/FragmentManager$l;

    invoke-interface {v7, v1, v2}, Landroidx/fragment/app/FragmentManager$l;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    move-result v7
    :try_end_2f
    .catchall {:try_start_19 .. :try_end_2f} :catchall_33

    or-int/2addr v6, v7

    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :catchall_33
    move-exception p1

    goto :goto_70

    :cond_35
    :try_start_35
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v1, v1, Lj1/h;->c:Landroid/os/Handler;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->O:Landroidx/fragment/app/FragmentManager$f;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    monitor-exit v3
    :try_end_44
    .catchall {:try_start_35 .. :try_end_44} :catchall_17

    :goto_44
    if-eqz v6, :cond_59

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    :try_start_49
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    invoke-virtual {p0, v1, v2}, Landroidx/fragment/app/FragmentManager;->W(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_50
    .catchall {:try_start_49 .. :try_end_50} :catchall_54

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->d()V

    goto :goto_5

    :catchall_54
    move-exception p1

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->d()V

    throw p1

    :cond_59
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->h0()V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->v()V

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object p1, p1, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    const/4 v1, 0x0

    invoke-static {v1}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Collection;->removeAll(Ljava/util/Collection;)Z

    return v0

    :goto_70
    :try_start_70
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v0, v0, Lj1/h;->c:Landroid/os/Handler;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->O:Landroidx/fragment/app/FragmentManager$f;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    throw p1

    :goto_7f
    monitor-exit v3
    :try_end_80
    .catchall {:try_start_70 .. :try_end_80} :catchall_17

    throw p1
.end method

.method public final B(Landroidx/fragment/app/a;Z)V
    .registers 4

    if-eqz p2, :cond_b

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-eqz v0, :cond_a

    iget-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->I:Z

    if-eqz v0, :cond_b

    :cond_a
    return-void

    :cond_b
    invoke-virtual {p0, p2}, Landroidx/fragment/app/FragmentManager;->z(Z)V

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    invoke-virtual {p1, p2, v0}, Landroidx/fragment/app/a;->a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    :try_start_18
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    invoke-virtual {p0, p1, p2}, Landroidx/fragment/app/FragmentManager;->W(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_1f
    .catchall {:try_start_18 .. :try_end_1f} :catchall_39

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->d()V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->h0()V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->v()V

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object p1, p1, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {p1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p1

    const/4 p2, 0x0

    invoke-static {p2}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object p2

    invoke-interface {p1, p2}, Ljava/util/Collection;->removeAll(Ljava/util/Collection;)Z

    return-void

    :catchall_39
    move-exception p1

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->d()V

    throw p1
.end method

.method public final C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V
    .registers 32
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;II)V"
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p2

    move/from16 v3, p3

    move/from16 v4, p4

    iget-object v5, v1, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v6, v1, Landroidx/fragment/app/FragmentManager;->m:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/fragment/app/a;

    iget-boolean v7, v7, Landroidx/fragment/app/g;->o:Z

    iget-object v8, v1, Landroidx/fragment/app/FragmentManager;->M:Ljava/util/ArrayList;

    if-nez v8, :cond_22

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    iput-object v8, v1, Landroidx/fragment/app/FragmentManager;->M:Ljava/util/ArrayList;

    goto :goto_25

    :cond_22
    invoke-virtual {v8}, Ljava/util/ArrayList;->clear()V

    :goto_25
    iget-object v8, v1, Landroidx/fragment/app/FragmentManager;->M:Ljava/util/ArrayList;

    invoke-virtual {v5}, Lj1/s;->f()Ljava/util/List;

    move-result-object v9

    invoke-virtual {v8, v9}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v8, v1, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    move v10, v3

    const/4 v11, 0x0

    :goto_32
    if-ge v10, v4, :cond_18a

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Landroidx/fragment/app/a;

    invoke-virtual {v2, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/lang/Boolean;

    invoke-virtual/range {v16 .. v16}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v16

    if-nez v16, :cond_13b

    iget-object v9, v1, Landroidx/fragment/app/FragmentManager;->M:Ljava/util/ArrayList;

    iget-object v12, v15, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    const/4 v13, 0x0

    :goto_4b
    invoke-virtual {v12}, Ljava/util/ArrayList;->size()I

    move-result v14

    if-ge v13, v14, :cond_134

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/fragment/app/g$a;

    move/from16 v19, v7

    iget v7, v14, Landroidx/fragment/app/g$a;->a:I

    move/from16 v20, v10

    const/4 v10, 0x1

    if-eq v7, v10, :cond_122

    const/4 v10, 0x2

    move/from16 v21, v11

    const/16 v11, 0x9

    if-eq v7, v10, :cond_a1

    const/4 v10, 0x3

    if-eq v7, v10, :cond_8c

    const/4 v10, 0x6

    if-eq v7, v10, :cond_8c

    const/4 v10, 0x7

    if-eq v7, v10, :cond_89

    const/16 v10, 0x8

    if-eq v7, v10, :cond_75

    goto :goto_86

    :cond_75
    new-instance v7, Landroidx/fragment/app/g$a;

    const/4 v10, 0x0

    invoke-direct {v7, v11, v8, v10}, Landroidx/fragment/app/g$a;-><init>(ILandroidx/fragment/app/c;I)V

    invoke-virtual {v12, v13, v7}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    const/4 v10, 0x1

    iput-boolean v10, v14, Landroidx/fragment/app/g$a;->c:Z

    add-int/lit8 v13, v13, 0x1

    iget-object v7, v14, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    move-object v8, v7

    :cond_86
    :goto_86
    const/4 v10, 0x1

    goto/16 :goto_129

    :cond_89
    const/4 v10, 0x1

    goto/16 :goto_124

    :cond_8c
    iget-object v7, v14, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    iget-object v7, v14, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-ne v7, v8, :cond_86

    new-instance v8, Landroidx/fragment/app/g$a;

    invoke-direct {v8, v11, v7}, Landroidx/fragment/app/g$a;-><init>(ILandroidx/fragment/app/c;)V

    invoke-virtual {v12, v13, v8}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v13, v13, 0x1

    const/4 v8, 0x0

    goto :goto_86

    :cond_a1
    iget-object v7, v14, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    iget v10, v7, Landroidx/fragment/app/c;->y:I

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v22

    const/16 v18, 0x1

    add-int/lit8 v22, v22, -0x1

    move-object v11, v8

    move/from16 v8, v22

    const/16 v23, 0x0

    :goto_b2
    if-ltz v8, :cond_110

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v24

    move/from16 v25, v8

    move-object/from16 v8, v24

    check-cast v8, Landroidx/fragment/app/c;

    iget v3, v8, Landroidx/fragment/app/c;->y:I

    if-ne v3, v10, :cond_106

    if-ne v8, v7, :cond_ca

    move/from16 v22, v10

    const/4 v10, 0x1

    const/16 v23, 0x1

    goto :goto_109

    :cond_ca
    if-ne v8, v11, :cond_de

    new-instance v3, Landroidx/fragment/app/g$a;

    move/from16 v22, v10

    const/16 v10, 0x9

    const/4 v11, 0x0

    invoke-direct {v3, v10, v8, v11}, Landroidx/fragment/app/g$a;-><init>(ILandroidx/fragment/app/c;I)V

    invoke-virtual {v12, v13, v3}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    add-int/lit8 v13, v13, 0x1

    const/4 v11, 0x0

    :goto_dc
    const/4 v3, 0x0

    goto :goto_e3

    :cond_de
    move/from16 v22, v10

    const/16 v10, 0x9

    goto :goto_dc

    :goto_e3
    new-instance v10, Landroidx/fragment/app/g$a;

    move-object/from16 v26, v11

    const/4 v11, 0x3

    invoke-direct {v10, v11, v8, v3}, Landroidx/fragment/app/g$a;-><init>(ILandroidx/fragment/app/c;I)V

    iget v3, v14, Landroidx/fragment/app/g$a;->d:I

    iput v3, v10, Landroidx/fragment/app/g$a;->d:I

    iget v3, v14, Landroidx/fragment/app/g$a;->f:I

    iput v3, v10, Landroidx/fragment/app/g$a;->f:I

    iget v3, v14, Landroidx/fragment/app/g$a;->e:I

    iput v3, v10, Landroidx/fragment/app/g$a;->e:I

    iget v3, v14, Landroidx/fragment/app/g$a;->g:I

    iput v3, v10, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v12, v13, v10}, Ljava/util/ArrayList;->add(ILjava/lang/Object;)V

    invoke-virtual {v9, v8}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    const/4 v10, 0x1

    add-int/2addr v13, v10

    move-object/from16 v11, v26

    goto :goto_109

    :cond_106
    move/from16 v22, v10

    const/4 v10, 0x1

    :goto_109
    add-int/lit8 v8, v25, -0x1

    move/from16 v3, p3

    move/from16 v10, v22

    goto :goto_b2

    :cond_110
    const/4 v10, 0x1

    if-eqz v23, :cond_119

    invoke-virtual {v12, v13}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    add-int/lit8 v13, v13, -0x1

    goto :goto_120

    :cond_119
    iput v10, v14, Landroidx/fragment/app/g$a;->a:I

    iput-boolean v10, v14, Landroidx/fragment/app/g$a;->c:Z

    invoke-virtual {v9, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_120
    move-object v8, v11

    goto :goto_129

    :cond_122
    move/from16 v21, v11

    :goto_124
    iget-object v3, v14, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    invoke-virtual {v9, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_129
    add-int/2addr v13, v10

    move/from16 v3, p3

    move/from16 v7, v19

    move/from16 v10, v20

    move/from16 v11, v21

    goto/16 :goto_4b

    :cond_134
    move/from16 v19, v7

    move/from16 v20, v10

    move/from16 v21, v11

    goto :goto_178

    :cond_13b
    move/from16 v19, v7

    move/from16 v20, v10

    move/from16 v21, v11

    const/4 v10, 0x1

    iget-object v3, v1, Landroidx/fragment/app/FragmentManager;->M:Ljava/util/ArrayList;

    iget-object v7, v15, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v9

    sub-int/2addr v9, v10

    :goto_14b
    if-ltz v9, :cond_178

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/fragment/app/g$a;

    iget v12, v11, Landroidx/fragment/app/g$a;->a:I

    if-eq v12, v10, :cond_16e

    const/4 v10, 0x3

    if-eq v12, v10, :cond_168

    packed-switch v12, :pswitch_data_574

    goto :goto_174

    :pswitch_15e
    iget-object v12, v11, Landroidx/fragment/app/g$a;->h:Landroidx/lifecycle/k$b;

    iput-object v12, v11, Landroidx/fragment/app/g$a;->i:Landroidx/lifecycle/k$b;

    goto :goto_174

    :pswitch_163
    iget-object v8, v11, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    goto :goto_174

    :pswitch_166
    const/4 v8, 0x0

    goto :goto_174

    :cond_168
    :pswitch_168
    iget-object v11, v11, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_174

    :cond_16e
    const/4 v10, 0x3

    :pswitch_16f
    iget-object v11, v11, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    :goto_174
    add-int/lit8 v9, v9, -0x1

    const/4 v10, 0x1

    goto :goto_14b

    :cond_178
    :goto_178
    if-nez v21, :cond_181

    iget-boolean v3, v15, Landroidx/fragment/app/g;->g:Z

    if-eqz v3, :cond_17f

    goto :goto_181

    :cond_17f
    const/4 v11, 0x0

    goto :goto_182

    :cond_181
    :goto_181
    const/4 v11, 0x1

    :goto_182
    add-int/lit8 v10, v20, 0x1

    move/from16 v3, p3

    move/from16 v7, v19

    goto/16 :goto_32

    :cond_18a
    move/from16 v19, v7

    move/from16 v21, v11

    iget-object v3, v1, Landroidx/fragment/app/FragmentManager;->M:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    if-nez v19, :cond_1c8

    iget v3, v1, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v10, 0x1

    if-lt v3, v10, :cond_1c8

    move/from16 v3, p3

    :goto_19c
    if-ge v3, v4, :cond_1c8

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Landroidx/fragment/app/a;

    iget-object v7, v7, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v9, 0x0

    :cond_1ab
    :goto_1ab
    if-ge v9, v8, :cond_1c5

    invoke-virtual {v7, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v9, v9, 0x1

    check-cast v10, Landroidx/fragment/app/g$a;

    iget-object v10, v10, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v10, :cond_1ab

    iget-object v11, v10, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-eqz v11, :cond_1ab

    invoke-virtual {v1, v10}, Landroidx/fragment/app/FragmentManager;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    move-result-object v10

    invoke-virtual {v5, v10}, Lj1/s;->g(Landroidx/fragment/app/f;)V

    goto :goto_1ab

    :cond_1c5
    add-int/lit8 v3, v3, 0x1

    goto :goto_19c

    :cond_1c8
    const-string v3, "Unknown cmd: "

    move/from16 v5, p3

    :goto_1cc
    const/4 v7, -0x1

    if-ge v5, v4, :cond_3ba

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/fragment/app/a;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/Boolean;

    invoke-virtual {v9}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v9

    if-eqz v9, :cond_2d5

    invoke-virtual {v8, v7}, Landroidx/fragment/app/a;->e(I)V

    iget-object v7, v8, Landroidx/fragment/app/a;->q:Landroidx/fragment/app/FragmentManager;

    iget-object v9, v8, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x1

    sub-int/2addr v10, v11

    :goto_1ee
    if-ltz v10, :cond_2d1

    invoke-virtual {v9, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/fragment/app/g$a;

    iget-object v13, v12, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v13, :cond_23b

    iget-object v14, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v14, :cond_1ff

    goto :goto_205

    :cond_1ff
    invoke-virtual {v13}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v14

    iput-boolean v11, v14, Landroidx/fragment/app/c$d;->a:Z

    :goto_205
    iget v11, v8, Landroidx/fragment/app/g;->f:I

    const/16 v14, 0x2002

    const/16 v15, 0x1001

    if-eq v11, v15, :cond_225

    if-eq v11, v14, :cond_223

    const/16 v14, 0x1004

    const/16 v15, 0x2005

    if-eq v11, v15, :cond_225

    const/16 v15, 0x1003

    if-eq v11, v15, :cond_220

    if-eq v11, v14, :cond_21d

    const/4 v14, 0x0

    goto :goto_225

    :cond_21d
    const/16 v14, 0x2005

    goto :goto_225

    :cond_220
    const/16 v14, 0x1003

    goto :goto_225

    :cond_223
    const/16 v14, 0x1001

    :cond_225
    :goto_225
    iget-object v11, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v11, :cond_22c

    if-nez v14, :cond_22c

    goto :goto_233

    :cond_22c
    invoke-virtual {v13}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    iget-object v11, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    iput v14, v11, Landroidx/fragment/app/c$d;->f:I

    :goto_233
    invoke-virtual {v13}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    iget-object v11, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    invoke-virtual {v11}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_23b
    iget v11, v12, Landroidx/fragment/app/g$a;->a:I

    packed-switch v11, :pswitch_data_582

    :pswitch_240
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v12, Landroidx/fragment/app/g$a;->a:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_254
    iget-object v11, v12, Landroidx/fragment/app/g$a;->h:Landroidx/lifecycle/k$b;

    invoke-virtual {v7, v13, v11}, Landroidx/fragment/app/FragmentManager;->b0(Landroidx/fragment/app/c;Landroidx/lifecycle/k$b;)V

    :goto_259
    const/4 v11, 0x1

    goto/16 :goto_2cd

    :pswitch_25c
    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->c0(Landroidx/fragment/app/c;)V

    goto :goto_259

    :pswitch_260
    const/4 v11, 0x0

    invoke-virtual {v7, v11}, Landroidx/fragment/app/FragmentManager;->c0(Landroidx/fragment/app/c;)V

    goto :goto_259

    :pswitch_265
    iget v11, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v11, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    const/4 v11, 0x1

    invoke-virtual {v7, v13, v11}, Landroidx/fragment/app/FragmentManager;->a0(Landroidx/fragment/app/c;Z)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->h(Landroidx/fragment/app/c;)V

    goto :goto_259

    :pswitch_278
    iget v11, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v11, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->c(Landroidx/fragment/app/c;)V

    goto :goto_259

    :pswitch_287
    iget v11, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v11, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    const/4 v11, 0x1

    invoke-virtual {v7, v13, v11}, Landroidx/fragment/app/FragmentManager;->a0(Landroidx/fragment/app/c;Z)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->K(Landroidx/fragment/app/c;)V

    goto :goto_259

    :pswitch_29a
    iget v11, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v11, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v13}, Landroidx/fragment/app/FragmentManager;->e0(Landroidx/fragment/app/c;)V

    goto :goto_259

    :pswitch_2ac
    iget v11, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v11, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->a(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    goto :goto_259

    :pswitch_2bb
    iget v11, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v11, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    const/4 v11, 0x1

    invoke-virtual {v7, v13, v11}, Landroidx/fragment/app/FragmentManager;->a0(Landroidx/fragment/app/c;Z)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->V(Landroidx/fragment/app/c;)V

    :goto_2cd
    add-int/lit8 v10, v10, -0x1

    goto/16 :goto_1ee

    :cond_2d1
    move-object/from16 v17, v3

    goto/16 :goto_3b4

    :cond_2d5
    const/4 v11, 0x1

    invoke-virtual {v8, v11}, Landroidx/fragment/app/a;->e(I)V

    iget-object v7, v8, Landroidx/fragment/app/a;->q:Landroidx/fragment/app/FragmentManager;

    iget-object v9, v8, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v10

    const/4 v11, 0x0

    :goto_2e2
    if-ge v11, v10, :cond_2d1

    invoke-virtual {v9, v11}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/fragment/app/g$a;

    iget-object v13, v12, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v13, :cond_312

    iget-object v14, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v14, :cond_2f3

    goto :goto_2fa

    :cond_2f3
    invoke-virtual {v13}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object v14

    const/4 v15, 0x0

    iput-boolean v15, v14, Landroidx/fragment/app/c$d;->a:Z

    :goto_2fa
    iget v14, v8, Landroidx/fragment/app/g;->f:I

    iget-object v15, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez v15, :cond_303

    if-nez v14, :cond_303

    goto :goto_30a

    :cond_303
    invoke-virtual {v13}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    iget-object v15, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    iput v14, v15, Landroidx/fragment/app/c$d;->f:I

    :goto_30a
    invoke-virtual {v13}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    iget-object v14, v13, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    invoke-virtual {v14}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_312
    iget v14, v12, Landroidx/fragment/app/g$a;->a:I

    packed-switch v14, :pswitch_data_59a

    :pswitch_317
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v3, v12, Landroidx/fragment/app/g$a;->a:I

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :pswitch_32b
    iget-object v12, v12, Landroidx/fragment/app/g$a;->i:Landroidx/lifecycle/k$b;

    invoke-virtual {v7, v13, v12}, Landroidx/fragment/app/FragmentManager;->b0(Landroidx/fragment/app/c;Landroidx/lifecycle/k$b;)V

    :goto_330
    move-object/from16 v17, v3

    goto/16 :goto_3ae

    :pswitch_334
    const/4 v12, 0x0

    invoke-virtual {v7, v12}, Landroidx/fragment/app/FragmentManager;->c0(Landroidx/fragment/app/c;)V

    goto :goto_330

    :pswitch_339
    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->c0(Landroidx/fragment/app/c;)V

    goto :goto_330

    :pswitch_33d
    iget v14, v12, Landroidx/fragment/app/g$a;->d:I

    iget v15, v12, Landroidx/fragment/app/g$a;->e:I

    move-object/from16 v17, v3

    iget v3, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v14, v15, v3, v12}, Landroidx/fragment/app/c;->N(IIII)V

    const/4 v15, 0x0

    invoke-virtual {v7, v13, v15}, Landroidx/fragment/app/FragmentManager;->a0(Landroidx/fragment/app/c;Z)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->c(Landroidx/fragment/app/c;)V

    goto :goto_3ae

    :pswitch_352
    move-object/from16 v17, v3

    iget v3, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v3, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->h(Landroidx/fragment/app/c;)V

    goto :goto_3ae

    :pswitch_363
    move-object/from16 v17, v3

    iget v3, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v3, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    const/4 v15, 0x0

    invoke-virtual {v7, v13, v15}, Landroidx/fragment/app/FragmentManager;->a0(Landroidx/fragment/app/c;Z)V

    invoke-static {v13}, Landroidx/fragment/app/FragmentManager;->e0(Landroidx/fragment/app/c;)V

    goto :goto_3ae

    :pswitch_378
    move-object/from16 v17, v3

    iget v3, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v3, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->K(Landroidx/fragment/app/c;)V

    goto :goto_3ae

    :pswitch_389
    move-object/from16 v17, v3

    iget v3, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v3, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->V(Landroidx/fragment/app/c;)V

    goto :goto_3ae

    :pswitch_39a
    move-object/from16 v17, v3

    iget v3, v12, Landroidx/fragment/app/g$a;->d:I

    iget v14, v12, Landroidx/fragment/app/g$a;->e:I

    iget v15, v12, Landroidx/fragment/app/g$a;->f:I

    iget v12, v12, Landroidx/fragment/app/g$a;->g:I

    invoke-virtual {v13, v3, v14, v15, v12}, Landroidx/fragment/app/c;->N(IIII)V

    const/4 v15, 0x0

    invoke-virtual {v7, v13, v15}, Landroidx/fragment/app/FragmentManager;->a0(Landroidx/fragment/app/c;Z)V

    invoke-virtual {v7, v13}, Landroidx/fragment/app/FragmentManager;->a(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    :goto_3ae
    add-int/lit8 v11, v11, 0x1

    move-object/from16 v3, v17

    goto/16 :goto_2e2

    :goto_3b4
    add-int/lit8 v5, v5, 0x1

    move-object/from16 v3, v17

    goto/16 :goto_1cc

    :cond_3ba
    add-int/lit8 v3, v4, -0x1

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v21, :cond_434

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_434

    new-instance v5, Ljava/util/LinkedHashSet;

    invoke-direct {v5}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :goto_3d8
    if-ge v10, v8, :cond_3ea

    invoke-virtual {v0, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v10, 0x1

    check-cast v9, Landroidx/fragment/app/a;

    invoke-static {v9}, Landroidx/fragment/app/FragmentManager;->G(Landroidx/fragment/app/a;)Ljava/util/HashSet;

    move-result-object v9

    invoke-interface {v5, v9}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_3d8

    :cond_3ea
    iget-object v8, v1, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    if-nez v8, :cond_434

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :cond_3f3
    if-ge v10, v8, :cond_411

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v10, 0x1

    check-cast v9, Landroidx/fragment/app/FragmentManager$k;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_401
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_3f3

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/fragment/app/c;

    invoke-interface {v9}, Landroidx/fragment/app/FragmentManager$k;->c()V

    goto :goto_401

    :cond_411
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v8

    const/4 v10, 0x0

    :cond_416
    if-ge v10, v8, :cond_434

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v10, v10, 0x1

    check-cast v9, Landroidx/fragment/app/FragmentManager$k;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v11

    :goto_424
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_416

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Landroidx/fragment/app/c;

    invoke-interface {v9}, Landroidx/fragment/app/FragmentManager$k;->a()V

    goto :goto_424

    :cond_434
    move/from16 v5, p3

    :goto_436
    if-ge v5, v4, :cond_482

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/fragment/app/a;

    if-eqz v3, :cond_462

    iget-object v9, v8, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/16 v18, 0x1

    add-int/lit8 v9, v9, -0x1

    :goto_44a
    if-ltz v9, :cond_47f

    iget-object v10, v8, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v10, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroidx/fragment/app/g$a;

    iget-object v10, v10, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v10, :cond_45f

    invoke-virtual {v1, v10}, Landroidx/fragment/app/FragmentManager;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    move-result-object v10

    invoke-virtual {v10}, Landroidx/fragment/app/f;->k()V

    :cond_45f
    add-int/lit8 v9, v9, -0x1

    goto :goto_44a

    :cond_462
    iget-object v8, v8, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :cond_469
    :goto_469
    if-ge v10, v9, :cond_47f

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Landroidx/fragment/app/g$a;

    iget-object v11, v11, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v11, :cond_469

    invoke-virtual {v1, v11}, Landroidx/fragment/app/FragmentManager;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    move-result-object v11

    invoke-virtual {v11}, Landroidx/fragment/app/f;->k()V

    goto :goto_469

    :cond_47f
    add-int/lit8 v5, v5, 0x1

    goto :goto_436

    :cond_482
    iget v5, v1, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v11, 0x1

    invoke-virtual {v1, v5, v11}, Landroidx/fragment/app/FragmentManager;->Q(IZ)V

    move/from16 v5, p3

    invoke-virtual {v1, v0, v5, v4}, Landroidx/fragment/app/FragmentManager;->f(Ljava/util/ArrayList;II)Ljava/util/HashSet;

    move-result-object v8

    invoke-virtual {v8}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :goto_492
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_51f

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/fragment/app/h;

    iput-boolean v3, v9, Landroidx/fragment/app/h;->d:Z

    iget-object v10, v9, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    monitor-enter v10

    :try_start_4a3
    invoke-virtual {v9}, Landroidx/fragment/app/h;->j()V

    iget-object v11, v9, Landroidx/fragment/app/h;->b:Ljava/util/ArrayList;

    invoke-virtual {v11}, Ljava/util/ArrayList;->size()I

    move-result v12

    invoke-virtual {v11, v12}, Ljava/util/ArrayList;->listIterator(I)Ljava/util/ListIterator;

    move-result-object v11

    :cond_4b0
    invoke-interface {v11}, Ljava/util/ListIterator;->hasPrevious()Z

    move-result v12

    if-eqz v12, :cond_50f

    invoke-interface {v11}, Ljava/util/ListIterator;->previous()Ljava/lang/Object;

    move-result-object v12

    move-object v13, v12

    check-cast v13, Landroidx/fragment/app/h$c;

    iget-object v14, v13, Landroidx/fragment/app/h$c;->c:Landroidx/fragment/app/c;

    iget-object v14, v14, Landroidx/fragment/app/c;->G:Landroid/view/View;

    invoke-virtual {v14}, Landroid/view/View;->getAlpha()F

    move-result v15

    const/16 v17, 0x0

    cmpg-float v15, v15, v17

    if-nez v15, :cond_4d6

    invoke-virtual {v14}, Landroid/view/View;->getVisibility()I

    move-result v15

    if-nez v15, :cond_4d6

    sget-object v14, Landroidx/fragment/app/h$c$b;->d:Landroidx/fragment/app/h$c$b;

    const/16 v15, 0x8

    goto :goto_503

    :cond_4d6
    invoke-virtual {v14}, Landroid/view/View;->getVisibility()I

    move-result v14

    if-eqz v14, :cond_4ff

    const/4 v15, 0x4

    if-eq v14, v15, :cond_4fa

    const/16 v15, 0x8

    if-ne v14, v15, :cond_4e6

    sget-object v14, Landroidx/fragment/app/h$c$b;->c:Landroidx/fragment/app/h$c$b;

    goto :goto_503

    :cond_4e6
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "Unknown visibility "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_4fa
    const/16 v15, 0x8

    sget-object v14, Landroidx/fragment/app/h$c$b;->d:Landroidx/fragment/app/h$c$b;

    goto :goto_503

    :cond_4ff
    const/16 v15, 0x8

    sget-object v14, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    :goto_503
    iget-object v13, v13, Landroidx/fragment/app/h$c;->a:Landroidx/fragment/app/h$c$b;

    sget-object v15, Landroidx/fragment/app/h$c$b;->b:Landroidx/fragment/app/h$c$b;

    if-ne v13, v15, :cond_4b0

    if-eq v14, v15, :cond_4b0

    move-object v11, v12

    goto :goto_510

    :catchall_50d
    move-exception v0

    goto :goto_51d

    :cond_50f
    const/4 v11, 0x0

    :goto_510
    check-cast v11, Landroidx/fragment/app/h$c;

    const/4 v15, 0x0

    iput-boolean v15, v9, Landroidx/fragment/app/h;->e:Z

    sget-object v11, Lcc/r;->a:Lcc/r;
    :try_end_517
    .catchall {:try_start_4a3 .. :try_end_517} :catchall_50d

    monitor-exit v10

    invoke-virtual {v9}, Landroidx/fragment/app/h;->e()V

    goto/16 :goto_492

    :goto_51d
    monitor-exit v10

    throw v0

    :cond_51f
    const/4 v15, 0x0

    :goto_520
    if-ge v5, v4, :cond_55d

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/a;

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Boolean;

    invoke-virtual {v8}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v8

    if-eqz v8, :cond_53a

    iget v8, v3, Landroidx/fragment/app/a;->s:I

    if-ltz v8, :cond_53a

    iput v7, v3, Landroidx/fragment/app/a;->s:I

    :cond_53a
    iget-object v8, v3, Landroidx/fragment/app/g;->p:Ljava/util/ArrayList;

    if-eqz v8, :cond_559

    const/4 v10, 0x0

    :goto_53f
    iget-object v8, v3, Landroidx/fragment/app/g;->p:Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v8

    if-ge v10, v8, :cond_555

    iget-object v8, v3, Landroidx/fragment/app/g;->p:Ljava/util/ArrayList;

    invoke-virtual {v8, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Runnable;

    invoke-interface {v8}, Ljava/lang/Runnable;->run()V

    add-int/lit8 v10, v10, 0x1

    goto :goto_53f

    :cond_555
    const/4 v11, 0x0

    iput-object v11, v3, Landroidx/fragment/app/g;->p:Ljava/util/ArrayList;

    goto :goto_55a

    :cond_559
    const/4 v11, 0x0

    :goto_55a
    add-int/lit8 v5, v5, 0x1

    goto :goto_520

    :cond_55d
    if-eqz v21, :cond_572

    const/4 v9, 0x0

    :goto_560
    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v9, v0, :cond_572

    invoke-virtual {v6, v9}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentManager$k;

    invoke-interface {v0}, Landroidx/fragment/app/FragmentManager$k;->onBackStackChanged()V

    add-int/lit8 v9, v9, 0x1

    goto :goto_560

    :cond_572
    return-void

    nop

    :pswitch_data_574
    .packed-switch 0x6
        :pswitch_168
        :pswitch_16f
        :pswitch_166
        :pswitch_163
        :pswitch_15e
    .end packed-switch

    :pswitch_data_582
    .packed-switch 0x1
        :pswitch_2bb
        :pswitch_240
        :pswitch_2ac
        :pswitch_29a
        :pswitch_287
        :pswitch_278
        :pswitch_265
        :pswitch_260
        :pswitch_25c
        :pswitch_254
    .end packed-switch

    :pswitch_data_59a
    .packed-switch 0x1
        :pswitch_39a
        :pswitch_317
        :pswitch_389
        :pswitch_378
        :pswitch_363
        :pswitch_352
        :pswitch_33d
        :pswitch_339
        :pswitch_334
        :pswitch_32b
    .end packed-switch
.end method

.method public final D(I)Landroidx/fragment/app/c;
    .registers 7

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v1, v0, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_a
    if-ltz v2, :cond_1c

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/c;

    if-eqz v3, :cond_19

    iget v4, v3, Landroidx/fragment/app/c;->x:I

    if-ne v4, p1, :cond_19

    return-object v3

    :cond_19
    add-int/lit8 v2, v2, -0x1

    goto :goto_a

    :cond_1c
    iget-object v0, v0, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_26
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_3b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/f;

    if-eqz v1, :cond_26

    iget-object v1, v1, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget v2, v1, Landroidx/fragment/app/c;->x:I

    if-ne v2, p1, :cond_26

    return-object v1

    :cond_3b
    const/4 p1, 0x0

    return-object p1
.end method

.method public final E(Ljava/lang/String;)Landroidx/fragment/app/c;
    .registers 7

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v1, v0, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    add-int/lit8 v2, v2, -0x1

    :goto_a
    if-ltz v2, :cond_20

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/c;

    if-eqz v3, :cond_1d

    iget-object v4, v3, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    invoke-virtual {p1, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1d

    return-object v3

    :cond_1d
    add-int/lit8 v2, v2, -0x1

    goto :goto_a

    :cond_20
    iget-object v0, v0, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v0}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_43

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/f;

    if-eqz v1, :cond_2a

    iget-object v1, v1, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v2, v1, Landroidx/fragment/app/c;->z:Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_2a

    return-object v1

    :cond_43
    const/4 p1, 0x0

    return-object p1
.end method

.method public final F()V
    .registers 5

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->e()Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_8
    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2d

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/h;

    iget-boolean v2, v1, Landroidx/fragment/app/h;->e:Z

    if-eqz v2, :cond_8

    const/4 v2, 0x2

    invoke-static {v2}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v2

    if-eqz v2, :cond_26

    const-string v2, "FragmentManager"

    const-string v3, "SpecialEffectsController: Forcing postponed operations"

    invoke-static {v2, v3}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_26
    const/4 v2, 0x0

    iput-boolean v2, v1, Landroidx/fragment/app/h;->e:Z

    invoke-virtual {v1}, Landroidx/fragment/app/h;->e()V

    goto :goto_8

    :cond_2d
    return-void
.end method

.method public final H(Landroidx/fragment/app/c;)Landroid/view/ViewGroup;
    .registers 3

    iget-object v0, p1, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    iget v0, p1, Landroidx/fragment/app/c;->y:I

    if-gtz v0, :cond_a

    goto :goto_21

    :cond_a
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->w:Lk7/c;

    invoke-virtual {v0}, Lk7/c;->q()Z

    move-result v0

    if-eqz v0, :cond_21

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->w:Lk7/c;

    iget p1, p1, Landroidx/fragment/app/c;->y:I

    invoke-virtual {v0, p1}, Lk7/c;->n(I)Landroid/view/View;

    move-result-object p1

    instance-of v0, p1, Landroid/view/ViewGroup;

    if-eqz v0, :cond_21

    check-cast p1, Landroid/view/ViewGroup;

    return-object p1

    :cond_21
    :goto_21
    const/4 p1, 0x0

    return-object p1
.end method

.method public final I()Landroidx/fragment/app/e;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    if-eqz v0, :cond_b

    iget-object v0, v0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->I()Landroidx/fragment/app/e;

    move-result-object v0

    return-object v0

    :cond_b
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->z:Landroidx/fragment/app/FragmentManager$d;

    return-object v0
.end method

.method public final J()Lj1/v;
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    if-eqz v0, :cond_b

    iget-object v0, v0, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v0

    return-object v0

    :cond_b
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->A:Landroidx/fragment/app/FragmentManager$e;

    return-object v0
.end method

.method public final K(Landroidx/fragment/app/c;)V
    .registers 4

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_1a

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "hide: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    iget-boolean v0, p1, Landroidx/fragment/app/c;->A:Z

    if-nez v0, :cond_29

    const/4 v0, 0x1

    iput-boolean v0, p1, Landroidx/fragment/app/c;->A:Z

    iget-boolean v1, p1, Landroidx/fragment/app/c;->K:Z

    xor-int/2addr v0, v1

    iput-boolean v0, p1, Landroidx/fragment/app/c;->K:Z

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->d0(Landroidx/fragment/app/c;)V

    :cond_29
    return-void
.end method

.method public final N()Z
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    const/4 v1, 0x1

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Landroidx/fragment/app/c;->q()Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->l()Landroidx/fragment/app/FragmentManager;

    move-result-object v0

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->N()Z

    move-result v0

    if-eqz v0, :cond_19

    return v1

    :cond_19
    const/4 v0, 0x0

    return v0
.end method

.method public final Q(IZ)V
    .registers 8

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-nez v0, :cond_10

    const/4 v0, -0x1

    if-ne p1, v0, :cond_8

    goto :goto_10

    :cond_8
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "No activity"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_10
    :goto_10
    if-nez p2, :cond_17

    iget p2, p0, Landroidx/fragment/app/FragmentManager;->u:I

    if-ne p1, p2, :cond_17

    goto :goto_7b

    :cond_17
    iput p1, p0, Landroidx/fragment/app/FragmentManager;->u:I

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object p2, p1, Lj1/s;->b:Ljava/util/HashMap;

    iget-object v0, p1, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_25
    :goto_25
    if-ge v3, v1, :cond_3d

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/fragment/app/c;

    iget-object v4, v4, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {p2, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/f;

    if-eqz v4, :cond_25

    invoke-virtual {v4}, Landroidx/fragment/app/f;->k()V

    goto :goto_25

    :cond_3d
    invoke-virtual {p2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_45
    :goto_45
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_66

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/f;

    if-eqz v0, :cond_45

    invoke-virtual {v0}, Landroidx/fragment/app/f;->k()V

    iget-object v1, v0, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-boolean v3, v1, Landroidx/fragment/app/c;->l:Z

    if-eqz v3, :cond_45

    invoke-virtual {v1}, Landroidx/fragment/app/c;->s()Z

    move-result v1

    if-nez v1, :cond_45

    invoke-virtual {p1, v0}, Lj1/s;->h(Landroidx/fragment/app/f;)V

    goto :goto_45

    :cond_66
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->f0()V

    iget-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    if-eqz p1, :cond_7b

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-eqz p1, :cond_7b

    iget p2, p0, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v0, 0x7

    if-ne p2, v0, :cond_7b

    invoke-virtual {p1}, Lj1/h;->v()V

    iput-boolean v2, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    :cond_7b
    :goto_7b
    return-void
.end method

.method public final R()V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-nez v0, :cond_5

    goto :goto_2c

    :cond_5
    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->G:Z

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->H:Z

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v0, v1, Lj1/q;->i:Z

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_18
    :goto_18
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    if-eqz v1, :cond_18

    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->R()V

    goto :goto_18

    :cond_2c
    :goto_2c
    return-void
.end method

.method public final S()Z
    .registers 3

    const/4 v0, -0x1

    const/4 v1, 0x0

    invoke-virtual {p0, v0, v1}, Landroidx/fragment/app/FragmentManager;->T(II)Z

    move-result v0

    return v0
.end method

.method public final T(II)Z
    .registers 6

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    const/4 v0, 0x1

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->z(Z)V

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    if-eqz v1, :cond_19

    if-gez p1, :cond_19

    invoke-virtual {v1}, Landroidx/fragment/app/c;->i()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->S()Z

    move-result v1

    if-eqz v1, :cond_19

    return v0

    :cond_19
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    invoke-virtual {p0, v1, v2, p1, p2}, Landroidx/fragment/app/FragmentManager;->U(Ljava/util/ArrayList;Ljava/util/ArrayList;II)Z

    move-result p1

    if-eqz p1, :cond_35

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    :try_start_25
    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    invoke-virtual {p0, p2, v0}, Landroidx/fragment/app/FragmentManager;->W(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    :try_end_2c
    .catchall {:try_start_25 .. :try_end_2c} :catchall_30

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->d()V

    goto :goto_35

    :catchall_30
    move-exception p1

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->d()V

    throw p1

    :cond_35
    :goto_35
    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->h0()V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->v()V

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object p2, p2, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {p2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object p2

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/util/Collections;->singleton(Ljava/lang/Object;)Ljava/util/Set;

    move-result-object v0

    invoke-interface {p2, v0}, Ljava/util/Collection;->removeAll(Ljava/util/Collection;)Z

    return p1
.end method

.method public final U(Ljava/util/ArrayList;Ljava/util/ArrayList;II)Z
    .registers 10

    const/4 v0, 0x1

    and-int/2addr p4, v0

    const/4 v1, 0x0

    if-eqz p4, :cond_7

    const/4 p4, 0x1

    goto :goto_8

    :cond_7
    const/4 p4, 0x0

    :goto_8
    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    const/4 v3, -0x1

    if-eqz v2, :cond_12

    goto :goto_64

    :cond_12
    if-gez p3, :cond_21

    if-eqz p4, :cond_18

    const/4 v3, 0x0

    goto :goto_64

    :cond_18
    iget-object p3, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    add-int/lit8 v3, p3, -0x1

    goto :goto_64

    :cond_21
    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v0

    :goto_28
    if-ltz v2, :cond_3c

    iget-object v4, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/a;

    if-ltz p3, :cond_39

    iget v4, v4, Landroidx/fragment/app/a;->s:I

    if-ne p3, v4, :cond_39

    goto :goto_3c

    :cond_39
    add-int/lit8 v2, v2, -0x1

    goto :goto_28

    :cond_3c
    :goto_3c
    if-gez v2, :cond_40

    move v3, v2

    goto :goto_64

    :cond_40
    if-eqz p4, :cond_58

    move v3, v2

    :goto_43
    if-lez v3, :cond_64

    iget-object p4, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    add-int/lit8 v2, v3, -0x1

    invoke-virtual {p4, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/fragment/app/a;

    if-ltz p3, :cond_64

    iget p4, p4, Landroidx/fragment/app/a;->s:I

    if-ne p3, p4, :cond_64

    add-int/lit8 v3, v3, -0x1

    goto :goto_43

    :cond_58
    iget-object p3, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    sub-int/2addr p3, v0

    if-ne v2, p3, :cond_62

    goto :goto_64

    :cond_62
    add-int/lit8 v3, v2, 0x1

    :cond_64
    :goto_64
    if-gez v3, :cond_67

    return v1

    :cond_67
    iget-object p3, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {p3}, Ljava/util/ArrayList;->size()I

    move-result p3

    sub-int/2addr p3, v0

    :goto_6e
    if-lt p3, v3, :cond_83

    iget-object p4, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {p4, p3}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    move-result-object p4

    check-cast p4, Landroidx/fragment/app/a;

    invoke-virtual {p1, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {p2, p4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 p3, p3, -0x1

    goto :goto_6e

    :cond_83
    return v0
.end method

.method public final V(Landroidx/fragment/app/c;)V
    .registers 5

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_24

    const-string v0, "FragmentManager"

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "remove: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " nesting="

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v2, p1, Landroidx/fragment/app/c;->s:I

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_24
    invoke-virtual {p1}, Landroidx/fragment/app/c;->s()Z

    move-result v0

    iget-boolean v1, p1, Landroidx/fragment/app/c;->B:Z

    if-eqz v1, :cond_30

    if-nez v0, :cond_2f

    goto :goto_30

    :cond_2f
    return-void

    :cond_30
    :goto_30
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v1, v0, Lj1/s;->a:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_35
    iget-object v0, v0, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_3b
    .catchall {:try_start_35 .. :try_end_3b} :catchall_4d

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/fragment/app/c;->k:Z

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->M(Landroidx/fragment/app/c;)Z

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_47

    iput-boolean v1, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    :cond_47
    iput-boolean v1, p1, Landroidx/fragment/app/c;->l:Z

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->d0(Landroidx/fragment/app/c;)V

    return-void

    :catchall_4d
    move-exception p1

    :try_start_4e
    monitor-exit v1
    :try_end_4f
    .catchall {:try_start_4e .. :try_end_4f} :catchall_4d

    throw p1
.end method

.method public final W(Ljava/util/ArrayList;Ljava/util/ArrayList;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    goto :goto_5e

    :cond_7
    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ne v0, v1, :cond_5f

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_17
    if-ge v1, v0, :cond_59

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/a;

    iget-boolean v3, v3, Landroidx/fragment/app/g;->o:Z

    if-nez v3, :cond_56

    if-eq v2, v1, :cond_28

    invoke-virtual {p0, p1, p2, v2, v1}, Landroidx/fragment/app/FragmentManager;->C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V

    :cond_28
    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_51

    :goto_36
    if-ge v2, v0, :cond_51

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_51

    invoke-virtual {p1, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/a;

    iget-boolean v3, v3, Landroidx/fragment/app/g;->o:Z

    if-nez v3, :cond_51

    add-int/lit8 v2, v2, 0x1

    goto :goto_36

    :cond_51
    invoke-virtual {p0, p1, p2, v1, v2}, Landroidx/fragment/app/FragmentManager;->C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V

    add-int/lit8 v1, v2, -0x1

    :cond_56
    add-int/lit8 v1, v1, 0x1

    goto :goto_17

    :cond_59
    if-eq v2, v0, :cond_5e

    invoke-virtual {p0, p1, p2, v2, v0}, Landroidx/fragment/app/FragmentManager;->C(Ljava/util/ArrayList;Ljava/util/ArrayList;II)V

    :cond_5e
    :goto_5e
    return-void

    :cond_5f
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Internal error with the back stack records"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final X(Landroid/os/Bundle;)V
    .registers 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_c
    :goto_c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "result_"

    invoke-virtual {v3, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_c

    invoke-virtual {v1, v3}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v4

    if-eqz v4, :cond_c

    iget-object v5, v0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v5, v5, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v5}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v5

    invoke-virtual {v4, v5}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const/4 v5, 0x7

    invoke-virtual {v3, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Landroidx/fragment/app/FragmentManager;->l:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_3c
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_49
    :goto_49
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_78

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    const-string v5, "fragment_"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_49

    invoke-virtual {v1, v4}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v5

    if-eqz v5, :cond_49

    iget-object v6, v0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v6, v6, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v6}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v6

    invoke-virtual {v5, v6}, Landroid/os/Bundle;->setClassLoader(Ljava/lang/ClassLoader;)V

    const/16 v6, 0x9

    invoke-virtual {v4, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v2, v4, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_49

    :cond_78
    iget-object v3, v0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v4, v3, Lj1/s;->c:Ljava/util/HashMap;

    iget-object v5, v3, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v4}, Ljava/util/HashMap;->clear()V

    invoke-virtual {v4, v2}, Ljava/util/HashMap;->putAll(Ljava/util/Map;)V

    const-string v2, "state"

    invoke-virtual {v1, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/FragmentManagerState;

    if-nez v1, :cond_8f

    return-void

    :cond_8f
    invoke-virtual {v5}, Ljava/util/HashMap;->clear()V

    iget-object v4, v1, Landroidx/fragment/app/FragmentManagerState;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v6

    const/4 v8, 0x0

    :cond_99
    :goto_99
    iget-object v9, v0, Landroidx/fragment/app/FragmentManager;->n:Lj1/j;

    const-string v10, "): "

    const/4 v11, 0x2

    const-string v12, "FragmentManager"

    if-ge v8, v6, :cond_141

    invoke-virtual {v4, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v13

    add-int/lit8 v8, v8, 0x1

    check-cast v13, Ljava/lang/String;

    const/4 v14, 0x0

    invoke-virtual {v3, v14, v13}, Lj1/s;->i(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v13

    if-eqz v13, :cond_99

    invoke-virtual {v13, v2}, Landroid/os/Bundle;->getParcelable(Ljava/lang/String;)Landroid/os/Parcelable;

    move-result-object v14

    check-cast v14, Landroidx/fragment/app/FragmentState;

    iget-object v15, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iget-object v14, v14, Landroidx/fragment/app/FragmentState;->b:Ljava/lang/String;

    iget-object v15, v15, Lj1/q;->d:Ljava/util/HashMap;

    invoke-virtual {v15, v14}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Landroidx/fragment/app/c;

    if-eqz v14, :cond_e8

    invoke-static {v11}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v15

    if-eqz v15, :cond_df

    new-instance v15, Ljava/lang/StringBuilder;

    const/16 p1, 0x2

    const-string v11, "restoreSaveState: re-attaching retained "

    invoke-direct {v15, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_e1

    :cond_df
    const/16 p1, 0x2

    :goto_e1
    new-instance v11, Landroidx/fragment/app/f;

    invoke-direct {v11, v9, v3, v14, v13}, Landroidx/fragment/app/f;-><init>(Lj1/j;Lj1/s;Landroidx/fragment/app/c;Landroid/os/Bundle;)V

    move-object v9, v13

    goto :goto_108

    :cond_e8
    const/16 p1, 0x2

    new-instance v15, Landroidx/fragment/app/f;

    iget-object v9, v0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v9, v9, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v9}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v18

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->I()Landroidx/fragment/app/e;

    move-result-object v19

    iget-object v9, v0, Landroidx/fragment/app/FragmentManager;->n:Lj1/j;

    iget-object v11, v0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    move-object/from16 v16, v9

    move-object/from16 v17, v11

    move-object/from16 v20, v13

    invoke-direct/range {v15 .. v20}, Landroidx/fragment/app/f;-><init>(Lj1/j;Lj1/s;Ljava/lang/ClassLoader;Landroidx/fragment/app/e;Landroid/os/Bundle;)V

    move-object/from16 v9, v20

    move-object v11, v15

    :goto_108
    iget-object v13, v11, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iput-object v9, v13, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    iput-object v0, v13, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    invoke-static/range {p1 .. p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v9

    if-eqz v9, :cond_12d

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v14, "restoreSaveState: active ("

    invoke-direct {v9, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v14, v13, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v9, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v12, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_12d
    iget-object v9, v0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v9, v9, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v9}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v9

    invoke-virtual {v11, v9}, Landroidx/fragment/app/f;->m(Ljava/lang/ClassLoader;)V

    invoke-virtual {v3, v11}, Lj1/s;->g(Landroidx/fragment/app/f;)V

    iget v9, v0, Landroidx/fragment/app/FragmentManager;->u:I

    iput v9, v11, Landroidx/fragment/app/f;->e:I

    goto/16 :goto_99

    :cond_141
    const/16 p1, 0x2

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v4, Ljava/util/ArrayList;

    iget-object v2, v2, Lj1/q;->d:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-direct {v4, v2}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v6, 0x0

    :goto_158
    const/4 v8, 0x1

    if-ge v6, v2, :cond_1a4

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v6, v6, 0x1

    check-cast v11, Landroidx/fragment/app/c;

    iget-object v13, v11, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v5, v13}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    if-eqz v13, :cond_16c

    goto :goto_158

    :cond_16c
    invoke-static/range {p1 .. p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v13

    if-eqz v13, :cond_18d

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "Discarding retained Fragment "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v14, " that was not found in the set of active Fragments "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v1, Landroidx/fragment/app/FragmentManagerState;->a:Ljava/util/ArrayList;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13

    invoke-static {v12, v13}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_18d
    iget-object v13, v0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    invoke-virtual {v13, v11}, Lj1/q;->e(Landroidx/fragment/app/c;)V

    iput-object v0, v11, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    new-instance v13, Landroidx/fragment/app/f;

    invoke-direct {v13, v9, v3, v11}, Landroidx/fragment/app/f;-><init>(Lj1/j;Lj1/s;Landroidx/fragment/app/c;)V

    iput v8, v13, Landroidx/fragment/app/f;->e:I

    invoke-virtual {v13}, Landroidx/fragment/app/f;->k()V

    iput-boolean v8, v11, Landroidx/fragment/app/c;->l:Z

    invoke-virtual {v13}, Landroidx/fragment/app/f;->k()V

    goto :goto_158

    :cond_1a4
    iget-object v2, v1, Landroidx/fragment/app/FragmentManagerState;->b:Ljava/util/ArrayList;

    iget-object v4, v3, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v4}, Ljava/util/ArrayList;->clear()V

    if-eqz v2, :cond_1f1

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    :goto_1b2
    if-ge v5, v4, :cond_1f1

    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v3, v6}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v9

    if-eqz v9, :cond_1e3

    invoke-static/range {p1 .. p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v11

    if-eqz v11, :cond_1df

    new-instance v11, Ljava/lang/StringBuilder;

    const-string v13, "restoreSaveState: added ("

    invoke-direct {v11, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v11, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v12, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1df
    invoke-virtual {v3, v9}, Lj1/s;->a(Landroidx/fragment/app/c;)V

    goto :goto_1b2

    :cond_1e3
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "No instantiated fragment for ("

    const-string v3, ")"

    invoke-static {v2, v6, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_1f1
    iget-object v2, v1, Landroidx/fragment/app/FragmentManagerState;->c:[Landroidx/fragment/app/BackStackRecordState;

    if-eqz v2, :cond_328

    new-instance v2, Ljava/util/ArrayList;

    iget-object v4, v1, Landroidx/fragment/app/FragmentManagerState;->c:[Landroidx/fragment/app/BackStackRecordState;

    array-length v4, v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    iput-object v2, v0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    const/4 v2, 0x0

    :goto_200
    iget-object v4, v1, Landroidx/fragment/app/FragmentManagerState;->c:[Landroidx/fragment/app/BackStackRecordState;

    array-length v5, v4

    if-ge v2, v5, :cond_326

    aget-object v4, v4, v2

    iget-object v5, v4, Landroidx/fragment/app/BackStackRecordState;->b:Ljava/util/ArrayList;

    new-instance v6, Landroidx/fragment/app/a;

    invoke-direct {v6, v0}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    iget-object v9, v4, Landroidx/fragment/app/BackStackRecordState;->a:[I

    const/4 v11, 0x0

    const/4 v13, 0x0

    :goto_212
    array-length v14, v9

    if-ge v11, v14, :cond_298

    new-instance v14, Landroidx/fragment/app/g$a;

    invoke-direct {v14}, Landroidx/fragment/app/g$a;-><init>()V

    add-int/lit8 v15, v11, 0x1

    aget v7, v9, v11

    iput v7, v14, Landroidx/fragment/app/g$a;->a:I

    invoke-static/range {p1 .. p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v7

    if-eqz v7, :cond_249

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "Instantiate "

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v8, " op #"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v13}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v8, " base fragment #"

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    aget v8, v9, v15

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-static {v12, v7}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_249
    invoke-static {}, Landroidx/lifecycle/k$b;->values()[Landroidx/lifecycle/k$b;

    move-result-object v7

    iget-object v8, v4, Landroidx/fragment/app/BackStackRecordState;->c:[I

    aget v8, v8, v13

    aget-object v7, v7, v8

    iput-object v7, v14, Landroidx/fragment/app/g$a;->h:Landroidx/lifecycle/k$b;

    invoke-static {}, Landroidx/lifecycle/k$b;->values()[Landroidx/lifecycle/k$b;

    move-result-object v7

    iget-object v8, v4, Landroidx/fragment/app/BackStackRecordState;->d:[I

    aget v8, v8, v13

    aget-object v7, v7, v8

    iput-object v7, v14, Landroidx/fragment/app/g$a;->i:Landroidx/lifecycle/k$b;

    add-int/lit8 v7, v11, 0x2

    aget v8, v9, v15

    if-eqz v8, :cond_269

    const/4 v8, 0x1

    goto :goto_26a

    :cond_269
    const/4 v8, 0x0

    :goto_26a
    iput-boolean v8, v14, Landroidx/fragment/app/g$a;->c:Z

    add-int/lit8 v8, v11, 0x3

    aget v7, v9, v7

    iput v7, v14, Landroidx/fragment/app/g$a;->d:I

    add-int/lit8 v15, v11, 0x4

    aget v8, v9, v8

    iput v8, v14, Landroidx/fragment/app/g$a;->e:I

    add-int/lit8 v18, v11, 0x5

    aget v15, v9, v15

    iput v15, v14, Landroidx/fragment/app/g$a;->f:I

    add-int/lit8 v11, v11, 0x6

    move-object/from16 v19, v9

    aget v9, v19, v18

    iput v9, v14, Landroidx/fragment/app/g$a;->g:I

    iput v7, v6, Landroidx/fragment/app/g;->b:I

    iput v8, v6, Landroidx/fragment/app/g;->c:I

    iput v15, v6, Landroidx/fragment/app/g;->d:I

    iput v9, v6, Landroidx/fragment/app/g;->e:I

    invoke-virtual {v6, v14}, Landroidx/fragment/app/g;->b(Landroidx/fragment/app/g$a;)V

    add-int/lit8 v13, v13, 0x1

    move-object/from16 v9, v19

    const/4 v8, 0x1

    goto/16 :goto_212

    :cond_298
    iget v7, v4, Landroidx/fragment/app/BackStackRecordState;->e:I

    iput v7, v6, Landroidx/fragment/app/g;->f:I

    iget-object v7, v4, Landroidx/fragment/app/BackStackRecordState;->f:Ljava/lang/String;

    iput-object v7, v6, Landroidx/fragment/app/g;->h:Ljava/lang/String;

    const/4 v7, 0x1

    iput-boolean v7, v6, Landroidx/fragment/app/g;->g:Z

    iget v7, v4, Landroidx/fragment/app/BackStackRecordState;->h:I

    iput v7, v6, Landroidx/fragment/app/g;->i:I

    iget-object v7, v4, Landroidx/fragment/app/BackStackRecordState;->i:Ljava/lang/CharSequence;

    iput-object v7, v6, Landroidx/fragment/app/g;->j:Ljava/lang/CharSequence;

    iget v7, v4, Landroidx/fragment/app/BackStackRecordState;->j:I

    iput v7, v6, Landroidx/fragment/app/g;->k:I

    iget-object v7, v4, Landroidx/fragment/app/BackStackRecordState;->k:Ljava/lang/CharSequence;

    iput-object v7, v6, Landroidx/fragment/app/g;->l:Ljava/lang/CharSequence;

    iget-object v7, v4, Landroidx/fragment/app/BackStackRecordState;->l:Ljava/util/ArrayList;

    iput-object v7, v6, Landroidx/fragment/app/g;->m:Ljava/util/ArrayList;

    iget-object v7, v4, Landroidx/fragment/app/BackStackRecordState;->m:Ljava/util/ArrayList;

    iput-object v7, v6, Landroidx/fragment/app/g;->n:Ljava/util/ArrayList;

    iget-boolean v7, v4, Landroidx/fragment/app/BackStackRecordState;->n:Z

    iput-boolean v7, v6, Landroidx/fragment/app/g;->o:Z

    iget v4, v4, Landroidx/fragment/app/BackStackRecordState;->g:I

    iput v4, v6, Landroidx/fragment/app/a;->s:I

    const/4 v4, 0x0

    :goto_2c4
    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ge v4, v7, :cond_2e3

    invoke-virtual {v5, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-eqz v7, :cond_2e0

    iget-object v8, v6, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v8, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/fragment/app/g$a;

    invoke-virtual {v3, v7}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v7

    iput-object v7, v8, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    :cond_2e0
    add-int/lit8 v4, v4, 0x1

    goto :goto_2c4

    :cond_2e3
    const/4 v7, 0x1

    invoke-virtual {v6, v7}, Landroidx/fragment/app/a;->e(I)V

    invoke-static/range {p1 .. p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v4

    if-eqz v4, :cond_31b

    const-string v4, "restoreAllState: back stack #"

    const-string v5, " (index "

    invoke-static {v2, v4, v5}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v4

    iget v5, v6, Landroidx/fragment/app/a;->s:I

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v12, v4}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v4, Lj1/u;

    invoke-direct {v4}, Lj1/u;-><init>()V

    new-instance v5, Ljava/io/PrintWriter;

    invoke-direct {v5, v4}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    const-string v4, "  "

    const/4 v8, 0x0

    invoke-virtual {v6, v4, v5, v8}, Landroidx/fragment/app/a;->g(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    invoke-virtual {v5}, Ljava/io/PrintWriter;->close()V

    goto :goto_31c

    :cond_31b
    const/4 v8, 0x0

    :goto_31c
    iget-object v4, v0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v4, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    const/4 v8, 0x1

    goto/16 :goto_200

    :cond_326
    const/4 v8, 0x0

    goto :goto_330

    :cond_328
    const/4 v8, 0x0

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iput-object v2, v0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    :goto_330
    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    iget v4, v1, Landroidx/fragment/app/FragmentManagerState;->d:I

    invoke-virtual {v2, v4}, Ljava/util/concurrent/atomic/AtomicInteger;->set(I)V

    iget-object v2, v1, Landroidx/fragment/app/FragmentManagerState;->e:Ljava/lang/String;

    if-eqz v2, :cond_344

    invoke-virtual {v3, v2}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v2

    iput-object v2, v0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/FragmentManager;->r(Landroidx/fragment/app/c;)V

    :cond_344
    iget-object v2, v1, Landroidx/fragment/app/FragmentManagerState;->f:Ljava/util/ArrayList;

    if-eqz v2, :cond_365

    const/4 v7, 0x0

    :goto_349
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v7, v3, :cond_365

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    iget-object v4, v1, Landroidx/fragment/app/FragmentManagerState;->g:Ljava/util/ArrayList;

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/BackStackState;

    iget-object v5, v0, Landroidx/fragment/app/FragmentManager;->k:Ljava/util/Map;

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v7, v7, 0x1

    goto :goto_349

    :cond_365
    new-instance v2, Ljava/util/ArrayDeque;

    iget-object v1, v1, Landroidx/fragment/app/FragmentManagerState;->h:Ljava/util/ArrayList;

    invoke-direct {v2, v1}, Ljava/util/ArrayDeque;-><init>(Ljava/util/Collection;)V

    iput-object v2, v0, Landroidx/fragment/app/FragmentManager;->E:Ljava/util/ArrayDeque;

    return-void
.end method

.method public final Y()Landroid/os/Bundle;
    .registers 16

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->F()V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->x()V

    const/4 v1, 0x1

    invoke-virtual {p0, v1}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    iput-boolean v1, p0, Landroidx/fragment/app/FragmentManager;->G:Z

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iput-boolean v1, v2, Lj1/q;->i:Z

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v2, Ljava/util/ArrayList;

    iget-object v3, v1, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v3}, Ljava/util/HashMap;->size()I

    move-result v4

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v3}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2d
    :goto_2d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x2

    if-eqz v4, :cond_ef

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/f;

    if-eqz v4, :cond_2d

    iget-object v7, v4, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v8, v7, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    new-instance v9, Landroid/os/Bundle;

    invoke-direct {v9}, Landroid/os/Bundle;-><init>()V

    iget-object v10, v4, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget v11, v10, Landroidx/fragment/app/c;->a:I

    const/4 v12, -0x1

    if-ne v11, v12, :cond_54

    iget-object v11, v10, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    if-eqz v11, :cond_54

    invoke-virtual {v9, v11}, Landroid/os/Bundle;->putAll(Landroid/os/Bundle;)V

    :cond_54
    new-instance v11, Landroidx/fragment/app/FragmentState;

    invoke-direct {v11, v10}, Landroidx/fragment/app/FragmentState;-><init>(Landroidx/fragment/app/c;)V

    const-string v13, "state"

    invoke-virtual {v9, v13, v11}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    iget v11, v10, Landroidx/fragment/app/c;->a:I

    if-le v11, v12, :cond_b9

    new-instance v11, Landroid/os/Bundle;

    invoke-direct {v11}, Landroid/os/Bundle;-><init>()V

    invoke-virtual {v10, v11}, Landroidx/fragment/app/c;->E(Landroid/os/Bundle;)V

    invoke-virtual {v11}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_75

    const-string v12, "savedInstanceState"

    invoke-virtual {v9, v12, v11}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_75
    iget-object v11, v4, Landroidx/fragment/app/f;->a:Lj1/j;

    invoke-virtual {v11, v5}, Lj1/j;->j(Z)V

    new-instance v5, Landroid/os/Bundle;

    invoke-direct {v5}, Landroid/os/Bundle;-><init>()V

    iget-object v11, v10, Landroidx/fragment/app/c;->R:Ly1/d;

    invoke-virtual {v11, v5}, Ly1/d;->c(Landroid/os/Bundle;)V

    invoke-virtual {v5}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_8f

    const-string v11, "registryState"

    invoke-virtual {v9, v11, v5}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_8f
    iget-object v5, v10, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v5}, Landroidx/fragment/app/FragmentManager;->Y()Landroid/os/Bundle;

    move-result-object v5

    invoke-virtual {v5}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result v11

    if-nez v11, :cond_a0

    const-string v11, "childFragmentManager"

    invoke-virtual {v9, v11, v5}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_a0
    iget-object v5, v10, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-eqz v5, :cond_a7

    invoke-virtual {v4}, Landroidx/fragment/app/f;->o()V

    :cond_a7
    iget-object v4, v10, Landroidx/fragment/app/c;->c:Landroid/util/SparseArray;

    if-eqz v4, :cond_b0

    const-string v5, "viewState"

    invoke-virtual {v9, v5, v4}, Landroid/os/Bundle;->putSparseParcelableArray(Ljava/lang/String;Landroid/util/SparseArray;)V

    :cond_b0
    iget-object v4, v10, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    if-eqz v4, :cond_b9

    const-string v5, "viewRegistryState"

    invoke-virtual {v9, v5, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_b9
    iget-object v4, v10, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-eqz v4, :cond_c2

    const-string v5, "arguments"

    invoke-virtual {v9, v5, v4}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    :cond_c2
    invoke-virtual {v1, v9, v8}, Lj1/s;->i(Landroid/os/Bundle;Ljava/lang/String;)Landroid/os/Bundle;

    iget-object v4, v7, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v6}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v4

    if-eqz v4, :cond_2d

    const-string v4, "FragmentManager"

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "Saved state of "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v6, ": "

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v6, v7, Landroidx/fragment/app/c;->b:Landroid/os/Bundle;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-static {v4, v5}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto/16 :goto_2d

    :cond_ef
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v1, v1, Lj1/s;->c:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_107

    invoke-static {v6}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_22d

    const-string v1, "FragmentManager"

    const-string v2, "saveAllState: no fragments!"

    invoke-static {v1, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    return-object v0

    :cond_107
    iget-object v3, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v4, v3, Lj1/s;->a:Ljava/util/ArrayList;

    monitor-enter v4

    :try_start_10c
    iget-object v7, v3, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v7}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    const/4 v8, 0x0

    if-eqz v7, :cond_11b

    monitor-exit v4

    move-object v7, v8

    goto :goto_164

    :catchall_118
    move-exception v0

    goto/16 :goto_22e

    :cond_11b
    new-instance v7, Ljava/util/ArrayList;

    iget-object v9, v3, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v9}, Ljava/util/ArrayList;->size()I

    move-result v9

    invoke-direct {v7, v9}, Ljava/util/ArrayList;-><init>(I)V

    iget-object v3, v3, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :cond_12d
    :goto_12d
    if-ge v10, v9, :cond_163

    invoke-virtual {v3, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Landroidx/fragment/app/c;

    iget-object v12, v11, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v7, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-static {v6}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v12

    if-eqz v12, :cond_12d

    const-string v12, "FragmentManager"

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    const-string v14, "saveAllState: adding fragment ("

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v14, v11, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v14, "): "

    invoke-virtual {v13, v14}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v11}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    goto :goto_12d

    :cond_163
    monitor-exit v4
    :try_end_164
    .catchall {:try_start_10c .. :try_end_164} :catchall_118

    :goto_164
    iget-object v3, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-lez v3, :cond_1a2

    new-array v8, v3, [Landroidx/fragment/app/BackStackRecordState;

    :goto_16e
    if-ge v5, v3, :cond_1a2

    new-instance v4, Landroidx/fragment/app/BackStackRecordState;

    iget-object v9, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v9, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Landroidx/fragment/app/a;

    invoke-direct {v4, v9}, Landroidx/fragment/app/BackStackRecordState;-><init>(Landroidx/fragment/app/a;)V

    aput-object v4, v8, v5

    invoke-static {v6}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v4

    if-eqz v4, :cond_19f

    const-string v4, "FragmentManager"

    const-string v9, "saveAllState: adding back stack #"

    const-string v10, ": "

    invoke-static {v5, v9, v10}, Landroidx/appcompat/widget/p;->b(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object v9

    iget-object v10, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v10, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-static {v4, v9}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_19f
    add-int/lit8 v5, v5, 0x1

    goto :goto_16e

    :cond_1a2
    new-instance v3, Landroidx/fragment/app/FragmentManagerState;

    invoke-direct {v3}, Landroidx/fragment/app/FragmentManagerState;-><init>()V

    iput-object v2, v3, Landroidx/fragment/app/FragmentManagerState;->a:Ljava/util/ArrayList;

    iput-object v7, v3, Landroidx/fragment/app/FragmentManagerState;->b:Ljava/util/ArrayList;

    iput-object v8, v3, Landroidx/fragment/app/FragmentManagerState;->c:[Landroidx/fragment/app/BackStackRecordState;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v2

    iput v2, v3, Landroidx/fragment/app/FragmentManagerState;->d:I

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    if-eqz v2, :cond_1bd

    iget-object v2, v2, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iput-object v2, v3, Landroidx/fragment/app/FragmentManagerState;->e:Ljava/lang/String;

    :cond_1bd
    iget-object v2, v3, Landroidx/fragment/app/FragmentManagerState;->f:Ljava/util/ArrayList;

    iget-object v4, p0, Landroidx/fragment/app/FragmentManager;->k:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    iget-object v2, v3, Landroidx/fragment/app/FragmentManagerState;->g:Ljava/util/ArrayList;

    iget-object v4, p0, Landroidx/fragment/app/FragmentManager;->k:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-virtual {v2, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    new-instance v2, Ljava/util/ArrayList;

    iget-object v4, p0, Landroidx/fragment/app/FragmentManager;->E:Ljava/util/ArrayDeque;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v2, v3, Landroidx/fragment/app/FragmentManagerState;->h:Ljava/util/ArrayList;

    const-string v2, "state"

    invoke-virtual {v0, v2, v3}, Landroid/os/Bundle;->putParcelable(Ljava/lang/String;Landroid/os/Parcelable;)V

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->l:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1eb
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_209

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "result_"

    invoke-static {v4, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, p0, Landroidx/fragment/app/FragmentManager;->l:Ljava/util/Map;

    invoke-interface {v5, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_1eb

    :cond_209
    invoke-virtual {v1}, Ljava/util/HashMap;->keySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_211
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_22d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, "fragment_"

    invoke-static {v4, v3}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v1, v3}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Bundle;

    invoke-virtual {v0, v4, v3}, Landroid/os/Bundle;->putBundle(Ljava/lang/String;Landroid/os/Bundle;)V

    goto :goto_211

    :cond_22d
    return-object v0

    :goto_22e
    :try_start_22e
    monitor-exit v4
    :try_end_22f
    .catchall {:try_start_22e .. :try_end_22f} :catchall_118

    throw v0
.end method

.method public final Z()V
    .registers 4

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_24

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v1, v1, Lj1/h;->c:Landroid/os/Handler;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->O:Landroidx/fragment/app/FragmentManager$f;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v1, v1, Lj1/h;->c:Landroid/os/Handler;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->O:Landroidx/fragment/app/FragmentManager$f;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->h0()V

    goto :goto_24

    :catchall_22
    move-exception v1

    goto :goto_26

    :cond_24
    :goto_24
    monitor-exit v0

    return-void

    :goto_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_22

    throw v1
.end method

.method public final a(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;
    .registers 5

    iget-object v0, p1, Landroidx/fragment/app/c;->M:Ljava/lang/String;

    if-eqz v0, :cond_7

    invoke-static {p1, v0}, Lk1/b;->c(Landroidx/fragment/app/c;Ljava/lang/String;)V

    :cond_7
    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_21

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "add: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "FragmentManager"

    invoke-static {v1, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_21
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    move-result-object v0

    iput-object p0, p1, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1, v0}, Lj1/s;->g(Landroidx/fragment/app/f;)V

    iget-boolean v2, p1, Landroidx/fragment/app/c;->B:Z

    if-nez v2, :cond_45

    invoke-virtual {v1, p1}, Lj1/s;->a(Landroidx/fragment/app/c;)V

    const/4 v1, 0x0

    iput-boolean v1, p1, Landroidx/fragment/app/c;->l:Z

    iget-object v2, p1, Landroidx/fragment/app/c;->G:Landroid/view/View;

    if-nez v2, :cond_3c

    iput-boolean v1, p1, Landroidx/fragment/app/c;->K:Z

    :cond_3c
    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->M(Landroidx/fragment/app/c;)Z

    move-result p1

    if-eqz p1, :cond_45

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    :cond_45
    return-object v0
.end method

.method public final a0(Landroidx/fragment/app/c;Z)V
    .registers 4

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->H(Landroidx/fragment/app/c;)Landroid/view/ViewGroup;

    move-result-object p1

    if-eqz p1, :cond_11

    instance-of v0, p1, Landroidx/fragment/app/FragmentContainerView;

    if-eqz v0, :cond_11

    check-cast p1, Landroidx/fragment/app/FragmentContainerView;

    xor-int/lit8 p2, p2, 0x1

    invoke-virtual {p1, p2}, Landroidx/fragment/app/FragmentContainerView;->setDrawDisappearingViewsLast(Z)V

    :cond_11
    return-void
.end method

.method public final b(Lj1/h;Lk7/c;Landroidx/fragment/app/c;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lj1/h<",
            "*>;",
            "Lk7/c;",
            "Landroidx/fragment/app/c;",
            ")V"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-nez v0, :cond_1a2

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iput-object p2, p0, Landroidx/fragment/app/FragmentManager;->w:Lk7/c;

    iput-object p3, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->o:Ljava/util/concurrent/CopyOnWriteArrayList;

    if-eqz p3, :cond_17

    new-instance v0, Landroidx/fragment/app/FragmentManager$g;

    invoke-direct {v0, p3}, Landroidx/fragment/app/FragmentManager$g;-><init>(Landroidx/fragment/app/c;)V

    invoke-virtual {p2, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_21

    :cond_17
    instance-of v0, p1, Lj1/r;

    if-eqz v0, :cond_21

    move-object v0, p1

    check-cast v0, Lj1/r;

    invoke-virtual {p2, v0}, Ljava/util/concurrent/CopyOnWriteArrayList;->add(Ljava/lang/Object;)Z

    :cond_21
    :goto_21
    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    if-eqz p2, :cond_28

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->h0()V

    :cond_28
    instance-of p2, p1, Le/x;

    if-eqz p2, :cond_3d

    move-object p2, p1

    check-cast p2, Le/x;

    invoke-interface {p2}, Le/x;->getOnBackPressedDispatcher()Le/u;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->g:Le/u;

    if-eqz p3, :cond_38

    move-object p2, p3

    :cond_38
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->i:Landroidx/fragment/app/FragmentManager$b;

    invoke-virtual {v0, p2, v1}, Le/u;->a(Landroidx/lifecycle/r;Le/n;)V

    :cond_3d
    const/4 p2, 0x0

    if-eqz p3, :cond_5f

    iget-object p1, p3, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    iget-object p1, p1, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iget-object v0, p1, Lj1/q;->e:Ljava/util/HashMap;

    iget-object v1, p3, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lj1/q;

    if-nez v1, :cond_5c

    new-instance v1, Lj1/q;

    iget-boolean p1, p1, Lj1/q;->g:Z

    invoke-direct {v1, p1}, Lj1/q;-><init>(Z)V

    iget-object p1, p3, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    invoke-virtual {v0, p1, v1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_5c
    iput-object v1, p0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    goto :goto_c0

    :cond_5f
    instance-of v0, p1, Landroidx/lifecycle/x0;

    if-eqz v0, :cond_b9

    check-cast p1, Landroidx/lifecycle/x0;

    invoke-interface {p1}, Landroidx/lifecycle/x0;->getViewModelStore()Landroidx/lifecycle/w0;

    move-result-object p1

    sget-object v0, Lm1/a$a;->b:Lm1/a$a;

    const-class v1, Lj1/q;

    invoke-virtual {v1}, Ljava/lang/Class;->getCanonicalName()Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_b1

    const-string v3, "androidx.lifecycle.ViewModelProvider.DefaultKey:"

    invoke-virtual {v3, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, p1, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v3, v2}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/lifecycle/p0;

    invoke-virtual {v1, v3}, Ljava/lang/Class;->isInstance(Ljava/lang/Object;)Z

    move-result v4

    sget-object v5, Lj1/q;->j:Lj1/q$a;

    if-eqz v4, :cond_8a

    goto :goto_ac

    :cond_8a
    new-instance v3, Lm1/b;

    invoke-direct {v3, v0}, Lm1/b;-><init>(Lm1/a;)V

    sget-object v0, Landroidx/lifecycle/t0;->a:Landroidx/lifecycle/t0;

    invoke-virtual {v3, v0, v2}, Lm1/b;->a(Lm1/a$b;Ljava/lang/Object;)V

    :try_start_94
    invoke-interface {v5, v1, v3}, Landroidx/lifecycle/s0;->a(Ljava/lang/Class;Lm1/b;)Landroidx/lifecycle/p0;

    move-result-object v0
    :try_end_98
    .catch Ljava/lang/AbstractMethodError; {:try_start_94 .. :try_end_98} :catch_9a

    :goto_98
    move-object v3, v0

    goto :goto_9f

    :catch_9a
    invoke-interface {v5, v1}, Landroidx/lifecycle/s0;->b(Ljava/lang/Class;)Landroidx/lifecycle/p0;

    move-result-object v0

    goto :goto_98

    :goto_9f
    iget-object p1, p1, Landroidx/lifecycle/w0;->a:Ljava/util/LinkedHashMap;

    invoke-interface {p1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/lifecycle/p0;

    if-eqz p1, :cond_ac

    invoke-virtual {p1}, Landroidx/lifecycle/p0;->b()V

    :cond_ac
    :goto_ac
    check-cast v3, Lj1/q;

    iput-object v3, p0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    goto :goto_c0

    :cond_b1
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "Local and anonymous classes can not be ViewModels"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_b9
    new-instance p1, Lj1/q;

    invoke-direct {p1, p2}, Lj1/q;-><init>(Z)V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    :goto_c0
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->N:Lj1/q;

    iget-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->G:Z

    if-nez v0, :cond_ca

    iget-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->H:Z

    if-eqz v0, :cond_cb

    :cond_ca
    const/4 p2, 0x1

    :cond_cb
    iput-boolean p2, p1, Lj1/q;->i:Z

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iput-object p1, p2, Lj1/s;->d:Lj1/q;

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of p2, p1, Ly1/e;

    if-eqz p2, :cond_f5

    if-nez p3, :cond_f5

    check-cast p1, Ly1/e;

    invoke-interface {p1}, Ly1/e;->getSavedStateRegistry()Ly1/c;

    move-result-object p1

    new-instance p2, Lj1/o;

    move-object v0, p0

    check-cast v0, Lj1/p;

    invoke-direct {p2, v0}, Lj1/o;-><init>(Lj1/p;)V

    const-string v0, "android:support:fragments"

    invoke-virtual {p1, v0, p2}, Ly1/c;->c(Ljava/lang/String;Ly1/c$b;)V

    invoke-virtual {p1, v0}, Ly1/c;->a(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object p1

    if-eqz p1, :cond_f5

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->X(Landroid/os/Bundle;)V

    :cond_f5
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of p2, p1, Lg/h;

    if-eqz p2, :cond_15e

    check-cast p1, Lg/h;

    invoke-interface {p1}, Lg/h;->getActivityResultRegistry()Lg/d;

    move-result-object p1

    if-eqz p3, :cond_111

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v0, p3, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    const-string v1, ":"

    invoke-static {p2, v0, v1}, La0/a;->c(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    goto :goto_113

    :cond_111
    const-string p2, ""

    :goto_113
    const-string v0, "FragmentManager:"

    invoke-static {v0, p2}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const-string v0, "StartActivityForResult"

    invoke-static {p2, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lh/c;

    invoke-direct {v1}, Lh/a;-><init>()V

    new-instance v2, Landroidx/fragment/app/FragmentManager$h;

    move-object v3, p0

    check-cast v3, Lj1/p;

    invoke-direct {v2, v3}, Landroidx/fragment/app/FragmentManager$h;-><init>(Lj1/p;)V

    invoke-virtual {p1, v0, v1, v2}, Lg/d;->c(Ljava/lang/String;Lh/a;Lg/a;)Lg/g;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->B:Lg/g;

    const-string v0, "StartIntentSenderForResult"

    invoke-static {p2, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Landroidx/fragment/app/FragmentManager$j;

    invoke-direct {v1}, Lh/a;-><init>()V

    new-instance v2, Landroidx/fragment/app/FragmentManager$i;

    invoke-direct {v2, v3}, Landroidx/fragment/app/FragmentManager$i;-><init>(Lj1/p;)V

    invoke-virtual {p1, v0, v1, v2}, Lg/d;->c(Ljava/lang/String;Lh/a;Lg/a;)Lg/g;

    move-result-object v0

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->C:Lg/g;

    const-string v0, "RequestPermissions"

    invoke-static {p2, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Lh/b;

    invoke-direct {v0}, Lh/a;-><init>()V

    new-instance v1, Landroidx/fragment/app/FragmentManager$a;

    invoke-direct {v1, v3}, Landroidx/fragment/app/FragmentManager$a;-><init>(Lj1/p;)V

    invoke-virtual {p1, p2, v0, v1}, Lg/d;->c(Ljava/lang/String;Lh/a;Lg/a;)Lg/g;

    move-result-object p1

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager;->D:Lg/g;

    :cond_15e
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of p2, p1, Lj0/b;

    if-eqz p2, :cond_16b

    check-cast p1, Lj0/b;

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->p:Lj1/k;

    invoke-interface {p1, p2}, Lj0/b;->addOnConfigurationChangedListener(Ls0/b;)V

    :cond_16b
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of p2, p1, Lj0/c;

    if-eqz p2, :cond_178

    check-cast p1, Lj0/c;

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->q:Lj1/l;

    invoke-interface {p1, p2}, Lj0/c;->addOnTrimMemoryListener(Ls0/b;)V

    :cond_178
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of p2, p1, Lh0/r;

    if-eqz p2, :cond_185

    check-cast p1, Lh0/r;

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->r:Lj1/m;

    invoke-interface {p1, p2}, Lh0/r;->addOnMultiWindowModeChangedListener(Ls0/b;)V

    :cond_185
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of p2, p1, Lh0/s;

    if-eqz p2, :cond_192

    check-cast p1, Lh0/s;

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->s:Lj1/n;

    invoke-interface {p1, p2}, Lh0/s;->addOnPictureInPictureModeChangedListener(Ls0/b;)V

    :cond_192
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of p2, p1, Lt0/i;

    if-eqz p2, :cond_1a1

    if-nez p3, :cond_1a1

    check-cast p1, Lt0/i;

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->t:Landroidx/fragment/app/FragmentManager$c;

    invoke-interface {p1, p2}, Lt0/i;->addMenuProvider(Lt0/n;)V

    :cond_1a1
    return-void

    :cond_1a2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Already attached"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b0(Landroidx/fragment/app/c;Landroidx/lifecycle/k$b;)V
    .registers 5

    iget-object v0, p1, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1, v0}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p1, Landroidx/fragment/app/c;->u:Lj1/h;

    if-eqz v0, :cond_16

    iget-object v0, p1, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-ne v0, p0, :cond_19

    :cond_16
    iput-object p2, p1, Landroidx/fragment/app/c;->N:Landroidx/lifecycle/k$b;

    return-void

    :cond_19
    new-instance p2, Ljava/lang/IllegalArgumentException;

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "Fragment "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not an active fragment of FragmentManager "

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p2, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p2
.end method

.method public final c(Landroidx/fragment/app/c;)V
    .registers 6

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    const-string v2, "FragmentManager"

    if-eqz v1, :cond_1a

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "attach: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    iget-boolean v1, p1, Landroidx/fragment/app/c;->B:Z

    if-eqz v1, :cond_4a

    const/4 v1, 0x0

    iput-boolean v1, p1, Landroidx/fragment/app/c;->B:Z

    iget-boolean v1, p1, Landroidx/fragment/app/c;->k:Z

    if-nez v1, :cond_4a

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1, p1}, Lj1/s;->a(Landroidx/fragment/app/c;)V

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_41

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "add from attach: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_41
    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->M(Landroidx/fragment/app/c;)Z

    move-result p1

    if-eqz p1, :cond_4a

    const/4 p1, 0x1

    iput-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    :cond_4a
    return-void
.end method

.method public final c0(Landroidx/fragment/app/c;)V
    .registers 5

    if-eqz p1, :cond_35

    iget-object v0, p1, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1, v0}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_19

    iget-object v0, p1, Landroidx/fragment/app/c;->u:Lj1/h;

    if-eqz v0, :cond_35

    iget-object v0, p1, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    if-ne v0, p0, :cond_19

    goto :goto_35

    :cond_19
    new-instance v0, Ljava/lang/IllegalArgumentException;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "Fragment "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " is not an active fragment of FragmentManager "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_35
    :goto_35
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->r(Landroidx/fragment/app/c;)V

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->r(Landroidx/fragment/app/c;)V

    return-void
.end method

.method public final d()V
    .registers 2

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    return-void
.end method

.method public final d0(Landroidx/fragment/app/c;)V
    .registers 7

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->H(Landroidx/fragment/app/c;)Landroid/view/ViewGroup;

    move-result-object v0

    if-eqz v0, :cond_4a

    iget-object v1, p1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    const/4 v2, 0x0

    if-nez v1, :cond_d

    const/4 v3, 0x0

    goto :goto_f

    :cond_d
    iget v3, v1, Landroidx/fragment/app/c$d;->b:I

    :goto_f
    if-nez v1, :cond_13

    const/4 v4, 0x0

    goto :goto_15

    :cond_13
    iget v4, v1, Landroidx/fragment/app/c$d;->c:I

    :goto_15
    add-int/2addr v4, v3

    if-nez v1, :cond_1a

    const/4 v3, 0x0

    goto :goto_1c

    :cond_1a
    iget v3, v1, Landroidx/fragment/app/c$d;->d:I

    :goto_1c
    add-int/2addr v3, v4

    if-nez v1, :cond_21

    const/4 v1, 0x0

    goto :goto_23

    :cond_21
    iget v1, v1, Landroidx/fragment/app/c$d;->e:I

    :goto_23
    add-int/2addr v1, v3

    if-lez v1, :cond_4a

    const v1, 0x7f0a132c

    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v3

    if-nez v3, :cond_32

    invoke-virtual {v0, v1, p1}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :cond_32
    invoke-virtual {v0, v1}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/c;

    iget-object p1, p1, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez p1, :cond_3d

    goto :goto_3f

    :cond_3d
    iget-boolean v2, p1, Landroidx/fragment/app/c$d;->a:Z

    :goto_3f
    iget-object p1, v0, Landroidx/fragment/app/c;->J:Landroidx/fragment/app/c$d;

    if-nez p1, :cond_44

    goto :goto_4a

    :cond_44
    invoke-virtual {v0}, Landroidx/fragment/app/c;->g()Landroidx/fragment/app/c$d;

    move-result-object p1

    iput-boolean v2, p1, Landroidx/fragment/app/c$d;->a:Z

    :cond_4a
    :goto_4a
    return-void
.end method

.method public final e()Ljava/util/HashSet;
    .registers 10

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1}, Lj1/s;->d()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_10
    :goto_10
    if-ge v3, v2, :cond_43

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/fragment/app/f;

    iget-object v4, v4, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-object v4, v4, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v4, :cond_10

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v5

    const v6, 0x7f0a10ee

    invoke-virtual {v4, v6}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Landroidx/fragment/app/h;

    if-eqz v8, :cond_32

    check-cast v7, Landroidx/fragment/app/h;

    goto :goto_3f

    :cond_32
    check-cast v5, Landroidx/fragment/app/FragmentManager$e;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Landroidx/fragment/app/b;

    invoke-direct {v7, v4}, Landroidx/fragment/app/h;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v4, v6, v7}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_3f
    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_10

    :cond_43
    return-object v0
.end method

.method public final f(Ljava/util/ArrayList;II)Ljava/util/HashSet;
    .registers 13

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    :goto_5
    if-ge p2, p3, :cond_4c

    invoke-virtual {p1, p2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/a;

    iget-object v1, v1, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :cond_14
    :goto_14
    if-ge v3, v2, :cond_49

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/fragment/app/g$a;

    iget-object v4, v4, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v4, :cond_14

    iget-object v4, v4, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-eqz v4, :cond_14

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->J()Lj1/v;

    move-result-object v5

    const v6, 0x7f0a10ee

    invoke-virtual {v4, v6}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object v7

    instance-of v8, v7, Landroidx/fragment/app/h;

    if-eqz v8, :cond_38

    check-cast v7, Landroidx/fragment/app/h;

    goto :goto_45

    :cond_38
    check-cast v5, Landroidx/fragment/app/FragmentManager$e;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v7, Landroidx/fragment/app/b;

    invoke-direct {v7, v4}, Landroidx/fragment/app/h;-><init>(Landroid/view/ViewGroup;)V

    invoke-virtual {v4, v6, v7}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    :goto_45
    invoke-virtual {v0, v7}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    goto :goto_14

    :cond_49
    add-int/lit8 p2, p2, 0x1

    goto :goto_5

    :cond_4c
    return-object v0
.end method

.method public final f0()V
    .registers 8

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->d()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :cond_c
    :goto_c
    if-ge v3, v1, :cond_2a

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/fragment/app/f;

    iget-object v5, v4, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    iget-boolean v6, v5, Landroidx/fragment/app/c;->H:Z

    if-eqz v6, :cond_c

    iget-boolean v6, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    if-eqz v6, :cond_24

    const/4 v4, 0x1

    iput-boolean v4, p0, Landroidx/fragment/app/FragmentManager;->J:Z

    goto :goto_c

    :cond_24
    iput-boolean v2, v5, Landroidx/fragment/app/c;->H:Z

    invoke-virtual {v4}, Landroidx/fragment/app/f;->k()V

    goto :goto_c

    :cond_2a
    return-void
.end method

.method public final g(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;
    .registers 5

    iget-object v0, p1, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v2, v1, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v2, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/f;

    if-eqz v0, :cond_f

    return-object v0

    :cond_f
    new-instance v0, Landroidx/fragment/app/f;

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->n:Lj1/j;

    invoke-direct {v0, v2, v1, p1}, Landroidx/fragment/app/f;-><init>(Lj1/j;Lj1/s;Landroidx/fragment/app/c;)V

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object p1, p1, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {p1}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroidx/fragment/app/f;->m(Ljava/lang/ClassLoader;)V

    iget p1, p0, Landroidx/fragment/app/FragmentManager;->u:I

    iput p1, v0, Landroidx/fragment/app/f;->e:I

    return-object v0
.end method

.method public final g0(Ljava/lang/IllegalStateException;)V
    .registers 8

    const-string v0, "  "

    invoke-virtual {p1}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "FragmentManager"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    const-string v1, "Activity state:"

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    new-instance v1, Lj1/u;

    invoke-direct {v1}, Lj1/u;-><init>()V

    new-instance v3, Ljava/io/PrintWriter;

    invoke-direct {v3, v1}, Ljava/io/PrintWriter;-><init>(Ljava/io/Writer;)V

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    const-string v4, "Failed dumping state"

    const/4 v5, 0x0

    if-eqz v1, :cond_2c

    :try_start_21
    new-array v0, v5, [Ljava/lang/String;

    invoke-virtual {v1, v3, v0}, Lj1/h;->s(Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_26
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_26} :catch_27

    goto :goto_37

    :catch_27
    move-exception v0

    invoke-static {v2, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    goto :goto_37

    :cond_2c
    :try_start_2c
    new-array v1, v5, [Ljava/lang/String;

    const/4 v5, 0x0

    invoke-virtual {p0, v0, v5, v3, v1}, Landroidx/fragment/app/FragmentManager;->w(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_2c .. :try_end_32} :catch_33

    goto :goto_37

    :catch_33
    move-exception v0

    invoke-static {v2, v4, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :goto_37
    throw p1
.end method

.method public final h(Landroidx/fragment/app/c;)V
    .registers 6

    const-string v0, "FragmentManager"

    const/4 v1, 0x2

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v2

    if-eqz v2, :cond_1a

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "detach: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1a
    iget-boolean v2, p1, Landroidx/fragment/app/c;->B:Z

    if-nez v2, :cond_59

    const/4 v2, 0x1

    iput-boolean v2, p1, Landroidx/fragment/app/c;->B:Z

    iget-boolean v3, p1, Landroidx/fragment/app/c;->k:Z

    if-eqz v3, :cond_59

    invoke-static {v1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_3c

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v3, "remove from detach: "

    invoke-direct {v1, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_3c
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v1, v0, Lj1/s;->a:Ljava/util/ArrayList;

    monitor-enter v1

    :try_start_41
    iget-object v0, v0, Lj1/s;->a:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    monitor-exit v1
    :try_end_47
    .catchall {:try_start_41 .. :try_end_47} :catchall_56

    const/4 v0, 0x0

    iput-boolean v0, p1, Landroidx/fragment/app/c;->k:Z

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->M(Landroidx/fragment/app/c;)Z

    move-result v0

    if-eqz v0, :cond_52

    iput-boolean v2, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    :cond_52
    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->d0(Landroidx/fragment/app/c;)V

    return-void

    :catchall_56
    move-exception p1

    :try_start_57
    monitor-exit v1
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_56

    throw p1

    :cond_59
    return-void
.end method

.method public final h0()V
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_3
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    const/4 v2, 0x3

    const/4 v3, 0x1

    if-nez v1, :cond_26

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->i:Landroidx/fragment/app/FragmentManager$b;

    iput-boolean v3, v1, Le/n;->a:Z

    iget-object v1, v1, Le/n;->c:Lkotlin/jvm/internal/k;

    if-eqz v1, :cond_18

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_18
    invoke-static {v2}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    if-eqz v1, :cond_24

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->toString()Ljava/lang/String;

    goto :goto_24

    :catchall_22
    move-exception v1

    goto :goto_57

    :cond_24
    :goto_24
    monitor-exit v0

    return-void

    :cond_26
    monitor-exit v0
    :try_end_27
    .catchall {:try_start_3 .. :try_end_27} :catchall_22

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    const/4 v4, 0x0

    if-eqz v1, :cond_34

    const/4 v1, 0x1

    goto :goto_35

    :cond_34
    const/4 v1, 0x0

    :goto_35
    add-int/2addr v0, v1

    if-lez v0, :cond_41

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->P(Landroidx/fragment/app/c;)Z

    move-result v0

    if-eqz v0, :cond_41

    goto :goto_42

    :cond_41
    const/4 v3, 0x0

    :goto_42
    invoke-static {v2}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_4b

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->toString()Ljava/lang/String;

    :cond_4b
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->i:Landroidx/fragment/app/FragmentManager$b;

    iput-boolean v3, v0, Le/n;->a:Z

    iget-object v0, v0, Le/n;->c:Lkotlin/jvm/internal/k;

    if-eqz v0, :cond_56

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_56
    return-void

    :goto_57
    :try_start_57
    monitor-exit v0
    :try_end_58
    .catchall {:try_start_57 .. :try_end_58} :catchall_22

    throw v1
.end method

.method public final i(ZLandroid/content/res/Configuration;)V
    .registers 6

    if-eqz p1, :cond_15

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v0, v0, Lj0/b;

    if-nez v0, :cond_9

    goto :goto_15

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Do not call dispatchConfigurationChanged() on host. Host implements OnConfigurationChangedProvider and automatically dispatches configuration changes to fragments."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->g0(Ljava/lang/IllegalStateException;)V

    const/4 p1, 0x0

    throw p1

    :cond_15
    :goto_15
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    if-eqz v1, :cond_1f

    invoke-virtual {v1, p2}, Landroidx/fragment/app/c;->onConfigurationChanged(Landroid/content/res/Configuration;)V

    if-eqz p1, :cond_1f

    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x1

    invoke-virtual {v1, v2, p2}, Landroidx/fragment/app/FragmentManager;->i(ZLandroid/content/res/Configuration;)V

    goto :goto_1f

    :cond_39
    return-void
.end method

.method public final j()Z
    .registers 6

    iget v0, p0, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_7

    goto :goto_2e

    :cond_7
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/c;

    if-eqz v3, :cond_11

    iget-boolean v4, v3, Landroidx/fragment/app/c;->A:Z

    if-nez v4, :cond_2a

    iget-object v3, v3, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentManager;->j()Z

    move-result v3

    goto :goto_2b

    :cond_2a
    const/4 v3, 0x0

    :goto_2b
    if-eqz v3, :cond_11

    return v2

    :cond_2e
    :goto_2e
    return v1
.end method

.method public final k()Z
    .registers 8

    iget v0, p0, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_7

    return v1

    :cond_7
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_13
    :goto_13
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_41

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/fragment/app/c;

    if-eqz v5, :cond_13

    invoke-static {v5}, Landroidx/fragment/app/FragmentManager;->O(Landroidx/fragment/app/c;)Z

    move-result v6

    if-eqz v6, :cond_13

    iget-boolean v6, v5, Landroidx/fragment/app/c;->A:Z

    if-nez v6, :cond_32

    iget-object v6, v5, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v6}, Landroidx/fragment/app/FragmentManager;->k()Z

    move-result v6

    goto :goto_33

    :cond_32
    const/4 v6, 0x0

    :goto_33
    if-eqz v6, :cond_13

    if-nez v3, :cond_3c

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    :cond_3c
    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v4, 0x1

    goto :goto_13

    :cond_41
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->e:Ljava/util/ArrayList;

    if-eqz v0, :cond_63

    :goto_45
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->e:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-ge v1, v0, :cond_63

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->e:Ljava/util/ArrayList;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/c;

    if-eqz v3, :cond_5d

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_60

    :cond_5d
    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    :cond_60
    add-int/lit8 v1, v1, 0x1

    goto :goto_45

    :cond_63
    iput-object v3, p0, Landroidx/fragment/app/FragmentManager;->e:Ljava/util/ArrayList;

    return v4
.end method

.method public final l()V
    .registers 9

    const/4 v0, 0x1

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->I:Z

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->x()V

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v2, v1, Landroidx/lifecycle/x0;

    iget-object v3, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    if-eqz v2, :cond_16

    iget-object v0, v3, Lj1/s;->d:Lj1/q;

    iget-boolean v0, v0, Lj1/q;->h:Z

    goto :goto_23

    :cond_16
    iget-object v1, v1, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    invoke-static {v1}, Landroidx/mediarouter/media/x;->e(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_23

    invoke-virtual {v1}, Landroid/app/Activity;->isChangingConfigurations()Z

    move-result v1

    xor-int/2addr v0, v1

    :cond_23
    :goto_23
    if-eqz v0, :cond_53

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->k:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_2f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/BackStackState;

    iget-object v1, v1, Landroidx/fragment/app/BackStackState;->a:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_43
    if-ge v5, v2, :cond_2f

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    check-cast v6, Ljava/lang/String;

    iget-object v7, v3, Lj1/s;->d:Lj1/q;

    invoke-virtual {v7, v6, v4}, Lj1/q;->c(Ljava/lang/String;Z)V

    goto :goto_43

    :cond_53
    const/4 v0, -0x1

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->u(I)V

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v1, v0, Lj0/c;

    if-eqz v1, :cond_64

    check-cast v0, Lj0/c;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->q:Lj1/l;

    invoke-interface {v0, v1}, Lj0/c;->removeOnTrimMemoryListener(Ls0/b;)V

    :cond_64
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v1, v0, Lj0/b;

    if-eqz v1, :cond_71

    check-cast v0, Lj0/b;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->p:Lj1/k;

    invoke-interface {v0, v1}, Lj0/b;->removeOnConfigurationChangedListener(Ls0/b;)V

    :cond_71
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v1, v0, Lh0/r;

    if-eqz v1, :cond_7e

    check-cast v0, Lh0/r;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->r:Lj1/m;

    invoke-interface {v0, v1}, Lh0/r;->removeOnMultiWindowModeChangedListener(Ls0/b;)V

    :cond_7e
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v1, v0, Lh0/s;

    if-eqz v1, :cond_8b

    check-cast v0, Lh0/s;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->s:Lj1/n;

    invoke-interface {v0, v1}, Lh0/s;->removeOnPictureInPictureModeChangedListener(Ls0/b;)V

    :cond_8b
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v1, v0, Lt0/i;

    if-eqz v1, :cond_9c

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    if-nez v1, :cond_9c

    check-cast v0, Lt0/i;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->t:Landroidx/fragment/app/FragmentManager$c;

    invoke-interface {v0, v1}, Lt0/i;->removeMenuProvider(Lt0/n;)V

    :cond_9c
    const/4 v0, 0x0

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->w:Lk7/c;

    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->g:Le/u;

    if-eqz v1, :cond_c1

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->i:Landroidx/fragment/app/FragmentManager$b;

    iget-object v1, v1, Le/n;->b:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-virtual {v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_af
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_bf

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Le/c;

    invoke-interface {v2}, Le/c;->cancel()V

    goto :goto_af

    :cond_bf
    iput-object v0, p0, Landroidx/fragment/app/FragmentManager;->g:Le/u;

    :cond_c1
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->B:Lg/g;

    if-eqz v0, :cond_de

    iget-object v1, v0, Lg/g;->a:Lg/d;

    iget-object v0, v0, Lg/g;->b:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lg/d;->e(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->C:Lg/g;

    iget-object v1, v0, Lg/g;->a:Lg/d;

    iget-object v0, v0, Lg/g;->b:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lg/d;->e(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->D:Lg/g;

    iget-object v1, v0, Lg/g;->a:Lg/d;

    iget-object v0, v0, Lg/g;->b:Ljava/lang/String;

    invoke-virtual {v1, v0}, Lg/d;->e(Ljava/lang/String;)V

    :cond_de
    return-void
.end method

.method public final m(Z)V
    .registers 5

    if-eqz p1, :cond_15

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v0, v0, Lj0/c;

    if-nez v0, :cond_9

    goto :goto_15

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Do not call dispatchLowMemory() on host. Host implements OnTrimMemoryProvider and automatically dispatches low memory callbacks to fragments."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->g0(Ljava/lang/IllegalStateException;)V

    const/4 p1, 0x0

    throw p1

    :cond_15
    :goto_15
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_38

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    if-eqz v1, :cond_1f

    const/4 v2, 0x1

    iput-boolean v2, v1, Landroidx/fragment/app/c;->E:Z

    if-eqz p1, :cond_1f

    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->m(Z)V

    goto :goto_1f

    :cond_38
    return-void
.end method

.method public final n(Z)V
    .registers 5

    if-eqz p1, :cond_15

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v0, v0, Lh0/r;

    if-nez v0, :cond_9

    goto :goto_15

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Do not call dispatchMultiWindowModeChanged() on host. Host implements OnMultiWindowModeChangedProvider and automatically dispatches multi-window mode changes to fragments."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->g0(Ljava/lang/IllegalStateException;)V

    const/4 p1, 0x0

    throw p1

    :cond_15
    :goto_15
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    if-eqz v1, :cond_1f

    if-eqz p1, :cond_1f

    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->n(Z)V

    goto :goto_1f

    :cond_36
    return-void
.end method

.method public final o()V
    .registers 5

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->e()Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :cond_b
    :goto_b
    if-ge v2, v1, :cond_20

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Landroidx/fragment/app/c;

    if-eqz v3, :cond_b

    invoke-virtual {v3}, Landroidx/fragment/app/c;->r()Z

    iget-object v3, v3, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentManager;->o()V

    goto :goto_b

    :cond_20
    return-void
.end method

.method public final p()Z
    .registers 6

    iget v0, p0, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_7

    goto :goto_2e

    :cond_7
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/c;

    if-eqz v3, :cond_11

    iget-boolean v4, v3, Landroidx/fragment/app/c;->A:Z

    if-nez v4, :cond_2a

    iget-object v3, v3, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v3}, Landroidx/fragment/app/FragmentManager;->p()Z

    move-result v3

    goto :goto_2b

    :cond_2a
    const/4 v3, 0x0

    :goto_2b
    if-eqz v3, :cond_11

    return v2

    :cond_2e
    :goto_2e
    return v1
.end method

.method public final q()V
    .registers 4

    iget v0, p0, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v1, 0x1

    if-ge v0, v1, :cond_6

    goto :goto_28

    :cond_6
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_10
    :goto_10
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    if-eqz v1, :cond_10

    iget-boolean v2, v1, Landroidx/fragment/app/c;->A:Z

    if-nez v2, :cond_10

    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->q()V

    goto :goto_10

    :cond_28
    :goto_28
    return-void
.end method

.method public final r(Landroidx/fragment/app/c;)V
    .registers 4

    if-eqz p1, :cond_33

    iget-object v0, p1, Landroidx/fragment/app/c;->e:Ljava/lang/String;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v1, v0}, Lj1/s;->b(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p1, Landroidx/fragment/app/c;->t:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->P(Landroidx/fragment/app/c;)Z

    move-result v0

    iget-object v1, p1, Landroidx/fragment/app/c;->j:Ljava/lang/Boolean;

    if-eqz v1, :cond_23

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-eq v1, v0, :cond_33

    :cond_23
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    iput-object v0, p1, Landroidx/fragment/app/c;->j:Ljava/lang/Boolean;

    iget-object p1, p1, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->h0()V

    iget-object v0, p1, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    invoke-virtual {p1, v0}, Landroidx/fragment/app/FragmentManager;->r(Landroidx/fragment/app/c;)V

    :cond_33
    return-void
.end method

.method public final s(Z)V
    .registers 5

    if-eqz p1, :cond_15

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    instance-of v0, v0, Lh0/s;

    if-nez v0, :cond_9

    goto :goto_15

    :cond_9
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Do not call dispatchPictureInPictureModeChanged() on host. Host implements OnPictureInPictureModeChangedProvider and automatically dispatches picture-in-picture mode changes to fragments."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p1}, Landroidx/fragment/app/FragmentManager;->g0(Ljava/lang/IllegalStateException;)V

    const/4 p1, 0x0

    throw p1

    :cond_15
    :goto_15
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1f
    :goto_1f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/c;

    if-eqz v1, :cond_1f

    if-eqz p1, :cond_1f

    iget-object v1, v1, Landroidx/fragment/app/c;->v:Lj1/p;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Landroidx/fragment/app/FragmentManager;->s(Z)V

    goto :goto_1f

    :cond_36
    return-void
.end method

.method public final t()Z
    .registers 7

    iget v0, p0, Landroidx/fragment/app/FragmentManager;->u:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    if-ge v0, v2, :cond_7

    return v1

    :cond_7
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0}, Lj1/s;->f()Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v3, 0x0

    :cond_12
    :goto_12
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_36

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/c;

    if-eqz v4, :cond_12

    invoke-static {v4}, Landroidx/fragment/app/FragmentManager;->O(Landroidx/fragment/app/c;)Z

    move-result v5

    if-eqz v5, :cond_12

    iget-boolean v5, v4, Landroidx/fragment/app/c;->A:Z

    if-nez v5, :cond_31

    iget-object v4, v4, Landroidx/fragment/app/c;->v:Lj1/p;

    invoke-virtual {v4}, Landroidx/fragment/app/FragmentManager;->t()Z

    move-result v4

    goto :goto_32

    :cond_31
    const/4 v4, 0x0

    :goto_32
    if-eqz v4, :cond_12

    const/4 v3, 0x1

    goto :goto_12

    :cond_36
    return v3
.end method

.method public final toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const/16 v1, 0x80

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(I)V

    const-string v1, "FragmentManager{"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {p0}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " in "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    const-string v2, "}"

    const-string v3, "{"

    if-eqz v1, :cond_43

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6b

    :cond_43
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-eqz v1, :cond_66

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    invoke-static {v1}, Ljava/lang/System;->identityHashCode(Ljava/lang/Object;)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_6b

    :cond_66
    const-string v1, "null"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_6b
    const-string v1, "}}"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public final u(I)V
    .registers 6

    const/4 v0, 0x1

    const/4 v1, 0x0

    :try_start_2
    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v2, v2, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v2}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_10
    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_21

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/f;

    if-eqz v3, :cond_10

    iput p1, v3, Landroidx/fragment/app/f;->e:I

    goto :goto_10

    :cond_21
    invoke-virtual {p0, p1, v1}, Landroidx/fragment/app/FragmentManager;->Q(IZ)V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->e()Ljava/util/HashSet;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_2c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_3e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/h;

    invoke-virtual {v2}, Landroidx/fragment/app/h;->h()V
    :try_end_3b
    .catchall {:try_start_2 .. :try_end_3b} :catchall_3c

    goto :goto_2c

    :catchall_3c
    move-exception p1

    goto :goto_44

    :cond_3e
    iput-boolean v1, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    invoke-virtual {p0, v0}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    return-void

    :goto_44
    iput-boolean v1, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    throw p1
.end method

.method public final v()V
    .registers 2

    iget-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->J:Z

    if-eqz v0, :cond_a

    const/4 v0, 0x0

    iput-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->J:Z

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->f0()V

    :cond_a
    return-void
.end method

.method public final w(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V
    .registers 10

    const-string v0, "    "

    invoke-static {p1, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    iget-object v2, v1, Lj1/s;->a:Ljava/util/ArrayList;

    const-string v3, "    "

    invoke-static {p1, v3}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v1, v1, Lj1/s;->b:Ljava/util/HashMap;

    invoke-virtual {v1}, Ljava/util/HashMap;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_48

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v4, "Active Fragments:"

    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/util/HashMap;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_28
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_48

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/f;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    if-eqz v4, :cond_42

    iget-object v4, v4, Landroidx/fragment/app/f;->c:Landroidx/fragment/app/c;

    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    invoke-virtual {v4, v3, p2, p3, p4}, Landroidx/fragment/app/c;->f(Ljava/lang/String;Ljava/io/FileDescriptor;Ljava/io/PrintWriter;[Ljava/lang/String;)V

    goto :goto_28

    :cond_42
    const-string v4, "null"

    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    goto :goto_28

    :cond_48
    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 p4, 0x0

    if-lez p2, :cond_7a

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Added Fragments:"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_58
    if-ge v1, p2, :cond_7a

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroidx/fragment/app/c;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v4, "  #"

    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(I)V

    const-string v4, ": "

    invoke-virtual {p3, v4}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v3}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_58

    :cond_7a
    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->e:Ljava/util/ArrayList;

    if-eqz p2, :cond_b1

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_b1

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Fragments Created Menus:"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_8d
    if-ge v1, p2, :cond_b1

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->e:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/c;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "  #"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(I)V

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroidx/fragment/app/c;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_8d

    :cond_b1
    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result p2

    if-lez p2, :cond_ea

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Back Stack:"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v1, 0x0

    :goto_c2
    if-ge v1, p2, :cond_ea

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/a;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v3, "  #"

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->print(I)V

    const-string v3, ": "

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {v2}, Landroidx/fragment/app/a;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p3, v3}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    const/4 v3, 0x1

    invoke-virtual {v2, v0, p3, v3}, Landroidx/fragment/app/a;->g(Ljava/lang/String;Ljava/io/PrintWriter;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_c2

    :cond_ea
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "Back Stack Index: "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->j:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result v0

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    monitor-enter p2

    :try_start_107
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-lez v0, :cond_139

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v1, "Pending Actions:"

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    :goto_117
    if-ge p4, v0, :cond_139

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {v1, p4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/FragmentManager$l;

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string v2, "  #"

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, p4}, Ljava/io/PrintWriter;->print(I)V

    const-string v2, ": "

    invoke-virtual {p3, v2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    invoke-virtual {p3, v1}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    add-int/lit8 p4, p4, 0x1

    goto :goto_117

    :catchall_137
    move-exception p1

    goto :goto_1aa

    :cond_139
    monitor-exit p2
    :try_end_13a
    .catchall {:try_start_107 .. :try_end_13a} :catchall_137

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "FragmentManager misc state:"

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/String;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mHost="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mContainer="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->w:Lk7/c;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    if-eqz p2, :cond_16d

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mParent="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->x:Landroidx/fragment/app/c;

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Ljava/lang/Object;)V

    :cond_16d
    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p2, "  mCurState="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget p2, p0, Landroidx/fragment/app/FragmentManager;->u:I

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(I)V

    const-string p2, " mStateSaved="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Landroidx/fragment/app/FragmentManager;->G:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Z)V

    const-string p2, " mStopped="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Landroidx/fragment/app/FragmentManager;->H:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Z)V

    const-string p2, " mDestroyed="

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p2, p0, Landroidx/fragment/app/FragmentManager;->I:Z

    invoke-virtual {p3, p2}, Ljava/io/PrintWriter;->println(Z)V

    iget-boolean p2, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    if-eqz p2, :cond_1a9

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    const-string p1, "  mNeedMenuInvalidate="

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->print(Ljava/lang/String;)V

    iget-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->F:Z

    invoke-virtual {p3, p1}, Ljava/io/PrintWriter;->println(Z)V

    :cond_1a9
    return-void

    :goto_1aa
    :try_start_1aa
    monitor-exit p2
    :try_end_1ab
    .catchall {:try_start_1aa .. :try_end_1ab} :catchall_137

    throw p1
.end method

.method public final x()V
    .registers 3

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->e()Ljava/util/HashSet;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/h;

    invoke-virtual {v1}, Landroidx/fragment/app/h;->h()V

    goto :goto_8

    :cond_18
    return-void
.end method

.method public final y(Landroidx/fragment/app/FragmentManager$l;Z)V
    .registers 5

    if-nez p2, :cond_2b

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-nez v0, :cond_1a

    iget-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->I:Z

    if-eqz p1, :cond_12

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "FragmentManager has been destroyed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_12
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "FragmentManager has not been attached to a host."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1a
    iget-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->G:Z

    if-nez v0, :cond_23

    iget-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->H:Z

    if-nez v0, :cond_23

    goto :goto_2b

    :cond_23
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Can not perform this action after onSaveInstanceState"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_2b
    :goto_2b
    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    monitor-enter v0

    :try_start_2e
    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-nez v1, :cond_40

    if-eqz p2, :cond_38

    monitor-exit v0

    return-void

    :catchall_36
    move-exception p1

    goto :goto_4a

    :cond_38
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "Activity has been destroyed"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_40
    iget-object p2, p0, Landroidx/fragment/app/FragmentManager;->a:Ljava/util/ArrayList;

    invoke-virtual {p2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentManager;->Z()V

    monitor-exit v0

    return-void

    :goto_4a
    monitor-exit v0
    :try_end_4b
    .catchall {:try_start_2e .. :try_end_4b} :catchall_36

    throw p1
.end method

.method public final z(Z)V
    .registers 4

    iget-boolean v0, p0, Landroidx/fragment/app/FragmentManager;->b:Z

    if-nez v0, :cond_58

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    if-nez v0, :cond_1c

    iget-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->I:Z

    if-eqz p1, :cond_14

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "FragmentManager has been destroyed"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_14
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "FragmentManager has not been attached to a host."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_1c
    invoke-static {}, Landroid/os/Looper;->myLooper()Landroid/os/Looper;

    move-result-object v0

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v1, v1, Lj1/h;->c:Landroid/os/Handler;

    invoke-virtual {v1}, Landroid/os/Handler;->getLooper()Landroid/os/Looper;

    move-result-object v1

    if-ne v0, v1, :cond_50

    if-nez p1, :cond_3d

    iget-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->G:Z

    if-nez p1, :cond_35

    iget-boolean p1, p0, Landroidx/fragment/app/FragmentManager;->H:Z

    if-nez p1, :cond_35

    goto :goto_3d

    :cond_35
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Can not perform this action after onSaveInstanceState"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3d
    :goto_3d
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    if-nez p1, :cond_4f

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager;->K:Ljava/util/ArrayList;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager;->L:Ljava/util/ArrayList;

    :cond_4f
    return-void

    :cond_50
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "Must be called from main thread of fragment host"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_58
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "FragmentManager is already executing transactions"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

###### Class androidx.fragment.app.FragmentManager.LaunchedFragmentInfo (androidx.fragment.app.FragmentManager$LaunchedFragmentInfo)
.class Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Landroidx/fragment/app/FragmentManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "LaunchedFragmentInfo"
.end annotation


# static fields
.field public static final CREATOR:Landroid/os/Parcelable$Creator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/os/Parcelable$Creator<",
            "Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;",
            ">;"
        }
    .end annotation
.end field


# instance fields
.field public a:Ljava/lang/String;

.field public b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->CREATOR:Landroid/os/Parcelable$Creator;

    return-void
.end method


# virtual methods
.method public final describeContents()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final writeToParcel(Landroid/os/Parcel;I)V
    .registers 3

    iget-object p2, p0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->a:Ljava/lang/String;

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeString(Ljava/lang/String;)V

    iget p2, p0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->b:I

    invoke-virtual {p1, p2}, Landroid/os/Parcel;->writeInt(I)V

    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.LaunchedFragmentInfo.a (androidx.fragment.app.FragmentManager$LaunchedFragmentInfo$a)
.class public final Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo$a;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/os/Parcelable$Creator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Landroid/os/Parcelable$Creator<",
        "Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;",
        ">;"
    }
.end annotation


# virtual methods
.method public final createFromParcel(Landroid/os/Parcel;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p1}, Landroid/os/Parcel;->readString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->a:Ljava/lang/String;

    invoke-virtual {p1}, Landroid/os/Parcel;->readInt()I

    move-result p1

    iput p1, v0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->b:I

    return-object v0
.end method

.method public final newArray(I)[Ljava/lang/Object;
    .registers 2

    new-array p1, p1, [Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;

    return-object p1
.end method

###### Class androidx.fragment.app.FragmentManager.a (androidx.fragment.app.FragmentManager$a)
.class public final Landroidx/fragment/app/FragmentManager$a;
.super Ljava/lang/Object;

# interfaces
.implements Lg/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lg/a<",
        "Ljava/util/Map<",
        "Ljava/lang/String;",
        "Ljava/lang/Boolean;",
        ">;>;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Lj1/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$a;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    const/4 v1, 0x0

    new-array v2, v1, [Ljava/lang/String;

    invoke-interface {v0, v2}, Ljava/util/Set;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Ljava/lang/String;

    new-instance v0, Ljava/util/ArrayList;

    invoke-interface {p1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result p1

    new-array p1, p1, [I

    const/4 v2, 0x0

    :goto_1f
    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v3

    if-ge v2, v3, :cond_39

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v3

    if-eqz v3, :cond_33

    const/4 v3, 0x0

    goto :goto_34

    :cond_33
    const/4 v3, -0x1

    :goto_34
    aput v3, p1, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_1f

    :cond_39
    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$a;->a:Landroidx/fragment/app/FragmentManager;

    iget-object v0, p1, Landroidx/fragment/app/FragmentManager;->E:Ljava/util/ArrayDeque;

    invoke-virtual {v0}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;

    const-string v1, "FragmentManager"

    if-nez v0, :cond_59

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No permissions were requested for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_59
    iget-object v0, v0, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->a:Ljava/lang/String;

    iget-object p1, p1, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {p1, v0}, Lj1/s;->c(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object p1

    if-nez p1, :cond_74

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v2, "Permission request result delivered for unknown Fragment "

    invoke-direct {p1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_74
    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.b (androidx.fragment.app.FragmentManager$b)
.class public final Landroidx/fragment/app/FragmentManager$b;
.super Le/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic d:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$b;->d:Landroidx/fragment/app/FragmentManager;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Le/n;-><init>(Z)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager$b;->d:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v0, v1, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    if-eqz v0, :cond_35

    const/4 v2, 0x0

    iput-boolean v2, v0, Landroidx/fragment/app/a;->r:Z

    new-instance v3, Lah/c2;

    const/4 v4, 0x4

    invoke-direct {v3, v1, v4}, Lah/c2;-><init>(Ljava/lang/Object;I)V

    iget-object v4, v0, Landroidx/fragment/app/g;->p:Ljava/util/ArrayList;

    if-nez v4, :cond_24

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    iput-object v4, v0, Landroidx/fragment/app/g;->p:Ljava/util/ArrayList;

    :cond_24
    iget-object v0, v0, Landroidx/fragment/app/g;->p:Ljava/util/ArrayList;

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    invoke-virtual {v0, v2}, Landroidx/fragment/app/a;->f(Z)I

    const/4 v0, 0x1

    invoke-virtual {v1, v0}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->F()V

    :cond_35
    const/4 v0, 0x0

    iput-object v0, v1, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    return-void
.end method

.method public final b()V
    .registers 13

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    iget-object v2, p0, Landroidx/fragment/app/FragmentManager$b;->d:Landroidx/fragment/app/FragmentManager;

    if-eqz v1, :cond_c

    invoke-static {v2}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    iget-object v1, v2, Landroidx/fragment/app/FragmentManager;->i:Landroidx/fragment/app/FragmentManager$b;

    iget-object v3, v2, Landroidx/fragment/app/FragmentManager;->m:Ljava/util/ArrayList;

    const/4 v4, 0x1

    invoke-virtual {v2, v4}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    iget-object v5, v2, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    if-eqz v5, :cond_c9

    invoke-virtual {v3}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    const/4 v6, 0x0

    if-nez v5, :cond_4d

    new-instance v5, Ljava/util/LinkedHashSet;

    iget-object v7, v2, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    invoke-static {v7}, Landroidx/fragment/app/FragmentManager;->G(Landroidx/fragment/app/a;)Ljava/util/HashSet;

    move-result-object v7

    invoke-direct {v5, v7}, Ljava/util/LinkedHashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :cond_2f
    if-ge v8, v7, :cond_4d

    invoke-virtual {v3, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Landroidx/fragment/app/FragmentManager$k;

    invoke-interface {v5}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_3d
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_2f

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroidx/fragment/app/c;

    invoke-interface {v9}, Landroidx/fragment/app/FragmentManager$k;->a()V

    goto :goto_3d

    :cond_4d
    iget-object v3, v2, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    iget-object v3, v3, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v5

    const/4 v7, 0x0

    :cond_56
    :goto_56
    if-ge v7, v5, :cond_67

    invoke-virtual {v3, v7}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v7, v7, 0x1

    check-cast v8, Landroidx/fragment/app/g$a;

    iget-object v8, v8, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v8, :cond_56

    iput-boolean v6, v8, Landroidx/fragment/app/c;->m:Z

    goto :goto_56

    :cond_67
    new-instance v3, Ljava/util/ArrayList;

    iget-object v5, v2, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    invoke-static {v5}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v2, v3, v6, v4}, Landroidx/fragment/app/FragmentManager;->f(Ljava/util/ArrayList;II)Ljava/util/HashSet;

    move-result-object v3

    invoke-virtual {v3}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_7a
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_95

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/h;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    iget-object v5, v4, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    invoke-virtual {v4, v5}, Landroidx/fragment/app/h;->i(Ljava/util/List;)V

    invoke-virtual {v4, v5}, Landroidx/fragment/app/h;->c(Ljava/util/List;)V

    goto :goto_7a

    :cond_95
    iget-object v3, v2, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    iget-object v3, v3, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v4

    :cond_9d
    :goto_9d
    if-ge v6, v4, :cond_b7

    invoke-virtual {v3, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v6, 0x1

    check-cast v5, Landroidx/fragment/app/g$a;

    iget-object v5, v5, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v5, :cond_9d

    iget-object v7, v5, Landroidx/fragment/app/c;->F:Landroid/view/ViewGroup;

    if-nez v7, :cond_9d

    invoke-virtual {v2, v5}, Landroidx/fragment/app/FragmentManager;->g(Landroidx/fragment/app/c;)Landroidx/fragment/app/f;

    move-result-object v5

    invoke-virtual {v5}, Landroidx/fragment/app/f;->k()V

    goto :goto_9d

    :cond_b7
    const/4 v3, 0x0

    iput-object v3, v2, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->h0()V

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    if-eqz v0, :cond_c8

    iget-boolean v0, v1, Le/n;->a:Z

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->toString()Ljava/lang/String;

    :cond_c8
    return-void

    :cond_c9
    iget-boolean v1, v1, Le/n;->a:Z

    if-eqz v1, :cond_d4

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    invoke-virtual {v2}, Landroidx/fragment/app/FragmentManager;->S()Z

    return-void

    :cond_d4
    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    iget-object v0, v2, Landroidx/fragment/app/FragmentManager;->g:Le/u;

    invoke-virtual {v0}, Le/u;->c()V

    return-void
.end method

.method public final c(Le/b;)V
    .registers 12

    const/4 v0, 0x2

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v1

    const-string v2, "FragmentManager"

    iget-object v3, p0, Landroidx/fragment/app/FragmentManager$b;->d:Landroidx/fragment/app/FragmentManager;

    if-eqz v1, :cond_1c

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "handleOnBackProgressed. PREDICTIVE_BACK = true fragment manager "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_1c
    iget-object v1, v3, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    if-eqz v1, :cond_a8

    new-instance v1, Ljava/util/ArrayList;

    iget-object v4, v3, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    invoke-static {v4}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    invoke-direct {v1, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    const/4 v4, 0x0

    const/4 v5, 0x1

    invoke-virtual {v3, v1, v4, v5}, Landroidx/fragment/app/FragmentManager;->f(Ljava/util/ArrayList;II)Ljava/util/HashSet;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_35
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_94

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroidx/fragment/app/h;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v6

    if-eqz v6, :cond_5d

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "SpecialEffectsController: Processing Progress "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v7, p1, Le/b;->c:F

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(F)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-static {v2, v6}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5d
    iget-object v5, v5, Landroidx/fragment/app/h;->c:Ljava/util/ArrayList;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    const/4 v8, 0x0

    :goto_69
    if-ge v8, v7, :cond_79

    invoke-virtual {v5, v8}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v9

    add-int/lit8 v8, v8, 0x1

    check-cast v9, Landroidx/fragment/app/h$c;

    iget-object v9, v9, Landroidx/fragment/app/h$c;->k:Ljava/util/ArrayList;

    invoke-static {v9, v6}, Ldc/p;->P(Ljava/lang/Iterable;Ljava/util/Collection;)V

    goto :goto_69

    :cond_79
    invoke-static {v6}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object v5

    invoke-static {v5}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v5

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v6

    const/4 v7, 0x0

    :goto_86
    if-ge v7, v6, :cond_35

    invoke-interface {v5, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroidx/fragment/app/h$a;

    invoke-virtual {v8, p1}, Landroidx/fragment/app/h$a;->c(Le/b;)V

    add-int/lit8 v7, v7, 0x1

    goto :goto_86

    :cond_94
    iget-object p1, v3, Landroidx/fragment/app/FragmentManager;->m:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    :goto_9a
    if-ge v4, v0, :cond_a8

    invoke-virtual {p1, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v4, v4, 0x1

    check-cast v1, Landroidx/fragment/app/FragmentManager$k;

    invoke-interface {v1}, Landroidx/fragment/app/FragmentManager$k;->b()V

    goto :goto_9a

    :cond_a8
    return-void
.end method

.method public final d()V
    .registers 4

    const/4 v0, 0x3

    invoke-static {v0}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result v0

    iget-object v1, p0, Landroidx/fragment/app/FragmentManager$b;->d:Landroidx/fragment/app/FragmentManager;

    if-eqz v0, :cond_c

    invoke-static {v1}, Lj$/util/Objects;->toString(Ljava/lang/Object;)Ljava/lang/String;

    :cond_c
    invoke-virtual {v1}, Landroidx/fragment/app/FragmentManager;->x()V

    new-instance v0, Landroidx/fragment/app/FragmentManager$n;

    invoke-direct {v0, v1}, Landroidx/fragment/app/FragmentManager$n;-><init>(Landroidx/fragment/app/FragmentManager;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v0, v2}, Landroidx/fragment/app/FragmentManager;->y(Landroidx/fragment/app/FragmentManager$l;Z)V

    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.c (androidx.fragment.app.FragmentManager$c)
.class public final Landroidx/fragment/app/FragmentManager$c;
.super Ljava/lang/Object;

# interfaces
.implements Lt0/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$c;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final a(Landroid/view/Menu;)V
    .registers 2

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$c;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->q()V

    return-void
.end method

.method public final b(Landroid/view/Menu;)V
    .registers 2

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$c;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->t()Z

    return-void
.end method

.method public final c(Landroid/view/MenuItem;)Z
    .registers 2

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$c;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->p()Z

    move-result p1

    return p1
.end method

.method public final d(Landroid/view/Menu;Landroid/view/MenuInflater;)V
    .registers 3

    iget-object p1, p0, Landroidx/fragment/app/FragmentManager$c;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {p1}, Landroidx/fragment/app/FragmentManager;->k()Z

    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.d (androidx.fragment.app.FragmentManager$d)
.class public final Landroidx/fragment/app/FragmentManager$d;
.super Landroidx/fragment/app/e;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic b:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$d;->b:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Landroidx/fragment/app/c;
    .registers 6

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$d;->b:Landroidx/fragment/app/FragmentManager;

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->v:Lj1/h;

    iget-object v0, v0, Lj1/h;->b:Landroidx/fragment/app/FragmentActivity;

    const-string v1, ": make sure class name exists, is public, and has an empty constructor that is public"

    const-string v2, "Unable to instantiate fragment "

    :try_start_a
    invoke-virtual {v0}, Landroid/content/Context;->getClassLoader()Ljava/lang/ClassLoader;

    move-result-object v0

    invoke-static {v0, p1}, Landroidx/fragment/app/e;->c(Ljava/lang/ClassLoader;Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    const/4 v3, 0x0

    invoke-virtual {v0, v3}, Ljava/lang/Class;->getConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v0

    invoke-virtual {v0, v3}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/fragment/app/c;
    :try_end_1d
    .catch Ljava/lang/InstantiationException; {:try_start_a .. :try_end_1d} :catch_24
    .catch Ljava/lang/IllegalAccessException; {:try_start_a .. :try_end_1d} :catch_22
    .catch Ljava/lang/NoSuchMethodException; {:try_start_a .. :try_end_1d} :catch_20
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_a .. :try_end_1d} :catch_1e

    return-object v0

    :catch_1e
    move-exception v0

    goto :goto_26

    :catch_20
    move-exception v0

    goto :goto_32

    :catch_22
    move-exception v0

    goto :goto_3e

    :catch_24
    move-exception v0

    goto :goto_48

    :goto_26
    new-instance v1, Landroidx/fragment/app/c$e;

    const-string v3, ": calling Fragment constructor caused an exception"

    invoke-static {v2, p1, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_32
    new-instance v1, Landroidx/fragment/app/c$e;

    const-string v3, ": could not find Fragment constructor"

    invoke-static {v2, p1, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1

    :goto_3e
    new-instance v3, Landroidx/fragment/app/c$e;

    invoke-static {v2, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3

    :goto_48
    new-instance v3, Landroidx/fragment/app/c$e;

    invoke-static {v2, p1, v1}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v3, p1, v0}, Ljava/lang/RuntimeException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v3
.end method

###### Class androidx.fragment.app.FragmentManager.e (androidx.fragment.app.FragmentManager$e)
.class public final Landroidx/fragment/app/FragmentManager$e;
.super Ljava/lang/Object;

# interfaces
.implements Lj1/v;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

###### Class androidx.fragment.app.FragmentManager.f (androidx.fragment.app.FragmentManager$f)
.class public final Landroidx/fragment/app/FragmentManager$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$f;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$f;->a:Landroidx/fragment/app/FragmentManager;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Landroidx/fragment/app/FragmentManager;->A(Z)Z

    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.g (androidx.fragment.app.FragmentManager$g)
.class public final Landroidx/fragment/app/FragmentManager$g;
.super Ljava/lang/Object;

# interfaces
.implements Lj1/r;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/c;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/c;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$g;->a:Landroidx/fragment/app/c;

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 2

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$g;->a:Landroidx/fragment/app/c;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.h (androidx.fragment.app.FragmentManager$h)
.class public final Landroidx/fragment/app/FragmentManager$h;
.super Ljava/lang/Object;

# interfaces
.implements Lg/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lg/a<",
        "Landroidx/activity/result/ActivityResult;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Lj1/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$h;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Landroidx/activity/result/ActivityResult;

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$h;->a:Landroidx/fragment/app/FragmentManager;

    iget-object v1, v0, Landroidx/fragment/app/FragmentManager;->E:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollLast()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;

    const-string v2, "FragmentManager"

    if-nez v1, :cond_22

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No Activities were started for result for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_22
    iget-object v3, v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->a:Ljava/lang/String;

    iget v1, v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->b:I

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0, v3}, Lj1/s;->c(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    if-nez v0, :cond_40

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Activity result delivered for unknown Fragment "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_40
    iget v2, p1, Landroidx/activity/result/ActivityResult;->a:I

    iget-object p1, p1, Landroidx/activity/result/ActivityResult;->b:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2, p1}, Landroidx/fragment/app/c;->u(IILandroid/content/Intent;)V

    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.i (androidx.fragment.app.FragmentManager$i)
.class public final Landroidx/fragment/app/FragmentManager$i;
.super Ljava/lang/Object;

# interfaces
.implements Lg/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lg/a<",
        "Landroidx/activity/result/ActivityResult;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Lj1/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$i;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 6

    check-cast p1, Landroidx/activity/result/ActivityResult;

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$i;->a:Landroidx/fragment/app/FragmentManager;

    iget-object v1, v0, Landroidx/fragment/app/FragmentManager;->E:Ljava/util/ArrayDeque;

    invoke-virtual {v1}, Ljava/util/ArrayDeque;->pollFirst()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;

    const-string v2, "FragmentManager"

    if-nez v1, :cond_22

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "No IntentSenders were started for "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_22
    iget-object v3, v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->a:Ljava/lang/String;

    iget v1, v1, Landroidx/fragment/app/FragmentManager$LaunchedFragmentInfo;->b:I

    iget-object v0, v0, Landroidx/fragment/app/FragmentManager;->c:Lj1/s;

    invoke-virtual {v0, v3}, Lj1/s;->c(Ljava/lang/String;)Landroidx/fragment/app/c;

    move-result-object v0

    if-nez v0, :cond_40

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Intent Sender result delivered for unknown Fragment "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void

    :cond_40
    iget v2, p1, Landroidx/activity/result/ActivityResult;->a:I

    iget-object p1, p1, Landroidx/activity/result/ActivityResult;->b:Landroid/content/Intent;

    invoke-virtual {v0, v1, v2, p1}, Landroidx/fragment/app/c;->u(IILandroid/content/Intent;)V

    return-void
.end method

###### Class androidx.fragment.app.FragmentManager.j (androidx.fragment.app.FragmentManager$j)
.class public final Landroidx/fragment/app/FragmentManager$j;
.super Lh/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "j"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lh/a<",
        "Landroidx/activity/result/IntentSenderRequest;",
        "Landroidx/activity/result/ActivityResult;",
        ">;"
    }
.end annotation


# virtual methods
.method public final a(Ljava/lang/Object;)Landroid/content/Intent;
    .registers 7

    check-cast p1, Landroidx/activity/result/IntentSenderRequest;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "androidx.activity.result.contract.action.INTENT_SENDER_REQUEST"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    iget-object v1, p1, Landroidx/activity/result/IntentSenderRequest;->b:Landroid/content/Intent;

    if-eqz v1, :cond_31

    const-string v2, "androidx.activity.result.contract.extra.ACTIVITY_OPTIONS_BUNDLE"

    invoke-virtual {v1, v2}, Landroid/content/Intent;->getBundleExtra(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v3

    if-eqz v3, :cond_31

    invoke-virtual {v0, v2, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {v1, v2}, Landroid/content/Intent;->removeExtra(Ljava/lang/String;)V

    const-string v2, "androidx.fragment.extra.ACTIVITY_OPTIONS_BUNDLE"

    const/4 v3, 0x0

    invoke-virtual {v1, v2, v3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_31

    iget-object v1, p1, Landroidx/activity/result/IntentSenderRequest;->a:Landroid/content/IntentSender;

    iget v2, p1, Landroidx/activity/result/IntentSenderRequest;->d:I

    iget p1, p1, Landroidx/activity/result/IntentSenderRequest;->c:I

    new-instance v3, Landroidx/activity/result/IntentSenderRequest;

    const/4 v4, 0x0

    invoke-direct {v3, v1, v4, p1, v2}, Landroidx/activity/result/IntentSenderRequest;-><init>(Landroid/content/IntentSender;Landroid/content/Intent;II)V

    move-object p1, v3

    :cond_31
    const-string v1, "androidx.activity.result.contract.extra.INTENT_SENDER_REQUEST"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Landroid/os/Parcelable;)Landroid/content/Intent;

    const/4 p1, 0x2

    invoke-static {p1}, Landroidx/fragment/app/FragmentManager;->L(I)Z

    move-result p1

    if-eqz p1, :cond_50

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v1, "CreateIntent created the following intent: "

    invoke-direct {p1, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    const-string v1, "FragmentManager"

    invoke-static {v1, p1}, Landroid/util/Log;->v(Ljava/lang/String;Ljava/lang/String;)I

    :cond_50
    return-object v0
.end method

.method public final c(ILandroid/content/Intent;)Ljava/lang/Object;
    .registers 4

    new-instance v0, Landroidx/activity/result/ActivityResult;

    invoke-direct {v0, p1, p2}, Landroidx/activity/result/ActivityResult;-><init>(ILandroid/content/Intent;)V

    return-object v0
.end method

###### Class androidx.fragment.app.FragmentManager.k (androidx.fragment.app.FragmentManager$k)
.class public interface abstract Landroidx/fragment/app/FragmentManager$k;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "k"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract b()V
.end method

.method public abstract c()V
.end method

.method public abstract d()V
.end method

.method public abstract onBackStackChanged()V
.end method

###### Class androidx.fragment.app.FragmentManager.l (androidx.fragment.app.FragmentManager$l)
.class public interface abstract Landroidx/fragment/app/FragmentManager$l;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "l"
.end annotation


# virtual methods
.method public abstract a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation
.end method

###### Class androidx.fragment.app.FragmentManager.m (androidx.fragment.app.FragmentManager$m)
.class public final Landroidx/fragment/app/FragmentManager$m;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/fragment/app/FragmentManager$l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "m"
.end annotation


# instance fields
.field public final a:I

.field public final synthetic b:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;I)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$m;->b:Landroidx/fragment/app/FragmentManager;

    iput p2, p0, Landroidx/fragment/app/FragmentManager$m;->a:I

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$m;->b:Landroidx/fragment/app/FragmentManager;

    iget-object v1, v0, Landroidx/fragment/app/FragmentManager;->y:Landroidx/fragment/app/c;

    iget v2, p0, Landroidx/fragment/app/FragmentManager$m;->a:I

    if-eqz v1, :cond_17

    if-gez v2, :cond_17

    invoke-virtual {v1}, Landroidx/fragment/app/c;->i()Landroidx/fragment/app/FragmentManager;

    move-result-object v1

    const/4 v3, -0x1

    const/4 v4, 0x0

    invoke-virtual {v1, v3, v4}, Landroidx/fragment/app/FragmentManager;->T(II)Z

    move-result v1

    if-eqz v1, :cond_17

    return v4

    :cond_17
    const/4 v1, 0x1

    invoke-virtual {v0, p1, p2, v2, v1}, Landroidx/fragment/app/FragmentManager;->U(Ljava/util/ArrayList;Ljava/util/ArrayList;II)Z

    move-result p1

    return p1
.end method

###### Class androidx.fragment.app.FragmentManager.n (androidx.fragment.app.FragmentManager$n)
.class public final Landroidx/fragment/app/FragmentManager$n;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/fragment/app/FragmentManager$l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "n"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/fragment/app/FragmentManager$n;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final a(Ljava/util/ArrayList;Ljava/util/ArrayList;)Z
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/ArrayList<",
            "Landroidx/fragment/app/a;",
            ">;",
            "Ljava/util/ArrayList<",
            "Ljava/lang/Boolean;",
            ">;)Z"
        }
    .end annotation

    iget-object v0, p0, Landroidx/fragment/app/FragmentManager$n;->a:Landroidx/fragment/app/FragmentManager;

    iget-object v1, v0, Landroidx/fragment/app/FragmentManager;->m:Ljava/util/ArrayList;

    iget-object v2, v0, Landroidx/fragment/app/FragmentManager;->d:Ljava/util/ArrayList;

    const/4 v3, 0x1

    invoke-static {v3, v2}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroidx/fragment/app/a;

    iput-object v2, v0, Landroidx/fragment/app/FragmentManager;->h:Landroidx/fragment/app/a;

    iget-object v2, v2, Landroidx/fragment/app/g;->a:Ljava/util/ArrayList;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x0

    :cond_17
    :goto_17
    if-ge v6, v4, :cond_28

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v7

    add-int/lit8 v6, v6, 0x1

    check-cast v7, Landroidx/fragment/app/g$a;

    iget-object v7, v7, Landroidx/fragment/app/g$a;->b:Landroidx/fragment/app/c;

    if-eqz v7, :cond_17

    iput-boolean v3, v7, Landroidx/fragment/app/c;->m:Z

    goto :goto_17

    :cond_28
    const/4 v2, -0x1

    invoke-virtual {v0, p1, p2, v2, v5}, Landroidx/fragment/app/FragmentManager;->U(Ljava/util/ArrayList;Ljava/util/ArrayList;II)Z

    move-result v0

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_85

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    if-lez v2, :cond_85

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    sub-int/2addr v2, v3

    invoke-virtual {p2, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/Boolean;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p2, Ljava/util/LinkedHashSet;

    invoke-direct {p2}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_51
    if-ge v3, v2, :cond_63

    invoke-virtual {p1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Landroidx/fragment/app/a;

    invoke-static {v4}, Landroidx/fragment/app/FragmentManager;->G(Landroidx/fragment/app/a;)Ljava/util/HashSet;

    move-result-object v4

    invoke-interface {p2, v4}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    goto :goto_51

    :cond_63
    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    :cond_67
    if-ge v5, p1, :cond_85

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v5, v5, 0x1

    check-cast v2, Landroidx/fragment/app/FragmentManager$k;

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_75
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_67

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/fragment/app/c;

    invoke-interface {v2}, Landroidx/fragment/app/FragmentManager$k;->c()V

    goto :goto_75

    :cond_85
    return v0
.end method

###### Class j1.k (j1.k)
.class public final synthetic Lj1/k;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/k;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Landroid/content/res/Configuration;

    iget-object v0, p0, Lj1/k;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->N()Z

    move-result v1

    if-eqz v1, :cond_e

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroidx/fragment/app/FragmentManager;->i(ZLandroid/content/res/Configuration;)V

    :cond_e
    return-void
.end method

###### Class j1.l (j1.l)
.class public final synthetic Lj1/l;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/l;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Ljava/lang/Integer;

    iget-object v0, p0, Lj1/l;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->N()Z

    move-result v1

    if-eqz v1, :cond_16

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v1, 0x50

    if-ne p1, v1, :cond_16

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->m(Z)V

    :cond_16
    return-void
.end method

###### Class j1.m (j1.m)
.class public final synthetic Lj1/m;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/m;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Lh0/i;

    iget-object v0, p0, Lj1/m;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->N()Z

    move-result v1

    if-eqz v1, :cond_10

    iget-boolean p1, p1, Lh0/i;->a:Z

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->n(Z)V

    :cond_10
    return-void
.end method

###### Class j1.n (j1.n)
.class public final synthetic Lj1/n;
.super Ljava/lang/Object;

# interfaces
.implements Ls0/b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public synthetic constructor <init>(Landroidx/fragment/app/FragmentManager;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/n;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .registers 4

    check-cast p1, Lh0/u;

    iget-object v0, p0, Lj1/n;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->N()Z

    move-result v1

    if-eqz v1, :cond_10

    iget-boolean p1, p1, Lh0/u;->a:Z

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Landroidx/fragment/app/FragmentManager;->s(Z)V

    :cond_10
    return-void
.end method

###### Class j1.o (j1.o)
.class public final synthetic Lj1/o;
.super Ljava/lang/Object;

# interfaces
.implements Ly1/c$b;


# instance fields
.field public final synthetic a:Landroidx/fragment/app/FragmentManager;


# direct methods
.method public synthetic constructor <init>(Lj1/p;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lj1/o;->a:Landroidx/fragment/app/FragmentManager;

    return-void
.end method


# virtual methods
.method public final a()Landroid/os/Bundle;
    .registers 2

    iget-object v0, p0, Lj1/o;->a:Landroidx/fragment/app/FragmentManager;

    invoke-virtual {v0}, Landroidx/fragment/app/FragmentManager;->Y()Landroid/os/Bundle;

    move-result-object v0

    return-object v0
.end method
