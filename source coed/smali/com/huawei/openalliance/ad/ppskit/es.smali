###### Class com.huawei.openalliance.ad.ppskit.es (com.huawei.openalliance.ad.ppskit.es)
.class public Lcom/huawei/openalliance/ad/ppskit/es;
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

    invoke-static {p4}, Lcom/huawei/openalliance/ad/ppskit/utils/de;->f(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    const-string p5, "startCache:"

    invoke-direct {p4, p5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    const-string p5, "CmdStartVideoCache"

    invoke-static {p5, p4}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p3, :cond_20

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p3

    invoke-static {p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/br;->a(Landroid/content/Context;Ljava/lang/String;I)V

    :cond_20
    return-void
.end method
