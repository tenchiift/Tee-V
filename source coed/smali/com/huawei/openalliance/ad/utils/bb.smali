###### Class com.huawei.openalliance.ad.utils.bb (com.huawei.openalliance.ad.utils.bb)
.class public abstract Lcom/huawei/openalliance/ad/utils/bb;
.super Ljava/lang/Object;


# static fields
.field private static final B:I = 0x21

.field public static final Code:Ljava/lang/String; = "zh-CN"

.field private static final I:Ljava/lang/String; = "display_notch_status"

.field private static final V:Ljava/lang/String; = "bb"

.field private static final Z:I


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static B()Z
    .registers 3

    const-string v0, "ro.product.locale.region"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    const-string v2, "cn"

    if-nez v1, :cond_13

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_13
    const-string v0, "ro.product.locale"

    invoke-static {v0}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_2a

    sget-object v1, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0, v2}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    return v0

    :cond_2a
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->Z()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_39

    invoke-virtual {v2, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    return v0

    :cond_39
    const/4 v0, 0x0

    return v0
.end method

.method public static B(Landroid/content/Context;)Z
    .registers 4

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v1, "display_notch_status"

    invoke-static {p0, v1}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_b
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_1 .. :try_end_b} :catch_e
    .catchall {:try_start_1 .. :try_end_b} :catchall_c

    goto :goto_32

    :catchall_c
    move-exception p0

    goto :goto_10

    :catch_e
    move-exception p0

    goto :goto_24

    :goto_10
    sget-object v1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "isNotchEnable Throwable:"

    :goto_1c
    invoke-virtual {v2, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_31

    :goto_24
    sget-object v1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v2, "isNotchEnable error:"

    goto :goto_1c

    :goto_31
    const/4 p0, 0x0

    :goto_32
    if-nez p0, :cond_35

    const/4 v0, 0x1

    :cond_35
    return v0
.end method

.method public static B(Landroid/view/View;)[I
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    new-array p0, p0, [I

    return-object p0

    :cond_a
    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p0

    filled-new-array {v0, p0}, [I

    move-result-object p0

    return-object p0
.end method

.method public static C(Landroid/content/Context;)I
    .registers 1

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->S(Landroid/content/Context;)I

    move-result p0

    if-lez p0, :cond_9

    div-int/lit8 p0, p0, 0x2

    return p0

    :cond_9
    const/16 p0, 0x24

    return p0
.end method

.method public static C()Z
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v0

    if-eqz v0, :cond_18

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/Locale;->getLanguage()Ljava/lang/String;

    move-result-object v0

    const-string v1, "ur"

    invoke-virtual {v1, v0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_18

    const/4 v0, 0x1

    return v0

    :cond_18
    const/4 v0, 0x0

    return v0
.end method

.method public static Code(Z)I
    .registers 1

    if-eqz p0, :cond_5

    sget p0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_video_mute:I

    return p0

    :cond_5
    sget p0, Lcom/huawei/hms/ads/base/R$drawable;->hiad_video_unmute:I

    return p0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    const-string v0, "getMetaDataInfo "

    const-string v1, ""

    if-nez p0, :cond_7

    return-object v1

    :cond_7
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v2

    if-nez v2, :cond_e

    return-object v1

    :cond_e
    :try_start_e
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object p0

    const/16 v3, 0x80

    invoke-virtual {v2, p0, v3}, Landroid/content/pm/PackageManager;->getApplicationInfo(Ljava/lang/String;I)Landroid/content/pm/ApplicationInfo;

    move-result-object p0

    iget-object p0, p0, Landroid/content/pm/ApplicationInfo;->metaData:Landroid/os/Bundle;

    if-eqz p0, :cond_3c

    invoke-virtual {p0, p1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_20
    .catch Landroid/content/pm/PackageManager$NameNotFoundException; {:try_start_e .. :try_end_20} :catch_23
    .catchall {:try_start_e .. :try_end_20} :catchall_21

    return-object p0

    :catchall_21
    move-exception p0

    goto :goto_25

    :catch_23
    move-exception p0

    goto :goto_2b

    :goto_25
    sget-object p1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-static {v0, p1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_3c

    :goto_2b
    sget-object p1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3c
    :goto_3c
    return-object v1
.end method

.method public static Code(Landroid/view/View;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/view/View;)[I

    move-result-object p0

    const/4 v0, 0x0

    aget v0, p0, v0

    const/4 v1, 0x1

    aget p0, p0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static Code(Lcom/huawei/hms/ads/gb;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Lcom/huawei/hms/ads/gb;)[I

    move-result-object p0

    const/4 v0, 0x0

    aget v0, p0, v0

    const/4 v1, 0x1

    aget p0, p0, v1

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ","

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method public static Code(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    :try_start_0
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I
    :try_end_2
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_2} :catch_3e
    .catchall {:try_start_0 .. :try_end_2} :catchall_35

    const/16 v1, 0x1b

    const-string v2, "android.os.SystemProperties"

    if-lt v0, v1, :cond_18

    :try_start_8
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/d;->I()Z

    move-result v0

    if-eqz v0, :cond_15

    const-string v0, "com.hihonor.android.os.SystemPropertiesEx"

    :goto_10
    invoke-static {v0}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    goto :goto_1c

    :cond_15
    const-string v0, "com.huawei.android.os.SystemPropertiesEx"
    :try_end_17
    .catch Ljava/lang/ClassNotFoundException; {:try_start_8 .. :try_end_17} :catch_18
    .catch Ljava/lang/RuntimeException; {:try_start_8 .. :try_end_17} :catch_3e
    .catchall {:try_start_8 .. :try_end_17} :catchall_35

    goto :goto_10

    :catch_18
    :cond_18
    :try_start_18
    invoke-static {v2}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v0

    :goto_1c
    const-string v1, "get"

    const/4 v2, 0x1

    new-array v3, v2, [Ljava/lang/Class;

    const-class v4, Ljava/lang/String;

    const/4 v5, 0x0

    aput-object v4, v3, v5

    invoke-virtual {v0, v1, v3}, Ljava/lang/Class;->getMethod(Ljava/lang/String;[Ljava/lang/Class;)Ljava/lang/reflect/Method;

    move-result-object v1

    new-array v2, v2, [Ljava/lang/Object;

    aput-object p0, v2, v5

    invoke-virtual {v1, v0, v2}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;
    :try_end_34
    .catch Ljava/lang/RuntimeException; {:try_start_18 .. :try_end_34} :catch_3e
    .catchall {:try_start_18 .. :try_end_34} :catchall_35

    goto :goto_53

    :catchall_35
    move-exception p0

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v1, "getSystemProperties Exception:"

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_52

    :catch_3e
    move-exception p0

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "getSystemProperties RuntimeException:"

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_52
    const/4 p0, 0x0

    :goto_53
    return-object p0
.end method

.method public static Code(Landroid/app/Activity;Landroid/content/Context;)V
    .registers 7

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    if-eqz p1, :cond_6b

    if-nez p0, :cond_7

    goto :goto_6b

    :cond_7
    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/bb;->g(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p1

    if-nez p1, :cond_15

    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "parent activity is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_15
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p1

    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object p0

    if-eqz p1, :cond_63

    if-nez p0, :cond_22

    goto :goto_63

    :cond_22
    invoke-virtual {p0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-virtual {p1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    iget v3, v2, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v4, 0x4000000

    or-int/2addr v3, v4

    iput v3, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/16 v3, 0x1c

    if-lt v0, v3, :cond_3c

    invoke-static {v2}, La0/g;->a(Landroid/view/WindowManager$LayoutParams;)I

    move-result v0

    invoke-static {v1, v0}, La9/a;->g(Landroid/view/WindowManager$LayoutParams;I)V

    :cond_3c
    invoke-virtual {p0, v1}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {p1}, Landroid/view/Window;->getNavigationBarColor()I

    move-result v0

    invoke-virtual {p0, v0}, Landroid/view/Window;->setNavigationBarColor(I)V

    invoke-virtual {p1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object p0

    if-eqz p1, :cond_5b

    if-nez p0, :cond_53

    goto :goto_5b

    :cond_53
    invoke-virtual {p1}, Landroid/view/View;->getSystemUiVisibility()I

    move-result p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setSystemUiVisibility(I)V

    return-void

    :cond_5b
    :goto_5b
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "decorView is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_63
    :goto_63
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "window is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_6b
    :goto_6b
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "para is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static Code(Landroid/app/Activity;Lcom/huawei/openalliance/ad/views/i;)V
    .registers 4

    if-eqz p0, :cond_45

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->B(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_9

    goto :goto_45

    :cond_9
    invoke-virtual {p0}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_17

    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "get safe padding, window is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_17
    :try_start_17
    invoke-static {p0}, Lcom/huawei/hms/ads/cm;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object p0

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p0, v1}, Lcom/huawei/hms/ads/cx;->Code(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/utils/bb$2;

    invoke-direct {v1, p0, p1}, Lcom/huawei/openalliance/ad/utils/bb$2;-><init>(Lcom/huawei/hms/ads/cx;Lcom/huawei/openalliance/ad/views/i;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
    :try_end_2e
    .catchall {:try_start_17 .. :try_end_2e} :catchall_2f

    return-void

    :catchall_2f
    move-exception p0

    sget-object p1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p0, v0, v1

    const-string p0, "getSafePadding ex: %s"

    invoke-static {p1, p0, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_45
    :goto_45
    return-void
.end method

.method public static Code(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    const-string v0, "start activity error"

    if-eqz p0, :cond_14

    if-eqz p1, :cond_14

    :try_start_6
    sget-object v1, Lcom/huawei/openalliance/ad/constant/w;->cH:Landroid/content/ClipData;

    invoke-virtual {p1, v1}, Landroid/content/Intent;->setClipData(Landroid/content/ClipData;)V

    invoke-virtual {p0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_e
    .catch Landroid/content/ActivityNotFoundException; {:try_start_6 .. :try_end_e} :catch_f
    .catchall {:try_start_6 .. :try_end_e} :catchall_f

    return-void

    :catch_f
    :catchall_f
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_14
    return-void
.end method

.method public static Code(Landroid/view/View;Landroid/app/Activity;)V
    .registers 4

    if-nez p1, :cond_a

    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "has no activity"

    :goto_6
    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1}, Lcom/huawei/hms/ads/cl;->B(Landroid/content/Context;)Z

    move-result v0

    if-nez v0, :cond_15

    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "not huawei phone"

    goto :goto_6

    :cond_15
    if-nez p0, :cond_1c

    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "has no rootview"

    goto :goto_6

    :cond_1c
    invoke-virtual {p1}, Landroid/app/Activity;->getWindow()Landroid/view/Window;

    move-result-object v0

    if-nez v0, :cond_27

    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "has no window"

    goto :goto_6

    :cond_27
    :try_start_27
    invoke-static {p1}, Lcom/huawei/hms/ads/cm;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object p1

    invoke-virtual {v0}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    invoke-interface {p1, v1}, Lcom/huawei/hms/ads/cx;->Code(Landroid/view/WindowManager$LayoutParams;)V

    invoke-virtual {v0}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v0

    new-instance v1, Lcom/huawei/openalliance/ad/utils/bb$1;

    invoke-direct {v1, p1, p0}, Lcom/huawei/openalliance/ad/utils/bb$1;-><init>(Lcom/huawei/hms/ads/cx;Landroid/view/View;)V

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnApplyWindowInsetsListener(Landroid/view/View$OnApplyWindowInsetsListener;)V
    :try_end_3e
    .catch Ljava/lang/NoSuchMethodError; {:try_start_27 .. :try_end_3e} :catch_48
    .catchall {:try_start_27 .. :try_end_3e} :catchall_3f

    return-void

    :catchall_3f
    move-exception p0

    sget-object p1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v0, "adaptRingScreen error:"

    invoke-static {v0, p1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_4f

    :catch_48
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string p1, "adaptRingScreen NoSuchMethodError setDisplaySideMode"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :goto_4f
    return-void
.end method

.method public static Code(Landroid/widget/ImageView;)V
    .registers 2

    if-nez p0, :cond_3

    return-void

    :cond_3
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->I()Z

    move-result v0

    if-eqz v0, :cond_f

    const/high16 v0, -0x40800000    # -1.0f

    :goto_b
    invoke-virtual {p0, v0}, Landroid/view/View;->setScaleX(F)V

    return-void

    :cond_f
    const/high16 v0, 0x3f800000    # 1.0f

    goto :goto_b
.end method

.method public static Code()Z
    .registers 1

    const/4 v0, 0x1

    return v0
.end method

.method public static Code(Landroid/app/Activity;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/hms/ads/cm;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object v0

    invoke-interface {v0, p0}, Lcom/huawei/hms/ads/cx;->Code(Landroid/app/Activity;)Z

    move-result p0

    return p0
.end method

.method public static Code(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "power"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/PowerManager;

    if-nez p0, :cond_f

    return v0

    :cond_f
    :try_start_f
    invoke-virtual {p0}, Landroid/os/PowerManager;->isInteractive()Z

    move-result p0
    :try_end_13
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_13} :catch_14

    return p0

    :catch_14
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v1, "isScreenInteractive has exception"

    invoke-static {p0, v1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static D(Landroid/content/Context;)Z
    .registers 3

    instance-of v0, p0, Landroid/app/Activity;

    const/4 v1, 0x1

    if-eqz v0, :cond_16

    check-cast p0, Landroid/app/Activity;

    invoke-virtual {p0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_16

    invoke-virtual {p0}, Landroid/app/Activity;->isDestroyed()Z

    move-result p0

    if-eqz p0, :cond_14

    goto :goto_16

    :cond_14
    const/4 p0, 0x0

    return p0

    :cond_16
    :goto_16
    return v1
.end method

.method public static F(Landroid/content/Context;)Z
    .registers 3

    :try_start_0
    invoke-static {p0}, Lcom/huawei/hms/ads/cm;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object p0

    invoke-interface {p0}, Lcom/huawei/hms/ads/cx;->Code()Z

    move-result p0
    :try_end_8
    .catchall {:try_start_0 .. :try_end_8} :catchall_9

    return p0

    :catchall_9
    move-exception p0

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v1, "isInMultiWindowMode "

    invoke-static {v1, v0, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method public static I(Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "dimen"

    const-string v3, "android"

    const-string v4, "navigation_bar_height"

    invoke-virtual {v1, v4, v2, v3}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v2

    if-lez v2, :cond_25

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->j(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_25

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->k(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_25

    invoke-virtual {v1, v2}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_25
    return v0
.end method

.method public static I()Z
    .registers 2
    .annotation build Lcom/huawei/openalliance/ad/annotations/b;
    .end annotation

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->getLayoutDirectionFromLocale(Ljava/util/Locale;)I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_c

    return v1

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method public static I(Landroid/view/View;)Z
    .registers 1

    if-eqz p0, :cond_a

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result p0

    if-nez p0, :cond_a

    const/4 p0, 0x1

    return p0

    :cond_a
    const/4 p0, 0x0

    return p0
.end method

.method public static L(Landroid/content/Context;)I
    .registers 2

    const/4 v0, 0x1

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p0, :cond_b

    return v0

    :cond_b
    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    if-nez p0, :cond_12

    return v0

    :cond_12
    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    return p0
.end method

.method public static S(Landroid/content/Context;)I
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "navigation_bar_height"

    invoke-virtual {p0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_19

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_19
    return v0
.end method

.method public static synthetic S()Ljava/lang/String;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    return-object v0
.end method

.method private static V(Ljava/lang/String;)Ljava/lang/String;
    .registers 3

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_13

    const-string v0, "0"

    invoke-virtual {v0, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    :cond_13
    return-object p0

    :cond_14
    const-string p0, ""

    return-object p0
.end method

.method public static V()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static V(Landroid/content/Context;)Z
    .registers 3

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "keyguard"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/KeyguardManager;

    if-nez p0, :cond_f

    return v0

    :cond_f
    invoke-virtual {p0}, Landroid/app/KeyguardManager;->inKeyguardRestrictedInputMode()Z

    move-result p0

    return p0
.end method

.method public static V(Landroid/view/View;)[I
    .registers 2

    const/4 v0, 0x2

    new-array v0, v0, [I

    if-eqz p0, :cond_8

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationOnScreen([I)V

    :cond_8
    return-object v0
.end method

.method public static V(Lcom/huawei/hms/ads/gb;)[I
    .registers 2

    instance-of v0, p0, Landroid/view/View;

    if-eqz v0, :cond_b

    check-cast p0, Landroid/view/View;

    :goto_6
    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Landroid/view/View;)[I

    move-result-object p0

    return-object p0

    :cond_b
    const/4 p0, 0x0

    goto :goto_6
.end method

.method public static Z(Landroid/content/Context;)I
    .registers 5

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    const-string v1, "dimen"

    const-string v2, "android"

    const-string v3, "status_bar_height"

    invoke-virtual {v0, v3, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_19

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v0}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0

    return p0

    :cond_19
    const/4 p0, 0x0

    return p0
.end method

.method public static Z()Ljava/lang/String;
    .registers 1

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v0

    if-eqz v0, :cond_b

    invoke-virtual {v0}, Ljava/util/Locale;->getCountry()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :cond_b
    const-string v0, ""

    return-object v0
.end method

.method public static Z(Landroid/view/View;)[I
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->I(Landroid/view/View;)Z

    move-result v0

    if-nez v0, :cond_a

    const/4 p0, 0x0

    new-array p0, p0, [I

    return-object p0

    :cond_a
    const/4 v0, 0x2

    new-array v0, v0, [I

    invoke-virtual {p0, v0}, Landroid/view/View;->getLocationInWindow([I)V

    return-object v0
.end method

.method public static a(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x1

    :try_start_1
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1a

    if-lt v1, v2, :cond_25

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/pm/PackageManager;->canRequestPackageInstalls()Z

    move-result p0
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_10

    return p0

    :catchall_10
    move-exception p0

    sget-object v1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object p0

    new-array v2, v0, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object p0, v2, v3

    const-string p0, "canInstallPackage exception %s"

    invoke-static {v1, p0, v2}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_25
    return v0
.end method

.method public static b(Landroid/content/Context;)I
    .registers 2

    invoke-static {p0}, Lcom/huawei/hms/ads/cl;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cw;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/cw;->S()Z

    move-result v0

    if-eqz v0, :cond_24

    :try_start_a
    invoke-virtual {p0}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object p0

    const-string v0, "pure_mode_state"

    invoke-static {p0, v0}, Landroid/provider/Settings$Secure;->getInt(Landroid/content/ContentResolver;Ljava/lang/String;)I

    move-result p0
    :try_end_14
    .catch Landroid/provider/Settings$SettingNotFoundException; {:try_start_a .. :try_end_14} :catch_1f
    .catchall {:try_start_a .. :try_end_14} :catchall_17

    rsub-int/lit8 p0, p0, 0x1

    return p0

    :catchall_17
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v0, "get pureModeState error."

    :goto_1b
    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_24

    :catch_1f
    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v0, "get pureModeState error, setting not found."

    goto :goto_1b

    :cond_24
    :goto_24
    const/4 p0, 0x0

    return p0
.end method

.method public static c(Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x1

    if-nez p0, :cond_4

    goto :goto_3e

    :cond_4
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/WindowManager;

    const/4 v2, 0x2

    const/4 v3, 0x0

    if-eqz v1, :cond_2a

    invoke-interface {v1}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object v1

    if-nez v1, :cond_17

    goto :goto_2a

    :cond_17
    invoke-virtual {v1}, Landroid/view/Display;->getRotation()I

    move-result p0

    if-ne p0, v0, :cond_1e

    return v3

    :cond_1e
    if-ne p0, v2, :cond_23

    const/16 p0, 0x9

    return p0

    :cond_23
    const/4 v1, 0x3

    if-ne p0, v1, :cond_29

    const/16 p0, 0x8

    return p0

    :cond_29
    return v0

    :cond_2a
    :goto_2a
    sget-object v1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v4, "Failed to get display orientation info."

    invoke-static {v1, v4}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object p0

    iget p0, p0, Landroid/content/res/Configuration;->orientation:I

    if-ne p0, v2, :cond_3e

    return v3

    :cond_3e
    :goto_3e
    return v0
.end method

.method public static d(Landroid/content/Context;)Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x21

    if-lt v0, v1, :cond_d

    const-string v0, "android.permission.POST_NOTIFICATIONS"

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/ao;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_d
    const/4 p0, 0x1

    return p0
.end method

.method public static e(Landroid/content/Context;)I
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    const-string v2, "hw_multiwindow_height_of_drag_bar"

    const-string v3, "dimen"

    const-string v4, "androidhwext"

    invoke-virtual {v1, v2, v3, v4}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_1c

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getDimensionPixelSize(I)I

    move-result p0
    :try_end_19
    .catchall {:try_start_1 .. :try_end_19} :catchall_1a

    return p0

    :catchall_1a
    move-exception p0

    goto :goto_1d

    :cond_1c
    return v0

    :goto_1d
    sget-object v1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    const-string v2, "getMultiWindowDragBarHeight "

    invoke-static {v2, v1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public static f(Landroid/content/Context;)Z
    .registers 3

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1c

    if-ne v0, v1, :cond_e

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->h(Landroid/content/Context;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static g(Landroid/content/Context;)Landroid/app/Activity;
    .registers 2

    :goto_0
    instance-of v0, p0, Landroid/content/ContextWrapper;

    if-eqz v0, :cond_12

    instance-of v0, p0, Landroid/app/Activity;

    if-eqz v0, :cond_b

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_b
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_0

    :cond_12
    const/4 p0, 0x0

    return-object p0
.end method

.method public static h(Landroid/content/Context;)Z
    .registers 2

    if-eqz p0, :cond_10

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->i(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    const-string v0, "#FF3F97E9"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_10

    const/4 p0, 0x1

    return p0

    :cond_10
    const/4 p0, 0x0

    return p0
.end method

.method public static i(Landroid/content/Context;)Ljava/lang/String;
    .registers 6

    const-string v0, " color="

    const-string v1, "#"

    if-eqz p0, :cond_85

    :try_start_6
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget v2, Lcom/huawei/hms/ads/base/R$color;->hiad_dark_mode_tag_color:I

    invoke-virtual {p0, v2}, Landroid/content/res/Resources;->getColor(I)I

    move-result p0

    new-instance v2, Ljava/lang/StringBuffer;

    invoke-direct {v2, v1}, Ljava/lang/StringBuffer;-><init>(Ljava/lang/String;)V

    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v1

    invoke-static {v1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v3

    invoke-static {v3}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v4

    invoke-static {v4}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3}, Lcom/huawei/openalliance/ad/utils/bb;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/bb;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/bb;->V(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v2, v1}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, v4}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    invoke-virtual {v2, p0}, Ljava/lang/StringBuffer;->append(Ljava/lang/String;)Ljava/lang/StringBuffer;

    sget-object p0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    invoke-virtual {v2}, Ljava/lang/StringBuffer;->toString()Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_70} :catch_71

    return-object p0

    :catch_71
    move-exception p0

    sget-object v0, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object p0

    const-string v1, "catch theme color exception:"

    invoke-virtual {v1, p0}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    :cond_85
    const/4 p0, 0x0

    return-object p0
.end method

.method private static j(Landroid/content/Context;)Z
    .registers 6

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1c

    const/4 v3, 0x1

    if-lt v1, v2, :cond_22

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/d;->b(Landroid/content/Context;)I

    move-result p0

    sget-object v1, Lcom/huawei/openalliance/ad/utils/bb;->V:Ljava/lang/String;

    invoke-static {p0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    new-array v4, v3, [Ljava/lang/Object;

    aput-object v2, v4, v0

    const-string v2, "isGesture: %s"

    invoke-static {v1, v2, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    if-nez p0, :cond_21

    return v3

    :cond_21
    return v0

    :cond_22
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    const-string v1, "bool"

    const-string v2, "android"

    const-string v4, "config_showNavigationBar"

    invoke-virtual {p0, v4, v1, v2}, Landroid/content/res/Resources;->getIdentifier(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v1

    if-lez v1, :cond_37

    invoke-virtual {p0, v1}, Landroid/content/res/Resources;->getBoolean(I)Z

    move-result p0

    goto :goto_38

    :cond_37
    const/4 p0, 0x0

    :goto_38
    const-string v1, "qemu.hw.mainkeys"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/utils/bb;->Code(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "1"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_47

    return v0

    :cond_47
    const-string v0, "0"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_50

    return v3

    :cond_50
    return p0
.end method

.method private static k(Landroid/content/Context;)Z
    .registers 5

    const/4 v0, 0x0

    if-nez p0, :cond_4

    return v0

    :cond_4
    const-string v1, "window"

    invoke-virtual {p0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/view/WindowManager;

    if-nez p0, :cond_f

    return v0

    :cond_f
    invoke-interface {p0}, Landroid/view/WindowManager;->getDefaultDisplay()Landroid/view/Display;

    move-result-object p0

    new-instance v1, Landroid/util/DisplayMetrics;

    invoke-direct {v1}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0, v1}, Landroid/view/Display;->getRealMetrics(Landroid/util/DisplayMetrics;)V

    iget v2, v1, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    new-instance v3, Landroid/util/DisplayMetrics;

    invoke-direct {v3}, Landroid/util/DisplayMetrics;-><init>()V

    invoke-virtual {p0, v3}, Landroid/view/Display;->getMetrics(Landroid/util/DisplayMetrics;)V

    iget p0, v3, Landroid/util/DisplayMetrics;->heightPixels:I

    iget v3, v3, Landroid/util/DisplayMetrics;->widthPixels:I

    sub-int/2addr v1, v3

    if-gtz v1, :cond_33

    sub-int/2addr v2, p0

    if-lez v2, :cond_32

    goto :goto_33

    :cond_32
    return v0

    :cond_33
    :goto_33
    const/4 p0, 0x1

    return p0
.end method

###### Class com.huawei.openalliance.ad.utils.bb.AnonymousClass1 (com.huawei.openalliance.ad.utils.bb$1)
.class final Lcom/huawei/openalliance/ad/utils/bb$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/cx;

.field final synthetic V:Landroid/view/View;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/cx;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/bb$1;->Code:Lcom/huawei/hms/ads/cx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/bb$1;->V:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 6

    :try_start_0
    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/bb$1;->Code:Lcom/huawei/hms/ads/cx;

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/cx;->Code(Landroid/view/WindowInsets;)Landroid/graphics/Rect;

    move-result-object p1

    if-eqz p1, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/bb$1;->V:Landroid/view/View;

    if-eqz v0, :cond_29

    iget v1, p1, Landroid/graphics/Rect;->left:I

    iget p1, p1, Landroid/graphics/Rect;->right:I

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, p1, v2}, Landroid/view/View;->setPadding(IIII)V
    :try_end_14
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_14} :catch_20
    .catchall {:try_start_0 .. :try_end_14} :catchall_15

    return-object p2

    :catchall_15
    move-exception p1

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->S()Ljava/lang/String;

    move-result-object v0

    const-string v1, "initOnApplyWindowInsets error:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_29

    :catch_20
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->S()Ljava/lang/String;

    move-result-object p1

    const-string v0, "initOnApplyWindowInsets NoSuchMethodError getDisplaySideRegion"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_29
    :goto_29
    return-object p2
.end method

###### Class com.huawei.openalliance.ad.utils.bb.AnonymousClass2 (com.huawei.openalliance.ad.utils.bb$2)
.class final Lcom/huawei/openalliance/ad/utils/bb$2;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnApplyWindowInsetsListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/cx;

.field final synthetic V:Lcom/huawei/openalliance/ad/views/i;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/cx;Lcom/huawei/openalliance/ad/views/i;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/utils/bb$2;->Code:Lcom/huawei/hms/ads/cx;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/utils/bb$2;->V:Lcom/huawei/openalliance/ad/views/i;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onApplyWindowInsets(Landroid/view/View;Landroid/view/WindowInsets;)Landroid/view/WindowInsets;
    .registers 8

    :try_start_0
    iget-object p1, p0, Lcom/huawei/openalliance/ad/utils/bb$2;->Code:Lcom/huawei/hms/ads/cx;

    invoke-interface {p1, p2}, Lcom/huawei/hms/ads/cx;->Code(Landroid/view/WindowInsets;)Landroid/graphics/Rect;

    move-result-object p1

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_28

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->S()Ljava/lang/String;

    move-result-object v0

    const-string v1, "got safe padding: %s"

    const/4 v2, 0x0

    if-nez p1, :cond_17

    const/4 v3, 0x0

    goto :goto_19

    :cond_17
    iget v3, p1, Landroid/graphics/Rect;->right:I

    :goto_19
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/4 v4, 0x1

    new-array v4, v4, [Ljava/lang/Object;

    aput-object v3, v4, v2

    invoke-static {v0, v1, v4}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    goto :goto_28

    :catchall_26
    move-exception p1

    goto :goto_34

    :cond_28
    :goto_28
    if-eqz p1, :cond_47

    iget-object v0, p0, Lcom/huawei/openalliance/ad/utils/bb$2;->V:Lcom/huawei/openalliance/ad/views/i;

    if-eqz v0, :cond_47

    iget p1, p1, Landroid/graphics/Rect;->right:I

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/views/i;->Code(I)V
    :try_end_33
    .catch Ljava/lang/NoSuchMethodError; {:try_start_0 .. :try_end_33} :catch_3e
    .catchall {:try_start_0 .. :try_end_33} :catchall_26

    return-object p2

    :goto_34
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->S()Ljava/lang/String;

    move-result-object v0

    const-string v1, "getRingScreenSafePadding error:"

    invoke-static {v1, v0, p1}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    goto :goto_47

    :catch_3e
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->S()Ljava/lang/String;

    move-result-object p1

    const-string v0, "getRingScreenSafePadding NoSuchMethodError getDisplaySideRegion"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    :cond_47
    :goto_47
    return-object p2
.end method
