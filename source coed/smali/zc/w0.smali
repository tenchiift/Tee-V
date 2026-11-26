###### Class zc.w0 (zc.w0)
.class public abstract Lzc/w0;
.super Lzc/y;


# instance fields
.field public a:J

.field public b:Z

.field public c:Ldc/i;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ldc/i<",
            "Lzc/p0<",
            "*>;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lzc/y;-><init>()V

    return-void
.end method


# virtual methods
.method public final S(I)Lzc/y;
    .registers 2

    const/4 p1, 0x1

    invoke-static {p1}, Landroidx/appcompat/widget/i;->f(I)V

    return-object p0
.end method

.method public final T(Z)V
    .registers 6

    iget-wide v0, p0, Lzc/w0;->a:J

    if-eqz p1, :cond_a

    const-wide v2, 0x100000000L

    goto :goto_c

    :cond_a
    const-wide/16 v2, 0x1

    :goto_c
    sub-long/2addr v0, v2

    iput-wide v0, p0, Lzc/w0;->a:J

    const-wide/16 v2, 0x0

    cmp-long p1, v0, v2

    if-lez p1, :cond_16

    goto :goto_1d

    :cond_16
    iget-boolean p1, p0, Lzc/w0;->b:Z

    if-eqz p1, :cond_1d

    invoke-virtual {p0}, Lzc/w0;->shutdown()V

    :cond_1d
    :goto_1d
    return-void
.end method

.method public final U(Lzc/p0;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lzc/p0<",
            "*>;)V"
        }
    .end annotation

    iget-object v0, p0, Lzc/w0;->c:Ldc/i;

    if-nez v0, :cond_b

    new-instance v0, Ldc/i;

    invoke-direct {v0}, Ldc/i;-><init>()V

    iput-object v0, p0, Lzc/w0;->c:Ldc/i;

    :cond_b
    invoke-virtual {v0, p1}, Ldc/i;->addLast(Ljava/lang/Object;)V

    return-void
.end method

.method public final V(Z)V
    .registers 6

    iget-wide v0, p0, Lzc/w0;->a:J

    if-eqz p1, :cond_a

    const-wide v2, 0x100000000L

    goto :goto_c

    :cond_a
    const-wide/16 v2, 0x1

    :goto_c
    add-long/2addr v2, v0

    iput-wide v2, p0, Lzc/w0;->a:J

    if-nez p1, :cond_14

    const/4 p1, 0x1

    iput-boolean p1, p0, Lzc/w0;->b:Z

    :cond_14
    return-void
.end method

.method public W()J
    .registers 3

    invoke-virtual {p0}, Lzc/w0;->X()Z

    move-result v0

    if-nez v0, :cond_c

    const-wide v0, 0x7fffffffffffffffL

    return-wide v0

    :cond_c
    const-wide/16 v0, 0x0

    return-wide v0
.end method

.method public final X()Z
    .registers 4

    iget-object v0, p0, Lzc/w0;->c:Ldc/i;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    return v1

    :cond_6
    invoke-virtual {v0}, Ldc/i;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_e

    const/4 v0, 0x0

    goto :goto_12

    :cond_e
    invoke-virtual {v0}, Ldc/i;->removeFirst()Ljava/lang/Object;

    move-result-object v0

    :goto_12
    check-cast v0, Lzc/p0;

    if-nez v0, :cond_17

    return v1

    :cond_17
    invoke-virtual {v0}, Lzc/p0;->run()V

    const/4 v0, 0x1

    return v0
.end method

.method public shutdown()V
    .registers 1

    return-void
.end method
