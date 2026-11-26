###### Class com.huawei.hms.ads.ee (com.huawei.hms.ads.ee)
.class public Lcom/huawei/hms/ads/ee;
.super Lcom/huawei/hms/ads/ag;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.click.complianceele"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/ee;)Ljava/lang/String;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/ag;->Code:Ljava/lang/String;

    return-object p0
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

    const-string v0, "JsbClickComplianceEle"

    const-string v1, "start"

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p2}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string v1, "complianceType"

    const-string v2, ""

    invoke-virtual {v0, v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcom/huawei/hms/ads/ee$1;

    invoke-direct {v1, p0, v0, p1, p3}, Lcom/huawei/hms/ads/ee$1;-><init>(Lcom/huawei/hms/ads/ee;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V

    const/4 p3, 0x1

    invoke-virtual {p0, p1, p2, p3, v1}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.ee.AnonymousClass1 (com.huawei.hms.ads.ee$1)
.class Lcom/huawei/hms/ads/ee$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ac;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Ljava/lang/String;

.field final synthetic I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

.field final synthetic V:Landroid/content/Context;

.field final synthetic Z:Lcom/huawei/hms/ads/ee;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/ee;Ljava/lang/String;Landroid/content/Context;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/hms/ads/ee$1;->Z:Lcom/huawei/hms/ads/ee;

    iput-object p2, p0, Lcom/huawei/hms/ads/ee$1;->Code:Ljava/lang/String;

    iput-object p3, p0, Lcom/huawei/hms/ads/ee$1;->V:Landroid/content/Context;

    iput-object p4, p0, Lcom/huawei/hms/ads/ee$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 7

    const/4 v0, 0x1

    const/16 v1, 0xbba

    const-string v2, "JsbClickComplianceEle"

    if-eqz p1, :cond_61

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object v3

    if-eqz v3, :cond_5e

    iget-object v1, p0, Lcom/huawei/hms/ads/ee$1;->Code:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const/4 v4, -0x1

    sparse-switch v2, :sswitch_data_74

    goto :goto_3b

    :sswitch_1b
    const-string v2, "appDetailUrl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_24

    goto :goto_3b

    :cond_24
    const/4 v4, 0x2

    goto :goto_3b

    :sswitch_26
    const-string v2, "permissionUrl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_2f

    goto :goto_3b

    :cond_2f
    const/4 v4, 0x1

    goto :goto_3b

    :sswitch_31
    const-string v2, "privacyUrl"

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3a

    goto :goto_3b

    :cond_3a
    const/4 v4, 0x0

    :goto_3b
    packed-switch v4, :pswitch_data_82

    goto :goto_5b

    :pswitch_3f
    new-instance v1, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-direct {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/m;-><init>(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/ee$1;->Z:Lcom/huawei/hms/ads/ee;

    iget-object v2, p0, Lcom/huawei/hms/ads/ee$1;->V:Landroid/content/Context;

    invoke-virtual {p1, v2}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;)Landroid/content/Context;

    move-result-object p1

    invoke-virtual {v1, p1}, Lcom/huawei/openalliance/ad/inter/data/m;->V(Landroid/content/Context;)V

    goto :goto_5b

    :pswitch_50
    iget-object p1, p0, Lcom/huawei/hms/ads/ee$1;->V:Landroid/content/Context;

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->V(Landroid/content/Context;)V

    goto :goto_5b

    :pswitch_56
    iget-object p1, p0, Lcom/huawei/hms/ads/ee$1;->V:Landroid/content/Context;

    invoke-virtual {v3, p1}, Lcom/huawei/openalliance/ad/inter/data/AppInfo;->Code(Landroid/content/Context;)V

    :goto_5b
    const/16 v1, 0x3e8

    goto :goto_66

    :cond_5e
    const-string p1, "appInfo not exist"

    goto :goto_63

    :cond_61
    const-string p1, "ad not exist"

    :goto_63
    invoke-static {v2, p1}, Lcom/huawei/hms/ads/ex;->Code(Ljava/lang/String;Ljava/lang/String;)V

    :goto_66
    iget-object p1, p0, Lcom/huawei/hms/ads/ee$1;->I:Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;

    iget-object v2, p0, Lcom/huawei/hms/ads/ee$1;->Z:Lcom/huawei/hms/ads/ee;

    invoke-static {v2}, Lcom/huawei/hms/ads/ee;->Code(Lcom/huawei/hms/ads/ee;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x0

    invoke-static {p1, v2, v1, v3, v0}, Lcom/huawei/hms/ads/ag;->Code(Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;Ljava/lang/String;ILjava/lang/Object;Z)V

    return-void

    nop

    :sswitch_data_74
    .sparse-switch
        -0x70b8e339 -> :sswitch_31
        -0x55587ee0 -> :sswitch_26
        -0xfa97dc3 -> :sswitch_1b
    .end sparse-switch

    :pswitch_data_82
    .packed-switch 0x0
        :pswitch_56
        :pswitch_50
        :pswitch_3f
    .end packed-switch
.end method
