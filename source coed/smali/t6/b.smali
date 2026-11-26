###### Class t6.b (t6.b)
.class public final Lt6/b;
.super Ljava/lang/Object;


# static fields
.field public static final h:[B

.field public static final i:[B

.field public static final j:[B


# instance fields
.field public final a:Landroid/graphics/Paint;

.field public final b:Landroid/graphics/Paint;

.field public final c:Landroid/graphics/Canvas;

.field public final d:Lt6/b$b;

.field public final e:Lt6/b$a;

.field public final f:Lt6/b$h;

.field public g:Landroid/graphics/Bitmap;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const/4 v0, 0x4

    new-array v1, v0, [B

    fill-array-data v1, :array_1a

    sput-object v1, Lt6/b;->h:[B

    new-array v0, v0, [B

    fill-array-data v0, :array_20

    sput-object v0, Lt6/b;->i:[B

    const/16 v0, 0x10

    new-array v0, v0, [B

    fill-array-data v0, :array_26

    sput-object v0, Lt6/b;->j:[B

    return-void

    nop

    :array_1a
    .array-data 1
        0x0t
        0x7t
        0x8t
        0xft
    .end array-data

    :array_20
    .array-data 1
        0x0t
        0x77t
        -0x78t
        -0x1t
    .end array-data

    :array_26
    .array-data 1
        0x0t
        0x11t
        0x22t
        0x33t
        0x44t
        0x55t
        0x66t
        0x77t
        -0x78t
        -0x67t
        -0x56t
        -0x45t
        -0x34t
        -0x23t
        -0x12t
        -0x1t
    .end array-data
.end method

.method public constructor <init>(II)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lt6/b;->a:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL_AND_STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v1, Landroid/graphics/PorterDuffXfermode;

    sget-object v2, Landroid/graphics/PorterDuff$Mode;->SRC:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v1, v2}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    new-instance v0, Landroid/graphics/Paint;

    invoke-direct {v0}, Landroid/graphics/Paint;-><init>()V

    iput-object v0, p0, Lt6/b;->b:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    new-instance v2, Landroid/graphics/PorterDuffXfermode;

    sget-object v3, Landroid/graphics/PorterDuff$Mode;->DST_OVER:Landroid/graphics/PorterDuff$Mode;

    invoke-direct {v2, v3}, Landroid/graphics/PorterDuffXfermode;-><init>(Landroid/graphics/PorterDuff$Mode;)V

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setXfermode(Landroid/graphics/Xfermode;)Landroid/graphics/Xfermode;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    new-instance v0, Landroid/graphics/Canvas;

    invoke-direct {v0}, Landroid/graphics/Canvas;-><init>()V

    iput-object v0, p0, Lt6/b;->c:Landroid/graphics/Canvas;

    new-instance v1, Lt6/b$b;

    const/4 v6, 0x0

    const/16 v7, 0x23f

    const/16 v2, 0x2cf

    const/16 v3, 0x23f

    const/4 v4, 0x0

    const/16 v5, 0x2cf

    invoke-direct/range {v1 .. v7}, Lt6/b$b;-><init>(IIIIII)V

    iput-object v1, p0, Lt6/b;->d:Lt6/b$b;

    new-instance v0, Lt6/b$a;

    const/high16 v1, -0x1000000

    const v2, -0x808081

    const/4 v3, 0x0

    const/4 v4, -0x1

    filled-new-array {v3, v4, v1, v2}, [I

    move-result-object v1

    invoke-static {}, Lt6/b;->b()[I

    move-result-object v2

    invoke-static {}, Lt6/b;->c()[I

    move-result-object v4

    invoke-direct {v0, v3, v1, v2, v4}, Lt6/b$a;-><init>(I[I[I[I)V

    iput-object v0, p0, Lt6/b;->e:Lt6/b$a;

    new-instance v0, Lt6/b$h;

    invoke-direct {v0, p1, p2}, Lt6/b$h;-><init>(II)V

    iput-object v0, p0, Lt6/b;->f:Lt6/b$h;

    return-void
.end method

.method public static a(IILd7/w;)[B
    .registers 6

    new-array v0, p0, [B

    const/4 v1, 0x0

    :goto_3
    if-ge v1, p0, :cond_f

    invoke-virtual {p2, p1}, Ld7/w;->f(I)I

    move-result v2

    int-to-byte v2, v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    :cond_f
    return-object v0
.end method

.method public static b()[I
    .registers 9

    const/16 v0, 0x10

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    const/4 v3, 0x1

    :goto_8
    if-ge v3, v0, :cond_50

    const/16 v4, 0x8

    const/16 v5, 0xff

    if-ge v3, v4, :cond_2f

    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_17

    const/16 v4, 0xff

    goto :goto_18

    :cond_17
    const/4 v4, 0x0

    :goto_18
    and-int/lit8 v6, v3, 0x2

    if-eqz v6, :cond_1f

    const/16 v6, 0xff

    goto :goto_20

    :cond_1f
    const/4 v6, 0x0

    :goto_20
    and-int/lit8 v7, v3, 0x4

    if-eqz v7, :cond_27

    const/16 v7, 0xff

    goto :goto_28

    :cond_27
    const/4 v7, 0x0

    :goto_28
    invoke-static {v5, v4, v6, v7}, Lt6/b;->d(IIII)I

    move-result v4

    aput v4, v1, v3

    goto :goto_4d

    :cond_2f
    and-int/lit8 v4, v3, 0x1

    const/16 v6, 0x7f

    if-eqz v4, :cond_38

    const/16 v4, 0x7f

    goto :goto_39

    :cond_38
    const/4 v4, 0x0

    :goto_39
    and-int/lit8 v7, v3, 0x2

    if-eqz v7, :cond_40

    const/16 v7, 0x7f

    goto :goto_41

    :cond_40
    const/4 v7, 0x0

    :goto_41
    and-int/lit8 v8, v3, 0x4

    if-eqz v8, :cond_46

    goto :goto_47

    :cond_46
    const/4 v6, 0x0

    :goto_47
    invoke-static {v5, v4, v7, v6}, Lt6/b;->d(IIII)I

    move-result v4

    aput v4, v1, v3

    :goto_4d
    add-int/lit8 v3, v3, 0x1

    goto :goto_8

    :cond_50
    return-object v1
.end method

.method public static c()[I
    .registers 11

    const/16 v0, 0x100

    new-array v1, v0, [I

    const/4 v2, 0x0

    aput v2, v1, v2

    const/4 v3, 0x0

    :goto_8
    if-ge v3, v0, :cond_128

    const/16 v4, 0x8

    const/16 v5, 0xff

    if-ge v3, v4, :cond_30

    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_17

    const/16 v4, 0xff

    goto :goto_18

    :cond_17
    const/4 v4, 0x0

    :goto_18
    and-int/lit8 v6, v3, 0x2

    if-eqz v6, :cond_1f

    const/16 v6, 0xff

    goto :goto_20

    :cond_1f
    const/4 v6, 0x0

    :goto_20
    and-int/lit8 v7, v3, 0x4

    if-eqz v7, :cond_25

    goto :goto_26

    :cond_25
    const/4 v5, 0x0

    :goto_26
    const/16 v7, 0x3f

    invoke-static {v7, v4, v6, v5}, Lt6/b;->d(IIII)I

    move-result v4

    aput v4, v1, v3

    goto/16 :goto_124

    :cond_30
    and-int/lit16 v6, v3, 0x88

    const/16 v7, 0xaa

    const/16 v8, 0x55

    if-eqz v6, :cond_ef

    const/16 v9, 0x7f

    if-eq v6, v4, :cond_b9

    const/16 v4, 0x80

    const/16 v7, 0x2b

    if-eq v6, v4, :cond_7f

    const/16 v4, 0x88

    if-eq v6, v4, :cond_48

    goto/16 :goto_124

    :cond_48
    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_4f

    const/16 v4, 0x2b

    goto :goto_50

    :cond_4f
    const/4 v4, 0x0

    :goto_50
    and-int/lit8 v6, v3, 0x10

    if-eqz v6, :cond_57

    const/16 v6, 0x55

    goto :goto_58

    :cond_57
    const/4 v6, 0x0

    :goto_58
    add-int/2addr v4, v6

    and-int/lit8 v6, v3, 0x2

    if-eqz v6, :cond_60

    const/16 v6, 0x2b

    goto :goto_61

    :cond_60
    const/4 v6, 0x0

    :goto_61
    and-int/lit8 v9, v3, 0x20

    if-eqz v9, :cond_68

    const/16 v9, 0x55

    goto :goto_69

    :cond_68
    const/4 v9, 0x0

    :goto_69
    add-int/2addr v6, v9

    and-int/lit8 v9, v3, 0x4

    if-eqz v9, :cond_6f

    goto :goto_70

    :cond_6f
    const/4 v7, 0x0

    :goto_70
    and-int/lit8 v9, v3, 0x40

    if-eqz v9, :cond_75

    goto :goto_76

    :cond_75
    const/4 v8, 0x0

    :goto_76
    add-int/2addr v7, v8

    invoke-static {v5, v4, v6, v7}, Lt6/b;->d(IIII)I

    move-result v4

    aput v4, v1, v3

    goto/16 :goto_124

    :cond_7f
    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_86

    const/16 v4, 0x2b

    goto :goto_87

    :cond_86
    const/4 v4, 0x0

    :goto_87
    add-int/2addr v4, v9

    and-int/lit8 v6, v3, 0x10

    if-eqz v6, :cond_8f

    const/16 v6, 0x55

    goto :goto_90

    :cond_8f
    const/4 v6, 0x0

    :goto_90
    add-int/2addr v4, v6

    and-int/lit8 v6, v3, 0x2

    if-eqz v6, :cond_98

    const/16 v6, 0x2b

    goto :goto_99

    :cond_98
    const/4 v6, 0x0

    :goto_99
    add-int/2addr v6, v9

    and-int/lit8 v10, v3, 0x20

    if-eqz v10, :cond_a1

    const/16 v10, 0x55

    goto :goto_a2

    :cond_a1
    const/4 v10, 0x0

    :goto_a2
    add-int/2addr v6, v10

    and-int/lit8 v10, v3, 0x4

    if-eqz v10, :cond_a8

    goto :goto_a9

    :cond_a8
    const/4 v7, 0x0

    :goto_a9
    add-int/2addr v7, v9

    and-int/lit8 v9, v3, 0x40

    if-eqz v9, :cond_af

    goto :goto_b0

    :cond_af
    const/4 v8, 0x0

    :goto_b0
    add-int/2addr v7, v8

    invoke-static {v5, v4, v6, v7}, Lt6/b;->d(IIII)I

    move-result v4

    aput v4, v1, v3

    goto/16 :goto_124

    :cond_b9
    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_c0

    const/16 v4, 0x55

    goto :goto_c1

    :cond_c0
    const/4 v4, 0x0

    :goto_c1
    and-int/lit8 v5, v3, 0x10

    if-eqz v5, :cond_c8

    const/16 v5, 0xaa

    goto :goto_c9

    :cond_c8
    const/4 v5, 0x0

    :goto_c9
    add-int/2addr v4, v5

    and-int/lit8 v5, v3, 0x2

    if-eqz v5, :cond_d1

    const/16 v5, 0x55

    goto :goto_d2

    :cond_d1
    const/4 v5, 0x0

    :goto_d2
    and-int/lit8 v6, v3, 0x20

    if-eqz v6, :cond_d9

    const/16 v6, 0xaa

    goto :goto_da

    :cond_d9
    const/4 v6, 0x0

    :goto_da
    add-int/2addr v5, v6

    and-int/lit8 v6, v3, 0x4

    if-eqz v6, :cond_e0

    goto :goto_e1

    :cond_e0
    const/4 v8, 0x0

    :goto_e1
    and-int/lit8 v6, v3, 0x40

    if-eqz v6, :cond_e6

    goto :goto_e7

    :cond_e6
    const/4 v7, 0x0

    :goto_e7
    add-int/2addr v8, v7

    invoke-static {v9, v4, v5, v8}, Lt6/b;->d(IIII)I

    move-result v4

    aput v4, v1, v3

    goto :goto_124

    :cond_ef
    and-int/lit8 v4, v3, 0x1

    if-eqz v4, :cond_f6

    const/16 v4, 0x55

    goto :goto_f7

    :cond_f6
    const/4 v4, 0x0

    :goto_f7
    and-int/lit8 v6, v3, 0x10

    if-eqz v6, :cond_fe

    const/16 v6, 0xaa

    goto :goto_ff

    :cond_fe
    const/4 v6, 0x0

    :goto_ff
    add-int/2addr v4, v6

    and-int/lit8 v6, v3, 0x2

    if-eqz v6, :cond_107

    const/16 v6, 0x55

    goto :goto_108

    :cond_107
    const/4 v6, 0x0

    :goto_108
    and-int/lit8 v9, v3, 0x20

    if-eqz v9, :cond_10f

    const/16 v9, 0xaa

    goto :goto_110

    :cond_10f
    const/4 v9, 0x0

    :goto_110
    add-int/2addr v6, v9

    and-int/lit8 v9, v3, 0x4

    if-eqz v9, :cond_116

    goto :goto_117

    :cond_116
    const/4 v8, 0x0

    :goto_117
    and-int/lit8 v9, v3, 0x40

    if-eqz v9, :cond_11c

    goto :goto_11d

    :cond_11c
    const/4 v7, 0x0

    :goto_11d
    add-int/2addr v8, v7

    invoke-static {v5, v4, v6, v8}, Lt6/b;->d(IIII)I

    move-result v4

    aput v4, v1, v3

    :goto_124
    add-int/lit8 v3, v3, 0x1

    goto/16 :goto_8

    :cond_128
    return-object v1
.end method

.method public static d(IIII)I
    .registers 4

    shl-int/lit8 p0, p0, 0x18

    shl-int/lit8 p1, p1, 0x10

    or-int/2addr p0, p1

    shl-int/lit8 p1, p2, 0x8

    or-int/2addr p0, p1

    or-int/2addr p0, p3

    return p0
.end method

.method public static e([B[IIIILandroid/graphics/Paint;Landroid/graphics/Canvas;)V
    .registers 28

    move-object/from16 v0, p0

    move/from16 v1, p2

    move-object/from16 v7, p5

    new-instance v8, Ld7/w;

    array-length v2, v0

    invoke-direct {v8, v0, v2}, Ld7/w;-><init>([BI)V

    move/from16 v2, p3

    move/from16 v9, p4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    :goto_13
    invoke-virtual {v8}, Ld7/w;->b()I

    move-result v3

    if-eqz v3, :cond_214

    const/16 v13, 0x8

    invoke-virtual {v8, v13}, Ld7/w;->f(I)I

    move-result v3

    const/16 v4, 0xf0

    if-eq v3, v4, :cond_20c

    const/4 v15, 0x1

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x4

    packed-switch v3, :pswitch_data_216

    packed-switch v3, :pswitch_data_220

    goto/16 :goto_210

    :pswitch_2f
    const/16 v3, 0x10

    invoke-static {v3, v13, v8}, Lt6/b;->a(IILd7/w;)[B

    move-result-object v11

    goto/16 :goto_210

    :pswitch_37
    invoke-static {v6, v13, v8}, Lt6/b;->a(IILd7/w;)[B

    move-result-object v10

    goto/16 :goto_210

    :pswitch_3d
    invoke-static {v6, v6, v8}, Lt6/b;->a(IILd7/w;)[B

    move-result-object v12

    goto/16 :goto_210

    :pswitch_43
    const/4 v3, 0x0

    :goto_44
    invoke-virtual {v8, v13}, Ld7/w;->f(I)I

    move-result v4

    if-eqz v4, :cond_4f

    move/from16 v16, v3

    const/16 v17, 0x1

    goto :goto_75

    :cond_4f
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v4

    const/4 v5, 0x7

    if-nez v4, :cond_68

    invoke-virtual {v8, v5}, Ld7/w;->f(I)I

    move-result v4

    if-eqz v4, :cond_62

    move/from16 v16, v3

    move/from16 v17, v4

    const/4 v4, 0x0

    goto :goto_75

    :cond_62
    const/4 v4, 0x0

    const/16 v16, 0x1

    const/16 v17, 0x0

    goto :goto_75

    :cond_68
    invoke-virtual {v8, v5}, Ld7/w;->f(I)I

    move-result v4

    invoke-virtual {v8, v13}, Ld7/w;->f(I)I

    move-result v5

    move/from16 v16, v3

    move/from16 v17, v4

    move v4, v5

    :goto_75
    if-eqz v17, :cond_8e

    if-eqz v7, :cond_8e

    aget v3, p1, v4

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v2

    int-to-float v4, v9

    add-int v5, v2, v17

    int-to-float v5, v5

    add-int/lit8 v6, v9, 0x1

    int-to-float v6, v6

    move/from16 v18, v2

    move-object/from16 v2, p6

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_90

    :cond_8e
    move/from16 v18, v2

    :goto_90
    add-int v2, v18, v17

    if-eqz v16, :cond_96

    goto/16 :goto_210

    :cond_96
    move/from16 v3, v16

    goto :goto_44

    :pswitch_99
    if-ne v1, v4, :cond_a4

    if-nez v11, :cond_a0

    sget-object v3, Lt6/b;->j:[B

    goto :goto_a1

    :cond_a0
    move-object v3, v11

    :goto_a1
    move-object/from16 v16, v3

    goto :goto_a6

    :cond_a4
    const/16 v16, 0x0

    :goto_a6
    const/4 v3, 0x0

    :goto_a7
    invoke-virtual {v8, v6}, Ld7/w;->f(I)I

    move-result v17

    if-eqz v17, :cond_b3

    move v0, v3

    move/from16 v18, v17

    const/16 v17, 0x1

    goto :goto_109

    :cond_b3
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v17

    if-nez v17, :cond_c9

    invoke-virtual {v8, v4}, Ld7/w;->f(I)I

    move-result v17

    if-eqz v17, :cond_c5

    add-int/lit8 v17, v17, 0x2

    move v0, v3

    :goto_c2
    const/16 v18, 0x0

    goto :goto_109

    :cond_c5
    const/4 v0, 0x1

    :goto_c6
    const/16 v17, 0x0

    goto :goto_c2

    :cond_c9
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v17

    if-nez v17, :cond_db

    invoke-virtual {v8, v5}, Ld7/w;->f(I)I

    move-result v17

    add-int/lit8 v17, v17, 0x4

    invoke-virtual {v8, v6}, Ld7/w;->f(I)I

    move-result v18

    :goto_d9
    move v0, v3

    goto :goto_109

    :cond_db
    invoke-virtual {v8, v5}, Ld7/w;->f(I)I

    move-result v0

    if-eqz v0, :cond_105

    if-eq v0, v15, :cond_101

    if-eq v0, v5, :cond_f6

    if-eq v0, v4, :cond_e9

    move v0, v3

    goto :goto_c6

    :cond_e9
    invoke-virtual {v8, v13}, Ld7/w;->f(I)I

    move-result v0

    add-int/lit8 v17, v0, 0x19

    invoke-virtual {v8, v6}, Ld7/w;->f(I)I

    move-result v0

    :goto_f3
    move/from16 v18, v0

    goto :goto_d9

    :cond_f6
    invoke-virtual {v8, v6}, Ld7/w;->f(I)I

    move-result v0

    add-int/lit8 v17, v0, 0x9

    invoke-virtual {v8, v6}, Ld7/w;->f(I)I

    move-result v0

    goto :goto_f3

    :cond_101
    move v0, v3

    const/16 v17, 0x2

    goto :goto_c2

    :cond_105
    move v0, v3

    const/16 v17, 0x1

    goto :goto_c2

    :goto_109
    if-eqz v17, :cond_12a

    if-eqz v7, :cond_12a

    if-eqz v16, :cond_111

    aget-byte v18, v16, v18

    :cond_111
    aget v3, p1, v18

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v2

    const/16 v18, 0x3

    int-to-float v4, v9

    add-int v5, v2, v17

    int-to-float v5, v5

    add-int/lit8 v6, v9, 0x1

    int-to-float v6, v6

    move/from16 v18, v2

    const/4 v13, 0x3

    const/4 v14, 0x2

    move-object/from16 v2, p6

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_12e

    :cond_12a
    move/from16 v18, v2

    const/4 v13, 0x3

    const/4 v14, 0x2

    :goto_12e
    add-int v2, v18, v17

    if-eqz v0, :cond_137

    invoke-virtual {v8}, Ld7/w;->c()V

    goto/16 :goto_210

    :cond_137
    move v3, v0

    const/4 v4, 0x3

    const/4 v5, 0x2

    const/4 v6, 0x4

    const/16 v13, 0x8

    goto/16 :goto_a7

    :pswitch_13f
    const/4 v13, 0x3

    const/4 v14, 0x2

    if-ne v1, v13, :cond_14a

    if-nez v10, :cond_148

    sget-object v0, Lt6/b;->i:[B

    goto :goto_154

    :cond_148
    move-object v0, v10

    goto :goto_154

    :cond_14a
    if-ne v1, v14, :cond_153

    if-nez v12, :cond_151

    sget-object v0, Lt6/b;->h:[B

    goto :goto_154

    :cond_151
    move-object v0, v12

    goto :goto_154

    :cond_153
    const/4 v0, 0x0

    :goto_154
    const/4 v3, 0x0

    :goto_155
    invoke-virtual {v8, v14}, Ld7/w;->f(I)I

    move-result v4

    if-eqz v4, :cond_165

    move/from16 v16, v3

    move v6, v4

    const/16 v4, 0x8

    const/4 v5, 0x4

    :goto_161
    const/16 v17, 0x1

    goto/16 :goto_1d5

    :cond_165
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_17e

    invoke-virtual {v8, v13}, Ld7/w;->f(I)I

    move-result v4

    add-int/lit8 v5, v4, 0x3

    invoke-virtual {v8, v14}, Ld7/w;->f(I)I

    move-result v4

    move/from16 v16, v3

    move v6, v4

    move/from16 v17, v5

    const/16 v4, 0x8

    :goto_17c
    const/4 v5, 0x4

    goto :goto_1d5

    :cond_17e
    invoke-virtual {v8}, Ld7/w;->e()Z

    move-result v4

    if-eqz v4, :cond_18b

    move/from16 v16, v3

    const/16 v4, 0x8

    const/4 v5, 0x4

    const/4 v6, 0x0

    goto :goto_161

    :cond_18b
    invoke-virtual {v8, v14}, Ld7/w;->f(I)I

    move-result v4

    if-eqz v4, :cond_1ce

    if-eq v4, v15, :cond_1c5

    if-eq v4, v14, :cond_1b1

    if-eq v4, v13, :cond_1a0

    move/from16 v16, v3

    const/16 v4, 0x8

    const/4 v5, 0x4

    const/4 v6, 0x0

    :goto_19d
    const/16 v17, 0x0

    goto :goto_1d5

    :cond_1a0
    const/16 v4, 0x8

    invoke-virtual {v8, v4}, Ld7/w;->f(I)I

    move-result v5

    add-int/lit8 v5, v5, 0x1d

    invoke-virtual {v8, v14}, Ld7/w;->f(I)I

    move-result v6

    move/from16 v16, v3

    move/from16 v17, v5

    goto :goto_17c

    :cond_1b1
    const/16 v4, 0x8

    const/4 v5, 0x4

    invoke-virtual {v8, v5}, Ld7/w;->f(I)I

    move-result v6

    add-int/lit8 v6, v6, 0xc

    invoke-virtual {v8, v14}, Ld7/w;->f(I)I

    move-result v16

    move/from16 v17, v6

    move/from16 v6, v16

    move/from16 v16, v3

    goto :goto_1d5

    :cond_1c5
    const/16 v4, 0x8

    const/4 v5, 0x4

    move/from16 v16, v3

    const/4 v6, 0x0

    const/16 v17, 0x2

    goto :goto_1d5

    :cond_1ce
    const/16 v4, 0x8

    const/4 v5, 0x4

    const/4 v6, 0x0

    const/16 v16, 0x1

    goto :goto_19d

    :goto_1d5
    if-eqz v17, :cond_1f8

    if-eqz v7, :cond_1f8

    if-eqz v0, :cond_1dd

    aget-byte v6, v0, v6

    :cond_1dd
    aget v3, p1, v6

    invoke-virtual {v7, v3}, Landroid/graphics/Paint;->setColor(I)V

    int-to-float v3, v2

    const/16 v6, 0x8

    int-to-float v4, v9

    add-int v5, v2, v17

    int-to-float v5, v5

    add-int/lit8 v6, v9, 0x1

    int-to-float v6, v6

    move/from16 v18, v2

    const/16 v19, 0x4

    const/16 v20, 0x8

    move-object/from16 v2, p6

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_1fe

    :cond_1f8
    move/from16 v18, v2

    const/16 v19, 0x4

    const/16 v20, 0x8

    :goto_1fe
    add-int v2, v18, v17

    if-eqz v16, :cond_206

    invoke-virtual {v8}, Ld7/w;->c()V

    goto :goto_210

    :cond_206
    move-object/from16 v7, p5

    move/from16 v3, v16

    goto/16 :goto_155

    :cond_20c
    add-int/lit8 v9, v9, 0x2

    move/from16 v2, p3

    :goto_210
    move-object/from16 v7, p5

    goto/16 :goto_13

    :cond_214
    return-void

    nop

    :pswitch_data_216
    .packed-switch 0x10
        :pswitch_13f
        :pswitch_99
        :pswitch_43
    .end packed-switch

    :pswitch_data_220
    .packed-switch 0x20
        :pswitch_3d
        :pswitch_37
        :pswitch_2f
    .end packed-switch
.end method

.method public static f(Ld7/w;I)Lt6/b$a;
    .registers 26

    move-object/from16 v0, p0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {v0, v1}, Ld7/w;->l(I)V

    const/4 v3, 0x2

    add-int/lit8 v4, p1, -0x2

    const/high16 v5, -0x1000000

    const v6, -0x808081

    const/4 v7, 0x0

    const/4 v8, -0x1

    filled-new-array {v7, v8, v5, v6}, [I

    move-result-object v5

    invoke-static {}, Lt6/b;->b()[I

    move-result-object v6

    invoke-static {}, Lt6/b;->c()[I

    move-result-object v8

    :goto_21
    if-lez v4, :cond_ce

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v9

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v10

    and-int/lit16 v11, v10, 0x80

    if-eqz v11, :cond_31

    move-object v11, v5

    goto :goto_38

    :cond_31
    and-int/lit8 v11, v10, 0x40

    if-eqz v11, :cond_37

    move-object v11, v6

    goto :goto_38

    :cond_37
    move-object v11, v8

    :goto_38
    and-int/lit8 v10, v10, 0x1

    if-eqz v10, :cond_4f

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v10

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v12

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v13

    invoke-virtual {v0, v1}, Ld7/w;->f(I)I

    move-result v14

    add-int/lit8 v4, v4, -0x6

    goto :goto_6f

    :cond_4f
    const/4 v10, 0x6

    invoke-virtual {v0, v10}, Ld7/w;->f(I)I

    move-result v12

    shl-int/2addr v12, v3

    const/4 v13, 0x4

    invoke-virtual {v0, v13}, Ld7/w;->f(I)I

    move-result v14

    shl-int/2addr v14, v13

    invoke-virtual {v0, v13}, Ld7/w;->f(I)I

    move-result v15

    shl-int/lit8 v13, v15, 0x4

    invoke-virtual {v0, v3}, Ld7/w;->f(I)I

    move-result v15

    shl-int/lit8 v10, v15, 0x6

    add-int/lit8 v4, v4, -0x4

    move/from16 v23, v14

    move v14, v10

    move v10, v12

    move/from16 v12, v23

    :goto_6f
    const/16 v15, 0xff

    if-nez v10, :cond_77

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/16 v14, 0xff

    :cond_77
    and-int/2addr v14, v15

    rsub-int v14, v14, 0xff

    int-to-byte v14, v14

    move/from16 p1, v4

    int-to-double v3, v10

    add-int/lit8 v12, v12, -0x80

    move/from16 v16, v2

    int-to-double v1, v12

    const-wide v17, 0x3ff66e978d4fdf3bL    # 1.402

    mul-double v17, v17, v1

    move-object v12, v11

    add-double v10, v17, v3

    double-to-int v10, v10

    add-int/lit8 v13, v13, -0x80

    move-object/from16 v17, v8

    int-to-double v7, v13

    const-wide v19, 0x3fd60663c74fb54aL    # 0.34414

    mul-double v19, v19, v7

    sub-double v19, v3, v19

    const-wide v21, 0x3fe6da3c21187e7cL    # 0.71414

    mul-double v1, v1, v21

    sub-double v1, v19, v1

    double-to-int v1, v1

    const-wide v19, 0x3ffc5a1cac083127L    # 1.772

    mul-double v7, v7, v19

    add-double/2addr v7, v3

    double-to-int v2, v7

    const/4 v11, 0x0

    invoke-static {v10, v11, v15}, Ld7/j0;->k(III)I

    move-result v3

    invoke-static {v1, v11, v15}, Ld7/j0;->k(III)I

    move-result v1

    invoke-static {v2, v11, v15}, Ld7/j0;->k(III)I

    move-result v2

    invoke-static {v14, v3, v1, v2}, Lt6/b;->d(IIII)I

    move-result v1

    aput v1, v12, v9

    move/from16 v4, p1

    move/from16 v2, v16

    move-object/from16 v8, v17

    const/16 v1, 0x8

    const/4 v3, 0x2

    const/4 v7, 0x0

    goto/16 :goto_21

    :cond_ce
    move/from16 v16, v2

    move-object/from16 v17, v8

    new-instance v0, Lt6/b$a;

    move/from16 v1, v16

    move-object/from16 v2, v17

    invoke-direct {v0, v1, v5, v6, v2}, Lt6/b$a;-><init>(I[I[I[I)V

    return-object v0
.end method

.method public static g(Ld7/w;)Lt6/b$c;
    .registers 7

    const/16 v0, 0x10

    invoke-virtual {p0, v0}, Ld7/w;->f(I)I

    move-result v1

    const/4 v2, 0x4

    invoke-virtual {p0, v2}, Ld7/w;->l(I)V

    const/4 v2, 0x2

    invoke-virtual {p0, v2}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {p0}, Ld7/w;->e()Z

    move-result v3

    const/4 v4, 0x1

    invoke-virtual {p0, v4}, Ld7/w;->l(I)V

    sget-object v5, Ld7/j0;->f:[B

    if-ne v2, v4, :cond_27

    const/16 v2, 0x8

    invoke-virtual {p0, v2}, Ld7/w;->f(I)I

    move-result v2

    mul-int/lit8 v2, v2, 0x10

    invoke-virtual {p0, v2}, Ld7/w;->l(I)V

    goto :goto_40

    :cond_27
    if-nez v2, :cond_40

    invoke-virtual {p0, v0}, Ld7/w;->f(I)I

    move-result v2

    invoke-virtual {p0, v0}, Ld7/w;->f(I)I

    move-result v0

    if-lez v2, :cond_38

    new-array v5, v2, [B

    invoke-virtual {p0, v2, v5}, Ld7/w;->h(I[B)V

    :cond_38
    if-lez v0, :cond_40

    new-array v2, v0, [B

    invoke-virtual {p0, v0, v2}, Ld7/w;->h(I[B)V

    goto :goto_41

    :cond_40
    :goto_40
    move-object v2, v5

    :goto_41
    new-instance p0, Lt6/b$c;

    invoke-direct {p0, v5, v2, v1, v3}, Lt6/b$c;-><init>([B[BIZ)V

    return-object p0
.end method

###### Class t6.b.a (t6.b$a)
.class public final Lt6/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I

.field public final b:[I

.field public final c:[I

.field public final d:[I


# direct methods
.method public constructor <init>(I[I[I[I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt6/b$a;->a:I

    iput-object p2, p0, Lt6/b$a;->b:[I

    iput-object p3, p0, Lt6/b$a;->c:[I

    iput-object p4, p0, Lt6/b$a;->d:[I

    return-void
.end method

###### Class t6.b.C0362b (t6.b$b)
.class public final Lt6/b$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I


# direct methods
.method public constructor <init>(IIIIII)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt6/b$b;->a:I

    iput p2, p0, Lt6/b$b;->b:I

    iput p3, p0, Lt6/b$b;->c:I

    iput p4, p0, Lt6/b$b;->d:I

    iput p5, p0, Lt6/b$b;->e:I

    iput p6, p0, Lt6/b$b;->f:I

    return-void
.end method

###### Class t6.b.c (t6.b$c)
.class public final Lt6/b$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:I

.field public final b:Z

.field public final c:[B

.field public final d:[B


# direct methods
.method public constructor <init>([B[BIZ)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p3, p0, Lt6/b$c;->a:I

    iput-boolean p4, p0, Lt6/b$c;->b:Z

    iput-object p1, p0, Lt6/b$c;->c:[B

    iput-object p2, p0, Lt6/b$c;->d:[B

    return-void
.end method

###### Class t6.b.d (t6.b$d)
.class public final Lt6/b$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lt6/b$e;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(IILandroid/util/SparseArray;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt6/b$d;->a:I

    iput p2, p0, Lt6/b$d;->b:I

    iput-object p3, p0, Lt6/b$d;->c:Landroid/util/SparseArray;

    return-void
.end method

###### Class t6.b.e (t6.b$e)
.class public final Lt6/b$e;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "e"
.end annotation


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt6/b$e;->a:I

    iput p2, p0, Lt6/b$e;->b:I

    return-void
.end method

###### Class t6.b.f (t6.b$f)
.class public final Lt6/b$f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "f"
.end annotation


# instance fields
.field public final a:I

.field public final b:Z

.field public final c:I

.field public final d:I

.field public final e:I

.field public final f:I

.field public final g:I

.field public final h:I

.field public final i:I

.field public final j:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lt6/b$g;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(IZIIIIIIILandroid/util/SparseArray;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt6/b$f;->a:I

    iput-boolean p2, p0, Lt6/b$f;->b:Z

    iput p3, p0, Lt6/b$f;->c:I

    iput p4, p0, Lt6/b$f;->d:I

    iput p5, p0, Lt6/b$f;->e:I

    iput p6, p0, Lt6/b$f;->f:I

    iput p7, p0, Lt6/b$f;->g:I

    iput p8, p0, Lt6/b$f;->h:I

    iput p9, p0, Lt6/b$f;->i:I

    iput-object p10, p0, Lt6/b$f;->j:Landroid/util/SparseArray;

    return-void
.end method

###### Class t6.b.g (t6.b$g)
.class public final Lt6/b$g;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "g"
.end annotation


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt6/b$g;->a:I

    iput p2, p0, Lt6/b$g;->b:I

    return-void
.end method

###### Class t6.b.h (t6.b$h)
.class public final Lt6/b$h;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "h"
.end annotation


# instance fields
.field public final a:I

.field public final b:I

.field public final c:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lt6/b$f;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lt6/b$a;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lt6/b$c;",
            ">;"
        }
    .end annotation
.end field

.field public final f:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lt6/b$a;",
            ">;"
        }
    .end annotation
.end field

.field public final g:Landroid/util/SparseArray;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/SparseArray<",
            "Lt6/b$c;",
            ">;"
        }
    .end annotation
.end field

.field public h:Lt6/b$b;

.field public i:Lt6/b$d;


# direct methods
.method public constructor <init>(II)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lt6/b$h;->a:I

    iput p2, p0, Lt6/b$h;->b:I

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lt6/b$h;->c:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lt6/b$h;->d:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lt6/b$h;->e:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lt6/b$h;->f:Landroid/util/SparseArray;

    new-instance p1, Landroid/util/SparseArray;

    invoke-direct {p1}, Landroid/util/SparseArray;-><init>()V

    iput-object p1, p0, Lt6/b$h;->g:Landroid/util/SparseArray;

    return-void
.end method
