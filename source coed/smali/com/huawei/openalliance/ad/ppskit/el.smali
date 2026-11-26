###### Class com.huawei.openalliance.ad.ppskit.el (com.huawei.openalliance.ad.ppskit.el)
.class public Lcom/huawei/openalliance/ad/ppskit/el;
.super Lcom/huawei/openalliance/ad/ppskit/bk;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "resetDisplayDateAndCount"

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/bk;-><init>(Ljava/lang/String;)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Lcom/huawei/android/hms/ppskit/d;)V
    .registers 6

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/m;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/m;

    move-result-object p3

    invoke-interface {p3, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(Ljava/lang/String;)V

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/handlers/n;->b(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/handlers/n;

    move-result-object p1

    invoke-interface {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/jx;->c(Ljava/lang/String;)V

    invoke-virtual {p0, p5}, Lcom/huawei/openalliance/ad/ppskit/bk;->b(Lcom/huawei/android/hms/ppskit/d;)V

    return-void
.end method
