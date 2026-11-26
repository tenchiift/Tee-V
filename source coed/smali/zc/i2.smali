###### Class zc.i2 (zc.i2)
.class public final Lzc/i2;
.super Led/w;


# instance fields
.field public final e:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Lcc/j<",
            "Lgc/f;",
            "Ljava/lang/Object;",
            ">;>;"
        }
    .end annotation
.end field

.field private volatile threadLocalIsSet:Z


# direct methods
.method public constructor <init>(Lgc/d;Lgc/f;)V
    .registers 5

    sget-object v0, Lzc/j2;->a:Lzc/j2;

    invoke-interface {p2, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v1

    if-nez v1, :cond_d

    invoke-interface {p2, v0}, Lgc/f;->plus(Lgc/f;)Lgc/f;

    move-result-object v0

    goto :goto_e

    :cond_d
    move-object v0, p2

    :goto_e
    invoke-direct {p0, p1, v0}, Led/w;-><init>(Lgc/d;Lgc/f;)V

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    iput-object v0, p0, Lzc/i2;->e:Ljava/lang/ThreadLocal;

    invoke-interface {p1}, Lgc/d;->getContext()Lgc/f;

    move-result-object p1

    sget-object v0, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {p1, v0}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object p1

    instance-of p1, p1, Lzc/y;

    if-nez p1, :cond_31

    const/4 p1, 0x0

    invoke-static {p2, p1}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    invoke-static {p2, p1}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    invoke-virtual {p0, p2, p1}, Lzc/i2;->n0(Lgc/f;Ljava/lang/Object;)V

    :cond_31
    return-void
.end method


# virtual methods
.method public final m0()Z
    .registers 4

    iget-boolean v0, p0, Lzc/i2;->threadLocalIsSet:Z

    const/4 v1, 0x1

    if-eqz v0, :cond_f

    iget-object v0, p0, Lzc/i2;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    if-nez v0, :cond_f

    const/4 v0, 0x1

    goto :goto_10

    :cond_f
    const/4 v0, 0x0

    :goto_10
    iget-object v2, p0, Lzc/i2;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v2}, Ljava/lang/ThreadLocal;->remove()V

    xor-int/2addr v0, v1

    return v0
.end method

.method public final n0(Lgc/f;Ljava/lang/Object;)V
    .registers 5

    const/4 v0, 0x1

    iput-boolean v0, p0, Lzc/i2;->threadLocalIsSet:Z

    iget-object v0, p0, Lzc/i2;->e:Ljava/lang/ThreadLocal;

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, p2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    return-void
.end method

.method public final z(Ljava/lang/Object;)V
    .registers 7

    iget-boolean v0, p0, Lzc/i2;->threadLocalIsSet:Z

    if-eqz v0, :cond_1c

    iget-object v0, p0, Lzc/i2;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcc/j;

    if-eqz v0, :cond_17

    iget-object v1, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lgc/f;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    invoke-static {v1, v0}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    :cond_17
    iget-object v0, p0, Lzc/i2;->e:Ljava/lang/ThreadLocal;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->remove()V

    :cond_1c
    invoke-static {p1}, Lb5/i;->f(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Led/w;->d:Lgc/d;

    invoke-interface {v0}, Lgc/d;->getContext()Lgc/f;

    move-result-object v1

    const/4 v2, 0x0

    invoke-static {v1, v2}, Led/b0;->b(Lgc/f;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    sget-object v4, Led/b0;->a:Led/z;

    if-eq v3, v4, :cond_33

    invoke-static {v0, v1, v3}, Lzc/w;->c(Lgc/d;Lgc/f;Ljava/lang/Object;)Lzc/i2;

    move-result-object v2

    :cond_33
    :try_start_33
    iget-object v0, p0, Led/w;->d:Lgc/d;

    invoke-interface {v0, p1}, Lgc/d;->resumeWith(Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_3a
    .catchall {:try_start_33 .. :try_end_3a} :catchall_48

    if-eqz v2, :cond_44

    invoke-virtual {v2}, Lzc/i2;->m0()Z

    move-result p1

    if-eqz p1, :cond_43

    goto :goto_44

    :cond_43
    return-void

    :cond_44
    :goto_44
    invoke-static {v1, v3}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    return-void

    :catchall_48
    move-exception p1

    if-eqz v2, :cond_51

    invoke-virtual {v2}, Lzc/i2;->m0()Z

    move-result v0

    if-eqz v0, :cond_54

    :cond_51
    invoke-static {v1, v3}, Led/b0;->a(Lgc/f;Ljava/lang/Object;)V

    :cond_54
    throw p1
.end method
