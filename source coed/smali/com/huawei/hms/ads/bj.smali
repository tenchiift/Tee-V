###### Class com.huawei.hms.ads.bj (com.huawei.hms.ads.bj)
.class public Lcom/huawei/hms/ads/bj;
.super Lcom/huawei/hms/ads/bi;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbReportClickEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.event.click"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/bi;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bj;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/bj;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z
    .registers 2

    invoke-virtual {p0, p1}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result p0

    return p0
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 12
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

    const-string v0, "JsbReportClickEvent"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Class;

    const-class v1, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-static {p2, v1, v0}, Lcom/huawei/openalliance/ad/utils/aa;->Code(Ljava/lang/String;Ljava/lang/Class;[Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v1, Lcom/huawei/hms/ads/bj$1;

    move-object v2, p0

    move-object v5, p1

    move-object v6, p2

    move-object v7, p3

    invoke-direct/range {v1 .. v7}, Lcom/huawei/hms/ads/bj$1;-><init>(Lcom/huawei/hms/ads/bj;Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    const/4 p1, 0x1

    invoke-virtual {p0, v5, v6, p1, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bj.AnonymousClass1 (com.huawei.hms.ads.bj$1)
.class Lcom/huawei/hms/ads/bj$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic B:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic C:Lcom/huawei/hms/ads/bj;

.field final synthetic Code:Lorg/json/JSONObject;

.field final synthetic I:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

.field final synthetic Z:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bj;Lorg/json/JSONObject;Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 7

    iput-object p1, p0, Lcom/huawei/hms/ads/bj$1;->C:Lcom/huawei/hms/ads/bj;

    iput-object p2, p0, Lcom/huawei/hms/ads/bj$1;->Code:Lorg/json/JSONObject;

    iput-object p3, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    iput-object p4, p0, Lcom/huawei/hms/ads/bj$1;->I:Landroid/content/Context;

    iput-object p5, p0, Lcom/huawei/hms/ads/bj$1;->Z:Ljava/lang/String;

    iput-object p6, p0, Lcom/huawei/hms/ads/bj$1;->B:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 15

    const-string v0, "JsbReportClickEvent"

    const/4 v1, 0x0

    if-eqz p1, :cond_84

    iget-object v2, p0, Lcom/huawei/hms/ads/bj$1;->C:Lcom/huawei/hms/ads/bj;

    invoke-static {v2, p1}, Lcom/huawei/hms/ads/bj;->Code(Lcom/huawei/hms/ads/bj;Lcom/huawei/openalliance/ad/inter/data/AdContentData;)Z

    move-result v2

    if-eqz v2, :cond_7c

    iget-object v0, p0, Lcom/huawei/hms/ads/bj$1;->C:Lcom/huawei/hms/ads/bj;

    iget-object v2, p0, Lcom/huawei/hms/ads/bj$1;->Code:Lorg/json/JSONObject;

    const-string v3, "versionCode"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/ag;->S(Ljava/lang/String;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->Code(Z)V

    iget-object v0, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    const-string v2, "jssdkinterface"

    const/16 v3, 0xd

    if-eqz v0, :cond_60

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->f()I

    move-result v0

    iget-object v4, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v4}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->g()I

    move-result v4

    iget-object v5, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->h()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_42

    iget-object v2, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->h()Ljava/lang/String;

    move-result-object v2

    :cond_42
    iget-object v5, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D()Ljava/lang/Integer;

    move-result-object v5

    if-eqz v5, :cond_54

    iget-object v3, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->D()Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    :cond_54
    iget-object v5, p0, Lcom/huawei/hms/ads/bj$1;->V:Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;

    invoke-virtual {v5}, Lcom/huawei/openalliance/ad/beans/inner/AdEventReport;->n()Ljava/lang/String;

    move-result-object v5

    move v7, v0

    move v10, v3

    move v8, v4

    move-object v6, v5

    :goto_5e
    move-object v9, v2

    goto :goto_67

    :cond_60
    const/4 v0, 0x0

    move-object v6, v1

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v10, 0xd

    goto :goto_5e

    :goto_67
    iget-object v4, p0, Lcom/huawei/hms/ads/bj$1;->I:Landroid/content/Context;

    invoke-static {v4}, Lcom/huawei/openalliance/ad/utils/b;->Code(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v11

    iget-object v0, p0, Lcom/huawei/hms/ads/bj$1;->C:Lcom/huawei/hms/ads/bj;

    iget-object v2, p0, Lcom/huawei/hms/ads/bj$1;->Z:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lcom/huawei/hms/ads/ag;->C(Ljava/lang/String;)Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;

    move-result-object v12

    move-object v5, p1

    invoke-static/range {v4 .. v12}, Lcom/huawei/hms/ads/jh;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;IILjava/lang/String;ILjava/lang/String;Lcom/huawei/openalliance/ad/inter/data/MaterialClickInfo;)V

    const/16 p1, 0x3e8

    goto :goto_8b

    :cond_7c
    const-string p1, "ad is not in whitelist"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbbc

    goto :goto_8b

    :cond_84
    const-string p1, "ad not exist"

    invoke-static {v0, p1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbba

    :goto_8b
    iget-object v0, p0, Lcom/huawei/hms/ads/bj$1;->B:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/bj$1;->C:Lcom/huawei/hms/ads/bj;

    invoke-static {v2}, Lcom/huawei/hms/ads/bj;->Code(Lcom/huawei/hms/ads/bj;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    invoke-static {v0, v2, p1, v1, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
