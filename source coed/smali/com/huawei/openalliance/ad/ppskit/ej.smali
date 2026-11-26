###### Class com.huawei.openalliance.ad.ppskit.ej (com.huawei.openalliance.ad.ppskit.ej)
.class public Lcom/huawei/openalliance/ad/ppskit/ej;
.super Lcom/huawei/openalliance/ad/ppskit/bs;


# static fields
.field private static final b:Ljava/lang/String; = "CmdReqSdkConfig"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "reqConfig"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bs;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 6

    invoke-super/range {p0 .. p5}, Lcom/huawei/openalliance/ad/ppskit/bs;->a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method

.method public b()I
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public c()Ljava/lang/String;
    .registers 2

    const-string v0, "CmdReqSdkConfig"

    return-object v0
.end method
