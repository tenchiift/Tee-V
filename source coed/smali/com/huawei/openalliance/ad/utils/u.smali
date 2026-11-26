###### Class com.huawei.openalliance.ad.utils.u (com.huawei.openalliance.ad.utils.u)
.class public Lcom/huawei/openalliance/ad/utils/u;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "HarmonyUtils"

.field private static final V:I = 0x100000


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Code(I)Z
    .registers 2

    const/high16 v0, 0x100000

    and-int/2addr p0, v0

    if-eqz p0, :cond_7

    const/4 p0, 0x1

    return p0

    :cond_7
    const/4 p0, 0x0

    return p0
.end method

.method public static Code(Landroid/content/Context;Ljava/lang/String;)Z
    .registers 4

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_8

    return v1

    :cond_8
    :try_start_8
    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/utils/f;->S(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/ApplicationInfo;

    move-result-object p1

    new-instance v0, Lcom/huawei/openalliance/ad/utils/o;

    invoke-direct {v0}, Lcom/huawei/openalliance/ad/utils/o;-><init>()V

    invoke-virtual {v0, p1, p0}, Lcom/huawei/openalliance/ad/utils/o;->Code(Landroid/content/pm/ApplicationInfo;Landroid/content/Context;)I

    move-result p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/u;->Code(I)Z

    move-result p0
    :try_end_1d
    .catchall {:try_start_8 .. :try_end_1d} :catchall_1e

    return p0

    :catchall_1e
    const-string p0, "HarmonyUtils"

    const-string p1, "isHarmonyApp exception"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return v1
.end method
