###### Class com.huawei.openalliance.ad.utils.ag (com.huawei.openalliance.ad.utils.ag)
.class public abstract Lcom/huawei/openalliance/ad/utils/ag;
.super Ljava/lang/Object;


# static fields
.field private static final Code:Ljava/lang/String; = "LogTool"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static Code(Landroid/content/Context;ILjava/lang/String;)V
    .registers 4

    const/4 v0, 0x4

    if-ge p1, v0, :cond_4

    const/4 p1, 0x4

    :cond_4
    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_1c

    invoke-static {p0}, Lcom/huawei/openalliance/ad/utils/au;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result p0

    if-eqz p0, :cond_1c

    const-string p0, "LogTool"

    const-string p1, "enable log failed, due to root path is null"

    invoke-static {p0, p1}, Lcom/huawei/hms/ads/ex;->I(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1c
    const-string p0, "HiAd"

    invoke-static {p1, p2, p0}, Lcom/huawei/hms/ads/ex;->Code(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
