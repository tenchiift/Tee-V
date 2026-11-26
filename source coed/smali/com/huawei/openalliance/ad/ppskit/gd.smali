###### Class com.huawei.openalliance.ad.ppskit.gd (com.huawei.openalliance.ad.ppskit.gd)
.class public Lcom/huawei/openalliance/ad/ppskit/gd;
.super Lcom/huawei/openalliance/ad/ppskit/gb;


# static fields
.field private static final b:Ljava/lang/String; = "CmdContinueInstall"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "continueInstall"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/gb;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .registers 6

    new-instance p2, Lorg/json/JSONObject;

    invoke-direct {p2, p4}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p3, "package_name"

    invoke-virtual {p2, p3}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    const/4 p3, 0x1

    new-array p3, p3, [Ljava/lang/Object;

    const/4 p4, 0x0

    aput-object p2, p3, p4

    const-string p4, "CmdContinueInstall"

    const-string v0, " CmdContinueInstall packageName=%s"

    invoke-static {p4, v0, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/download/app/g;

    move-result-object p3

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/g;->c(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;

    move-result-object p2

    new-instance p3, Lcom/huawei/openalliance/ad/ppskit/download/app/e;

    invoke-direct {p3, p1}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;-><init>(Landroid/content/Context;)V

    invoke-virtual {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/download/app/e;->i(Lcom/huawei/openalliance/ad/ppskit/download/app/AppDownloadTask;)V

    const/4 p1, 0x0

    return-object p1
.end method
