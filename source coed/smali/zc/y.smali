###### Class zc.y (zc.y)
.class public abstract Lzc/y;
.super Lgc/a;

# interfaces
.implements Lgc/e;


# direct methods
.method public constructor <init>()V
    .registers 2

    sget-object v0, Lgc/e$a;->a:Lgc/e$a;

    invoke-direct {p0, v0}, Lgc/a;-><init>(Lgc/f$c;)V

    return-void
.end method


# virtual methods
.method public final L(Lgc/d;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "*>;)V"
        }
    .end annotation

    check-cast p1, Led/h;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Led/h;->h:Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;

    :cond_7
    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    sget-object v2, Led/i;->b:Led/z;

    if-eq v1, v2, :cond_7

    invoke-virtual {v0, p1}, Ljava/util/concurrent/atomic/AtomicReferenceFieldUpdater;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    instance-of v0, p1, Lzc/i;

    if-eqz v0, :cond_1a

    check-cast p1, Lzc/i;

    goto :goto_1b

    :cond_1a
    const/4 p1, 0x0

    :goto_1b
    if-eqz p1, :cond_20

    invoke-virtual {p1}, Lzc/i;->n()V

    :cond_20
    return-void
.end method

.method public abstract P(Lgc/f;Ljava/lang/Runnable;)V
.end method

.method public Q(Lgc/f;Ljava/lang/Runnable;)V
    .registers 3

    invoke-virtual {p0, p1, p2}, Lzc/y;->P(Lgc/f;Ljava/lang/Runnable;)V

    return-void
.end method

.method public R()Z
    .registers 2

    instance-of v0, p0, Lzc/h2;

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public S(I)Lzc/y;
    .registers 3

    invoke-static {p1}, Landroidx/appcompat/widget/i;->f(I)V

    new-instance v0, Led/k;

    invoke-direct {v0, p0, p1}, Led/k;-><init>(Lzc/y;I)V

    return-object v0
.end method

.method public final d(Lic/c;)Led/h;
    .registers 3

    new-instance v0, Led/h;

    invoke-direct {v0, p0, p1}, Led/h;-><init>(Lzc/y;Lic/c;)V

    return-object v0
.end method

.method public final get(Lgc/f$c;)Lgc/f$b;
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lgc/f$b;",
            ">(",
            "Lgc/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    instance-of v0, p1, Lgc/b;

    const/4 v1, 0x0

    if-eqz v0, :cond_12

    check-cast p1, Lgc/b;

    invoke-interface {p0}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v0

    if-eq v0, p1, :cond_10

    if-eqz v0, :cond_10

    return-object v1

    :cond_10
    const/4 p1, 0x0

    throw p1

    :cond_12
    sget-object v0, Lgc/e$a;->a:Lgc/e$a;

    if-ne v0, p1, :cond_17

    return-object p0

    :cond_17
    return-object v1
.end method

.method public final minusKey(Lgc/f$c;)Lgc/f;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$c<",
            "*>;)",
            "Lgc/f;"
        }
    .end annotation

    instance-of v0, p1, Lgc/b;

    if-eqz v0, :cond_11

    check-cast p1, Lgc/b;

    invoke-interface {p0}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v0

    if-eq v0, p1, :cond_f

    if-eqz v0, :cond_f

    return-object p0

    :cond_f
    const/4 p1, 0x0

    throw p1

    :cond_11
    sget-object v0, Lgc/e$a;->a:Lgc/e$a;

    if-ne v0, p1, :cond_18

    sget-object p1, Lgc/g;->a:Lgc/g;

    return-object p1

    :cond_18
    return-object p0
.end method

.method public toString()Ljava/lang/String;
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

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
