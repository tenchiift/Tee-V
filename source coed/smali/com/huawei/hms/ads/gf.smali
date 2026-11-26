###### Class com.huawei.hms.ads.gf (com.huawei.hms.ads.gf)
.class public Lcom/huawei/hms/ads/gf;
.super Lcom/huawei/hms/ads/ge;


# static fields
.field private static final Z:Ljava/lang/String; = "AppNotificationDelete"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/hms/ads/ge;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AppInfo;Lcom/huawei/openalliance/ad/inter/data/AdContentData;I)V
    .registers 5

    if-nez p3, :cond_a

    const-string p1, "AppNotificationDelete"

    const-string p2, "contentRecord is empty"

    invoke-static {p1, p2}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_a
    invoke-static {p1, p3}, Lcom/huawei/hms/ads/gg;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    return-void
.end method
