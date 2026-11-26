###### Class com.huawei.openalliance.ad.utils.ao (com.huawei.openalliance.ad.utils.ao)
.class public abstract Lcom/huawei/openalliance/ad/utils/ao;
.super Ljava/lang/Object;


# static fields
.field public static final Code:I = -0x2

.field private static final V:Ljava/lang/String; = "PermissionUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)I
    .registers 9

    const/4 v0, -0x1

    :try_start_1
    invoke-virtual {p0, p1, p3, p4}, Landroid/content/Context;->checkPermission(Ljava/lang/String;II)I

    move-result p3

    if-ne v0, p3, :cond_8

    return v0

    :cond_8
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object p3

    const/16 v1, 0x17

    const/4 v2, 0x0

    if-eqz p3, :cond_18

    iget p3, p3, Landroid/content/pm/ApplicationInfo;->targetSdkVersion:I

    if-le p3, v1, :cond_18

    return v2

    :catchall_16
    move-exception p0

    goto :goto_51

    :cond_18
    sget p3, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt p3, v1, :cond_21

    invoke-static {p1}, Landroid/app/AppOpsManager;->permissionToOp(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_22

    :cond_21
    const/4 p1, 0x0

    :goto_22
    if-nez p1, :cond_25

    return v2

    :cond_25
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object p2

    invoke-virtual {p2, p4}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lcom/huawei/openalliance/ad/utils/ad;->Code([Ljava/lang/Object;)Z

    move-result p4

    if-eqz p4, :cond_3a

    return v0

    :cond_3a
    aget-object p2, p2, v2

    :cond_3c
    if-lt p3, v1, :cond_4b

    const-class p3, Landroid/app/AppOpsManager;

    invoke-virtual {p0, p3}, Landroid/content/Context;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/app/AppOpsManager;

    invoke-virtual {p0, p1, p2}, Landroid/app/AppOpsManager;->noteProxyOpNoThrow(Ljava/lang/String;Ljava/lang/String;)I

    move-result p0
    :try_end_4a
    .catchall {:try_start_1 .. :try_end_4a} :catchall_16

    goto :goto_4c

    :cond_4b
    const/4 p0, 0x1

    :goto_4c
    if-eqz p0, :cond_50

    const/4 p0, -0x2

    return p0

    :cond_50
    return v2

    :goto_51
    const-string p1, "PermissionUtil"

    const-string p2, "validatePermission "

    invoke-static {p2, p1, p0}, Landroidx/appcompat/widget/x;->g(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 6

    const/4 v0, 0x0

    if-eqz p0, :cond_1f

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_a

    goto :goto_1f

    :cond_a
    invoke-virtual {p0}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Landroid/os/Process;->myPid()I

    move-result v2

    invoke-static {}, Landroid/os/Process;->myUid()I

    move-result v3

    invoke-static {p0, p1, v1, v2, v3}, Lcom/huawei/openalliance/ad/utils/ao;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)I

    move-result p0

    if-nez p0, :cond_1e

    const/4 p0, 0x1

    return p0

    :cond_1e
    return v0

    :cond_1f
    :goto_1f
    const-string p0, "PermissionUtil"

    const-string p1, "hasPermission Invalid Input Param"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method
