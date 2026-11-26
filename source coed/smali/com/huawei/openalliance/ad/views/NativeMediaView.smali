###### Class com.huawei.openalliance.ad.views.NativeMediaView (com.huawei.openalliance.ad.views.NativeMediaView)
.class public abstract Lcom/huawei/openalliance/ad/views/NativeMediaView;
.super Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;


# static fields
.field private static final S:Ljava/lang/String; = "NativeMediaView"


# instance fields
.field protected B:Lcom/huawei/openalliance/ad/inter/data/m;

.field protected C:Lcom/huawei/hms/ads/fx;

.field private D:Lcom/huawei/hms/ads/fy;

.field I:Z

.field V:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    new-instance p1, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativeMediaView;Landroid/view/View;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    new-instance p1, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativeMediaView;Landroid/view/View;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/AutoScaleSizeRelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p1, 0x0

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    iput-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    new-instance p1, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;

    invoke-direct {p1, p0, p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;-><init>(Lcom/huawei/openalliance/ad/views/NativeMediaView;Landroid/view/View;)V

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    return-void
.end method


# virtual methods
.method public B()V
    .registers 1

    return-void
.end method

.method public Code()V
    .registers 1

    return-void
.end method

.method public Code(I)V
    .registers 8

    sget-object v0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->S:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "visiblePercentage is "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->D:Lcom/huawei/hms/ads/fy;

    if-eqz v1, :cond_1a

    invoke-interface {v1, p1}, Lcom/huawei/hms/ads/fy;->Code(I)V

    :cond_1a
    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->getAutoPlayAreaPercentageThresshold()I

    move-result v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-lt p1, v1, :cond_2e

    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    if-nez p1, :cond_52

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V()V

    return-void

    :cond_2e
    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->V:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->getHiddenAreaPercentageThreshhold()I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "HiddenAreaPercentageThreshhold is "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-static {v0, v4}, Lcom/huawei/hms/ads/ex;->V(Ljava/lang/String;Ljava/lang/String;)V

    rsub-int/lit8 v0, v1, 0x64

    if-gt p1, v0, :cond_53

    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    if-nez p1, :cond_52

    iput-boolean v2, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I()V

    :cond_52
    return-void

    :cond_53
    iget-boolean p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    if-eqz p1, :cond_5a

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B()V

    :cond_5a
    iput-boolean v3, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->I:Z

    return-void
.end method

.method public I()V
    .registers 1

    return-void
.end method

.method public V()V
    .registers 1

    return-void
.end method

.method public getAutoPlayAreaPercentageThresshold()I
    .registers 2

    const/16 v0, 0x64

    return v0
.end method

.method public getHiddenAreaPercentageThreshhold()I
    .registers 2

    const/16 v0, 0xa

    return v0
.end method

.method public onAttachedToWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->D()V

    :cond_a
    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 2

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    if-eqz v0, :cond_a

    invoke-virtual {v0}, Lcom/huawei/hms/ads/fx;->L()V

    :cond_a
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->C:Lcom/huawei/hms/ads/fx;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/hms/ads/fx;->a()V

    :cond_a
    return-void
.end method

.method public setNativeAd(Lcom/huawei/openalliance/ad/inter/data/g;)V
    .registers 3

    instance-of v0, p1, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v0, :cond_9

    check-cast p1, Lcom/huawei/openalliance/ad/inter/data/m;

    :goto_6
    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->B:Lcom/huawei/openalliance/ad/inter/data/m;

    return-void

    :cond_9
    const/4 p1, 0x0

    goto :goto_6
.end method

.method public setViewShowAreaListener(Lcom/huawei/hms/ads/fy;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView;->D:Lcom/huawei/hms/ads/fy;

    return-void
.end method

###### Class com.huawei.openalliance.ad.views.NativeMediaView.AnonymousClass1 (com.huawei.openalliance.ad.views.NativeMediaView$1)
.class Lcom/huawei/openalliance/ad/views/NativeMediaView$1;
.super Lcom/huawei/hms/ads/fx;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/openalliance/ad/views/NativeMediaView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/views/NativeMediaView;Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeMediaView;

    invoke-direct {p0, p2}, Lcom/huawei/hms/ads/fx;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeMediaView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->Code()V

    return-void
.end method

.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeMediaView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->Code(I)V

    return-void
.end method

.method public Code(JI)V
    .registers 4

    iget-object p1, p0, Lcom/huawei/openalliance/ad/views/NativeMediaView$1;->Code:Lcom/huawei/openalliance/ad/views/NativeMediaView;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lcom/huawei/openalliance/ad/views/NativeMediaView;->Code(I)V

    return-void
.end method
