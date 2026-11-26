###### Class sc.a (sc.a)
.class public abstract Lsc/a;
.super Lsc/d;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lsc/d;-><init>()V

    return-void
.end method


# virtual methods
.method public final a(I)I
    .registers 4

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    rsub-int/lit8 v1, p1, 0x20

    ushr-int/2addr v0, v1

    neg-int p1, p1

    shr-int/lit8 p1, p1, 0x1f

    and-int/2addr p1, v0

    return p1
.end method

.method public final k()Z
    .registers 2

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextBoolean()Z

    move-result v0

    return v0
.end method

.method public final l([B)V
    .registers 3

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Random;->nextBytes([B)V

    return-void
.end method

.method public final p()D
    .registers 3

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextDouble()D

    move-result-wide v0

    return-wide v0
.end method

.method public final q()F
    .registers 2

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextFloat()F

    move-result v0

    return v0
.end method

.method public final r()I
    .registers 2

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextInt()I

    move-result v0

    return v0
.end method

.method public final s(I)I
    .registers 3

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0, p1}, Ljava/util/Random;->nextInt(I)I

    move-result p1

    return p1
.end method

.method public final u()J
    .registers 3

    invoke-virtual {p0}, Lsc/a;->x()Ljava/util/Random;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Random;->nextLong()J

    move-result-wide v0

    return-wide v0
.end method

.method public abstract x()Ljava/util/Random;
.end method
