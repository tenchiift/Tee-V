###### Class com.huawei.openalliance.ad.utils.b (com.huawei.openalliance.ad.utils.b)
.class public Lcom/huawei/openalliance/ad/utils/b;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "ActivityUtils"

.field private static final V:I = 0x5


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;)Ljava/lang/String;
    .registers 5

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/b;->V(Landroid/content/Context;)Landroid/app/Activity;

    move-result-object p0

    const-string v0, "ActivityUtils"

    if-eqz p0, :cond_1c

    invoke-virtual {p0}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x1

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    aput-object v1, v2, v3

    const-string v1, "ana_tag  getActivityLocalClassName LocalClassName = %s"

    invoke-static {v0, v1, v2}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {p0}, Landroid/app/Activity;->getLocalClassName()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1c
    const-string p0, "ana_tag  getActivityLocalClassName LocalClassName is null"

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    const-string p0, ""

    return-object p0
.end method

.method public static Code(Ljava/lang/Object;)Ljava/lang/String;
    .registers 4

    const/4 v0, 0x0

    const-string v1, "ActivityUtils"

    if-nez p0, :cond_b

    const-string p0, "ana_tag getActivityName obj is null, return"

    :goto_7
    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    instance-of v2, p0, Landroid/view/View;

    if-eqz v2, :cond_1a

    check-cast p0, Landroid/view/View;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p0

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1a
    const-string p0, "ana_tag  getActivityName activityname is not view"

    goto :goto_7
.end method

.method private static V(Landroid/content/Context;)Landroid/app/Activity;
    .registers 5

    const/4 v0, 0x0

    const-string v1, "ActivityUtils"

    if-nez p0, :cond_b

    const-string p0, "ana_tag getActivity context is null, return"

    :goto_7
    invoke-static {v1, p0}, Lcom/huawei/hms/ads/ex;->Z(Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :cond_b
    const/4 v2, 0x0

    :goto_c
    instance-of v3, p0, Landroid/content/ContextWrapper;

    if-eqz v3, :cond_26

    instance-of v3, p0, Landroid/app/Activity;

    if-eqz v3, :cond_17

    check-cast p0, Landroid/app/Activity;

    return-object p0

    :cond_17
    add-int/lit8 v2, v2, 0x1

    const/4 v3, 0x5

    if-le v2, v3, :cond_1f

    const-string p0, "ana_tag getActivity loop too much times, return"

    goto :goto_7

    :cond_1f
    check-cast p0, Landroid/content/ContextWrapper;

    invoke-virtual {p0}, Landroid/content/ContextWrapper;->getBaseContext()Landroid/content/Context;

    move-result-object p0

    goto :goto_c

    :cond_26
    return-object v0
.end method
