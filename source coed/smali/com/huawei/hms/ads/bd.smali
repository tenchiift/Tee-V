###### Class com.huawei.hms.ads.bd (com.huawei.hms.ads.bd)
.class public Lcom/huawei/hms/ads/bd;
.super Lcom/huawei/hms/ads/ag;


# static fields
.field private static final Z:Ljava/lang/String; = "JsbRegisterAppStatusProxy"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "pps.listener.appstatus.register"

    invoke-direct {p0, v0}, Lcom/huawei/hms/ads/ag;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public execute(Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ipc/RemoteCallResultCallback;)V
    .registers 5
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

    new-instance p3, Lcom/huawei/hms/ads/bd$1;

    invoke-direct {p3, p0, p1}, Lcom/huawei/hms/ads/bd$1;-><init>(Lcom/huawei/hms/ads/bd;Landroid/content/Context;)V

    const/4 v0, 0x0

    invoke-virtual {p0, p1, p2, v0, p3}, Lcom/huawei/hms/ads/ag;->Code(Landroid/content/Context;Ljava/lang/String;ZLcom/huawei/hms/ads/ac;)V

    return-void
.end method

###### Class com.huawei.hms.ads.bd.AnonymousClass1 (com.huawei.hms.ads.bd$1)
.class Lcom/huawei/hms/ads/bd$1;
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

.field final synthetic V:Lcom/huawei/hms/ads/bd;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/bd;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/bd$1;->V:Lcom/huawei/hms/ads/bd;

    iput-object p2, p0, Lcom/huawei/hms/ads/bd$1;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/AdContentData;)V
    .registers 4

    if-eqz p1, :cond_13

    iget-object v0, p0, Lcom/huawei/hms/ads/bd$1;->Code:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/hms/ads/jsb/a;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/jsb/a;

    move-result-object v0

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->L()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/inter/data/AdContentData;->x()Lcom/huawei/openalliance/ad/inter/data/AppInfo;

    move-result-object p1

    invoke-virtual {v0, v1, p1}, Lcom/huawei/hms/ads/jsb/a;->Code(Ljava/lang/String;Lcom/huawei/openalliance/ad/inter/data/AppInfo;)V

    :cond_13
    return-void
.end method
