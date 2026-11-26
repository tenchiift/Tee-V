###### Class com.huawei.openalliance.ad.ppskit.xg (com.huawei.openalliance.ad.ppskit.xg)
.class public Lcom/huawei/openalliance/ad/ppskit/xg;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/pm/ApplicationInfo;Landroid/content/Context;)I
    .registers 3

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/u;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/al;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/al;->a(Landroid/content/pm/ApplicationInfo;)I

    move-result p1

    return p1
.end method
