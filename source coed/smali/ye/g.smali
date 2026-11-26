###### Class ye.g (ye.g)
.class public final Lye/g;
.super Ljava/lang/Object;

# interfaces
.implements Lye/f;


# static fields
.field public static final c:[Z

.field public static final d:[I


# instance fields
.field public a:I

.field public b:I


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/16 v0, 0x8

    new-array v1, v0, [Z

    fill-array-data v1, :array_12

    sput-object v1, Lye/g;->c:[Z

    new-array v0, v0, [I

    fill-array-data v0, :array_1a

    sput-object v0, Lye/g;->d:[I

    return-void

    nop

    :array_12
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x0t
        0x1t
        0x0t
        0x0t
        0x0t
    .end array-data

    :array_1a
    .array-data 4
        0x0
        0x1
        0x2
        0x2
        0x3
        0x3
        0x3
        0x3
    .end array-data
.end method


# virtual methods
.method public final a(I[BI)I
    .registers 13

    add-int/lit8 v0, p1, -0x1

    add-int/2addr p3, p1

    add-int/lit8 p3, p3, -0x5

    move v1, p1

    :goto_6
    const/4 v2, 0x0

    const/4 v3, 0x1

    if-gt v1, p3, :cond_88

    aget-byte v4, p2, v1

    and-int/lit16 v4, v4, 0xfe

    const/16 v5, 0xe8

    if-eq v4, v5, :cond_14

    goto/16 :goto_7f

    :cond_14
    sub-int v0, v1, v0

    and-int/lit8 v4, v0, -0x4

    const/16 v5, 0xff

    sget-object v6, Lye/g;->d:[I

    if-eqz v4, :cond_21

    iput v2, p0, Lye/g;->b:I

    goto :goto_45

    :cond_21
    iget v2, p0, Lye/g;->b:I

    add-int/lit8 v0, v0, -0x1

    shl-int v0, v2, v0

    and-int/lit8 v0, v0, 0x7

    iput v0, p0, Lye/g;->b:I

    if-eqz v0, :cond_45

    sget-object v2, Lye/g;->c:[Z

    aget-boolean v2, v2, v0

    if-eqz v2, :cond_3f

    add-int/lit8 v2, v1, 0x4

    aget v4, v6, v0

    sub-int/2addr v2, v4

    aget-byte v2, p2, v2

    and-int/2addr v2, v5

    if-eqz v2, :cond_3f

    if-ne v2, v5, :cond_45

    :cond_3f
    shl-int/lit8 v0, v0, 0x1

    or-int/2addr v0, v3

    iput v0, p0, Lye/g;->b:I

    goto :goto_55

    :cond_45
    :goto_45
    add-int/lit8 v4, v1, 0x4

    aget-byte v0, p2, v4

    and-int/2addr v0, v5

    if-eqz v0, :cond_57

    if-ne v0, v5, :cond_4f

    goto :goto_57

    :cond_4f
    iget v0, p0, Lye/g;->b:I

    shl-int/2addr v0, v3

    or-int/2addr v0, v3

    iput v0, p0, Lye/g;->b:I

    :goto_55
    move v0, v1

    goto :goto_7f

    :cond_57
    :goto_57
    add-int/lit8 v7, v1, 0x1

    invoke-static {v7, p2}, Lcd/q0;->d(I[B)I

    move-result v0

    :goto_5d
    iget v2, p0, Lye/g;->a:I

    add-int/2addr v2, v1

    sub-int/2addr v2, p1

    sub-int/2addr v0, v2

    iget v2, p0, Lye/g;->b:I

    if-nez v2, :cond_67

    goto :goto_76

    :cond_67
    aget v2, v6, v2

    mul-int/lit8 v2, v2, 0x8

    rsub-int/lit8 v8, v2, 0x18

    ushr-int v8, v0, v8

    int-to-byte v8, v8

    and-int/2addr v8, v5

    if-eqz v8, :cond_81

    if-ne v8, v5, :cond_76

    goto :goto_81

    :cond_76
    :goto_76
    shl-int/lit8 v0, v0, 0x7

    shr-int/lit8 v0, v0, 0x7

    invoke-static {v7, p2, v0}, Lcd/q0;->j(I[BI)V

    move v0, v1

    move v1, v4

    :goto_7f
    add-int/2addr v1, v3

    goto :goto_6

    :cond_81
    :goto_81
    rsub-int/lit8 v2, v2, 0x20

    shl-int v2, v3, v2

    sub-int/2addr v2, v3

    xor-int/2addr v0, v2

    goto :goto_5d

    :cond_88
    sub-int p2, v1, v0

    and-int/lit8 p3, p2, -0x4

    if-eqz p3, :cond_8f

    goto :goto_94

    :cond_8f
    iget p3, p0, Lye/g;->b:I

    sub-int/2addr p2, v3

    shl-int v2, p3, p2

    :goto_94
    iput v2, p0, Lye/g;->b:I

    sub-int/2addr v1, p1

    iget p1, p0, Lye/g;->a:I

    add-int/2addr p1, v1

    iput p1, p0, Lye/g;->a:I

    return v1
.end method
