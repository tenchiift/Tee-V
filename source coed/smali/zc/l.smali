###### Class zc.l (zc.l)
.class public final Lzc/l;
.super Lzc/l1;


# instance fields
.field public final e:Lzc/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lzc/i<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lzc/i;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzc/i<",
            "*>;)V"
        }
    .end annotation

    invoke-direct {p0}, Lzc/l1;-><init>()V

    iput-object p1, p0, Lzc/l;->e:Lzc/i;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Throwable;)V
    .registers 9

    iget-object p1, p0, Lzc/o1;->d:Lzc/p1;

    const/4 v0, 0x0

    if-eqz p1, :cond_6

    goto :goto_7

    :cond_6
    move-object p1, v0

    :goto_7
    iget-object v1, p0, Lzc/l;->e:Lzc/i;

    invoke-virtual {v1, p1}, Lzc/i;->q(Lzc/p1;)Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v1}, Lzc/i;->w()Z

    move-result v2

    if-nez v2, :cond_14

    goto :goto_42

    :cond_14
    iget-object v2, v1, Lzc/i;->d:Lgc/d;

    check-cast v2, Led/h;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Led/h;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :goto_1d
    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    sget-object v5, Led/i;->b:Led/z;

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_37

    :cond_29
    invoke-virtual {v3, v2, v5, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_30

    goto :goto_4e

    :cond_30
    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v5, :cond_29

    goto :goto_1d

    :cond_37
    instance-of v5, v4, Ljava/lang/Throwable;

    if-eqz v5, :cond_3c

    goto :goto_4e

    :cond_3c
    invoke-virtual {v3, v2, v4, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_4f

    :goto_42
    invoke-virtual {v1, p1}, Lzc/i;->m(Ljava/lang/Throwable;)Z

    invoke-virtual {v1}, Lzc/i;->w()Z

    move-result p1

    if-nez p1, :cond_4e

    invoke-virtual {v1}, Lzc/i;->n()V

    :cond_4e
    :goto_4e
    return-void

    :cond_4f
    invoke-virtual {v3, v2}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-eq v5, v4, :cond_3c

    goto :goto_1d
.end method
