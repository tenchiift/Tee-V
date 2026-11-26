###### Class com.huawei.openalliance.ad.utils.c (com.huawei.openalliance.ad.utils.c)
.class public Lcom/huawei/openalliance/ad/utils/c;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "AdDataUtil"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/String;
    .registers 9

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->i()I

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return-object v1

    :cond_8
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->y()Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;

    move-result-object v2

    const/16 v3, 0xa

    const/4 v4, 0x0

    const/4 v5, 0x1

    const-string v6, ""

    if-ne v0, v3, :cond_50

    if-eqz v2, :cond_3a

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->Code()I

    move-result p1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_3a

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->V()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_3a

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_wechat_mini_spec:I

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->V()Ljava/lang/String;

    move-result-object v0

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, v4

    invoke-virtual {p0, p1, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_3a
    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_wechat_mini_spec:I

    new-array v0, v5, [Ljava/lang/Object;

    aput-object v6, v0, v4

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_4b

    return-object v1

    :cond_4b
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_50
    if-eqz v2, :cond_83

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->V()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/metadata/PromoteInfo;->Code()I

    move-result v2

    if-ne v2, v5, :cond_84

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p1, :cond_71

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_fast_app_spec:I

    new-array v1, v5, [Ljava/lang/Object;

    aput-object v0, v1, v4

    invoke-virtual {p0, p1, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_71
    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_fast_app_spec:I

    new-array v0, v5, [Ljava/lang/Object;

    aput-object v6, v0, v4

    invoke-virtual {p0, p1, v0}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_7e

    return-object v1

    :cond_7e
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_83
    move-object v0, v1

    :cond_84
    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v2

    if-nez v2, :cond_8b

    goto :goto_ab

    :cond_8b
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    if-nez p1, :cond_92

    return-object v1

    :cond_92
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_ab

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v1

    invoke-static {p0, v1}, Lcom/huawei/openalliance/ad/utils/f;->Code(Landroid/content/Context;Ljava/lang/String;)Z

    move-result p0

    if-eqz p0, :cond_ab

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->L()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_ab
    :goto_ab
    return-object v0
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)Ljava/lang/String;
    .registers 5

    const/4 v0, 0x0

    if-eqz p0, :cond_2f

    if-nez p1, :cond_6

    goto :goto_2f

    :cond_6
    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/utils/c;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_11

    return-object v0

    :cond_11
    const/4 v0, 0x0

    const/4 v1, 0x1

    invoke-virtual {p0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p0

    if-nez p2, :cond_24

    sget p2, Lcom/huawei/hms/ads/base/R$string;->hiad_touch_jump_to:I

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-virtual {p0, p2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    sget p2, Lcom/huawei/hms/ads/base/R$string;->hiad_jump_to:I

    new-array v1, v1, [Ljava/lang/Object;

    aput-object p1, v1, v0

    invoke-virtual {p0, p2, v1}, Landroid/content/res/Resources;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2f
    :goto_2f
    return-object v0
.end method

.method public static Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;)Z
    .registers 2

    if-nez p0, :cond_4

    const/4 p0, 0x0

    return p0

    :cond_4
    const-string v0, "1"

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;->Code()Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    return p0
.end method

.method public static Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;Ljava/lang/Integer;)Z
    .registers 2

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/c;->Code(Lcom/huawei/openalliance/ad/beans/metadata/CtrlExt;)Z

    move-result p0

    if-eqz p0, :cond_e

    invoke-static {p1}, Lcom/huawei/openalliance/ad/utils/c;->Code(Ljava/lang/Integer;)Z

    move-result p0

    if-eqz p0, :cond_e

    const/4 p0, 0x1

    return p0

    :cond_e
    const/4 p0, 0x0

    return p0
.end method

.method public static Code(Ljava/lang/Integer;)Z
    .registers 3

    if-eqz p0, :cond_14

    invoke-virtual {p0}, Ljava/lang/Integer;->intValue()I

    move-result p0

    const/4 v0, 0x1

    if-eq p0, v0, :cond_13

    const/4 v1, 0x2

    if-eq p0, v1, :cond_13

    const/4 v1, 0x6

    if-eq p0, v1, :cond_13

    packed-switch p0, :pswitch_data_16

    goto :goto_14

    :cond_13
    :pswitch_13
    return v0

    :cond_14
    :goto_14
    const/4 p0, 0x0

    return p0

    :pswitch_data_16
    .packed-switch 0xc
        :pswitch_13
        :pswitch_13
        :pswitch_13
    .end packed-switch
.end method
