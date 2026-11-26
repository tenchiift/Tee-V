###### Class x9.d (x9.d)
.class public final Lx9/d;
.super Ljava/lang/Object;


# static fields
.field public static a:I = -0x1


# direct methods
.method public static a(Landroid/content/Context;)I
    .registers 7

    sget v0, Lx9/d;->a:I

    if-ltz v0, :cond_5

    return v0

    :cond_5
    const-string v0, "uimode"

    invoke-virtual {p0, v0}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/UiModeManager;

    invoke-virtual {v0}, Landroid/app/UiModeManager;->getCurrentModeType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_18

    const/4 p0, 0x1

    :goto_15
    sput p0, Lx9/d;->a:I

    goto :goto_5a

    :cond_18
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.type.watch"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_26

    const/4 p0, 0x2

    goto :goto_15

    :cond_26
    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    const/4 v3, 0x0

    if-lt v0, v2, :cond_38

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v4

    const-string v5, "android.hardware.type.automotive"

    invoke-virtual {v4, v5}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v4

    goto :goto_39

    :cond_38
    const/4 v4, 0x0

    :goto_39
    if-eqz v4, :cond_3d

    const/4 p0, 0x3

    goto :goto_15

    :cond_3d
    invoke-static {}, Lx9/d;->b()Z

    move-result v4

    if-eqz v4, :cond_46

    sput v1, Lx9/d;->a:I

    goto :goto_5a

    :cond_46
    if-lt v0, v2, :cond_53

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p0

    const-string v0, "com.huawei.software.features.car"

    invoke-virtual {p0, v0}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result p0

    goto :goto_54

    :cond_53
    const/4 p0, 0x0

    :goto_54
    if-eqz p0, :cond_58

    const/4 p0, 0x7

    goto :goto_15

    :cond_58
    sput v3, Lx9/d;->a:I

    :goto_5a
    sget p0, Lx9/d;->a:I

    return p0
.end method

.method public static b()Z
    .registers 1

    const-string v0, "com.huawei.software.features.kidpad"

    :try_start_2
    invoke-static {v0}, Lcom/huawei/android/app/PackageManagerEx;->hasHwSystemFeature(Ljava/lang/String;)Z

    move-result v0
    :try_end_6
    .catchall {:try_start_2 .. :try_end_6} :catchall_7

    return v0

    :catchall_7
    const/4 v0, 0x0

    return v0
.end method
