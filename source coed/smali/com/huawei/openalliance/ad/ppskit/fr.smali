###### Class com.huawei.openalliance.ad.ppskit.fr (com.huawei.openalliance.ad.ppskit.fr)
.class public Lcom/huawei/openalliance/ad/ppskit/fr;
.super Lcom/huawei/openalliance/ad/ppskit/fh;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReportReqAgPendingIntentEvent"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "rptReqAgPendingIntent"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/fh;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public c()Ljava/lang/String;
    .registers 2

    const-string v0, "CmdReportReqAgPendingIntentEvent"

    return-object v0
.end method
