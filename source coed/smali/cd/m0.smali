###### Class cd.m0 (cd.m0)
.class public final Lcd/m0;
.super Ljava/lang/Object;


# static fields
.field public static final a:Led/z;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Led/z;

    const-string v1, "NO_VALUE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Led/z;-><init>(Ljava/lang/Object;I)V

    sput-object v0, Lcd/m0;->a:Led/z;

    return-void
.end method

.method public static final a(IILbd/a;)Lcd/k0;
    .registers 4

    if-ltz p0, :cond_41

    if-ltz p1, :cond_31

    if-gtz p0, :cond_25

    if-gtz p1, :cond_25

    sget-object v0, Lbd/a;->a:Lbd/a;

    if-ne p2, v0, :cond_d

    goto :goto_25

    :cond_d
    new-instance p0, Ljava/lang/StringBuilder;

    const-string p1, "replay or extraBufferCapacity must be positive with non-default onBufferOverflow strategy "

    invoke-direct {p0, p1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_25
    :goto_25
    add-int/2addr p1, p0

    if-gez p1, :cond_2b

    const p1, 0x7fffffff

    :cond_2b
    new-instance v0, Lcd/k0;

    invoke-direct {v0, p0, p1, p2}, Lcd/k0;-><init>(IILbd/a;)V

    return-object v0

    :cond_31
    const-string p0, "extraBufferCapacity cannot be negative, but was "

    invoke-static {p1, p0}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_41
    const-string p1, "replay cannot be negative, but was "

    invoke-static {p0, p1}, Landroidx/appcompat/view/menu/r;->f(ILjava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/IllegalArgumentException;

    invoke-virtual {p0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public static synthetic b(I)Lcd/k0;
    .registers 3

    and-int/lit8 v0, p0, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_9

    :cond_7
    const/16 v0, 0x64

    :goto_9
    and-int/lit8 p0, p0, 0x2

    if-eqz p0, :cond_e

    goto :goto_10

    :cond_e
    const/16 v1, 0x40

    :goto_10
    sget-object p0, Lbd/a;->a:Lbd/a;

    invoke-static {v0, v1, p0}, Lcd/m0;->a(IILbd/a;)Lcd/k0;

    move-result-object p0

    return-object p0
.end method

.method public static final c([Ljava/lang/Object;J)Ljava/lang/Object;
    .registers 3

    long-to-int p2, p1

    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    and-int/2addr p1, p2

    aget-object p0, p0, p1

    return-object p0
.end method

.method public static final d([Ljava/lang/Object;JLjava/lang/Object;)V
    .registers 4

    long-to-int p2, p1

    array-length p1, p0

    add-int/lit8 p1, p1, -0x1

    and-int/2addr p1, p2

    aput-object p3, p0, p1

    return-void
.end method
