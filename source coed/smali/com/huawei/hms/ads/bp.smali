###### Class com.huawei.hms.ads.bp (com.huawei.hms.ads.bp)
.class public Lcom/huawei/hms/ads/bp;
.super Lcom/huawei/hms/ads/bi;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbReportShowEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.event.show"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/bi;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bp;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bp;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/lang/String;",
            "Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback<",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    const-string v0, "JsbReportShowEvent"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v3, v0

    check-cast v3, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/hms/ads/bp$1;

    move-object v2, p0

    move-object v4, p1

    move-object v6, p3

    invoke-direct/range {v1 .. v6}, Lcom/huawei/hms/ads/bp$1;-><init>(Lcom/huawei/hms/ads/bp;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    const/4 p1, 0x1

    invoke-virtual {p0, v4, p2, p1, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bp.AnonymousClass1 (com.huawei.hms.ads.bp$1)
.class Lcom/huawei/hms/ads/bp$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic B:Lcom/huawei/hms/ads/bp;

.field final synthetic Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

.field final synthetic I:Lorg/json/JSONObject;

.field final synthetic V:Landroid/content/Context;

.field final synthetic Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bp;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 6

    iput-object p1, p0, Lcom/huawei/hms/ads/bp$1;->B:Lcom/huawei/hms/ads/bp;

    iput-object p2, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    iput-object p3, p0, Lcom/huawei/hms/ads/bp$1;->V:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/hms/ads/bp$1;->I:Lorg/json/JSONObject;

    iput-object p5, p0, Lcom/huawei/hms/ads/bp$1;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 9

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    if-eqz v0, :cond_6d

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->C()Z

    move-result v0

    if-eqz v0, :cond_24

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->V:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v1}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S()Ljava/lang/Long;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Long;->longValue()J

    move-result-wide v1

    iget-object v3, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->F()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    invoke-static {v0, p1, v1, v2, v3}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;JI)V

    goto :goto_5d

    :cond_24
    if-eqz p1, :cond_6a

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->B:Lcom/huawei/hms/ads/bp;

    iget-object v1, p0, Lcom/huawei/hms/ads/bp$1;->I:Lorg/json/JSONObject;

    const-string v2, "versionCode"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/ag;->S(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Code(Z)V

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->B:Lcom/huawei/hms/ads/bp;

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/bp;->Code(Lcom/huawei/hms/ads/bp;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v0

    if-eqz v0, :cond_60

    iget-object v1, p0, Lcom/huawei/hms/ads/bp$1;->V:Landroid/content/Context;

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->S()Ljava/lang/Long;

    move-result-object v3

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->F()Ljava/lang/Integer;

    move-result-object v4

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D()Ljava/lang/Integer;

    move-result-object v5

    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->Code:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->p()Ljava/lang/String;

    move-result-object v6

    move-object v2, p1

    invoke-static/range {v1 .. v6}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/Long;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/String;)V

    :goto_5d
    const/16 p1, 0x3e8

    goto :goto_6f

    :cond_60
    const-string p1, "JsbReportShowEvent"

    const-string v0, "ad is not in whitelist"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbbc

    goto :goto_6f

    :cond_6a
    const/16 p1, 0xbba

    goto :goto_6f

    :cond_6d
    const/16 p1, 0xbb9

    :goto_6f
    iget-object v0, p0, Lcom/huawei/hms/ads/bp$1;->Z:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/bp$1;->B:Lcom/huawei/hms/ads/bp;

    invoke-static {v1}, Lcom/huawei/hms/ads/bp;->Code(Lcom/huawei/hms/ads/bp;)Ljava/lang/String;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
