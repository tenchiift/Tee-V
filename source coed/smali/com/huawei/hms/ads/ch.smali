###### Class com.huawei.hms.ads.ch (com.huawei.hms.ads.ch)
.class public Lcom/huawei/hms/ads/ch;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "AppDownloadUtils"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Lcom/huawei/openalliance/ad/download/app/AppDownloadTask;)Lcom/huawei/openalliance/ad/download/app/k;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->B()I

    move-result v0

    packed-switch v0, :pswitch_data_28

    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_a
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->a:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_d
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->D:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_10
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/download/DownloadTask;->S()I

    move-result p0

    if-lez p0, :cond_19

    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :cond_19
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->Code:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_1c
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->L:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_1f
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->Z:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_22
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->I:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_25
    sget-object p0, Lcom/huawei/openalliance/ad/download/app/k;->B:Lcom/huawei/openalliance/ad/download/app/k;

    return-object p0

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_25
        :pswitch_22
        :pswitch_1f
        :pswitch_1c
        :pswitch_10
        :pswitch_d
        :pswitch_a
    .end packed-switch
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Ljava/lang/String;
    .registers 3

    if-eqz p0, :cond_14

    if-nez p1, :cond_5

    goto :goto_14

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->l()Ljava/lang/String;

    move-result-object p1

    sget v0, Lcom/huawei/hms/ads/base/R$string;->hiad_download_download:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p1, p0}, Lcom/huawei/hms/ads/ch;->Code(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_14
    :goto_14
    const-string p0, ""

    return-object p0
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;I)Ljava/lang/String;
    .registers 4

    if-eqz p0, :cond_2f

    if-nez p1, :cond_5

    goto :goto_2f

    :cond_5
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->m()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1}, Lcom/huawei/hms/ads/ch;->Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z

    move-result p1

    if-eqz p1, :cond_24

    const/4 p1, 0x1

    if-ne p2, p1, :cond_19

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_app_preordered:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_19
    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_app_preorder:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ch;->Code(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_24
    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_download_open:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {v0, p0}, Lcom/huawei/hms/ads/ch;->Code(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_2f
    :goto_2f
    const-string p0, ""

    return-object p0
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    if-eqz p1, :cond_1f

    if-eqz p0, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code()Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/utils/f;->V(Landroid/content/Context;Ljava/lang/String;)Landroid/content/pm/PackageInfo;

    move-result-object v0

    if-eqz v0, :cond_1f

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p1

    if-eqz p1, :cond_1f

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_download_open:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_1f
    return-object p2
.end method

.method public static Code(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1f

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->B()Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "zh-CN"

    invoke-static {}, Lcom/huawei/openalliance/ad/utils/d;->V()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1e

    :cond_18
    invoke-static {}, Lcom/huawei/openalliance/ad/utils/bb;->B()Z

    move-result v0

    if-nez v0, :cond_1f

    :cond_1e
    return-object p0

    :cond_1f
    return-object p1
.end method

.method public static Code(Lcom/huawei/openalliance/ad/inter/data/AppInfo;)Z
    .registers 1

    if-eqz p0, :cond_f

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->O()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_d

    goto :goto_f

    :cond_d
    const/4 p0, 0x1

    return p0

    :cond_f
    :goto_f
    const/4 p0, 0x0

    return p0
.end method
