###### Class com.huawei.openalliance.ad.ppskit.utils.bi (com.huawei.openalliance.ad.ppskit.utils.bi)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/bi;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "BlurUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Landroid/graphics/Bitmap;FF)Landroid/graphics/Bitmap;
    .registers 9

    const-string v0, "blur drawable exception"

    const/4 v1, 0x0

    cmpg-float v1, p2, v1

    if-lez v1, :cond_a8

    const/high16 v1, 0x41c80000    # 25.0f

    cmpl-float v1, p2, v1

    if-gtz v1, :cond_a8

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v1, p3, v1

    if-ltz v1, :cond_a8

    const/4 v1, 0x0

    :try_start_14
    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v2

    int-to-float v2, v2

    div-float/2addr v2, p3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    invoke-virtual {p1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v3, p3

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result p3

    const/4 v3, 0x0

    invoke-static {p1, v2, p3, v3}, Landroid/graphics/Bitmap;->createScaledBitmap(Landroid/graphics/Bitmap;IIZ)Landroid/graphics/Bitmap;

    move-result-object p1
    :try_end_2d
    .catchall {:try_start_14 .. :try_end_2d} :catchall_73

    :try_start_2d
    invoke-static {p0}, Landroid/renderscript/RenderScript;->create(Landroid/content/Context;)Landroid/renderscript/RenderScript;

    move-result-object p0
    :try_end_31
    .catchall {:try_start_2d .. :try_end_31} :catchall_6e

    :try_start_31
    invoke-static {p0}, Landroid/renderscript/Element;->U8_4(Landroid/renderscript/RenderScript;)Landroid/renderscript/Element;

    move-result-object p3

    invoke-static {p0, p3}, Landroid/renderscript/ScriptIntrinsicBlur;->create(Landroid/renderscript/RenderScript;Landroid/renderscript/Element;)Landroid/renderscript/ScriptIntrinsicBlur;

    move-result-object p3
    :try_end_39
    .catchall {:try_start_31 .. :try_end_39} :catchall_6a

    :try_start_39
    invoke-static {p0, p1}, Landroid/renderscript/Allocation;->createFromBitmap(Landroid/renderscript/RenderScript;Landroid/graphics/Bitmap;)Landroid/renderscript/Allocation;

    move-result-object v2
    :try_end_3d
    .catchall {:try_start_39 .. :try_end_3d} :catchall_65

    :try_start_3d
    invoke-virtual {v2}, Landroid/renderscript/Allocation;->getType()Landroid/renderscript/Type;

    move-result-object v3

    invoke-static {p0, v3}, Landroid/renderscript/Allocation;->createTyped(Landroid/renderscript/RenderScript;Landroid/renderscript/Type;)Landroid/renderscript/Allocation;

    move-result-object v1

    invoke-virtual {p3, p2}, Landroid/renderscript/ScriptIntrinsicBlur;->setRadius(F)V

    invoke-virtual {p3, v2}, Landroid/renderscript/ScriptIntrinsicBlur;->setInput(Landroid/renderscript/Allocation;)V

    invoke-virtual {p3, v1}, Landroid/renderscript/ScriptIntrinsicBlur;->forEach(Landroid/renderscript/Allocation;)V

    invoke-virtual {v1, p1}, Landroid/renderscript/Allocation;->copyTo(Landroid/graphics/Bitmap;)V
    :try_end_51
    .catchall {:try_start_3d .. :try_end_51} :catchall_60

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    if-eqz p0, :cond_5f

    invoke-virtual {p0}, Landroid/renderscript/RenderScript;->destroy()V

    :cond_5f
    return-object p1

    :catchall_60
    move-exception p2

    move-object v4, v1

    move-object v1, p0

    move-object p0, v4

    goto :goto_78

    :catchall_65
    move-exception p2

    move-object v2, v1

    :goto_67
    move-object v1, p0

    move-object p0, v2

    goto :goto_78

    :catchall_6a
    move-exception p2

    move-object p3, v1

    move-object v2, p3

    goto :goto_67

    :catchall_6e
    move-exception p2

    move-object p0, v1

    move-object p3, p0

    :goto_71
    move-object v2, p3

    goto :goto_78

    :catchall_73
    move-exception p2

    move-object p0, v1

    move-object p1, p0

    move-object p3, p1

    goto :goto_71

    :goto_78
    :try_start_78
    const-string v3, "BlurUtil"

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p2

    invoke-virtual {p2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {v0, p2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {v3, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_89
    .catchall {:try_start_78 .. :try_end_89} :catchall_98

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    if-eqz v1, :cond_97

    invoke-virtual {v1}, Landroid/renderscript/RenderScript;->destroy()V

    :cond_97
    return-object p1

    :catchall_98
    move-exception p1

    invoke-static {v2}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    invoke-static {p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/renderscript/BaseObj;)V

    if-eqz v1, :cond_a7

    invoke-virtual {v1}, Landroid/renderscript/RenderScript;->destroy()V

    :cond_a7
    throw p1

    :cond_a8
    new-instance p0, Ljava/lang/IllegalArgumentException;

    const-string p1, "ensure blurRadius in (0, 25] and scaleRatio >= 1"

    invoke-direct {p0, p1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p0
.end method

.method private static a(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;
    .registers 3

    new-instance v0, Landroid/graphics/drawable/BitmapDrawable;

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-direct {v0, p0, p1}, Landroid/graphics/drawable/BitmapDrawable;-><init>(Landroid/content/res/Resources;Landroid/graphics/Bitmap;)V

    return-object v0
.end method

.method public static a(Landroid/content/Context;Landroid/graphics/drawable/Drawable;FF)Landroid/graphics/drawable/Drawable;
    .registers 8

    const-string v0, "BlurUtil"

    const/4 v1, 0x0

    :try_start_3
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bk;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/content/Context;Landroid/graphics/Bitmap;FF)Landroid/graphics/Bitmap;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bi;->a(Landroid/content/Context;Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Drawable;

    move-result-object v1

    const-string p0, "blurDrawable: duration %s"

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide p1

    sub-long/2addr p1, v2

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 p3, 0x0

    aput-object p1, p2, p3

    invoke-static {v0, p0, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V
    :try_end_27
    .catch Ljava/lang/OutOfMemoryError; {:try_start_3 .. :try_end_27} :catch_2f
    .catchall {:try_start_3 .. :try_end_27} :catchall_28

    return-object v1

    :catchall_28
    move-exception p0

    const-string p1, "blur drawable exception "

    invoke-static {p1, v0, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_34

    :catch_2f
    const-string p0, "OOM blur image"

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    :goto_34
    return-object v1
.end method

.method private static a(Landroid/renderscript/BaseObj;)V
    .registers 1

    if-eqz p0, :cond_5

    invoke-virtual {p0}, Landroid/renderscript/BaseObj;->destroy()V

    :cond_5
    return-void
.end method
