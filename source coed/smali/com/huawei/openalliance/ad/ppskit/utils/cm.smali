###### Class com.huawei.openalliance.ad.ppskit.utils.cm (com.huawei.openalliance.ad.ppskit.utils.cm)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/cm;
.super Ljava/lang/Object;


# static fields
.field public static final a:I = -0x2

.field public static final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final c:Ljava/lang/String; = "PermissionUtil"

.field private static final d:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    const-string v0, "android.permission.INTERNAL_SYSTEM_WINDOW"

    const-string v1, "android.permission.STATUS_BAR_SERVICE"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->d:[Ljava/lang/String;

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lj$/util/DesugarCollections;->unmodifiableList(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->b:Ljava/util/List;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)I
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

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/utils/br;->a([Ljava/lang/Object;)Z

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

    invoke-static {p2, p1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return v0
.end method

.method public static a(Landroid/app/Activity;[Ljava/lang/String;I)V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-virtual {p0, p1, p2}, Landroid/app/Activity;->requestPermissions([Ljava/lang/String;I)V

    :cond_9
    return-void
.end method

.method private static a()Z
    .registers 2

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x17

    if-lt v0, v1, :cond_8

    const/4 v0, 0x1

    return v0

    :cond_8
    const/4 v0, 0x0

    return v0
.end method

.method public static a(Landroid/content/Context;Ljava/lang/String;)Z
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

    invoke-static {p0, p1, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;II)I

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

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return v0
.end method

.method public static a(Landroid/content/Context;Ljava/util/List;)Z
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;)Z"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v0, 0x1

    :cond_5
    :goto_5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_19

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_5

    const/4 v0, 0x0

    goto :goto_5

    :cond_19
    return v0
.end method

.method public static a(Landroid/content/Context;[Ljava/lang/String;)Z
    .registers 7

    array-length v0, p1

    const/4 v1, 0x1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_4
    if-ge v3, v0, :cond_12

    aget-object v4, p1, v3

    invoke-static {p0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/cm;->a(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v4

    if-nez v4, :cond_f

    const/4 v1, 0x0

    :cond_f
    add-int/lit8 v3, v3, 0x1

    goto :goto_4

    :cond_12
    return v1
.end method
