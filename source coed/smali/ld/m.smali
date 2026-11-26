###### Class ld.m (ld.m)
.class public final Lld/m;
.super Ljava/lang/Object;


# static fields
.field public static final n:Landroidx/appcompat/app/m;


# instance fields
.field public final a:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final b:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final c:Ljava/util/concurrent/CopyOnWriteArraySet;

.field public final d:Lo7/u;

.field public final e:Lag/l;

.field public final f:Ljava/util/LinkedHashMap;

.field public final g:Ljava/util/LinkedHashMap;

.field public final h:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final i:Ljava/util/concurrent/atomic/AtomicBoolean;

.field public final j:Lmd/a;

.field public final k:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lld/v$a;",
            ">;"
        }
    .end annotation
.end field

.field public final l:Lag/w;

.field public final m:Lqd/d;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroidx/appcompat/app/m;

    sget-object v1, Lld/m$a;->a:Lld/m$a;

    invoke-direct {v0, v1}, Landroidx/appcompat/app/m;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lld/m;->n:Landroidx/appcompat/app/m;

    return-void
.end method

.method public constructor <init>(Ljava/lang/Iterable;Lff/e;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lld/m;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lld/m;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_1f

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    goto :goto_27

    :cond_1f
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    :goto_27
    if-eqz v0, :cond_bb

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lld/m;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lld/m;->b:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    iput-object v0, p0, Lld/m;->c:Ljava/util/concurrent/CopyOnWriteArraySet;

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lld/m;->f:Ljava/util/LinkedHashMap;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-static {v0}, Lj$/util/DesugarCollections;->synchronizedList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p0, Lld/m;->k:Ljava/util/List;

    new-instance v0, Lqd/d;

    iget-object p2, p2, Lff/e;->a:Ljava/lang/Object;

    check-cast p2, Lkd/s;

    invoke-direct {v0, p2}, Lqd/d;-><init>(Lkd/s;)V

    iput-object v0, p0, Lld/m;->m:Lqd/d;

    new-instance p2, Ljava/util/LinkedHashMap;

    invoke-direct {p2}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p2, p0, Lld/m;->g:Ljava/util/LinkedHashMap;

    new-instance p2, Lld/h;

    invoke-direct {p2, p0}, Lld/h;-><init>(Lld/m;)V

    new-instance v1, Lo7/u;

    invoke-direct {v1, v0, p1, p2}, Lo7/u;-><init>(Lqd/d;Ljava/lang/Iterable;Lld/h;)V

    iput-object v1, p0, Lld/m;->d:Lo7/u;

    new-instance p2, La1/s;

    const/4 v1, 0x1

    invoke-direct {p2, p0, v1}, La1/s;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lag/l;

    invoke-direct {v1, v0, p1, p2}, Lag/l;-><init>(Lqd/d;Ljava/lang/Iterable;La1/s;)V

    iput-object v1, p0, Lld/m;->e:Lag/l;

    iget-object p1, v1, Lag/l;->a:Ljava/lang/Object;

    check-cast p1, Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result p2

    const/4 v0, 0x0

    :goto_89
    if-ge v0, p2, :cond_97

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v1

    add-int/lit8 v0, v0, 0x1

    check-cast v1, Lpd/d;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_89

    :cond_97
    iget-object p1, p0, Lld/m;->m:Lqd/d;

    new-instance p2, Lld/j;

    invoke-direct {p2, p0}, Lld/j;-><init>(Lld/m;)V

    new-instance v0, Lmd/a;

    invoke-direct {v0, p1, p2}, Lmd/a;-><init>(Lqd/d;Lld/j;)V

    iput-object v0, p0, Lld/m;->j:Lmd/a;

    new-instance v1, Lld/k;

    const-string v6, "onReceiveEvent(Lnet/mm2d/upnp/Service;JLjava/util/List;)V"

    const/4 v7, 0x0

    const/4 v2, 0x3

    const-class v4, Lld/m;

    const-string v5, "onReceiveEvent"

    move-object v3, p0

    invoke-direct/range {v1 .. v7}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Object;Ljava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    new-instance p1, Lag/w;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, v3, Lld/m;->l:Lag/w;

    return-void

    :cond_bb
    move-object v3, p0

    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "no valid network interface."

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final a(Lld/v;)V
    .registers 7

    new-instance v0, Lld/n;

    invoke-direct {v0, p1}, Lld/n;-><init>(Lld/v;)V

    iget-object v0, p1, Lld/v;->i:Ljava/lang/String;

    iget-object v1, p0, Lld/m;->j:Lmd/a;

    iget-object v2, v1, Lmd/a;->b:Ljava/util/concurrent/locks/ReentrantLock;

    iget-object v3, v1, Lmd/a;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_10
    invoke-virtual {v3, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lkd/f;
    :try_end_16
    .catchall {:try_start_10 .. :try_end_16} :catchall_67

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    if-eqz v4, :cond_23

    invoke-interface {v4}, Lkd/f;->a()Z

    move-result v2

    const/4 v4, 0x1

    if-ne v2, v4, :cond_23

    return-void

    :cond_23
    iget-object v2, v1, Lmd/a;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_28
    invoke-interface {v3, v0, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v0, v1, Lmd/a;->c:Ljava/util/concurrent/locks/Condition;

    invoke-interface {v0}, Ljava/util/concurrent/locks/Condition;->signalAll()V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_32
    .catchall {:try_start_28 .. :try_end_32} :catchall_62

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {p1, v0}, Lld/m$b;->a(Lkd/f;Ljava/util/LinkedHashSet;)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_41
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_53

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    iget-object v2, p0, Lld/m;->f:Ljava/util/LinkedHashMap;

    invoke-interface {v2, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_41

    :cond_53
    iget-object v0, p0, Lld/m;->m:Lqd/d;

    iget-object v0, v0, Lqd/d;->a:Ljava/lang/Object;

    check-cast v0, Lag/l;

    new-instance v1, Lld/o;

    invoke-direct {v1, p0, p1}, Lld/o;-><init>(Lld/m;Lld/v;)V

    invoke-virtual {v0, v1}, Lag/l;->b(Lpc/a;)Z

    return-void

    :catchall_62
    move-exception p1

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1

    :catchall_67
    move-exception p1

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
.end method

.method public final b()V
    .registers 3

    iget-object v0, p0, Lld/m;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_a

    return-void

    :cond_a
    iget-object v0, p0, Lld/m;->j:Lmd/a;

    iget-object v1, v0, Lmd/a;->a:Lqd/e;

    invoke-virtual {v1, v0}, Lqd/e;->c(Ljava/lang/Runnable;)V

    iget-object v0, p0, Lld/m;->l:Lag/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    return-void
.end method

.method public final c(Lkd/f;)V
    .registers 7

    new-instance v0, Lld/m$c;

    invoke-direct {v0, p1}, Lld/m$c;-><init>(Lkd/f;)V

    iget-object v0, p0, Lld/m;->j:Lmd/a;

    monitor-enter v0

    :try_start_8
    invoke-interface {p1}, Lkd/f;->l()Ljava/util/ArrayList;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_11
    if-ge v3, v2, :cond_23

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lkd/p;

    iget-object v4, p0, Lld/m;->l:Lag/w;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_11

    :catchall_21
    move-exception p1

    goto :goto_6c

    :cond_23
    new-instance v1, Ljava/util/LinkedHashSet;

    invoke-direct {v1}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-static {p1, v1}, Lld/m$b;->a(Lkd/f;Ljava/util/LinkedHashSet;)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2f
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_41

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    iget-object v3, p0, Lld/m;->f:Ljava/util/LinkedHashMap;

    invoke-interface {v3, v2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2f

    :cond_41
    iget-object v1, p0, Lld/m;->j:Lmd/a;

    iget-object v2, v1, Lmd/a;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V
    :try_end_48
    .catchall {:try_start_8 .. :try_end_48} :catchall_21

    :try_start_48
    iget-object v1, v1, Lmd/a;->d:Ljava/util/LinkedHashMap;

    invoke-interface {p1}, Lkd/f;->i()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkd/f;
    :try_end_54
    .catchall {:try_start_48 .. :try_end_54} :catchall_67

    :try_start_54
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V
    :try_end_57
    .catchall {:try_start_54 .. :try_end_57} :catchall_21

    monitor-exit v0

    iget-object v0, p0, Lld/m;->m:Lqd/d;

    iget-object v0, v0, Lqd/d;->a:Ljava/lang/Object;

    check-cast v0, Lag/l;

    new-instance v1, Lld/m$d;

    invoke-direct {v1, p0, p1}, Lld/m$d;-><init>(Lld/m;Lkd/f;)V

    invoke-virtual {v0, v1}, Lag/l;->b(Lpc/a;)Z

    return-void

    :catchall_67
    move-exception p1

    :try_start_68
    invoke-virtual {v2}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw p1
    :try_end_6c
    .catchall {:try_start_68 .. :try_end_6c} :catchall_21

    :goto_6c
    monitor-exit v0

    throw p1
.end method

.method public final d(Lkd/q;Lkd/q;)Z
    .registers 5

    invoke-interface {p2}, Lkd/q;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object p2

    sget-object v0, Lkd/o;->a:Lkd/o$b;

    sget-object v1, Lkd/o;->d:Lkd/o$a;

    if-ne v1, v0, :cond_d

    instance-of p1, p2, Ljava/net/Inet4Address;

    return p1

    :cond_d
    sget-object v0, Lkd/o;->b:Lkd/o$c;

    if-ne v1, v0, :cond_14

    instance-of p1, p2, Ljava/net/Inet6Address;

    return p1

    :cond_14
    invoke-interface {p1}, Lkd/q;->getLocalAddress()Ljava/net/InetAddress;

    move-result-object p1

    instance-of v0, p1, Ljava/net/Inet4Address;

    if-eqz v0, :cond_28

    check-cast p1, Ljava/net/Inet4Address;

    invoke-virtual {p1}, Ljava/net/Inet4Address;->isLinkLocalAddress()Z

    move-result p1

    if-eqz p1, :cond_25

    goto :goto_35

    :cond_25
    instance-of p1, p2, Ljava/net/Inet4Address;

    return p1

    :cond_28
    instance-of p1, p2, Ljava/net/Inet6Address;

    if-eqz p1, :cond_2d

    goto :goto_35

    :cond_2d
    if-eqz p2, :cond_37

    invoke-virtual {p2}, Ljava/net/InetAddress;->isLinkLocalAddress()Z

    move-result p1

    if-nez p1, :cond_37

    :goto_35
    const/4 p1, 0x1

    return p1

    :cond_37
    const/4 p1, 0x0

    return p1
.end method

.method public final e(Lkd/q;)V
    .registers 6

    invoke-interface {p1}, Lkd/q;->g()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1}, Lkd/q;->d()Ljava/lang/String;

    move-result-object v1

    const-string v2, "ssdp:byebye"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    iget-object v2, p0, Lld/m;->g:Ljava/util/LinkedHashMap;

    if-eqz v1, :cond_16

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_16
    invoke-virtual {v2, v0}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lld/v$a;

    if-eqz v1, :cond_2a

    iget-object v0, v1, Lld/v$a;->n:Lkd/q;

    invoke-virtual {p0, v0, p1}, Lld/m;->d(Lkd/q;Lkd/q;)Z

    move-result v0

    if-eqz v0, :cond_46

    invoke-virtual {v1, p1}, Lld/v$a;->c(Lkd/q;)V

    return-void

    :cond_2a
    new-instance v1, Lld/v$a;

    invoke-direct {v1, p0, p1}, Lld/v$a;-><init>(Lld/m;Lkd/q;)V

    invoke-interface {v2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object p1, p0, Lld/m;->m:Lqd/d;

    iget-object p1, p1, Lqd/d;->b:Ljava/lang/Object;

    check-cast p1, Lag/l;

    new-instance v3, Lld/p;

    invoke-direct {v3, p0, v1}, Lld/p;-><init>(Lld/m;Lld/v$a;)V

    invoke-virtual {p1, v3}, Lag/l;->b(Lpc/a;)Z

    move-result p1

    if-nez p1, :cond_46

    invoke-interface {v2, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_46
    return-void
.end method

.method public final f(Lkd/q;)V
    .registers 6

    iget-object v0, p0, Lld/m;->j:Lmd/a;

    monitor-enter v0

    :try_start_3
    invoke-interface {p1}, Lkd/q;->g()Ljava/lang/String;

    move-result-object v1

    iget-object v2, p0, Lld/m;->f:Ljava/util/LinkedHashMap;

    invoke-virtual {v2, v1}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkd/f;

    if-nez v1, :cond_18

    invoke-virtual {p0, p1}, Lld/m;->e(Lkd/q;)V
    :try_end_14
    .catchall {:try_start_3 .. :try_end_14} :catchall_16

    monitor-exit v0

    return-void

    :catchall_16
    move-exception p1

    goto :goto_44

    :cond_18
    :try_start_18
    invoke-interface {p1}, Lkd/q;->d()Ljava/lang/String;

    move-result-object v2

    const-string v3, "ssdp:byebye"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_33

    invoke-interface {v1}, Lkd/f;->a()Z

    move-result p1

    const/4 v2, 0x1

    if-ne p1, v2, :cond_2c

    goto :goto_2d

    :cond_2c
    const/4 v2, 0x0

    :goto_2d
    if-nez v2, :cond_40

    invoke-virtual {p0, v1}, Lld/m;->c(Lkd/f;)V

    goto :goto_40

    :cond_33
    invoke-interface {v1}, Lkd/f;->k()Lkd/q;

    move-result-object v2

    invoke-virtual {p0, v2, p1}, Lld/m;->d(Lkd/q;Lkd/q;)Z

    move-result v2

    if-eqz v2, :cond_40

    invoke-interface {v1, p1}, Lkd/f;->d(Lkd/q;)V

    :cond_40
    :goto_40
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_42
    .catchall {:try_start_18 .. :try_end_42} :catchall_16

    monitor-exit v0

    return-void

    :goto_44
    monitor-exit v0

    throw p1
.end method

.method public final g()V
    .registers 8

    iget-object v0, p0, Lld/m;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_b

    invoke-virtual {p0}, Lld/m;->b()V

    :cond_b
    iget-object v0, p0, Lld/m;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-eqz v0, :cond_15

    goto :goto_6a

    :cond_15
    iget-object v0, p0, Lld/m;->l:Lag/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lld/m;->d:Lo7/u;

    iget-object v0, v0, Lo7/u;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_26
    const-string v4, "receiver must be set"

    if-ge v3, v1, :cond_44

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    check-cast v5, Lpd/j;

    iget-object v5, v5, Lpd/j;->c:Lpd/q;

    iget-object v6, v5, Lpd/q;->c:Lkotlin/jvm/internal/m;

    if-eqz v6, :cond_3e

    iget-object v4, v5, Lpd/q;->d:Lqd/e;

    invoke-virtual {v4, v5}, Lqd/e;->c(Ljava/lang/Runnable;)V

    goto :goto_26

    :cond_3e
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_44
    iget-object v0, p0, Lld/m;->e:Lag/l;

    iget-object v0, v0, Lag/l;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_4e
    if-ge v2, v1, :cond_6a

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v2, v2, 0x1

    check-cast v3, Lpd/d;

    iget-object v3, v3, Lpd/d;->c:Lpd/q;

    iget-object v5, v3, Lpd/q;->c:Lkotlin/jvm/internal/m;

    if-eqz v5, :cond_64

    iget-object v5, v3, Lpd/q;->d:Lqd/e;

    invoke-virtual {v5, v3}, Lqd/e;->c(Ljava/lang/Runnable;)V

    goto :goto_4e

    :cond_64
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0, v4}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_6a
    :goto_6a
    return-void
.end method

.method public final h()V
    .registers 7

    iget-object v0, p0, Lld/m;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_a

    return-void

    :cond_a
    iget-object v0, p0, Lld/m;->l:Lag/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lld/m;->d:Lo7/u;

    iget-object v0, v0, Lo7/u;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_1a
    if-ge v3, v2, :cond_31

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Lpd/j;

    iget-object v4, v4, Lpd/j;->c:Lpd/q;

    iget-object v5, v4, Lpd/q;->d:Lqd/e;

    invoke-virtual {v5}, Lqd/e;->d()V

    iget-object v4, v4, Lpd/q;->b:Ljava/net/MulticastSocket;

    invoke-static {v4}, La4/c;->f(Ljava/net/MulticastSocket;)V

    goto :goto_1a

    :cond_31
    iget-object v0, p0, Lld/m;->e:Lag/l;

    iget-object v0, v0, Lag/l;->a:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_3b
    if-ge v1, v2, :cond_52

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v1, v1, 0x1

    check-cast v3, Lpd/d;

    iget-object v3, v3, Lpd/d;->c:Lpd/q;

    iget-object v4, v3, Lpd/q;->d:Lqd/e;

    invoke-virtual {v4}, Lqd/e;->d()V

    iget-object v3, v3, Lpd/q;->b:Ljava/net/MulticastSocket;

    invoke-static {v3}, La4/c;->f(Ljava/net/MulticastSocket;)V

    goto :goto_3b

    :cond_52
    iget-object v0, p0, Lld/m;->j:Lmd/a;

    iget-object v1, v0, Lmd/a;->b:Ljava/util/concurrent/locks/ReentrantLock;

    iget-object v2, v0, Lmd/a;->d:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_5b
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v3

    check-cast v3, Ljava/lang/Iterable;

    invoke-static {v3}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v3
    :try_end_65
    .catchall {:try_start_5b .. :try_end_65} :catchall_91

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    check-cast v3, Ljava/lang/Iterable;

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_6e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_7e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkd/f;

    invoke-virtual {p0, v3}, Lld/m;->c(Lkd/f;)V

    goto :goto_6e

    :cond_7e
    iget-object v0, v0, Lmd/a;->b:Ljava/util/concurrent/locks/ReentrantLock;

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->lock()V

    :try_start_83
    invoke-virtual {v2}, Ljava/util/LinkedHashMap;->clear()V

    sget-object v1, Lcc/r;->a:Lcc/r;
    :try_end_88
    .catchall {:try_start_83 .. :try_end_88} :catchall_8c

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    return-void

    :catchall_8c
    move-exception v1

    invoke-virtual {v0}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v1

    :catchall_91
    move-exception v0

    invoke-virtual {v1}, Ljava/util/concurrent/locks/ReentrantLock;->unlock()V

    throw v0
.end method

.method public final i()V
    .registers 3

    iget-object v0, p0, Lld/m;->i:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_b

    invoke-virtual {p0}, Lld/m;->h()V

    :cond_b
    iget-object v0, p0, Lld/m;->h:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->getAndSet(Z)Z

    move-result v0

    if-nez v0, :cond_15

    return-void

    :cond_15
    iget-object v0, p0, Lld/m;->m:Lqd/d;

    iget-object v1, v0, Lqd/d;->a:Ljava/lang/Object;

    check-cast v1, Lag/l;

    invoke-virtual {v1}, Lag/l;->terminate()V

    iget-object v1, v0, Lqd/d;->b:Ljava/lang/Object;

    check-cast v1, Lag/l;

    invoke-virtual {v1}, Lag/l;->terminate()V

    iget-object v1, v0, Lqd/d;->c:Ljava/lang/Object;

    check-cast v1, Lag/l;

    invoke-virtual {v1}, Lag/l;->terminate()V

    iget-object v0, v0, Lqd/d;->d:Ljava/lang/Object;

    check-cast v0, Lag/l;

    invoke-virtual {v0}, Lag/l;->terminate()V

    iget-object v0, p0, Lld/m;->l:Lag/w;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v0, p0, Lld/m;->j:Lmd/a;

    iget-object v0, v0, Lmd/a;->a:Lqd/e;

    invoke-virtual {v0}, Lqd/e;->d()V

    return-void
.end method

###### Class ld.m.a (ld.m$a)
.class public final Lld/m$a;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/l;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/l<",
        "Ljava/util/List<",
        "+",
        "Lkd/m;",
        ">;",
        "Ljava/util/List<",
        "+",
        "Lkd/m;",
        ">;>;"
    }
.end annotation


# static fields
.field public static final a:Lld/m$a;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lld/m$a;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lld/m$a;->a:Lld/m$a;

    return-void
.end method


# virtual methods
.method public final bridge synthetic invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 2

    check-cast p1, Ljava/util/List;

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

###### Class ld.m.b (ld.m$b)
.class public final Lld/m$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# direct methods
.method public static a(Lkd/f;Ljava/util/LinkedHashSet;)V
    .registers 6

    invoke-interface {p0}, Lkd/f;->i()Ljava/lang/String;

    move-result-object v0

    invoke-interface {p1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-interface {p0}, Lkd/f;->h()Ljava/util/ArrayList;

    move-result-object p0

    invoke-virtual {p0}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_10
    if-ge v1, v0, :cond_20

    invoke-virtual {p0, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lkd/f;

    sget-object v3, Lld/m;->n:Landroidx/appcompat/app/m;

    invoke-static {v2, p1}, Lld/m$b;->a(Lkd/f;Ljava/util/LinkedHashSet;)V

    goto :goto_10

    :cond_20
    return-void
.end method

###### Class ld.m.c (ld.m$c)
.class public final Lld/m$c;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lkd/f;


# direct methods
.method public constructor <init>(Lkd/f;)V
    .registers 2

    iput-object p1, p0, Lld/m$c;->a:Lkd/f;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "lostDevice:["

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lld/m$c;->a:Lkd/f;

    invoke-interface {v1}, Lkd/f;->j()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "]("

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Lkd/f;->f()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x29

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class ld.m.d (ld.m$d)
.class public final Lld/m$d;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/m;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Lld/m;

.field public final synthetic b:Lkd/f;


# direct methods
.method public constructor <init>(Lld/m;Lkd/f;)V
    .registers 3

    iput-object p1, p0, Lld/m$d;->a:Lld/m;

    iput-object p2, p0, Lld/m$d;->b:Lkd/f;

    const/4 p1, 0x0

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    iget-object v0, p0, Lld/m$d;->a:Lld/m;

    iget-object v0, v0, Lld/m;->a:Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-virtual {v0}, Ljava/util/concurrent/CopyOnWriteArraySet;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_8
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkd/c;

    invoke-interface {v1}, Lkd/c;->b()V

    goto :goto_8

    :cond_18
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
