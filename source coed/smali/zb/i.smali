###### Class zb.i (zb.i)
.class public final Lzb/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:[I

.field public static final b:[I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    const/16 v0, 0x100

    new-array v1, v0, [I

    sput-object v1, Lzb/i;->a:[I

    new-array v1, v0, [I

    sput-object v1, Lzb/i;->b:[I

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_c
    const/16 v3, 0x8

    if-ge v2, v3, :cond_19

    sget-object v3, Lzb/i;->a:[I

    const/4 v4, 0x1

    shl-int/2addr v4, v2

    aput v4, v3, v2

    add-int/lit8 v2, v2, 0x1

    goto :goto_c

    :cond_19
    :goto_19
    if-ge v3, v0, :cond_35

    sget-object v2, Lzb/i;->a:[I

    add-int/lit8 v4, v3, -0x4

    aget v4, v2, v4

    add-int/lit8 v5, v3, -0x5

    aget v5, v2, v5

    xor-int/2addr v4, v5

    add-int/lit8 v5, v3, -0x6

    aget v5, v2, v5

    xor-int/2addr v4, v5

    add-int/lit8 v5, v3, -0x8

    aget v5, v2, v5

    xor-int/2addr v4, v5

    aput v4, v2, v3

    add-int/lit8 v3, v3, 0x1

    goto :goto_19

    :cond_35
    :goto_35
    const/16 v0, 0xff

    if-ge v1, v0, :cond_44

    sget-object v0, Lzb/i;->b:[I

    sget-object v2, Lzb/i;->a:[I

    aget v2, v2, v1

    aput v1, v0, v2

    add-int/lit8 v1, v1, 0x1

    goto :goto_35

    :cond_44
    return-void
.end method

.method public static a(I)I
    .registers 2

    :goto_0
    if-gez p0, :cond_5

    add-int/lit16 p0, p0, 0xff

    goto :goto_0

    :cond_5
    :goto_5
    const/16 v0, 0x100

    if-lt p0, v0, :cond_c

    add-int/lit16 p0, p0, -0xff

    goto :goto_5

    :cond_c
    sget-object v0, Lzb/i;->a:[I

    aget p0, v0, p0

    return p0
.end method
