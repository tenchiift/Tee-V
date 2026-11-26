###### Class sc.c (sc.c)
.class public final Lsc/c;
.super Ljava/util/Random;


# instance fields
.field public final a:Lsc/d;

.field public b:Z


# direct methods
.method public constructor <init>(Lsc/d;)V
    .registers 2

    invoke-direct {p0}, Ljava/util/Random;-><init>()V

    iput-object p1, p0, Lsc/c;->a:Lsc/d;

    return-void
.end method


# virtual methods
.method public final next(I)I
    .registers 3

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0, p1}, Lsc/d;->a(I)I

    move-result p1

    return p1
.end method

.method public final nextBoolean()Z
    .registers 2

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0}, Lsc/d;->k()Z

    move-result v0

    return v0
.end method

.method public final nextBytes([B)V
    .registers 3

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0, p1}, Lsc/d;->l([B)V

    return-void
.end method

.method public final nextDouble()D
    .registers 3

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0}, Lsc/d;->p()D

    move-result-wide v0

    return-wide v0
.end method

.method public final nextFloat()F
    .registers 2

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0}, Lsc/d;->q()F

    move-result v0

    return v0
.end method

.method public final nextInt()I
    .registers 2

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0}, Lsc/d;->r()I

    move-result v0

    return v0
.end method

.method public final nextInt(I)I
    .registers 3

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0, p1}, Lsc/d;->s(I)I

    move-result p1

    return p1
.end method

.method public final nextLong()J
    .registers 3

    iget-object v0, p0, Lsc/c;->a:Lsc/d;

    invoke-virtual {v0}, Lsc/d;->u()J

    move-result-wide v0

    return-wide v0
.end method

.method public final setSeed(J)V
    .registers 3

    iget-boolean p1, p0, Lsc/c;->b:Z

    if-nez p1, :cond_8

    const/4 p1, 0x1

    iput-boolean p1, p0, Lsc/c;->b:Z

    return-void

    :cond_8
    new-instance p1, Ljava/lang/UnsupportedOperationException;

    const-string p2, "Setting seed is not supported."

    invoke-direct {p1, p2}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
