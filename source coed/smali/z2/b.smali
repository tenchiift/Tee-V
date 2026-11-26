###### Class z2.b (z2.b)
.class public final Lz2/b;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f;


# instance fields
.field public final a:Lz2/r;

.field public final b:Lh3/l;

.field public final c:Lid/h;

.field public final d:Lz2/i;


# direct methods
.method public constructor <init>(Lz2/r;Lh3/l;Lid/i;Lz2/i;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lz2/b;->a:Lz2/r;

    iput-object p2, p0, Lz2/b;->b:Lh3/l;

    iput-object p3, p0, Lz2/b;->c:Lid/h;

    iput-object p4, p0, Lz2/b;->d:Lz2/i;

    return-void
.end method

.method public static b(Lz2/b;)Lz2/e;
    .registers 21

    move-object/from16 v0, p0

    new-instance v1, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v1}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    iget-object v2, v0, Lz2/b;->b:Lh3/l;

    new-instance v3, Lz2/b$a;

    iget-object v4, v0, Lz2/b;->a:Lz2/r;

    invoke-virtual {v4}, Lz2/r;->h()Lvd/g;

    move-result-object v5

    invoke-direct {v3, v5}, Lvd/n;-><init>(Lvd/i0;)V

    new-instance v5, Lvd/c0;

    invoke-direct {v5, v3}, Lvd/c0;-><init>(Lvd/i0;)V

    const/4 v6, 0x1

    iput-boolean v6, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    invoke-virtual {v5}, Lvd/c0;->peek()Lvd/c0;

    move-result-object v7

    new-instance v8, Lvd/c0$a;

    invoke-direct {v8, v7}, Lvd/c0$a;-><init>(Lvd/c0;)V

    const/4 v7, 0x0

    invoke-static {v8, v7, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    iget-object v8, v3, Lz2/b$a;->a:Ljava/lang/Exception;

    if-nez v8, :cond_2cf

    const/4 v8, 0x0

    iput-boolean v8, v1, Landroid/graphics/BitmapFactory$Options;->inJustDecodeBounds:Z

    sget-object v9, Lz2/j;->a:Landroid/graphics/Paint;

    iget-object v9, v1, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    iget-object v0, v0, Lz2/b;->d:Lz2/i;

    sget-object v10, Lz2/k;->a:Ljava/util/Set;

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/16 v11, 0x5a

    if-eqz v0, :cond_ac

    const/4 v12, 0x2

    if-eq v0, v6, :cond_4c

    if-ne v0, v12, :cond_46

    goto :goto_56

    :cond_46
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_4c
    if-eqz v9, :cond_ac

    sget-object v0, Lz2/k;->a:Ljava/util/Set;

    invoke-interface {v0, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_ac

    :goto_56
    new-instance v0, Lh1/a;

    new-instance v9, Lz2/h;

    invoke-virtual {v5}, Lvd/c0;->peek()Lvd/c0;

    move-result-object v13

    new-instance v14, Lvd/c0$a;

    invoke-direct {v14, v13}, Lvd/c0$a;-><init>(Lvd/c0;)V

    invoke-direct {v9, v14}, Lz2/h;-><init>(Ljava/io/InputStream;)V

    invoke-direct {v0, v9}, Lh1/a;-><init>(Lz2/h;)V

    new-instance v9, Lz2/g;

    const-string v13, "Orientation"

    invoke-virtual {v0, v13}, Lh1/a;->c(Ljava/lang/String;)Lh1/a$c;

    move-result-object v14

    if-nez v14, :cond_74

    goto :goto_7c

    :cond_74
    :try_start_74
    iget-object v15, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v14, v15}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v14
    :try_end_7a
    .catch Ljava/lang/NumberFormatException; {:try_start_74 .. :try_end_7a} :catch_7b

    goto :goto_7d

    :catch_7b
    nop

    :goto_7c
    const/4 v14, 0x1

    :goto_7d
    if-eq v14, v12, :cond_8a

    const/4 v12, 0x7

    if-eq v14, v12, :cond_8a

    const/4 v12, 0x4

    if-eq v14, v12, :cond_8a

    const/4 v12, 0x5

    if-eq v14, v12, :cond_8a

    const/4 v12, 0x0

    goto :goto_8b

    :cond_8a
    const/4 v12, 0x1

    :goto_8b
    invoke-virtual {v0, v13}, Lh1/a;->c(Ljava/lang/String;)Lh1/a$c;

    move-result-object v13

    if-nez v13, :cond_92

    goto :goto_9a

    :cond_92
    :try_start_92
    iget-object v0, v0, Lh1/a;->e:Ljava/nio/ByteOrder;

    invoke-virtual {v13, v0}, Lh1/a$c;->e(Ljava/nio/ByteOrder;)I

    move-result v0
    :try_end_98
    .catch Ljava/lang/NumberFormatException; {:try_start_92 .. :try_end_98} :catch_99

    goto :goto_9b

    :catch_99
    nop

    :goto_9a
    const/4 v0, 0x1

    :goto_9b
    packed-switch v0, :pswitch_data_2d0

    const/4 v0, 0x0

    goto :goto_a8

    :pswitch_a0
    const/16 v0, 0x5a

    goto :goto_a8

    :pswitch_a3
    const/16 v0, 0x10e

    goto :goto_a8

    :pswitch_a6
    const/16 v0, 0xb4

    :goto_a8
    invoke-direct {v9, v12, v0}, Lz2/g;-><init>(ZI)V

    goto :goto_ae

    :cond_ac
    sget-object v9, Lz2/g;->c:Lz2/g;

    :goto_ae
    iget v0, v9, Lz2/g;->b:I

    iget-boolean v9, v9, Lz2/g;->a:Z

    iget-object v12, v3, Lz2/b$a;->a:Ljava/lang/Exception;

    if-nez v12, :cond_2ce

    iput-boolean v8, v1, Landroid/graphics/BitmapFactory$Options;->inMutable:Z

    sget v12, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v13, 0x1a

    if-lt v12, v13, :cond_c4

    iget-object v14, v2, Lh3/l;->c:Landroid/graphics/ColorSpace;

    if-eqz v14, :cond_c4

    iput-object v14, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredColorSpace:Landroid/graphics/ColorSpace;

    :cond_c4
    iget-boolean v14, v2, Lh3/l;->h:Z

    iget-object v15, v2, Lh3/l;->a:Landroid/content/Context;

    iget-object v7, v2, Lh3/l;->d:Li3/g;

    iput-boolean v14, v1, Landroid/graphics/BitmapFactory$Options;->inPremultiplied:Z

    iget-object v14, v2, Lh3/l;->b:Landroid/graphics/Bitmap$Config;

    if-nez v9, :cond_d2

    if-lez v0, :cond_dc

    :cond_d2
    if-eqz v14, :cond_da

    invoke-static {v14}, Lm3/a;->b(Landroid/graphics/Bitmap$Config;)Z

    move-result v16

    if-eqz v16, :cond_dc

    :cond_da
    sget-object v14, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :cond_dc
    iget-boolean v8, v2, Lh3/l;->g:Z

    if-eqz v8, :cond_f0

    sget-object v8, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    if-ne v14, v8, :cond_f0

    iget-object v8, v1, Landroid/graphics/BitmapFactory$Options;->outMimeType:Ljava/lang/String;

    const-string v10, "image/jpeg"

    invoke-static {v8, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_f0

    sget-object v14, Landroid/graphics/Bitmap$Config;->RGB_565:Landroid/graphics/Bitmap$Config;

    :cond_f0
    if-lt v12, v13, :cond_fd

    iget-object v8, v1, Landroid/graphics/BitmapFactory$Options;->outConfig:Landroid/graphics/Bitmap$Config;

    sget-object v10, Landroid/graphics/Bitmap$Config;->RGBA_F16:Landroid/graphics/Bitmap$Config;

    if-ne v8, v10, :cond_fd

    sget-object v8, Landroid/graphics/Bitmap$Config;->HARDWARE:Landroid/graphics/Bitmap$Config;

    if-eq v14, v8, :cond_fd

    move-object v14, v10

    :cond_fd
    iput-object v14, v1, Landroid/graphics/BitmapFactory$Options;->inPreferredConfig:Landroid/graphics/Bitmap$Config;

    invoke-virtual {v4}, Lz2/r;->d()Lz2/r$a;

    move-result-object v4

    instance-of v8, v4, Lz2/s;

    if-eqz v8, :cond_129

    sget-object v8, Li3/g;->c:Li3/g;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_129

    iput v6, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    iput-boolean v6, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    check-cast v4, Lz2/s;

    iget v2, v4, Lz2/s;->c:I

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    invoke-virtual {v15}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v2

    iget v2, v2, Landroid/util/DisplayMetrics;->densityDpi:I

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I

    move-object v10, v15

    :cond_126
    :goto_126
    const/4 v2, 0x0

    goto/16 :goto_1f3

    :cond_129
    iget v4, v1, Landroid/graphics/BitmapFactory$Options;->outWidth:I

    if-lez v4, :cond_131

    iget v8, v1, Landroid/graphics/BitmapFactory$Options;->outHeight:I

    if-gtz v8, :cond_135

    :cond_131
    move-object v10, v15

    const/4 v14, 0x1

    goto/16 :goto_1ee

    :cond_135
    const/16 v10, 0x10e

    if-eq v0, v11, :cond_13e

    if-ne v0, v10, :cond_13c

    goto :goto_13e

    :cond_13c
    move v12, v4

    goto :goto_13f

    :cond_13e
    :goto_13e
    move v12, v8

    :goto_13f
    if-eq v0, v11, :cond_145

    if-ne v0, v10, :cond_144

    goto :goto_145

    :cond_144
    move v4, v8

    :cond_145
    :goto_145
    iget-object v8, v2, Lh3/l;->e:Li3/f;

    sget-object v10, Li3/g;->c:Li3/g;

    invoke-static {v7, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_151

    move v13, v12

    goto :goto_157

    :cond_151
    iget-object v13, v7, Li3/g;->a:Li3/a;

    invoke-static {v13, v8}, Lm3/j;->e(Li3/a;Li3/f;)I

    move-result v13

    :goto_157
    invoke-static {v7, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_15f

    move v7, v4

    goto :goto_165

    :cond_15f
    iget-object v7, v7, Li3/g;->b:Li3/a;

    invoke-static {v7, v8}, Lm3/j;->e(Li3/a;Li3/f;)I

    move-result v7

    :goto_165
    div-int v10, v12, v13

    invoke-static {v10}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v10

    div-int v14, v4, v7

    invoke-static {v14}, Ljava/lang/Integer;->highestOneBit(I)I

    move-result v14

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v11

    if-eqz v11, :cond_184

    if-ne v11, v6, :cond_17e

    invoke-static {v10, v14}, Ljava/lang/Math;->max(II)I

    move-result v10

    goto :goto_188

    :cond_17e
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_184
    invoke-static {v10, v14}, Ljava/lang/Math;->min(II)I

    move-result v10

    :goto_188
    if-ge v10, v6, :cond_18b

    const/4 v10, 0x1

    :cond_18b
    iput v10, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    int-to-double v11, v12

    move/from16 v17, v7

    int-to-double v6, v10

    div-double/2addr v11, v6

    move-object v10, v15

    int-to-double v14, v4

    div-double/2addr v14, v6

    int-to-double v6, v13

    move-wide/from16 v18, v6

    move/from16 v4, v17

    int-to-double v6, v4

    div-double v11, v18, v11

    div-double/2addr v6, v14

    invoke-virtual {v8}, Ljava/lang/Enum;->ordinal()I

    move-result v4

    if-eqz v4, :cond_1b2

    const/4 v14, 0x1

    if-ne v4, v14, :cond_1ac

    invoke-static {v11, v12, v6, v7}, Ljava/lang/Math;->min(DD)D

    move-result-wide v6

    goto :goto_1b6

    :cond_1ac
    new-instance v0, Lcc/h;

    invoke-direct {v0}, Ljava/lang/RuntimeException;-><init>()V

    throw v0

    :cond_1b2
    invoke-static {v11, v12, v6, v7}, Ljava/lang/Math;->max(DD)D

    move-result-wide v6

    :goto_1b6
    iget-boolean v2, v2, Lh3/l;->f:Z

    const-wide/high16 v11, 0x3ff0000000000000L    # 1.0

    if-eqz v2, :cond_1c1

    cmpl-double v2, v6, v11

    if-lez v2, :cond_1c1

    move-wide v6, v11

    :cond_1c1
    cmpg-double v2, v6, v11

    if-nez v2, :cond_1c7

    const/4 v2, 0x1

    goto :goto_1c8

    :cond_1c7
    const/4 v2, 0x0

    :goto_1c8
    xor-int/lit8 v4, v2, 0x1

    iput-boolean v4, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    if-nez v2, :cond_126

    const v2, 0x7fffffff

    cmpl-double v4, v6, v11

    if-lez v4, :cond_1e1

    int-to-double v11, v2

    div-double/2addr v11, v6

    invoke-static {v11, v12}, La4/b;->l(D)I

    move-result v4

    iput v4, v1, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I

    goto/16 :goto_126

    :cond_1e1
    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inDensity:I

    int-to-double v11, v2

    mul-double v11, v11, v6

    invoke-static {v11, v12}, La4/b;->l(D)I

    move-result v2

    iput v2, v1, Landroid/graphics/BitmapFactory$Options;->inTargetDensity:I

    goto/16 :goto_126

    :goto_1ee
    iput v14, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v2, 0x0

    iput-boolean v2, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    :goto_1f3
    :try_start_1f3
    new-instance v4, Lvd/c0$a;

    invoke-direct {v4, v5}, Lvd/c0$a;-><init>(Lvd/c0;)V

    const/4 v6, 0x0

    invoke-static {v4, v6, v1}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;Landroid/graphics/Rect;Landroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v4
    :try_end_1fd
    .catchall {:try_start_1f3 .. :try_end_1fd} :catchall_2c6

    invoke-virtual {v5}, Lvd/c0;->close()V

    iget-object v3, v3, Lz2/b$a;->a:Ljava/lang/Exception;

    if-nez v3, :cond_2c5

    if-eqz v4, :cond_2bd

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v3

    iget v3, v3, Landroid/util/DisplayMetrics;->densityDpi:I

    invoke-virtual {v4, v3}, Landroid/graphics/Bitmap;->setDensity(I)V

    if-nez v9, :cond_217

    if-lez v0, :cond_2a1

    :cond_217
    new-instance v3, Landroid/graphics/Matrix;

    invoke-direct {v3}, Landroid/graphics/Matrix;-><init>()V

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    int-to-float v5, v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v5, v6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    div-float/2addr v7, v6

    if-eqz v9, :cond_233

    const/high16 v6, -0x40800000    # -1.0f

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-virtual {v3, v6, v8, v5, v7}, Landroid/graphics/Matrix;->postScale(FFFF)Z

    :cond_233
    if-lez v0, :cond_239

    int-to-float v6, v0

    invoke-virtual {v3, v6, v5, v7}, Landroid/graphics/Matrix;->postRotate(FFF)Z

    :cond_239
    new-instance v5, Landroid/graphics/RectF;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v7

    int-to-float v7, v7

    const/4 v8, 0x0

    invoke-direct {v5, v8, v8, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v3, v5}, Landroid/graphics/Matrix;->mapRect(Landroid/graphics/RectF;)Z

    iget v6, v5, Landroid/graphics/RectF;->left:F

    cmpg-float v7, v6, v8

    if-nez v7, :cond_25b

    iget v7, v5, Landroid/graphics/RectF;->top:F

    cmpg-float v7, v7, v8

    if-nez v7, :cond_25b

    :goto_258
    const/16 v5, 0x5a

    goto :goto_263

    :cond_25b
    neg-float v6, v6

    iget v5, v5, Landroid/graphics/RectF;->top:F

    neg-float v5, v5

    invoke-virtual {v3, v6, v5}, Landroid/graphics/Matrix;->postTranslate(FF)Z

    goto :goto_258

    :goto_263
    if-eq v0, v5, :cond_27f

    const/16 v5, 0x10e

    if-ne v0, v5, :cond_26a

    goto :goto_27f

    :cond_26a
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v6

    if-nez v6, :cond_27a

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :cond_27a
    invoke-static {v0, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    goto :goto_293

    :cond_27f
    :goto_27f
    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v5

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getConfig()Landroid/graphics/Bitmap$Config;

    move-result-object v6

    if-nez v6, :cond_28f

    sget-object v6, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    :cond_28f
    invoke-static {v0, v5, v6}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v0

    :goto_293
    new-instance v5, Landroid/graphics/Canvas;

    invoke-direct {v5, v0}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    sget-object v6, Lz2/j;->a:Landroid/graphics/Paint;

    invoke-virtual {v5, v4, v3, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Matrix;Landroid/graphics/Paint;)V

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->recycle()V

    move-object v4, v0

    :cond_2a1
    new-instance v0, Lz2/e;

    invoke-virtual {v10}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    new-instance v5, Landroid/graphics/drawable/BitmapDrawable;

    invoke-direct {v5, v3, v4}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    iget v3, v1, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    const/4 v14, 0x1

    if-gt v3, v14, :cond_2b8

    iget-boolean v1, v1, Landroid/graphics/BitmapFactory$Options;->inScaled:Z

    if-eqz v1, :cond_2b6

    goto :goto_2b8

    :cond_2b6
    const/4 v6, 0x0

    goto :goto_2b9

    :cond_2b8
    :goto_2b8
    const/4 v6, 0x1

    :goto_2b9
    invoke-direct {v0, v5, v6}, Lz2/e;-><init>(Landroid/graphics/drawable/Drawable;Z)V

    return-object v0

    :cond_2bd
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "BitmapFactory returned a null bitmap. Often this means BitmapFactory could not decode the image data read from the input source (e.g. network, disk, or memory) as it\'s not encoded as a valid image format."

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2c5
    throw v3

    :catchall_2c6
    move-exception v0

    move-object v1, v0

    :try_start_2c8
    throw v1
    :try_end_2c9
    .catchall {:try_start_2c8 .. :try_end_2c9} :catchall_2c9

    :catchall_2c9
    move-exception v0

    invoke-static {v5, v1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :cond_2ce
    throw v12

    :cond_2cf
    throw v8

    :pswitch_data_2d0
    .packed-switch 0x3
        :pswitch_a6
        :pswitch_a6
        :pswitch_a3
        :pswitch_a0
        :pswitch_a0
        :pswitch_a3
    .end packed-switch
.end method


# virtual methods
.method public final a(Lgc/d;)Ljava/lang/Object;
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/d<",
            "-",
            "Lz2/e;",
            ">;)",
            "Ljava/lang/Object;"
        }
    .end annotation

    instance-of v0, p1, Lz2/b$c;

    if-eqz v0, :cond_13

    move-object v0, p1

    check-cast v0, Lz2/b$c;

    iget v1, v0, Lz2/b$c;->e:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, Lz2/b$c;->e:I

    goto :goto_1a

    :cond_13
    new-instance v0, Lz2/b$c;

    check-cast p1, Lic/c;

    invoke-direct {v0, p0, p1}, Lz2/b$c;-><init>(Lz2/b;Lic/c;)V

    :goto_1a
    iget-object p1, v0, Lz2/b$c;->c:Ljava/lang/Object;

    iget v1, v0, Lz2/b$c;->e:I

    const/4 v2, 0x2

    const/4 v3, 0x1

    sget-object v4, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_45

    if-eq v1, v3, :cond_3a

    if-ne v1, v2, :cond_32

    iget-object v0, v0, Lz2/b$c;->a:Ljava/lang/Object;

    check-cast v0, Lid/h;

    :try_start_2c
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_2f
    .catchall {:try_start_2c .. :try_end_2f} :catchall_30

    goto :goto_70

    :catchall_30
    move-exception p1

    goto :goto_7a

    :cond_32
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_3a
    iget-object v1, v0, Lz2/b$c;->b:Lid/h;

    iget-object v3, v0, Lz2/b$c;->a:Ljava/lang/Object;

    check-cast v3, Lz2/b;

    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object p1, v1

    goto :goto_58

    :cond_45
    invoke-static {p1}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p0, v0, Lz2/b$c;->a:Ljava/lang/Object;

    iget-object p1, p0, Lz2/b;->c:Lid/h;

    iput-object p1, v0, Lz2/b$c;->b:Lid/h;

    iput v3, v0, Lz2/b$c;->e:I

    invoke-interface {p1, v0}, Lid/h;->a(Lz2/b$c;)Ljava/lang/Object;

    move-result-object v1

    if-ne v1, v4, :cond_57

    goto :goto_6c

    :cond_57
    move-object v3, p0

    :goto_58
    :try_start_58
    new-instance v1, Lah/c1;

    const/16 v5, 0x12

    invoke-direct {v1, v3, v5}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    iput-object p1, v0, Lz2/b$c;->a:Ljava/lang/Object;

    const/4 v3, 0x0

    iput-object v3, v0, Lz2/b$c;->b:Lid/h;

    iput v2, v0, Lz2/b$c;->e:I

    invoke-static {v1, v0}, Lh3/k;->e(Lpc/a;Lic/c;)Ljava/lang/Object;

    move-result-object v0
    :try_end_6a
    .catchall {:try_start_58 .. :try_end_6a} :catchall_76

    if-ne v0, v4, :cond_6d

    :goto_6c
    return-object v4

    :cond_6d
    move-object v6, v0

    move-object v0, p1

    move-object p1, v6

    :goto_70
    :try_start_70
    check-cast p1, Lz2/e;
    :try_end_72
    .catchall {:try_start_70 .. :try_end_72} :catchall_30

    invoke-interface {v0}, Lid/h;->release()V

    return-object p1

    :catchall_76
    move-exception v0

    move-object v6, v0

    move-object v0, p1

    move-object p1, v6

    :goto_7a
    invoke-interface {v0}, Lid/h;->release()V

    throw p1
.end method

###### Class z2.b.a (z2.b$a)
.class public final Lz2/b$a;
.super Lvd/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Ljava/lang/Exception;


# virtual methods
.method public final read(Lvd/e;J)J
    .registers 4

    :try_start_0
    invoke-super {p0, p1, p2, p3}, Lvd/n;->read(Lvd/e;J)J

    move-result-wide p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_4} :catch_5

    return-wide p1

    :catch_5
    move-exception p1

    iput-object p1, p0, Lz2/b$a;->a:Ljava/lang/Exception;

    throw p1
.end method

###### Class z2.b.C0403b (z2.b$b)
.class public final Lz2/b$b;
.super Ljava/lang/Object;

# interfaces
.implements Lz2/f$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lz2/i;

.field public final b:Lid/i;


# direct methods
.method public constructor <init>(ILz2/i;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lz2/b$b;->a:Lz2/i;

    sget p2, Lid/l;->a:I

    new-instance p2, Lid/i;

    invoke-direct {p2, p1}, Lid/i;-><init>(I)V

    iput-object p2, p0, Lz2/b$b;->b:Lid/i;

    return-void
.end method


# virtual methods
.method public final a(Lc3/m;Lh3/l;)Lz2/f;
    .registers 6

    new-instance v0, Lz2/b;

    iget-object p1, p1, Lc3/m;->a:Lz2/r;

    iget-object v1, p0, Lz2/b$b;->b:Lid/i;

    iget-object v2, p0, Lz2/b$b;->a:Lz2/i;

    invoke-direct {v0, p1, p2, v1, v2}, Lz2/b;-><init>(Lz2/r;Lh3/l;Lid/i;Lz2/i;)V

    return-object v0
.end method

.method public final equals(Ljava/lang/Object;)Z
    .registers 2

    instance-of p1, p1, Lz2/b$b;

    return p1
.end method

.method public final hashCode()I
    .registers 2

    const-class v0, Lz2/b$b;

    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    return v0
.end method

###### Class z2.b.c (z2.b$c)
.class public final Lz2/b$c;
.super Lic/c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation runtime Lic/e;
    c = "coil.decode.BitmapFactoryDecoder"
    f = "BitmapFactoryDecoder.kt"
    l = {
        0xe7,
        0x2e
    }
    m = "decode"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Lid/h;

.field public synthetic c:Ljava/lang/Object;

.field public final synthetic d:Lz2/b;

.field public e:I


# direct methods
.method public constructor <init>(Lz2/b;Lic/c;)V
    .registers 3

    iput-object p1, p0, Lz2/b$c;->d:Lz2/b;

    invoke-direct {p0, p2}, Lic/c;-><init>(Lgc/d;)V

    return-void
.end method


# virtual methods
.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iput-object p1, p0, Lz2/b$c;->c:Ljava/lang/Object;

    iget p1, p0, Lz2/b$c;->e:I

    const/high16 v0, -0x80000000

    or-int/2addr p1, v0

    iput p1, p0, Lz2/b$c;->e:I

    iget-object p1, p0, Lz2/b$c;->d:Lz2/b;

    invoke-virtual {p1, p0}, Lz2/b;->a(Lgc/d;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method
