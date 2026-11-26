###### Class q2.c (q2.c)
.class public abstract Lq2/c;
.super Ljava/lang/Object;

# interfaces
.implements Lp2/a;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lp2/a<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation
.end field

.field public final c:Lr2/d;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lr2/d<",
            "TT;>;"
        }
    .end annotation
.end field

.field public d:Lq2/c$a;


# direct methods
.method public constructor <init>(Lr2/d;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lr2/d<",
            "TT;>;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lq2/c;->a:Ljava/util/ArrayList;

    iput-object p1, p0, Lq2/c;->c:Lr2/d;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)V"
        }
    .end annotation

    iput-object p1, p0, Lq2/c;->b:Ljava/lang/Object;

    iget-object v0, p0, Lq2/c;->d:Lq2/c$a;

    invoke-virtual {p0, v0, p1}, Lq2/c;->e(Lq2/c$a;Ljava/lang/Object;)V

    return-void
.end method

.method public abstract b(Lt2/p;)Z
.end method

.method public abstract c(Ljava/lang/Object;)Z
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(TT;)Z"
        }
    .end annotation
.end method

.method public final d(Ljava/lang/Iterable;)V
    .registers 10
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Iterable<",
            "Lt2/p;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lq2/c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->clear()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9
    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_23

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lt2/p;

    invoke-virtual {p0, v0}, Lq2/c;->b(Lt2/p;)Z

    move-result v1

    if-eqz v1, :cond_9

    iget-object v1, p0, Lq2/c;->a:Ljava/util/ArrayList;

    iget-object v0, v0, Lt2/p;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_23
    iget-object p1, p0, Lq2/c;->a:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_31

    iget-object p1, p0, Lq2/c;->c:Lr2/d;

    invoke-virtual {p1, p0}, Lr2/d;->b(Lq2/c;)V

    goto :goto_7b

    :cond_31
    iget-object p1, p0, Lq2/c;->c:Lr2/d;

    iget-object v0, p1, Lr2/d;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_36
    iget-object v1, p1, Lr2/d;->d:Ljava/util/LinkedHashSet;

    invoke-interface {v1, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7a

    iget-object v1, p1, Lr2/d;->d:Ljava/util/LinkedHashSet;

    invoke-interface {v1}, Ljava/util/Set;->size()I

    move-result v1

    const/4 v2, 0x1

    if-ne v1, v2, :cond_75

    invoke-virtual {p1}, Lr2/d;->a()Ljava/lang/Object;

    move-result-object v1

    iput-object v1, p1, Lr2/d;->e:Ljava/lang/Object;

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v1

    sget v3, Lr2/d;->f:I

    const-string v3, "%s: initial state = %s"

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v4

    iget-object v5, p1, Lr2/d;->e:Ljava/lang/Object;

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const/4 v7, 0x0

    aput-object v4, v6, v7

    aput-object v5, v6, v2

    invoke-static {v3, v6}, Ljava/lang/String;->format(Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    new-array v2, v7, [Ljava/lang/Throwable;

    invoke-virtual {v1, v2}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {p1}, Lr2/d;->d()V

    goto :goto_75

    :catchall_73
    move-exception p1

    goto :goto_83

    :cond_75
    :goto_75
    iget-object p1, p1, Lr2/d;->e:Ljava/lang/Object;

    invoke-virtual {p0, p1}, Lq2/c;->a(Ljava/lang/Object;)V

    :cond_7a
    monitor-exit v0
    :try_end_7b
    .catchall {:try_start_36 .. :try_end_7b} :catchall_73

    :goto_7b
    iget-object p1, p0, Lq2/c;->d:Lq2/c$a;

    iget-object v0, p0, Lq2/c;->b:Ljava/lang/Object;

    invoke-virtual {p0, p1, v0}, Lq2/c;->e(Lq2/c$a;Ljava/lang/Object;)V

    return-void

    :goto_83
    :try_start_83
    monitor-exit v0
    :try_end_84
    .catchall {:try_start_83 .. :try_end_84} :catchall_73

    throw p1
.end method

.method public final e(Lq2/c$a;Ljava/lang/Object;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lq2/c$a;",
            "TT;)V"
        }
    .end annotation

    iget-object v0, p0, Lq2/c;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_59

    if-nez p1, :cond_b

    goto :goto_59

    :cond_b
    if-eqz p2, :cond_52

    invoke-virtual {p0, p2}, Lq2/c;->c(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_14

    goto :goto_52

    :cond_14
    iget-object p2, p0, Lq2/c;->a:Ljava/util/ArrayList;

    check-cast p1, Lp2/d;

    iget-object v0, p1, Lp2/d;->c:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1b
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p2}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x0

    :cond_26
    :goto_26
    if-ge v4, v2, :cond_47

    invoke-virtual {p2, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v4, v4, 0x1

    check-cast v5, Ljava/lang/String;

    invoke-virtual {p1, v5}, Lp2/d;->a(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_26

    invoke-static {}, Lk2/k;->c()Lk2/k;

    move-result-object v6

    sget v7, Lp2/d;->d:I

    new-array v7, v3, [Ljava/lang/Throwable;

    invoke-virtual {v6, v7}, Lk2/k;->a([Ljava/lang/Throwable;)V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_26

    :catchall_45
    move-exception p1

    goto :goto_50

    :cond_47
    iget-object p1, p1, Lp2/d;->a:Lp2/c;

    if-eqz p1, :cond_4e

    invoke-interface {p1, v1}, Lp2/c;->e(Ljava/util/List;)V

    :cond_4e
    monitor-exit v0

    return-void

    :goto_50
    monitor-exit v0
    :try_end_51
    .catchall {:try_start_1b .. :try_end_51} :catchall_45

    throw p1

    :cond_52
    :goto_52
    iget-object p2, p0, Lq2/c;->a:Ljava/util/ArrayList;

    check-cast p1, Lp2/d;

    invoke-virtual {p1, p2}, Lp2/d;->b(Ljava/util/ArrayList;)V

    :cond_59
    :goto_59
    return-void
.end method

###### Class q2.c.a (q2.c$a)
.class public interface abstract Lq2/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation
