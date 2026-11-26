###### Class com.huawei.openalliance.ad.feedback.a (com.huawei.openalliance.ad.feedback.a)
.class public Lcom/huawei/openalliance/ad/feedback/a;
.super Ljava/lang/Object;


# instance fields
.field private Code:Landroid/view/View;

.field private I:Lcom/huawei/hms/ads/AdFeedbackListener;

.field private V:Lcom/huawei/hms/ads/AdFeedbackListener;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/a;->Code:Landroid/view/View;

    return-object v0
.end method

.method public Code(Landroid/view/View;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/a;->Code:Landroid/view/View;

    return-void
.end method

.method public Code(Lcom/huawei/hms/ads/AdFeedbackListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/a;->V:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-void
.end method

.method public I()Lcom/huawei/hms/ads/AdFeedbackListener;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/a;->I:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-object v0
.end method

.method public V()Lcom/huawei/hms/ads/AdFeedbackListener;
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/feedback/a;->V:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-object v0
.end method

.method public V(Lcom/huawei/hms/ads/AdFeedbackListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/feedback/a;->I:Lcom/huawei/hms/ads/AdFeedbackListener;

    return-void
.end method
