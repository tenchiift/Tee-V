###### Class com.huawei.openalliance.ad.ppskit.et (com.huawei.openalliance.ad.ppskit.et)
.class public Lcom/huawei/openalliance/ad/ppskit/et;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# static fields
.field private static final b:Ljava/lang/String; = "CmdStartVideoCache"


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "startVideoCache"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 6

    const-string p2, "CmdStartVideoCache"

    const-string p3, "stopCache"

    invoke-static {p2, p3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/iz;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/iz;

    move-result-object p1

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/iz;->h()V

    return-void
.end method
