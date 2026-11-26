###### Class com.huawei.openalliance.ad.ppskit.fy (com.huawei.openalliance.ad.ppskit.fy)
.class public Lcom/huawei/openalliance/ad/ppskit/fy;
.super Lcom/huawei/openalliance/ad/ppskit/gi;


# static fields
.field private static final a:Ljava/lang/String; = "ApiDownloadCheckerNoAction"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/gi;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;)V
    .registers 3

    const-string p1, "ApiDownloadCheckerNoAction"

    const-string p2, "no need to action"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
