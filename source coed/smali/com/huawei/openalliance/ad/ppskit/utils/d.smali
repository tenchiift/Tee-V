###### Class com.huawei.openalliance.ad.ppskit.utils.d (com.huawei.openalliance.ad.ppskit.utils.d)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/d;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "ActivityUtils"

.field private static final b:I = 0x5


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)Ljava/lang/String;
    .registers 7

    const/4 v0, 0x0

    const-string v1, "ActivityUtils"

    if-nez p0, :cond_b

    const-string p0, "ana_tag getActivityName context is null, return"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_d
    instance-of v4, p0, Landroid/content/ContextWrapper;

    const/4 v5, 0x1

    if-eqz v4, :cond_2b

    instance-of v4, p0, Landroid/app/Activity;

    if-eqz v4, :cond_1a

    move-object v0, p0

    check-cast v0, Landroid/app/Activity;

    goto :goto_2b

    :cond_1a
    add-int/2addr v3, v5

    const/4 v4, 0x5

    if-le v3, v4, :cond_24

    const-string p0, "ana_tag getActivityName loop too much times, return"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2b

    :cond_24
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_d

    :cond_2b
    :goto_2b
    if-eqz v0, :cond_3f

    invoke-virtual {v0}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object p0

    new-array v3, v5, [Ljava/lang/Object;

    aput-object p0, v3, v2

    const-string p0, "ana_tag  getActivityName activityname = %s"

    invoke-static {v1, p0, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3f
    const-string p0, "ana_tag  getActivityName activityname is null"

    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0
.end method

.method public static a(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    const-string v1, "ActivityUtils"

    if-nez p0, :cond_b

    const-string p0, "ana_tag getActivityName obj is null, return"

    :goto_7
    invoke-static {v1, p0}, Lcom/huawei/openalliance/ad/ppskit/lw;->d(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_1a

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/ppskit/utils/d;->a(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1a
    const-string p0, "ana_tag  getActivityName activityname is not view"

    goto :goto_7
.end method
