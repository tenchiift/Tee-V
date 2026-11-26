###### Class com.huawei.openalliance.ad.ppskit.cf (com.huawei.openalliance.ad.ppskit.cf)
.class public Lcom/huawei/openalliance/ad/ppskit/cf;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdGetSpareSplashAd"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "getSpareSplashAd"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method private a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Landroid/content/Context;Ljava/lang/String;)V
    .registers 5

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->u()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->i(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_22

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/cf$1;

    invoke-direct {v0, p0, p2, p3, p1}, Lcom/huawei/openalliance/ad/ppskit/cf$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/cf;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/dg;->b(Ljava/util/concurrent/Callable;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    if-eqz p3, :cond_22

    invoke-virtual {p3}, Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;->v()Ljava/lang/String;

    move-result-object p3

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/provider/InnerApiProvider;->a(Landroid/content/Context;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->j(Ljava/lang/String;)V

    :cond_22
    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 9

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    const-string p4, "getSpareSplashAd"

    const-string v0, "CmdGetSpareSplashAd"

    invoke-static {v0, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/ic;->b(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object p4

    const-string v1, ""

    if-eqz p4, :cond_25

    invoke-static {p1, p4}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    move-result-object p4

    if-eqz p4, :cond_20

    invoke-direct {p0, p4, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/cf;->a(Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;Landroid/content/Context;Ljava/lang/String;)V

    :cond_20
    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/bq;->b(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p4

    goto :goto_26

    :cond_25
    move-object p4, v1

    :goto_26
    new-instance v2, Lcom/huawei/openalliance/ad/ppskit/hq;

    invoke-direct {v2, p1}, Lcom/huawei/openalliance/ad/ppskit/hq;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x2

    if-eq p1, p3, :cond_31

    const/4 p1, 0x3

    if-ne p1, p3, :cond_3d

    :cond_31
    invoke-virtual {v2, p2}, Lcom/huawei/openalliance/ad/ppskit/hq;->a(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_3d

    const-string p1, "getSpare isTriggerDisturb, ignore"

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_3e

    :cond_3d
    move-object v1, p4

    :goto_3e
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/bk;->a:Ljava/lang/String;

    const/16 p2, 0xc8

    invoke-static {p5, p1, p2, v1}, Lcom/huawei/openalliance/ad/ppskit/bk;->a(Lcom/huawei/android/hms/ppskit/d;Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.cf.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.cf$1)
.class Lcom/huawei/openalliance/ad/ppskit/cf$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/concurrent/Callable<",
        "Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;",
        ">;"
    }
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;

.field final synthetic b:Ljava/lang/String;

.field final synthetic c:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

.field final synthetic d:Lcom/huawei/openalliance/ad/ppskit/cf;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/cf;Landroid/content/Context;Ljava/lang/String;Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;)V
    .registers 5

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->d:Lcom/huawei/openalliance/ad/ppskit/cf;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->a:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->b:Ljava/lang/String;

    iput-object p4, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->c:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;
    .registers 5

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->b:Ljava/lang/String;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->c:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->i()Ljava/lang/String;

    move-result-object v2

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/cf$1;->c:Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;

    invoke-virtual {v3}, Lcom/huawei/openalliance/ad/ppskit/beans/inner/AdContentData;->h()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method

.method public synthetic call()Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/cf$1;->a()Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;

    move-result-object v0

    return-object v0
.end method
