###### Class com.huawei.openalliance.ad.download.app.f (com.huawei.openalliance.ad.download.app.f)
.class public abstract Lcom/huawei/openalliance/ad/download/app/f;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;JLcom/huawei/openalliance/ad/utils/n$a;)V
    .registers 12

    sget v0, Lcom/huawei/hms/ads/base/R$string;->hiad_reminder_app_over_size:I

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    invoke-virtual {p0, v0, p2}, Landroid/content/Context;->getString(I[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_download_app_via_mobile_data:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_continue_download_new:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_dialog_cancel:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    move-object v2, p0

    move-object v7, p3

    invoke-static/range {v2 .. v7}, Lcom/huawei/openalliance/ad/utils/n;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/n$a;)Landroid/app/Dialog;

    return-void
.end method

.method public static Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/utils/n$a;)V
    .registers 9

    sget v0, Lcom/huawei/hms/ads/base/R$string;->hiad_confirm_download_app:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    sget v0, Lcom/huawei/hms/ads/base/R$string;->hiad_download_install:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget v0, Lcom/huawei/hms/ads/base/R$string;->hiad_dialog_cancel:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v2, ""

    move-object v1, p0

    move-object v6, p1

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/utils/n;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/n$a;)Landroid/app/Dialog;

    return-void
.end method

.method public static V(Landroid/content/Context;JLcom/huawei/openalliance/ad/utils/n$a;)V
    .registers 11

    sget v0, Lcom/huawei/hms/ads/base/R$string;->hiad_dialog_title_tip:I

    invoke-virtual {p0, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    sget v0, Lcom/huawei/hms/ads/base/R$string;->hiad_download_use_mobile_network:I

    invoke-static {p0, p1, p2}, Lcom/huawei/openalliance/ad/utils/ax;->Code(Landroid/content/Context;J)Ljava/lang/String;

    move-result-object p1

    const/4 p2, 0x1

    new-array p2, p2, [Ljava/lang/Object;

    const/4 v1, 0x0

    aput-object p1, p2, v1

    const-string p1, "hiad_download_use_mobile_network"

    invoke-static {p0, v0, p1, p2}, Lcom/huawei/openalliance/ad/utils/i;->Code(Landroid/content/Context;ILjava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_continue_download_new:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    sget p1, Lcom/huawei/hms/ads/base/R$string;->hiad_dialog_cancel:I

    invoke-virtual {p0, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    move-object v1, p0

    move-object v6, p3

    invoke-static/range {v1 .. v6}, Lcom/huawei/openalliance/ad/utils/n;->Code(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/openalliance/ad/utils/n$a;)Landroid/app/Dialog;

    return-void
.end method
