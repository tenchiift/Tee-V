###### Class com.huawei.openalliance.ad.ppskit.views.PPSAppDownLoadWithAnimationView (com.huawei.openalliance.ad.ppskit.views.PPSAppDownLoadWithAnimationView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDownLoadWithAnimationView;
.super Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSAppDetailView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method


# virtual methods
.method public a(Landroid/content/Context;)I
    .registers 2

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->h(Landroid/content/Context;)Z

    move-result p1

    if-eqz p1, :cond_a

    const p1, 0x7f0d00a8

    return p1

    :cond_a
    const p1, 0x7f0d00a9

    return p1
.end method
