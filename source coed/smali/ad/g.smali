###### Class ad.g (ad.g)
.class public abstract Lad/g;
.super Lzc/y;

# interfaces
.implements Lzc/l0;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lzc/y;-><init>()V

    return-void
.end method


# virtual methods
.method public F(JLzc/f2;Lgc/f;)Lzc/s0;
    .registers 6

    sget-object v0, Lzc/i0;->a:Lzc/l0;

    invoke-interface {v0, p1, p2, p3, p4}, Lzc/l0;->F(JLzc/f2;Lgc/f;)Lzc/s0;

    move-result-object p1

    return-object p1
.end method

.method public S(I)Lzc/y;
    .registers 2

    const/4 p1, 0x1

    invoke-static {p1}, Landroidx/appcompat/widget/i;->f(I)V

    return-object p0
.end method

.method public abstract T()Lad/g;
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    sget-object v0, Lzc/r0;->a:Lgd/c;

    sget-object v0, Led/r;->a:Lad/g;

    if-ne p0, v0, :cond_9

    const-string v0, "Dispatchers.Main"

    goto :goto_17

    :cond_9
    const/4 v1, 0x0

    :try_start_a
    invoke-virtual {v0}, Lad/g;->T()Lad/g;

    move-result-object v0
    :try_end_e
    .catch Ljava/lang/UnsupportedOperationException; {:try_start_a .. :try_end_e} :catch_f

    goto :goto_11

    :catch_f
    nop

    move-object v0, v1

    :goto_11
    if-ne p0, v0, :cond_16

    const-string v0, "Dispatchers.Main.immediate"

    goto :goto_17

    :cond_16
    move-object v0, v1

    :goto_17
    if-nez v0, :cond_39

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

    :cond_39
    return-object v0
.end method
