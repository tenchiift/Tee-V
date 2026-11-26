###### Class com.huawei.openalliance.ad.utils.o (com.huawei.openalliance.ad.utils.o)
.class public Lcom/huawei/openalliance/ad/utils/o;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Landroid/content/pm/ApplicationInfo;Landroid/content/Context;)I
    .registers 3

    invoke-static {p2}, Lcom/huawei/hms/ads/cm;->Code(Landroid/content/Context;)Lcom/huawei/hms/ads/cx;

    move-result-object p2

    invoke-interface {p2, p1}, Lcom/huawei/hms/ads/cx;->Code(Landroid/content/pm/ApplicationInfo;)I

    move-result p1

    return p1
.end method
