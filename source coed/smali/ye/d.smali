###### Class ye.d (ye.d)
.class public final Lye/d;
.super Ljava/lang/Object;

# interfaces
.implements Lye/f;


# static fields
.field public static final b:[I


# instance fields
.field public a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    const/16 v0, 0x20

    new-array v0, v0, [I

    fill-array-data v0, :array_a

    sput-object v0, Lye/d;->b:[I

    return-void

    :array_a
    .array-data 4
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x0
        0x4
        0x4
        0x6
        0x6
        0x0
        0x0
        0x7
        0x7
        0x4
        0x4
        0x0
        0x0
        0x4
        0x4
        0x0
        0x0
    .end array-data
.end method


# virtual methods
.method public final a(I[BI)I
    .registers 25

    move-object/from16 v0, p0

    add-int v1, p1, p3

    const/16 v2, 0x10

    sub-int/2addr v1, v2

    move/from16 v3, p1

    :goto_9
    if-gt v3, v1, :cond_c4

    aget-byte v4, p2, v3

    and-int/lit8 v4, v4, 0x1f

    sget-object v5, Lye/d;->b:[I

    aget v4, v5, v4

    const/4 v6, 0x5

    const/4 v7, 0x0

    :goto_15
    const/4 v8, 0x3

    if-ge v7, v8, :cond_bc

    ushr-int v8, v4, v7

    const/4 v9, 0x1

    and-int/2addr v8, v9

    if-nez v8, :cond_24

    move/from16 v16, v6

    const/16 p3, 0x10

    goto/16 :goto_b4

    :cond_24
    ushr-int/lit8 v8, v6, 0x3

    and-int/lit8 v10, v6, 0x7

    const-wide/16 v11, 0x0

    move-wide v14, v11

    const/16 p3, 0x10

    const/4 v13, 0x0

    :goto_2e
    const/4 v2, 0x6

    if-ge v13, v2, :cond_46

    add-int v2, v3, v8

    add-int/2addr v2, v13

    aget-byte v2, p2, v2

    move/from16 v16, v6

    int-to-long v5, v2

    const-wide/16 v17, 0xff

    and-long v5, v5, v17

    mul-int/lit8 v2, v13, 0x8

    shl-long/2addr v5, v2

    or-long/2addr v14, v5

    add-int/lit8 v13, v13, 0x1

    move/from16 v6, v16

    goto :goto_2e

    :cond_46
    move/from16 v16, v6

    ushr-long v5, v14, v10

    const/16 v13, 0x25

    ushr-long v17, v5, v13

    const-wide/16 v19, 0xf

    and-long v17, v17, v19

    const-wide/16 v19, 0x5

    cmp-long v13, v17, v19

    if-nez v13, :cond_b4

    const/16 v13, 0x9

    ushr-long v17, v5, v13

    const-wide/16 v19, 0x7

    and-long v17, v17, v19

    cmp-long v13, v17, v11

    if-eqz v13, :cond_65

    goto :goto_b4

    :cond_65
    const/16 v11, 0xd

    ushr-long v12, v5, v11

    const-wide/32 v17, 0xfffff

    and-long v12, v12, v17

    long-to-int v13, v12

    const/16 v12, 0x24

    move/from16 v20, v10

    const/16 v19, 0x1

    ushr-long v9, v5, v12

    long-to-int v10, v9

    and-int/lit8 v9, v10, 0x1

    shl-int/lit8 v9, v9, 0x14

    or-int/2addr v9, v13

    shl-int/lit8 v9, v9, 0x4

    iget v10, v0, Lye/d;->a:I

    add-int/2addr v10, v3

    sub-int v10, v10, p1

    sub-int/2addr v9, v10

    ushr-int/lit8 v9, v9, 0x4

    const-wide v12, -0x11ffffe001L

    and-long/2addr v5, v12

    int-to-long v9, v9

    and-long v12, v9, v17

    shl-long v11, v12, v11

    or-long/2addr v5, v11

    const-wide/32 v11, 0x100000

    and-long/2addr v9, v11

    shl-long v9, v9, p3

    or-long/2addr v5, v9

    shl-int v9, v19, v20

    add-int/lit8 v9, v9, -0x1

    int-to-long v9, v9

    and-long/2addr v9, v14

    shl-long v5, v5, v20

    or-long/2addr v5, v9

    const/4 v9, 0x0

    :goto_a4
    if-ge v9, v2, :cond_b4

    add-int v10, v3, v8

    add-int/2addr v10, v9

    mul-int/lit8 v11, v9, 0x8

    ushr-long v11, v5, v11

    long-to-int v12, v11

    int-to-byte v11, v12

    aput-byte v11, p2, v10

    add-int/lit8 v9, v9, 0x1

    goto :goto_a4

    :cond_b4
    :goto_b4
    add-int/lit8 v7, v7, 0x1

    add-int/lit8 v6, v16, 0x29

    const/16 v2, 0x10

    goto/16 :goto_15

    :cond_bc
    const/16 p3, 0x10

    add-int/lit8 v3, v3, 0x10

    const/16 v2, 0x10

    goto/16 :goto_9

    :cond_c4
    sub-int v3, v3, p1

    iget v1, v0, Lye/d;->a:I

    add-int/2addr v1, v3

    iput v1, v0, Lye/d;->a:I

    return v3
.end method
