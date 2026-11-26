###### Class com.huawei.hms.ads.al (com.huawei.hms.ads.al)
.class public Lcom/huawei/hms/ads/al;
.super Lcom/huawei/hms/ads/ag;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbFeedbackClose"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.feedback.toggle"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 7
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

    invoke-static {}, Lcom/huawei/hms/ads/ex;->Code()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "JsbFeedbackClose"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "fbCode"

    const-string v2, "3"

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/al$1;

    invoke-direct {v1, p0, p1, v0, p3}, Lcom/huawei/hms/ads/al$1;-><init>(Lcom/huawei/hms/ads/al;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    invoke-virtual {p0, p1, p2, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.al.AnonymousClass1 (com.huawei.hms.ads.al$1)
.class Lcom/huawei/hms/ads/al$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic V:Ljava/lang/String;

.field final synthetic Z:Lcom/huawei/hms/ads/al;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/al;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/al$1;->Z:Lcom/huawei/hms/ads/al;

    iput-object p2, p0, Lcom/huawei/hms/ads/al$1;->Code:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/hms/ads/al$1;->V:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/hms/ads/al$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 6

    if-eqz p1, :cond_c

    iget-object v0, p0, Lcom/huawei/hms/ads/al$1;->Code:Landroid/content/Context;

    iget-object v1, p0, Lcom/huawei/hms/ads/al$1;->V:Ljava/lang/String;

    invoke-static {v0, p1, v1}, Lcom/huawei/hms/ads/cz;->Code(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/AdContentData;Ljava/lang/String;)V

    const/16 p1, 0x3e8

    goto :goto_15

    :cond_c
    const-string p1, "JsbFeedbackClose"

    const-string v0, "ad not exist"

    invoke-static {p1, v0}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    const/16 p1, 0xbba

    :goto_15
    iget-object v0, p0, Lcom/huawei/hms/ads/al$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v1, p0, Lcom/huawei/hms/ads/al$1;->Z:Lcom/huawei/hms/ads/al;

    iget-object v1, v1, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x1

    invoke-static {v0, v1, p1, v2, v3}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void
.end method
