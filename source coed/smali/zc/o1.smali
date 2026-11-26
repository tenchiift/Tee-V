###### Class zc.o1 (zc.o1)
.class public abstract Lzc/o1;
.super Led/n;

# interfaces
.implements Lzc/f1;
.implements Lzc/s0;
.implements Lzc/d1;


# instance fields
.field public d:Lzc/p1;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Led/n;-><init>()V

    return-void
.end method


# virtual methods
.method public final c()Lzc/s1;
    .registers 2

    const/4 v0, 0x0

    return-object v0
.end method

.method public final d()V
    .registers 6

    iget-object v0, p0, Lzc/o1;->d:Lzc/p1;

    if-eqz v0, :cond_5

    goto :goto_6

    :cond_5
    const/4 v0, 0x0

    :goto_6
    invoke-virtual {v0}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object v1

    instance-of v2, v1, Lzc/o1;

    if-eqz v2, :cond_23

    if-eq v1, p0, :cond_11

    goto :goto_68

    :cond_11
    sget-object v2, Lzc/p1;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    sget-object v3, Lzc/j;->h:Lzc/v0;

    :cond_15
    invoke-virtual {v2, v0, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1c

    goto :goto_68

    :cond_1c
    invoke-virtual {v2, v0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-eq v4, v1, :cond_15

    goto :goto_6

    :cond_23
    instance-of v0, v1, Lzc/d1;

    if-eqz v0, :cond_68

    check-cast v1, Lzc/d1;

    invoke-interface {v1}, Lzc/d1;->c()Lzc/s1;

    move-result-object v0

    if-eqz v0, :cond_68

    :goto_2f
    invoke-virtual {p0}, Led/n;->g()Ljava/lang/Object;

    move-result-object v0

    instance-of v1, v0, Led/u;

    if-eqz v1, :cond_38

    goto :goto_68

    :cond_38
    if-ne v0, p0, :cond_3d

    check-cast v0, Led/n;

    return-void

    :cond_3d
    move-object v1, v0

    check-cast v1, Led/n;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Led/n;->c:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, v1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Led/u;

    if-nez v3, :cond_55

    new-instance v3, Led/u;

    invoke-direct {v3, v1}, Led/u;-><init>(Led/n;)V

    invoke-virtual {v2, v1, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->set(Ljava/lang/Object;Ljava/lang/Object;)V

    :cond_55
    sget-object v2, Led/n;->a:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    invoke-virtual {v2, p0, v0, v3}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->compareAndSet(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_61

    invoke-virtual {v1}, Led/n;->e()Led/n;

    return-void

    :cond_61
    invoke-virtual {v2, p0}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    if-eq v2, v0, :cond_55

    goto :goto_2f

    :cond_68
    :goto_68
    return-void
.end method

.method public final isActive()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x40

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-static {p0}, Lzc/g0;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "[job@"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lzc/o1;->d:Lzc/p1;

    if-eqz v1, :cond_26

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    :goto_27
    invoke-static {v1}, Lzc/g0;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v1, 0x5d

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
