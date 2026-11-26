###### Class com.huawei.hms.ads.nativead.NativeView (com.huawei.hms.ads.nativead.NativeView)
.class public Lcom/huawei/hms/ads/nativead/NativeView;
.super Lcom/huawei/openalliance/ad/views/PPSNativeView;

# interfaces
.implements Lcom/huawei/hms/ads/nativead/INativeView;


# instance fields
.field private B:Landroid/view/View;

.field private C:Landroid/view/View;

.field private D:Landroid/view/View;

.field private F:Landroid/view/View;

.field private I:Lcom/huawei/hms/ads/ChoicesView;

.field private L:Landroid/view/View;

.field private S:Landroid/view/View;

.field private final V:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private a:Lcom/huawei/hms/ads/nativead/MediaView;

.field private b:Landroid/view/View;

.field private c:Landroid/view/View;

.field private d:Landroid/view/View;

.field private e:Lcom/huawei/hms/ads/bw;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSNativeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/views/PPSNativeView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance p1, Ljava/util/HashMap;

    invoke-direct {p1}, Ljava/util/HashMap;-><init>()V

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method public destroy()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->e:Lcom/huawei/hms/ads/bw;

    if-eqz v0, :cond_c

    invoke-virtual {v0}, Lcom/huawei/hms/ads/bw;->destroy()V

    :cond_c
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->a:Lcom/huawei/hms/ads/nativead/MediaView;

    if-eqz v0, :cond_13

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/MediaView;->Code()V

    :cond_13
    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->B()V

    return-void
.end method

.method public getAdSourceView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "5"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getCallToActionView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "2"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getChoicesView()Lcom/huawei/hms/ads/ChoicesView;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "11"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/huawei/hms/ads/ChoicesView;

    if-eqz v1, :cond_11

    check-cast v0, Lcom/huawei/hms/ads/ChoicesView;

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public getDescriptionView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "4"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getIconView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "3"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getImageView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "8"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getMarketView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "6"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getMediaView()Lcom/huawei/hms/ads/nativead/MediaView;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "10"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/huawei/hms/ads/nativead/MediaView;

    if-eqz v1, :cond_11

    check-cast v0, Lcom/huawei/hms/ads/nativead/MediaView;

    return-object v0

    :cond_11
    const/4 v0, 0x0

    return-object v0
.end method

.method public getPriceView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "7"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getRatingView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "9"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public getTitleView()Landroid/view/View;
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "1"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    return-object v0
.end method

.method public gotoWhyThisAdPage()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->gotoWhyThisAdPage()V

    return-void
.end method

.method public hideAdvertiserInfoDialog()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->hideAdvertiserInfoDialog()V

    return-void
.end method

.method public onViewUpdate()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->onViewUpdate()V

    return-void
.end method

.method public register(Lcom/huawei/hms/ads/AppDownloadButton;)Z
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/hms/ads/js;)Z

    move-result p1

    return p1
.end method

.method public setAdSourceView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->B:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "5"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setCallToActionView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->S:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "2"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setChoicesView(Lcom/huawei/hms/ads/ChoicesView;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->I:Lcom/huawei/hms/ads/ChoicesView;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "11"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setDescriptionView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->C:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "4"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setIconView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->D:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "3"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setImageView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->L:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "8"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setMarketView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->d:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "6"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setMediaView(Lcom/huawei/hms/ads/nativead/MediaView;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->a:Lcom/huawei/hms/ads/nativead/MediaView;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "10"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setNativeAd(Lcom/huawei/hms/ads/nativead/NativeAd;)V
    .registers 6

    instance-of v0, p1, Lcom/huawei/hms/ads/bw;

    if-eqz v0, :cond_81

    move-object v0, p1

    check-cast v0, Lcom/huawei/hms/ads/bw;

    iput-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->e:Lcom/huawei/hms/ads/bw;

    invoke-virtual {v0, p0}, Lcom/huawei/hms/ads/bw;->Code(Lcom/huawei/hms/ads/nativead/NativeView;)V

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setIsCustomDislikeThisAdEnabled(Z)V

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->a:Lcom/huawei/hms/ads/nativead/MediaView;

    if-eqz v0, :cond_31

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/MediaView;->getMediaViewAdapter()Lcom/huawei/hms/ads/nativead/b;

    move-result-object v0

    invoke-virtual {v0, p1}, Lcom/huawei/hms/ads/nativead/b;->Code(Lcom/huawei/hms/ads/nativead/NativeAd;)V

    invoke-virtual {v0}, Lcom/huawei/hms/ads/nativead/b;->B()Landroid/view/View;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->e:Lcom/huawei/hms/ads/bw;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/bw;->getVideoOperator()Lcom/huawei/hms/ads/VideoOperator;

    move-result-object v0

    instance-of v1, v0, Lcom/huawei/hms/ads/nativead/c;

    if-eqz v1, :cond_32

    check-cast v0, Lcom/huawei/hms/ads/nativead/c;

    iget-object v1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->a:Lcom/huawei/hms/ads/nativead/MediaView;

    invoke-virtual {v0, v1}, Lcom/huawei/hms/ads/nativead/c;->Code(Lcom/huawei/hms/ads/nativead/MediaView;)V

    goto :goto_32

    :cond_31
    const/4 p1, 0x0

    :cond_32
    :goto_32
    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->e:Lcom/huawei/hms/ads/bw;

    invoke-virtual {v0}, Lcom/huawei/hms/ads/bw;->Code()Lcom/huawei/openalliance/ad/inter/data/g;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1, p0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0}, Lcom/huawei/hms/ads/nativead/NativeView;->getCallToActionView()Landroid/view/View;

    move-result-object v2

    if-eqz v2, :cond_4f

    invoke-virtual {v2}, Landroid/view/View;->isEnabled()Z

    move-result v3

    if-eqz v3, :cond_4f

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_4f
    instance-of v2, v0, Lcom/huawei/openalliance/ad/inter/data/m;

    if-eqz v2, :cond_63

    move-object v2, v0

    check-cast v2, Lcom/huawei/openalliance/ad/inter/data/m;

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/inter/data/m;->aj()Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;

    move-result-object v2

    if-eqz v2, :cond_63

    invoke-virtual {v2}, Lcom/huawei/hms/ads/nativead/NativeAdConfiguration;->getChoicesPosition()I

    move-result v2

    invoke-virtual {p0, v2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->setChoiceViewPosition(I)V

    :cond_63
    instance-of v2, p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    if-eqz v2, :cond_6d

    check-cast p1, Lcom/huawei/openalliance/ad/views/NativeWindowImageView;

    invoke-virtual {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;Lcom/huawei/hms/ads/ju;)V

    return-void

    :cond_6d
    instance-of v2, p1, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    if-eqz v2, :cond_7e

    check-cast p1, Lcom/huawei/openalliance/ad/views/NativeVideoView;

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/views/NativeVideoView;->getPreviewImageView()Landroid/widget/ImageView;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v0, v1, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;Lcom/huawei/hms/ads/jt;)V

    return-void

    :cond_7e
    invoke-virtual {p0, v0, v1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->Code(Lcom/huawei/openalliance/ad/inter/data/g;Ljava/util/List;)V

    :cond_81
    return-void
.end method

.method public setPriceView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->b:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "7"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setRatingView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->c:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "9"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public setTitleView(Landroid/view/View;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/hms/ads/nativead/NativeView;->F:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/hms/ads/nativead/NativeView;->V:Ljava/util/Map;

    const-string v1, "1"

    invoke-interface {v0, v1, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method public showAdvertiserInfoDialog(Landroid/view/View;Z)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->showAdvertiserInfoDialog(Landroid/view/View;Z)V

    return-void
.end method

.method public showFeedback(Landroid/view/View;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->showFeedback(Landroid/view/View;)V

    return-void
.end method

.method public unregister(Lcom/huawei/hms/ads/AppDownloadButton;)V
    .registers 2

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSNativeView;->V(Lcom/huawei/hms/ads/js;)V

    return-void
.end method
