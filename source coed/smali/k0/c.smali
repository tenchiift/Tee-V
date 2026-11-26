###### Class k0.c (k0.c)
.class public final Lk0/c;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/lang/ThreadLocal;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ThreadLocal<",
            "Landroid/util/TypedValue;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/ThreadLocal;

    invoke-direct {v0}, Ljava/lang/ThreadLocal;-><init>()V

    sput-object v0, Lk0/c;->a:Ljava/lang/ThreadLocal;

    return-void
.end method

.method public static a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;
    .registers 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    invoke-static {p1}, Landroid/util/Xml;->asAttributeSet(Lorg/xmlpull/v1/XmlPullParser;)Landroid/util/AttributeSet;

    move-result-object v0

    :goto_4
    invoke-interface {p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v1

    const/4 v2, 0x2

    if-eq v1, v2, :cond_f

    const/4 v3, 0x1

    if-eq v1, v3, :cond_f

    goto :goto_4

    :cond_f
    if-ne v1, v2, :cond_16

    invoke-static {p0, p1, v0, p2}, Lk0/c;->b(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object p0

    return-object p0

    :cond_16
    new-instance p0, Lorg/xmlpull/v1/XmlPullParserException;

    const-string p1, "No start tag found"

    invoke-direct {p0, p1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method public static b(Landroid/content/res/Resources;Lorg/xmlpull/v1/XmlPullParser;Landroid/util/AttributeSet;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;
    .registers 40
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lorg/xmlpull/v1/XmlPullParserException;,
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v3

    const-string v4, "selector"

    invoke-virtual {v3, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_348

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v3

    const/4 v4, 0x1

    add-int/2addr v3, v4

    const/16 v5, 0x14

    new-array v6, v5, [[I

    new-array v5, v5, [I

    const/4 v7, 0x0

    const/4 v8, 0x0

    :goto_20
    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->next()I

    move-result v9

    if-eq v9, v4, :cond_337

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getDepth()I

    move-result v10

    const/4 v11, 0x3

    if-ge v10, v3, :cond_2f

    if-eq v9, v11, :cond_337

    :cond_2f
    const/4 v12, 0x2

    if-ne v9, v12, :cond_40

    if-gt v10, v3, :cond_40

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getName()Ljava/lang/String;

    move-result-object v9

    const-string v10, "item"

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_46

    :cond_40
    move/from16 v34, v3

    const/16 v16, 0x1

    goto/16 :goto_32b

    :cond_46
    sget-object v9, Lg0/a;->a:[I

    if-nez v2, :cond_4f

    invoke-virtual {v0, v1, v9}, Landroid/content/res/Resources;->obtainAttributes(Landroid/util/AttributeSet;[I)Landroid/content/res/TypedArray;

    move-result-object v9

    goto :goto_53

    :cond_4f
    invoke-virtual {v2, v1, v9, v7, v7}, Landroid/content/res/Resources$Theme;->obtainStyledAttributes(Landroid/util/AttributeSet;[III)Landroid/content/res/TypedArray;

    move-result-object v9

    :goto_53
    const/4 v10, -0x1

    invoke-virtual {v9, v7, v10}, Landroid/content/res/TypedArray;->getResourceId(II)I

    move-result v13

    const v14, -0xff01

    const/16 v15, 0x1f

    if-eq v13, v10, :cond_92

    sget-object v10, Lk0/c;->a:Ljava/lang/ThreadLocal;

    invoke-virtual {v10}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Landroid/util/TypedValue;

    if-nez v16, :cond_72

    new-instance v12, Landroid/util/TypedValue;

    invoke-direct {v12}, Landroid/util/TypedValue;-><init>()V

    invoke-virtual {v10, v12}, Ljava/lang/ThreadLocal;->set(Ljava/lang/Object;)V

    goto :goto_74

    :cond_72
    move-object/from16 v12, v16

    :goto_74
    invoke-virtual {v0, v13, v12, v4}, Landroid/content/res/Resources;->getValue(ILandroid/util/TypedValue;Z)V

    iget v10, v12, Landroid/util/TypedValue;->type:I

    const/16 v12, 0x1c

    if-lt v10, v12, :cond_80

    if-gt v10, v15, :cond_80

    goto :goto_92

    :cond_80
    :try_start_80
    invoke-virtual {v0, v13}, Landroid/content/res/Resources;->getXml(I)Landroid/content/res/XmlResourceParser;

    move-result-object v10

    invoke-static {v0, v10, v2}, Lk0/c;->a(Landroid/content/res/Resources;Landroid/content/res/XmlResourceParser;Landroid/content/res/Resources$Theme;)Landroid/content/res/ColorStateList;

    move-result-object v10

    invoke-virtual {v10}, Landroid/content/res/ColorStateList;->getDefaultColor()I

    move-result v10
    :try_end_8c
    .catch Ljava/lang/Exception; {:try_start_80 .. :try_end_8c} :catch_8d

    goto :goto_96

    :catch_8d
    invoke-virtual {v9, v7, v14}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v10

    goto :goto_96

    :cond_92
    :goto_92
    invoke-virtual {v9, v7, v14}, Landroid/content/res/TypedArray;->getColor(II)I

    move-result v10

    :goto_96
    invoke-virtual {v9, v4}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v12

    const/high16 v13, 0x3f800000    # 1.0f

    if-eqz v12, :cond_a3

    invoke-virtual {v9, v4, v13}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    goto :goto_b0

    :cond_a3
    invoke-virtual {v9, v11}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v12

    if-eqz v12, :cond_ae

    invoke-virtual {v9, v11, v13}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v11

    goto :goto_b0

    :cond_ae
    const/high16 v11, 0x3f800000    # 1.0f

    :goto_b0
    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/4 v14, 0x4

    const/16 v16, 0x1

    const/high16 v4, -0x40800000    # -1.0f

    if-lt v12, v15, :cond_c5

    const/4 v12, 0x2

    invoke-virtual {v9, v12}, Landroid/content/res/TypedArray;->hasValue(I)Z

    move-result v15

    if-eqz v15, :cond_c5

    invoke-virtual {v9, v12, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v4

    goto :goto_c9

    :cond_c5
    invoke-virtual {v9, v14, v4}, Landroid/content/res/TypedArray;->getFloat(IF)F

    move-result v4

    :goto_c9
    invoke-virtual {v9}, Landroid/content/res/TypedArray;->recycle()V

    invoke-interface {v1}, Landroid/util/AttributeSet;->getAttributeCount()I

    move-result v9

    new-array v12, v9, [I

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/high16 v18, 0x3f800000    # 1.0f

    :goto_d6
    if-ge v15, v9, :cond_105

    invoke-interface {v1, v15}, Landroid/util/AttributeSet;->getAttributeNameResource(I)I

    move-result v14

    const v7, 0x10101a5

    if-eq v14, v7, :cond_fe

    const v7, 0x101031f

    if-eq v14, v7, :cond_fe

    const v7, 0x7f040037

    if-eq v14, v7, :cond_fe

    const v7, 0x7f040377

    if-eq v14, v7, :cond_fe

    add-int/lit8 v7, v13, 0x1

    const/4 v0, 0x0

    invoke-interface {v1, v15, v0}, Landroid/util/AttributeSet;->getAttributeBooleanValue(IZ)Z

    move-result v20

    if-eqz v20, :cond_fa

    goto :goto_fb

    :cond_fa
    neg-int v14, v14

    :goto_fb
    aput v14, v12, v13

    move v13, v7

    :cond_fe
    add-int/lit8 v15, v15, 0x1

    move-object/from16 v0, p0

    const/4 v7, 0x0

    const/4 v14, 0x4

    goto :goto_d6

    :cond_105
    invoke-static {v12, v13}, Landroid/util/StateSet;->trimStateSet([II)[I

    move-result-object v0

    const/high16 v7, 0x42c80000    # 100.0f

    const/4 v9, 0x0

    cmpl-float v12, v4, v9

    if-ltz v12, :cond_116

    cmpg-float v12, v4, v7

    if-gtz v12, :cond_116

    const/4 v12, 0x1

    goto :goto_117

    :cond_116
    const/4 v12, 0x0

    :goto_117
    cmpl-float v13, v11, v18

    if-nez v13, :cond_123

    if-nez v12, :cond_123

    move-object/from16 v31, v0

    move/from16 v34, v3

    goto/16 :goto_2e6

    :cond_123
    invoke-static {v10}, Landroid/graphics/Color;->alpha(I)I

    move-result v13

    int-to-float v13, v13

    mul-float v13, v13, v11

    const/high16 v11, 0x3f000000    # 0.5f

    add-float/2addr v13, v11

    float-to-int v11, v13

    const/16 v13, 0xff

    const/4 v14, 0x0

    invoke-static {v11, v14, v13}, Landroidx/appcompat/widget/i;->h(III)I

    move-result v11

    if-eqz v12, :cond_2da

    invoke-static {v10}, Lk0/a;->a(I)Lk0/a;

    move-result-object v10

    iget v12, v10, Lk0/a;->a:F

    iget v10, v10, Lk0/a;->b:F

    sget-object v13, Lk0/k;->k:Lk0/k;

    float-to-double v14, v10

    const-wide/high16 v20, 0x3ff0000000000000L    # 1.0

    cmpg-double v22, v14, v20

    if-ltz v22, :cond_15e

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v14

    int-to-double v14, v14

    const-wide/16 v20, 0x0

    cmpg-double v22, v14, v20

    if-lez v22, :cond_15e

    invoke-static {v4}, Ljava/lang/Math;->round(F)I

    move-result v14

    int-to-double v14, v14

    const-wide/high16 v20, 0x4059000000000000L    # 100.0

    cmpl-double v22, v14, v20

    if-ltz v22, :cond_164

    :cond_15e
    move-object/from16 v31, v0

    move/from16 v34, v3

    goto/16 :goto_2d5

    :cond_164
    cmpg-float v14, v12, v9

    if-gez v14, :cond_16a

    const/4 v12, 0x0

    goto :goto_170

    :cond_16a
    const/high16 v14, 0x43b40000    # 360.0f

    invoke-static {v14, v12}, Ljava/lang/Math;->min(FF)F

    move-result v12

    :goto_170
    move v15, v10

    const/4 v7, 0x0

    const/16 v20, 0x1

    const/16 v21, 0x0

    const/high16 v22, 0x42c80000    # 100.0f

    :goto_178
    sub-float v23, v21, v10

    invoke-static/range {v23 .. v23}, Ljava/lang/Math;->abs(F)F

    move-result v23

    const v24, 0x3ecccccd    # 0.4f

    cmpl-float v23, v23, v24

    if-ltz v23, :cond_2c5

    const/high16 v23, 0x447a0000    # 1000.0f

    const/high16 v24, 0x447a0000    # 1000.0f

    const/16 v25, 0x0

    const/high16 v26, 0x42c80000    # 100.0f

    const/16 v27, 0x0

    :goto_18f
    sub-float v28, v25, v26

    invoke-static/range {v28 .. v28}, Ljava/lang/Math;->abs(F)F

    move-result v28

    const v29, 0x3c23d70a    # 0.01f

    const/high16 v30, 0x40000000    # 2.0f

    cmpl-float v28, v28, v29

    if-lez v28, :cond_287

    sub-float v28, v26, v25

    div-float v28, v28, v30

    const/16 v29, 0x0

    add-float v9, v28, v25

    invoke-static {v9, v15, v12}, Lk0/a;->b(FFF)Lk0/a;

    move-result-object v14

    move-object/from16 v31, v0

    sget-object v0, Lk0/k;->k:Lk0/k;

    invoke-virtual {v14, v0}, Lk0/a;->c(Lk0/k;)I

    move-result v0

    invoke-static {v0}, Landroid/graphics/Color;->red(I)I

    move-result v14

    invoke-static {v14}, Lk0/b;->b(I)F

    move-result v14

    invoke-static {v0}, Landroid/graphics/Color;->green(I)I

    move-result v32

    invoke-static/range {v32 .. v32}, Lk0/b;->b(I)F

    move-result v32

    invoke-static {v0}, Landroid/graphics/Color;->blue(I)I

    move-result v33

    invoke-static/range {v33 .. v33}, Lk0/b;->b(I)F

    move-result v33

    sget-object v34, Lk0/b;->d:[[F

    aget-object v34, v34, v16

    const/16 v19, 0x0

    aget v35, v34, v19

    mul-float v14, v14, v35

    aget v35, v34, v16

    mul-float v32, v32, v35

    add-float v32, v32, v14

    const/16 v17, 0x2

    aget v14, v34, v17

    mul-float v33, v33, v14

    add-float v33, v33, v32

    div-float v14, v33, v22

    const v32, 0x3c111aa7

    cmpg-float v32, v14, v32

    if-gtz v32, :cond_1f3

    const v32, 0x4461d2f7

    mul-float v14, v14, v32

    move/from16 v32, v0

    goto :goto_203

    :cond_1f3
    move/from16 v32, v0

    float-to-double v0, v14

    invoke-static {v0, v1}, Ljava/lang/Math;->cbrt(D)D

    move-result-wide v0

    double-to-float v0, v0

    const/high16 v1, 0x42e80000    # 116.0f

    mul-float v0, v0, v1

    const/high16 v1, 0x41800000    # 16.0f

    sub-float v14, v0, v1

    :goto_203
    sub-float v0, v4, v14

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const v1, 0x3e4ccccd    # 0.2f

    cmpg-float v1, v0, v1

    if-gez v1, :cond_266

    invoke-static/range {v32 .. v32}, Lk0/a;->a(I)Lk0/a;

    move-result-object v1

    move/from16 v32, v0

    iget v0, v1, Lk0/a;->c:F

    iget v2, v1, Lk0/a;->b:F

    invoke-static {v0, v2, v12}, Lk0/a;->b(FFF)Lk0/a;

    move-result-object v0

    iget v2, v1, Lk0/a;->d:F

    move/from16 v33, v2

    iget v2, v0, Lk0/a;->d:F

    sub-float v2, v33, v2

    move/from16 v33, v2

    iget v2, v1, Lk0/a;->e:F

    move/from16 v34, v2

    iget v2, v0, Lk0/a;->e:F

    sub-float v2, v34, v2

    move/from16 v34, v2

    iget v2, v1, Lk0/a;->f:F

    iget v0, v0, Lk0/a;->f:F

    sub-float/2addr v2, v0

    mul-float v0, v33, v33

    mul-float v33, v34, v34

    add-float v33, v33, v0

    mul-float v2, v2, v2

    add-float v2, v2, v33

    move-object/from16 v33, v1

    float-to-double v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->sqrt(D)D

    move-result-wide v0

    move/from16 v34, v3

    const-wide v2, 0x3fe428f5c28f5c29L    # 0.63

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v0

    const-wide v2, 0x3ff68f5c28f5c28fL    # 1.41

    mul-double v0, v0, v2

    double-to-float v0, v0

    cmpg-float v1, v0, v18

    if-gtz v1, :cond_268

    move/from16 v24, v0

    move/from16 v23, v32

    move-object/from16 v27, v33

    goto :goto_268

    :cond_266
    move/from16 v34, v3

    :cond_268
    :goto_268
    cmpl-float v0, v23, v29

    if-nez v0, :cond_273

    cmpl-float v0, v24, v29

    if-nez v0, :cond_273

    :goto_270
    move-object/from16 v0, v27

    goto :goto_290

    :cond_273
    cmpg-float v0, v14, v4

    if-gez v0, :cond_27a

    move/from16 v25, v9

    goto :goto_27c

    :cond_27a
    move/from16 v26, v9

    :goto_27c
    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v0, v31

    move/from16 v3, v34

    const/4 v9, 0x0

    goto/16 :goto_18f

    :cond_287
    move-object/from16 v31, v0

    move/from16 v34, v3

    const/16 v17, 0x2

    const/16 v29, 0x0

    goto :goto_270

    :goto_290
    if-eqz v20, :cond_2ad

    if-eqz v0, :cond_29a

    invoke-virtual {v0, v13}, Lk0/a;->c(Lk0/k;)I

    move-result v0

    :goto_298
    move v10, v0

    goto :goto_2de

    :cond_29a
    sub-float v0, v10, v21

    div-float v0, v0, v30

    add-float v15, v0, v21

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v0, v31

    move/from16 v3, v34

    const/4 v9, 0x0

    const/16 v20, 0x0

    goto/16 :goto_178

    :cond_2ad
    if-nez v0, :cond_2b1

    move v10, v15

    goto :goto_2b4

    :cond_2b1
    move-object v7, v0

    move/from16 v21, v15

    :goto_2b4
    sub-float v0, v10, v21

    div-float v0, v0, v30

    add-float v15, v0, v21

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v0, v31

    move/from16 v3, v34

    const/4 v9, 0x0

    goto/16 :goto_178

    :cond_2c5
    move-object/from16 v31, v0

    move/from16 v34, v3

    if-nez v7, :cond_2d0

    invoke-static {v4}, Lk0/b;->a(F)I

    move-result v0

    goto :goto_298

    :cond_2d0
    invoke-virtual {v7, v13}, Lk0/a;->c(Lk0/k;)I

    move-result v0

    goto :goto_298

    :goto_2d5
    invoke-static {v4}, Lk0/b;->a(F)I

    move-result v0

    goto :goto_298

    :cond_2da
    move-object/from16 v31, v0

    move/from16 v34, v3

    :goto_2de
    const v0, 0xffffff

    and-int/2addr v0, v10

    shl-int/lit8 v1, v11, 0x18

    or-int v10, v0, v1

    :goto_2e6
    add-int/lit8 v0, v8, 0x1

    array-length v1, v5

    const/16 v2, 0x8

    if-le v0, v1, :cond_2fc

    const/4 v1, 0x4

    if-gt v8, v1, :cond_2f3

    const/16 v1, 0x8

    goto :goto_2f5

    :cond_2f3
    mul-int/lit8 v1, v8, 0x2

    :goto_2f5
    new-array v1, v1, [I

    const/4 v14, 0x0

    invoke-static {v5, v14, v1, v14, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v5, v1

    :cond_2fc
    aput v10, v5, v8

    array-length v1, v6

    if-le v0, v1, :cond_31a

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getComponentType()Ljava/lang/Class;

    move-result-object v1

    const/4 v3, 0x4

    if-gt v8, v3, :cond_30d

    goto :goto_30f

    :cond_30d
    mul-int/lit8 v2, v8, 0x2

    :goto_30f
    invoke-static {v1, v2}, Ljava/lang/reflect/Array;->newInstance(Ljava/lang/Class;I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/Object;

    const/4 v14, 0x0

    invoke-static {v6, v14, v1, v14, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    move-object v6, v1

    :cond_31a
    aput-object v31, v6, v8

    check-cast v6, [[I

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move v8, v0

    move/from16 v3, v34

    const/4 v4, 0x1

    const/4 v7, 0x0

    move-object/from16 v0, p0

    goto/16 :goto_20

    :goto_32b
    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move/from16 v3, v34

    const/4 v4, 0x1

    const/4 v7, 0x0

    goto/16 :goto_20

    :cond_337
    new-array v0, v8, [I

    new-array v1, v8, [[I

    const/4 v14, 0x0

    invoke-static {v5, v14, v0, v14, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    invoke-static {v6, v14, v1, v14, v8}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    new-instance v2, Landroid/content/res/ColorStateList;

    invoke-direct {v2, v1, v0}, Landroid/content/res/ColorStateList;-><init>([[I[I)V

    return-object v2

    :cond_348
    new-instance v0, Lorg/xmlpull/v1/XmlPullParserException;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface/range {p1 .. p1}, Lorg/xmlpull/v1/XmlPullParser;->getPositionDescription()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ": invalid color state list tag "

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lorg/xmlpull/v1/XmlPullParserException;-><init>(Ljava/lang/String;)V

    throw v0
.end method
