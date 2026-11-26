###### Class com.huawei.openalliance.ad.ppskit.utils.bt (com.huawei.openalliance.ad.ppskit.utils.bt)
.class public abstract Lcom/huawei/openalliance/ad/ppskit/utils/bt;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "LogTool"

.field private static final b:Ljava/lang/String; = "HiAd"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Landroid/content/Context;)V
    .registers 2

    const/4 v0, 0x4

    invoke-static {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/utils/bt;->a(Landroid/content/Context;I)V

    return-void
.end method

.method public static a(Landroid/content/Context;I)V
    .registers 3

    const/4 v0, 0x4

    if-ge p1, v0, :cond_4

    const/4 p1, 0x4

    :cond_4
    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;

    invoke-direct {v0, p0, p1}, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;-><init>(Landroid/content/Context;I)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.utils.bt.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.utils.bt$1)
.class final Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;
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

.field final synthetic b:I


# direct methods
.method public constructor <init>(Landroid/content/Context;I)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;->a:Landroid/content/Context;

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;->a:Landroid/content/Context;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/ah;->f(Landroid/content/Context;)Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/db;->d(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_18

    const-string v0, "LogTool"

    const-string v1, "enable log failed, due to root path is null"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_18
    const-string v1, "com.huawei.hms.support.log.KitLog"

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/utils/cs;->b(Ljava/lang/String;)Z

    move-result v1

    const-string v2, "HiAd"

    if-eqz v1, :cond_2d

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lx;->a()Lcom/huawei/openalliance/ad/ppskit/lx;

    move-result-object v1

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;->a:Landroid/content/Context;

    iget v4, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;->b:I

    invoke-virtual {v1, v3, v4, v2}, Lcom/huawei/openalliance/ad/ppskit/lx;->a(Landroid/content/Context;ILjava/lang/String;)V

    :cond_2d
    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/utils/bt$1;->b:I

    invoke-static {v1, v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(ILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
