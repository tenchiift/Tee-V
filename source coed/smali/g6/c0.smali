###### Class g6.c0 (g6.c0)
.class public interface abstract Lg6/c0;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(I)Lg6/c0$a;
.end method

.method public abstract b(I)I
.end method

.method public abstract c(I)I
.end method

.method public abstract d()I
.end method

.method public abstract e()Lg6/c0$a;
.end method

.method public abstract f()I
.end method

.method public abstract g(I)Lg6/c0$a;
.end method

.method public abstract getLength()I
.end method

###### Class g6.c0.a (g6.c0$a)
.class public final Lg6/c0$a;
.super Ljava/lang/Object;

# interfaces
.implements Lg6/c0;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/Random;

.field public final b:[I

.field public final c:[I


# direct methods
.method public constructor <init>()V
    .registers 2

    new-instance v0, Ljava/util/Random;

    invoke-direct {v0}, Ljava/util/Random;-><init>()V

    invoke-direct {p0, v0}, Lg6/c0$a;-><init>(Ljava/util/Random;)V

    return-void
.end method

.method public constructor <init>(Ljava/util/Random;)V
    .registers 3

    const/4 v0, 0x0

    new-array v0, v0, [I

    invoke-direct {p0, v0, p1}, Lg6/c0$a;-><init>([ILjava/util/Random;)V

    return-void
.end method

.method public constructor <init>([ILjava/util/Random;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lg6/c0$a;->b:[I

    iput-object p2, p0, Lg6/c0$a;->a:Ljava/util/Random;

    array-length p2, p1

    new-array p2, p2, [I

    iput-object p2, p0, Lg6/c0$a;->c:[I

    const/4 p2, 0x0

    :goto_d
    array-length v0, p1

    if-ge p2, v0, :cond_19

    iget-object v0, p0, Lg6/c0$a;->c:[I

    aget v1, p1, p2

    aput p2, v0, v1

    add-int/lit8 p2, p2, 0x1

    goto :goto_d

    :cond_19
    return-void
.end method


# virtual methods
.method public final a(I)Lg6/c0$a;
    .registers 8

    iget-object v0, p0, Lg6/c0$a;->b:[I

    array-length v1, v0

    sub-int/2addr v1, p1

    new-array v1, v1, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_8
    array-length v4, v0

    if-ge v2, v4, :cond_1e

    aget v4, v0, v2

    if-ltz v4, :cond_14

    if-ge v4, p1, :cond_14

    add-int/lit8 v3, v3, 0x1

    goto :goto_1b

    :cond_14
    sub-int v5, v2, v3

    if-ltz v4, :cond_19

    sub-int/2addr v4, p1

    :cond_19
    aput v4, v1, v5

    :goto_1b
    add-int/lit8 v2, v2, 0x1

    goto :goto_8

    :cond_1e
    new-instance p1, Lg6/c0$a;

    new-instance v0, Ljava/util/Random;

    iget-object v2, p0, Lg6/c0$a;->a:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextLong()J

    move-result-wide v2

    invoke-direct {v0, v2, v3}, Ljava/util/Random;-><init>(J)V

    invoke-direct {p1, v1, v0}, Lg6/c0$a;-><init>([ILjava/util/Random;)V

    return-object p1
.end method

.method public final b(I)I
    .registers 3

    iget-object v0, p0, Lg6/c0$a;->c:[I

    aget p1, v0, p1

    const/4 v0, -0x1

    add-int/2addr p1, v0

    if-ltz p1, :cond_d

    iget-object v0, p0, Lg6/c0$a;->b:[I

    aget p1, v0, p1

    return p1

    :cond_d
    return v0
.end method

.method public final c(I)I
    .registers 4

    iget-object v0, p0, Lg6/c0$a;->c:[I

    aget p1, v0, p1

    add-int/lit8 p1, p1, 0x1

    iget-object v0, p0, Lg6/c0$a;->b:[I

    array-length v1, v0

    if-ge p1, v1, :cond_e

    aget p1, v0, p1

    return p1

    :cond_e
    const/4 p1, -0x1

    return p1
.end method

.method public final d()I
    .registers 3

    iget-object v0, p0, Lg6/c0$a;->b:[I

    array-length v1, v0

    if-lez v1, :cond_b

    array-length v1, v0

    add-int/lit8 v1, v1, -0x1

    aget v0, v0, v1

    return v0

    :cond_b
    const/4 v0, -0x1

    return v0
.end method

.method public final e()Lg6/c0$a;
    .registers 5

    new-instance v0, Lg6/c0$a;

    new-instance v1, Ljava/util/Random;

    iget-object v2, p0, Lg6/c0$a;->a:Ljava/util/Random;

    invoke-virtual {v2}, Ljava/util/Random;->nextLong()J

    move-result-wide v2

    invoke-direct {v1, v2, v3}, Ljava/util/Random;-><init>(J)V

    invoke-direct {v0, v1}, Lg6/c0$a;-><init>(Ljava/util/Random;)V

    return-object v0
.end method

.method public final f()I
    .registers 3

    iget-object v0, p0, Lg6/c0$a;->b:[I

    array-length v1, v0

    if-lez v1, :cond_9

    const/4 v1, 0x0

    aget v0, v0, v1

    return v0

    :cond_9
    const/4 v0, -0x1

    return v0
.end method

.method public final g(I)Lg6/c0$a;
    .registers 11

    new-array v0, p1, [I

    new-array v1, p1, [I

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_6
    iget-object v4, p0, Lg6/c0$a;->b:[I

    iget-object v5, p0, Lg6/c0$a;->a:Ljava/util/Random;

    if-ge v3, p1, :cond_23

    array-length v4, v4

    add-int/lit8 v4, v4, 0x1

    invoke-virtual {v5, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v4

    aput v4, v0, v3

    add-int/lit8 v4, v3, 0x1

    invoke-virtual {v5, v4}, Ljava/util/Random;->nextInt(I)I

    move-result v5

    aget v6, v1, v5

    aput v6, v1, v3

    aput v3, v1, v5

    move v3, v4

    goto :goto_6

    :cond_23
    invoke-static {v0}, Ljava/util/Arrays;->sort([I)V

    array-length v3, v4

    add-int/2addr v3, p1

    new-array v3, v3, [I

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_2c
    array-length v8, v4

    add-int/2addr v8, p1

    if-ge v2, v8, :cond_4d

    if-ge v6, p1, :cond_3e

    aget v8, v0, v6

    if-ne v7, v8, :cond_3e

    add-int/lit8 v8, v6, 0x1

    aget v6, v1, v6

    aput v6, v3, v2

    move v6, v8

    goto :goto_4a

    :cond_3e
    add-int/lit8 v8, v7, 0x1

    aget v7, v4, v7

    aput v7, v3, v2

    if-ltz v7, :cond_49

    add-int/2addr v7, p1

    aput v7, v3, v2

    :cond_49
    move v7, v8

    :goto_4a
    add-int/lit8 v2, v2, 0x1

    goto :goto_2c

    :cond_4d
    new-instance p1, Lg6/c0$a;

    new-instance v0, Ljava/util/Random;

    invoke-virtual {v5}, Ljava/util/Random;->nextLong()J

    move-result-wide v1

    invoke-direct {v0, v1, v2}, Ljava/util/Random;-><init>(J)V

    invoke-direct {p1, v3, v0}, Lg6/c0$a;-><init>([ILjava/util/Random;)V

    return-object p1
.end method

.method public final getLength()I
    .registers 2

    iget-object v0, p0, Lg6/c0$a;->b:[I

    array-length v0, v0

    return v0
.end method
