###### Class com.huawei.openalliance.ad.ppskit.utils.ab (com.huawei.openalliance.ad.ppskit.utils.ab)
.class public Lcom/huawei/openalliance/ad/ppskit/utils/ab;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "CommonLibLogTool"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 2

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/ab$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/utils/ab$1;-><init>(Landroid/content/Context;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.ab.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.ab$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/ab$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ab$1;->a:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ab$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_18

    const-string v0, "CommonLibLogTool"

    const-string v1, "enable log failed, due to root path is null"

    invoke-static {v0, v1}, Lcom/huawei/openplatform/abl/log/HiAdLog;->w(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_18
    new-instance v0, Lcom/huawei/openplatform/abl/log/LogParams;

    invoke-direct {v0}, Lcom/huawei/openplatform/abl/log/LogParams;-><init>()V

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Lcom/huawei/openplatform/abl/log/LogParams;->setPriority(I)Lcom/huawei/openplatform/abl/log/LogParams;

    move-result-object v0

    const-string v1, "HiAd.RecEngine"

    invoke-virtual {v0, v1}, Lcom/huawei/openplatform/abl/log/LogParams;->setModuleName(Ljava/lang/String;)Lcom/huawei/openplatform/abl/log/LogParams;

    move-result-object v0

    const-string v1, "HiAd-3.4.66.300"

    invoke-virtual {v0, v1}, Lcom/huawei/openplatform/abl/log/LogParams;->setVersion(Ljava/lang/String;)Lcom/huawei/openplatform/abl/log/LogParams;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openplatform/abl/log/LogParams;->setDisableFileLog(Z)Lcom/huawei/openplatform/abl/log/LogParams;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/ab$1;->a:Landroid/content/Context;

    invoke-static {v1, v0}, Lcom/huawei/openplatform/abl/log/HiAdLog;->init(Landroid/content/Context;Lcom/huawei/openplatform/abl/log/LogParams;)V

    return-void
.end method
