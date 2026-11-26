###### Class com.huawei.openalliance.ad.utils.an (com.huawei.openalliance.ad.utils.an)
.class public Lcom/huawei/openalliance/ad/utils/an;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "PackageNameUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Ljava/lang/String;
    .registers 3

    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v0

    if-nez v0, :cond_10

    const-string p0, "PackageNameUtil"

    const-string v0, "pm is null"

    invoke-static {p0, v0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0

    :cond_10
    invoke-static {}, Landroid/os/Binder;->getCallingUid()I

    move-result v0

    invoke-static {}, Landroid/os/Binder;->getCallingPid()I

    move-result v1

    invoke-static {p0, v0, v1}, Lcom/huawei/openalliance/ad/utils/an;->Code(Landroid/content/Context;II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static Code(Landroid/content/Context;I)Ljava/lang/String;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method

.method private static Code(Landroid/content/Context;II)Ljava/lang/String;
    .registers 8

    const-string v0, "PackageNameUtil"

    const-string v1, "pkg="

    const-string v2, ""

    if-nez p0, :cond_9

    return-object v2

    :cond_9
    invoke-virtual {p0}, Landroid/content/Context;->getPackageManager()Landroid/content/pm/PackageManager;

    move-result-object v3

    if-nez v3, :cond_10

    return-object v2

    :cond_10
    :try_start_10
    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getNameForUid(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v4

    if-nez v4, :cond_2e

    const-string v4, ":"

    invoke-virtual {v2, v4}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_2e

    invoke-virtual {v1, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p0, p2}, Lcom/huawei/openalliance/ad/utils/an;->Code(Landroid/content/Context;I)Ljava/lang/String;

    move-result-object p0

    move-object v2, p0

    :cond_2e
    invoke-static {v2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_42

    invoke-virtual {v3, p1}, Landroid/content/pm/PackageManager;->getPackagesForUid(I)[Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/ad;->Code([Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_42

    const/4 p1, 0x0

    aget-object p0, p0, p1
    :try_end_41
    .catchall {:try_start_10 .. :try_end_41} :catchall_43

    return-object p0

    :cond_42
    return-object v2

    :catchall_43
    const-string p0, "get name for uid error"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-object v2
.end method
