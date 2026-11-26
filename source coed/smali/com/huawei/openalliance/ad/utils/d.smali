###### Class com.huawei.openalliance.ad.utils.d (com.huawei.openalliance.ad.utils.d)
.class public abstract Lcom/huawei/openalliance/ad/utils/d;
.super Ljava/lang/Object;


# static fields
.field private static final B:I = 0x51

.field private static final C:I = 0x5a

.field private static final Code:I = 0x20

.field private static final D:I = 0x28f

.field private static final F:I = 0x2d0

.field private static final I:I = 0x44

.field private static final L:I = 0x278

.field private static final S:I = 0x190

.field private static final V:I = 0x32

.field private static final Z:I = 0x3c

.field private static final a:I = 0x20e

.field private static final b:I = 0x1b0

.field private static final c:I = 0x140

.field private static final d:I = 0x1d4

.field private static final e:I = 0x2d8

.field private static final f:F = 0.15f

.field private static final g:F = 0.12362637f

.field private static final h:F = 0.12820514f

.field private static final i:F = 0.15625f

.field private static final j:Ljava/lang/String; = "ex_splash_func_status"

.field private static final k:Ljava/lang/String; = "ex_splash_list"

.field private static final l:Ljava/lang/String; = "ex_splash_block_list"

.field private static final m:Ljava/lang/String; = "d"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->Code(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->V(Landroid/content/Context;)I

    move-result p0

    if-le v0, p0, :cond_f

    return v0

    :cond_f
    return p0
.end method

.method public static B(Landroid/content/Context;I)I
    .registers 2

    if-nez p1, :cond_7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result p0

    return p0

    :cond_7
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static C(Landroid/content/Context;I)I
    .registers 2

    if-nez p1, :cond_7

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result p0

    return p0

    :cond_7
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->B(Landroid/content/Context;)I

    move-result p0

    return p0
.end method

.method public static C(Landroid/content/Context;)Landroid/util/DisplayMetrics;
    .registers 3

    new-instance v0, Landroid/util/DisplayMetrics;

    invoke-direct {v0}, Landroid/util/DisplayMetrics;-><init>()V

    if-nez p0, :cond_8

    goto :goto_12

    :cond_8
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-nez p0, :cond_13

    :goto_12
    return-object v0

    :cond_13
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    return-object v0
.end method

.method public static Code(II)I
    .registers 3

    int-to-float p1, p1

    const v0, 0x3e19999a    # 0.15f

    mul-float p1, p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/16 v0, 0x5a

    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    const/16 v0, 0x1b0

    if-gt p0, v0, :cond_1e

    int-to-float p0, p0

    const/high16 v0, 0x3e200000    # 0.15625f

    :goto_17
    mul-float p0, p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    goto :goto_3a

    :cond_1e
    const/16 v0, 0x20e

    if-gt p0, v0, :cond_25

    const/16 p0, 0x44

    goto :goto_3a

    :cond_25
    const/16 v0, 0x278

    if-gt p0, v0, :cond_2e

    int-to-float p0, p0

    const v0, 0x3e034835

    goto :goto_17

    :cond_2e
    const/16 v0, 0x28f

    if-gt p0, v0, :cond_35

    const/16 p0, 0x51

    goto :goto_3a

    :cond_35
    int-to-float p0, p0

    const v0, 0x3dfd2fd3

    goto :goto_17

    :goto_3a
    invoke-static {p0, p1}, Ljava/lang/Math;->min(II)I

    move-result p0

    const/16 p1, 0x32

    invoke-static {p0, p1}, Ljava/lang/Math;->max(II)I

    move-result p0

    return p0
.end method

.method public static Code(Landroid/content/Context;)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->C(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    return p0
.end method

.method public static Code(Landroid/content/Context;I)I
    .registers 3

    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result p1

    if-nez p1, :cond_9

    const/4 p0, 0x0

    return p0

    :cond_9
    const/16 v0, 0x1b0

    if-gt p1, v0, :cond_10

    const/16 p1, 0x32

    goto :goto_19

    :cond_10
    const/16 v0, 0x278

    if-gt p1, v0, :cond_17

    const/16 p1, 0x3c

    goto :goto_19

    :cond_17
    const/16 p1, 0x5a

    :goto_19
    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method private static Code(Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;II)I
    .registers 5

    if-nez p2, :cond_4

    iget p2, p1, Landroid/content/res/Configuration;->orientation:I

    :cond_4
    iget p1, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    if-le p1, p0, :cond_c

    move v0, p1

    goto :goto_d

    :cond_c
    move v0, p0

    :goto_d
    if-ge p1, p0, :cond_10

    goto :goto_11

    :cond_10
    move p1, p0

    :goto_11
    const/4 p0, 0x1

    if-ne p2, p0, :cond_16

    sub-int/2addr v0, p3

    return v0

    :cond_16
    return p1
.end method

.method public static Code()Ljava/lang/String;
    .registers 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static Code(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    sget-object v0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object p0, v1, v2

    const-string v2, "convert content down method to downloadSource: %s"

    invoke-static {v0, v2, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Ljava/lang/String;)Z

    move-result v0

    const-string v1, "0"

    if-eqz v0, :cond_16

    return-object v1

    :cond_16
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v2, "2"

    packed-switch v0, :pswitch_data_42

    goto :goto_40

    :pswitch_20
    const-string v0, "5"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    goto :goto_31

    :pswitch_29
    const-string v0, "4"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    :goto_31
    return-object v2

    :pswitch_32
    const-string v0, "3"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_40

    const-string p0, "1"

    return-object p0

    :pswitch_3d
    invoke-virtual {p0, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    :cond_40
    :goto_40
    return-object v1

    nop

    :pswitch_data_42
    .packed-switch 0x32
        :pswitch_3d
        :pswitch_32
        :pswitch_29
        :pswitch_20
    .end packed-switch
.end method

.method private static Code(Lcom/huawei/openalliance/ad/utils/ap;Landroid/content/Context;)V
    .registers 3

    new-instance v0, Lcom/huawei/openalliance/ad/utils/d$1;

    invoke-direct {v0, p1, p0}, Lcom/huawei/openalliance/ad/utils/d$1;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ap;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/d;)Z
    .registers 2

    if-nez p1, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-interface {p1}, Lcom/huawei/openalliance/ad/inter/data/d;->m()Lcom/huawei/openalliance/ad/inter/data/AdContentData;

    move-result-object p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p0

    return p0
.end method

.method public static D(Landroid/content/Context;)I
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->C(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v2, v1, Landroid/util/DisplayMetrics;->density:F

    const/4 v3, 0x0

    cmpl-float v2, v2, v3

    if-nez v2, :cond_10

    return v0

    :cond_10
    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-float v1, v1

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result v1

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;I)I

    move-result p0

    if-eqz v1, :cond_25

    if-nez p0, :cond_20

    goto :goto_25

    :cond_20
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/utils/d;->Code(II)I

    move-result p0

    return p0

    :cond_25
    :goto_25
    return v0
.end method

.method public static F(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->D(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static I(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->Z(Landroid/content/Context;)I

    move-result v0

    int-to-float v0, v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static I(Landroid/content/Context;I)I
    .registers 3

    int-to-float p1, p1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->C(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p0

    const/4 v0, 0x1

    invoke-static {v0, p1, p0}, Landroid/util/TypedValue;->applyDimension(IFLandroid/util/DisplayMetrics;)F

    move-result p0

    float-to-int p0, p0

    return p0
.end method

.method public static I()Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    const-string v2, "HONOR"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1b

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1f

    if-lt v1, v2, :cond_1b

    sget v1, Lcom/hihonor/android/os/Build$VERSION;->MAGIC_SDK_INT:I
    :try_end_13
    .catchall {:try_start_1 .. :try_end_13} :catchall_19

    const/16 v2, 0x21

    if-lt v1, v2, :cond_1b

    const/4 v0, 0x1

    return v0

    :catchall_19
    move-exception v1

    goto :goto_1c

    :cond_1b
    return v0

    :goto_1c
    sget-object v2, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v1

    const-string v3, "isHonor6UpPhone Error:"

    invoke-virtual {v3, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    return v0
.end method

.method public static L(Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_62

    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_62

    :try_start_d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "ex_splash_block_list"

    invoke-static {v2, v3}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3
    :try_end_1b
    .catchall {:try_start_d .. :try_end_1b} :catchall_2e

    const-string v4, ";"

    if-nez v3, :cond_30

    :try_start_1f
    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_30

    return v0

    :catchall_2e
    move-exception p0

    goto :goto_5b

    :cond_30
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    const-string v3, "ex_splash_func_status"

    invoke-static {v2, v3, v0}, Landroid/provider/Settings$Global;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result v2

    if-nez v2, :cond_3d

    return v0

    :cond_3d
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v2, "ex_splash_list"

    invoke-static {p0, v2}, Landroid/provider/Settings$Global;->getString(Landroid/content/ContentResolver;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-eqz v2, :cond_4e

    return v0

    :cond_4e
    invoke-virtual {p0, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result p0
    :try_end_5a
    .catchall {:try_start_1f .. :try_end_5a} :catchall_2e

    return p0

    :goto_5b
    sget-object v1, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    const-string v2, "exception happen: "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :cond_62
    return v0
.end method

.method public static S(Landroid/content/Context;)I
    .registers 3

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    iget v0, p0, Landroid/util/DisplayMetrics;->heightPixels:I

    int-to-float v0, v0

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr v0, p0

    float-to-int v0, v0

    const/16 v1, 0x2d0

    if-le v0, v1, :cond_1a

    const/16 v0, 0x5a

    goto :goto_23

    :cond_1a
    const/16 v1, 0x190

    if-le v0, v1, :cond_21

    const/16 v0, 0x32

    goto :goto_23

    :cond_21
    const/16 v0, 0x20

    :goto_23
    int-to-float v0, v0

    mul-float v0, v0, p0

    float-to-int p0, v0

    return p0
.end method

.method public static S(Landroid/content/Context;I)Z
    .registers 4

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eq p1, v1, :cond_14

    sget-object p0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    const-string p1, "ad type %s not support kit preload"

    invoke-static {p0, p1, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    return v0

    :cond_14
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/m;->B(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_28

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/m;->C(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_28

    sget-object p0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    const-string p1, "kit preload only support phone or pad"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_28
    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->B(Landroid/content/Context;)Z

    move-result p1

    if-nez p1, :cond_36

    sget-object p0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    const-string p1, "kit preload only support inner device"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_36
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/m;->I()Z

    move-result p1

    if-eqz p1, :cond_44

    sget-object p0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    const-string p1, "kit preload not support eink"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_44
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;)Z

    move-result p0

    if-nez p0, :cond_52

    sget-object p0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    const-string p1, "hms not installed"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    return v0

    :cond_52
    return v1
.end method

.method public static V(Landroid/content/Context;)I
    .registers 1

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->C(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object p0

    iget p0, p0, Landroid/util/DisplayMetrics;->widthPixels:I

    return p0
.end method

.method public static V(Landroid/content/Context;I)I
    .registers 3

    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->I(Landroid/content/Context;F)I

    move-result p1

    if-nez p1, :cond_9

    const/4 p0, 0x0

    return p0

    :cond_9
    const/16 v0, 0x1b0

    if-gt p1, v0, :cond_10

    const/16 p1, 0x140

    goto :goto_19

    :cond_10
    const/16 v0, 0x278

    if-gt p1, v0, :cond_17

    const/16 p1, 0x1d4

    goto :goto_19

    :cond_17
    const/16 p1, 0x2d8

    :goto_19
    int-to-float p1, p1

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/w;->V(Landroid/content/Context;F)I

    move-result p0

    return p0
.end method

.method public static V()Ljava/lang/String;
    .registers 2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "-"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v1}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method public static Z(Landroid/content/Context;)I
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->Code(Landroid/content/Context;)I

    move-result v0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->V(Landroid/content/Context;)I

    move-result p0

    if-le v0, p0, :cond_f

    return p0

    :cond_f
    return v0
.end method

.method public static Z(Landroid/content/Context;I)I
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->C(Landroid/content/Context;)Landroid/util/DisplayMetrics;

    move-result-object v1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    if-nez v2, :cond_f

    return v0

    :cond_f
    invoke-virtual {v2}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v2

    if-nez v2, :cond_16

    return v0

    :cond_16
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/content/Context;)I

    move-result p0

    invoke-static {v1, v2, p1, p0}, Lcom/huawei/openalliance/ad/utils/d;->Code(Landroid/util/DisplayMetrics;Landroid/content/res/Configuration;II)I

    move-result p0

    int-to-float p0, p0

    iget p1, v1, Landroid/util/DisplayMetrics;->density:F

    div-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    return p0
.end method

.method public static synthetic Z()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    return-object v0
.end method

.method public static a(Landroid/content/Context;)F
    .registers 2

    const-string v0, "getDensity fail"

    :try_start_2
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p0

    if-eqz p0, :cond_14

    iget p0, p0, Landroid/util/DisplayMetrics;->density:F
    :try_end_e
    .catch Ljava/lang/RuntimeException; {:try_start_2 .. :try_end_e} :catch_f
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_e} :catch_f

    return p0

    :catch_f
    sget-object p0, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    const/4 p0, 0x0

    return p0
.end method

.method public static b(Landroid/content/Context;)I
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "secure_gesture_navigation"

    invoke-static {p0, v1, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;I)I

    move-result p0
    :try_end_b
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    return p0

    :catchall_c
    move-exception p0

    sget-object v1, Lcom/huawei/openalliance/ad/utils/d;->m:Ljava/lang/String;

    const-string v2, "exception happen: "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public static c(Landroid/content/Context;)Ljava/lang/String;
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/openalliance/ad/utils/d;->Code(Lcom/huawei/openalliance/ad/utils/ap;Landroid/content/Context;)V

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->I()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static d(Landroid/content/Context;)Ljava/lang/Integer;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/utils/ap;->b()Ljava/lang/Integer;

    move-result-object v0

    if-nez v0, :cond_16

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/w;->b(Landroid/content/Context;)Ljava/lang/Integer;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/utils/d$2;

    invoke-direct {v1, p0, v0}, Lcom/huawei/openalliance/ad/utils/d$2;-><init>(Landroid/content/Context;Ljava/lang/Integer;)V

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/g;->I(Ljava/lang/Runnable;)V

    :cond_16
    return-object v0
.end method

###### Class com.huawei.openalliance.ad.utils.d.AnonymousClass1 (com.huawei.openalliance.ad.utils.d$1)
.class final Lcom/huawei/openalliance/ad/utils/d$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/openalliance/ad/utils/ap;


# direct methods
.method public constructor <init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/ap;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/d$1;->Code:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/d$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/d$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ipc/g;->V(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ipc/g;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/utils/d$1$1;

    invoke-direct {v1, p0}, Lcom/huawei/openalliance/ad/utils/d$1$1;-><init>(Lcom/huawei/openalliance/ad/utils/d$1;)V

    const-class v2, Ljava/lang/String;

    const-string v3, "queryAdvertiserID"

    const-string v4, ""

    invoke-virtual {v0, v3, v4, v1, v2}, Lcom/huawei/openalliance/ad/ipc/g;->Code(Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/Class;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.d.AnonymousClass1.C01811 (com.huawei.openalliance.ad.utils.d$1$1)
.class Lcom/huawei/openalliance/ad/utils/d$1$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/utils/d$1;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/utils/d$1;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/d$1$1;->Code:Lcom/huawei/openalliance/ad/utils/d$1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onRemoteCallResult(Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/CallResult;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/CallResult<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getCode()I

    move-result p1

    const/16 v0, 0xc8

    if-ne p1, v0, :cond_1f

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/d;->Z()Ljava/lang/String;

    move-result-object p1

    const-string v0, "requestUuid success"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/d$1$1;->Code:Lcom/huawei/openalliance/ad/utils/d$1;

    iget-object p1, p1, Lcom/huawei/openalliance/ad/utils/d$1;->V:Lcom/huawei/openalliance/ad/utils/ap;

    invoke-virtual {p2}, Lcom/huawei/openalliance/ad/ipc/CallResult;->getData()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Ljava/lang/String;)V

    return-void

    :cond_1f
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/d;->Z()Ljava/lang/String;

    move-result-object p1

    const-string p2, "requestUuid failed"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.utils.d.AnonymousClass2 (com.huawei.openalliance.ad.utils.d$2)
.class final Lcom/huawei/openalliance/ad/utils/d$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Ljava/lang/Integer;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ljava/lang/Integer;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/d$2;->Code:Landroid/content/Context;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/d$2;->V:Ljava/lang/Integer;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/d$2;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Landroid/content/Context;)Lcom/huawei/openalliance/ad/utils/ap;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/utils/d$2;->V:Ljava/lang/Integer;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/utils/ap;->Code(Ljava/lang/Integer;)V

    return-void
.end method
