###### Class com.huawei.hms.ads.instreamad.InstreamView (com.huawei.hms.ads.instreamad.InstreamView)
.class public Lcom/huawei/hms/ads/instreamad/InstreamView;
.super Lcom/huawei/openalliance/ad/views/PPSPlacementView;

# interfaces
.implements Lcom/huawei/hms/ads/instreamad/IInstreamView;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/huawei/hms/ads/instreamad/InstreamView$a;,
        Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;
    }
.end annotation


# instance fields
.field private B:Landroid/view/View;

.field private C:Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;

.field private D:Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

.field private F:Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

.field private L:Lcom/huawei/hms/ads/MediaMuteListener;

.field private S:Lcom/huawei/hms/ads/fl;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->F:Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->D:Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->L:Lcom/huawei/hms/ads/MediaMuteListener;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->F:Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    iput-object p2, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->D:Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    iput-object p2, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->L:Lcom/huawei/hms/ads/MediaMuteListener;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/4 p2, 0x0

    iput-object p2, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->F:Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    iput-object p2, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->D:Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    iput-object p2, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->L:Lcom/huawei/hms/ads/MediaMuteListener;

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->D:Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    return-object p0
.end method

.method private Code(Landroid/content/Context;)V
    .registers 3

    const/16 v0, 0x11

    invoke-virtual {p0, v0}, Landroid/widget/RelativeLayout;->setGravity(I)V

    new-instance v0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;

    invoke-direct {v0, p0}, Lcom/huawei/hms/ads/instreamad/InstreamView$1;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamView;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/hms/ads/kf;)V

    new-instance v0, Lcom/huawei/hms/ads/instreamad/InstreamView$2;

    invoke-direct {v0, p0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamView$2;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamView;Landroid/content/Context;)V

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/hms/ads/ke;)V

    new-instance p1, Lcom/huawei/hms/ads/instreamad/InstreamView$3;

    invoke-direct {p1, p0}, Lcom/huawei/hms/ads/instreamad/InstreamView$3;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamView;)V

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->setOnPlacementAdClickListener(Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;)V

    new-instance p1, Lcom/huawei/hms/ads/instreamad/InstreamView$a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/huawei/hms/ads/instreamad/InstreamView$a;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamView;Lcom/huawei/hms/ads/instreamad/InstreamView$1;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->S:Lcom/huawei/hms/ads/fl;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/hms/ads/fl;)V

    return-void
.end method

.method public static synthetic I(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->C:Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;

    return-object p0
.end method

.method public static synthetic V(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->F:Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    return-object p0
.end method

.method public static synthetic Z(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/MediaMuteListener;
    .registers 1

    iget-object p0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->L:Lcom/huawei/hms/ads/MediaMuteListener;

    return-object p0
.end method


# virtual methods
.method public destroy()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->destroyView()V

    return-void
.end method

.method public getCallToActionView()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->B:Landroid/view/View;

    return-object v0
.end method

.method public hideAdvertiserInfoDialog()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->hideAdvertiserInfoDialog()V

    return-void
.end method

.method public hideTransparencyDialog()V
    .registers 1
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->hideTransparencyDialog()V

    return-void
.end method

.method public isPlaying()Z
    .registers 2

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->isPlaying()Z

    move-result v0

    return v0
.end method

.method public mute()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->C()V

    return-void
.end method

.method public onClose()V
    .registers 2

    const/4 v0, 0x3

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-super {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Ljava/lang/Integer;)V

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->onClose()V

    return-void
.end method

.method public pause()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->pauseView()V

    return-void
.end method

.method public play()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->resumeView()V

    return-void
.end method

.method public registerOverlays(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->setOverlays(Ljava/util/List;)V

    return-void
.end method

.method public removeInstreamMediaChangeListener()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->F:Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    return-void
.end method

.method public removeInstreamMediaStateListener()V
    .registers 2

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->D:Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    return-void
.end method

.method public removeMediaMuteListener()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->S:Lcom/huawei/hms/ads/fl;

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Lcom/huawei/hms/ads/fl;)V

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->S:Lcom/huawei/hms/ads/fl;

    iput-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->L:Lcom/huawei/hms/ads/MediaMuteListener;

    return-void
.end method

.method public setCallToActionView(Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->B:Landroid/view/View;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->V(Ljava/util/List;)V

    return-void
.end method

.method public setInstreamAds(Ljava/util/List;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lcom/huawei/hms/ads/instreamad/InstreamAd;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2f

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v0

    if-nez v0, :cond_9

    goto :goto_2f

    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_12
    :goto_12
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_2c

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/huawei/hms/ads/instreamad/InstreamAd;

    instance-of v2, v1, Lcom/huawei/hms/ads/x;

    if-eqz v2, :cond_12

    check-cast v1, Lcom/huawei/hms/ads/x;

    invoke-virtual {v1}, Lcom/huawei/hms/ads/x;->Code()Lcom/huawei/openalliance/ad/inter/data/h;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_12

    :cond_2c
    invoke-virtual {p0, v0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Ljava/util/List;)V

    :cond_2f
    :goto_2f
    return-void
.end method

.method public setInstreamMediaChangeListener(Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->F:Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    return-void
.end method

.method public setInstreamMediaStateListener(Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->D:Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    return-void
.end method

.method public setMediaMuteListener(Lcom/huawei/hms/ads/MediaMuteListener;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->L:Lcom/huawei/hms/ads/MediaMuteListener;

    iget-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->S:Lcom/huawei/hms/ads/fl;

    if-eqz p1, :cond_a

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/hms/ads/fl;)V

    return-void

    :cond_a
    new-instance p1, Lcom/huawei/hms/ads/instreamad/InstreamView$a;

    const/4 v0, 0x0

    invoke-direct {p1, p0, v0}, Lcom/huawei/hms/ads/instreamad/InstreamView$a;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamView;Lcom/huawei/hms/ads/instreamad/InstreamView$1;)V

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->S:Lcom/huawei/hms/ads/fl;

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->Code(Lcom/huawei/hms/ads/fl;)V

    return-void
.end method

.method public setOnInstreamAdClickListener(Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView;->C:Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;

    return-void
.end method

.method public showAdvertiserInfoDialog(Landroid/view/View;Z)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->showAdvertiserInfoDialog(Landroid/view/View;Z)V

    return-void
.end method

.method public showTransparencyDialog(Landroid/view/View;)V
    .registers 2
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->showTransparencyDialog(Landroid/view/View;)V

    return-void
.end method

.method public showTransparencyDialog(Landroid/view/View;[I)V
    .registers 3
    .annotation build Lcom/huawei/hms/ads/annotation/GlobalApi;
    .end annotation

    invoke-super {p0, p1, p2}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->showTransparencyDialog(Landroid/view/View;[I)V

    return-void
.end method

.method public stop()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->stop()V

    return-void
.end method

.method public unmute()V
    .registers 1

    invoke-super {p0}, Lcom/huawei/openalliance/ad/views/PPSPlacementView;->S()V

    return-void
.end method

###### Class com.huawei.hms.ads.instreamad.InstreamView.AnonymousClass1 (com.huawei.hms.ads.instreamad.InstreamView$1)
.class Lcom/huawei/hms/ads/instreamad/InstreamView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/kf;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/instreamad/InstreamView;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/instreamad/InstreamView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;->onMediaStart(I)V

    :cond_11
    return-void
.end method

.method public Code(II)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;->onMediaProgress(II)V

    :cond_11
    return-void
.end method

.method public Code(III)V
    .registers 5

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    invoke-interface {v0, p1, p2, p3}, Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;->onMediaError(III)V

    :cond_11
    return-void
.end method

.method public I(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;->onMediaStop(I)V

    :cond_11
    return-void
.end method

.method public V(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;->onMediaPause(I)V

    :cond_11
    return-void
.end method

.method public Z(I)V
    .registers 3

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$1;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Code(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;

    move-result-object v0

    invoke-interface {v0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamMediaStateListener;->onMediaCompletion(I)V

    :cond_11
    return-void
.end method

###### Class com.huawei.hms.ads.instreamad.InstreamView.AnonymousClass2 (com.huawei.hms.ads.instreamad.InstreamView$2)
.class Lcom/huawei/hms/ads/instreamad/InstreamView$2;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/ke;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Landroid/content/Context;

.field final synthetic V:Lcom/huawei/hms/ads/instreamad/InstreamView;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/instreamad/InstreamView;Landroid/content/Context;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$2;->V:Lcom/huawei/hms/ads/instreamad/InstreamView;

    iput-object p2, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$2;->Code:Landroid/content/Context;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code(Lcom/huawei/openalliance/ad/inter/data/h;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$2;->V:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->V(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    move-result-object v0

    if-eqz v0, :cond_18

    new-instance v0, Lcom/huawei/hms/ads/x;

    iget-object v1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$2;->Code:Landroid/content/Context;

    invoke-direct {v0, v1, p1}, Lcom/huawei/hms/ads/x;-><init>(Landroid/content/Context;Lcom/huawei/openalliance/ad/inter/data/h;)V

    iget-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$2;->V:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {p1}, Lcom/huawei/hms/ads/instreamad/InstreamView;->V(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;

    move-result-object p1

    invoke-interface {p1, v0}, Lcom/huawei/hms/ads/instreamad/InstreamMediaChangeListener;->onSegmentMediaChange(Lcom/huawei/hms/ads/instreamad/InstreamAd;)V

    :cond_18
    return-void
.end method

###### Class com.huawei.hms.ads.instreamad.InstreamView.AnonymousClass3 (com.huawei.hms.ads.instreamad.InstreamView$3)
.class Lcom/huawei/hms/ads/instreamad/InstreamView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/views/PPSPlacementView$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/instreamad/InstreamView;


# direct methods
.method public constructor <init>(Lcom/huawei/hms/ads/instreamad/InstreamView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$3;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$3;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->I(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$3;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->I(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;->onClick()V

    :cond_11
    return-void
.end method

###### Class com.huawei.hms.ads.instreamad.InstreamView.OnInstreamAdClickListener (com.huawei.hms.ads.instreamad.InstreamView$OnInstreamAdClickListener)
.class public interface abstract Lcom/huawei/hms/ads/instreamad/InstreamView$OnInstreamAdClickListener;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lcom/huawei/hms/ads/instreamad/InstreamView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "OnInstreamAdClickListener"
.end annotation


# virtual methods
.method public abstract onClick()V
.end method

###### Class com.huawei.hms.ads.instreamad.InstreamView.a (com.huawei.hms.ads.instreamad.InstreamView$a)
.class Lcom/huawei/hms/ads/instreamad/InstreamView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/hms/ads/fl;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field final synthetic Code:Lcom/huawei/hms/ads/instreamad/InstreamView;


# direct methods
.method private constructor <init>(Lcom/huawei/hms/ads/instreamad/InstreamView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$a;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/hms/ads/instreamad/InstreamView;Lcom/huawei/hms/ads/instreamad/InstreamView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/hms/ads/instreamad/InstreamView$a;-><init>(Lcom/huawei/hms/ads/instreamad/InstreamView;)V

    return-void
.end method


# virtual methods
.method public Code()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$a;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Z(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/MediaMuteListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$a;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Z(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/MediaMuteListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/MediaMuteListener;->onMute()V

    :cond_11
    return-void
.end method

.method public V()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$a;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Z(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/MediaMuteListener;

    move-result-object v0

    if-eqz v0, :cond_11

    iget-object v0, p0, Lcom/huawei/hms/ads/instreamad/InstreamView$a;->Code:Lcom/huawei/hms/ads/instreamad/InstreamView;

    invoke-static {v0}, Lcom/huawei/hms/ads/instreamad/InstreamView;->Z(Lcom/huawei/hms/ads/instreamad/InstreamView;)Lcom/huawei/hms/ads/MediaMuteListener;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/hms/ads/MediaMuteListener;->onUnmute()V

    :cond_11
    return-void
.end method
