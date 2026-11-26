###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView)
.class public Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;
.super Landroid/widget/RelativeLayout;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/linked/view/a;


# static fields
.field private static final a:Ljava/lang/String; = "LinkedLandView"


# instance fields
.field private b:Lcom/huawei/openalliance/ad/ppskit/ll;

.field private c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

.field private d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;"
        }
    .end annotation
.end field

.field private e:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

.field private f:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

.field private g:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

.field private h:I

.field private final i:Landroid/view/View$OnClickListener;

.field private j:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 3

    invoke-direct {p0, p1}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->i:Landroid/view/View$OnClickListener;

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;

    invoke-direct {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->j:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->i:Landroid/view/View$OnClickListener;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->j:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->i:Landroid/view/View$OnClickListener;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->j:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "NewApi"
        }
    .end annotation

    invoke-direct {p0, p1, p2, p3, p4}, Landroid/widget/RelativeLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->i:Landroid/view/View$OnClickListener;

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->j:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b(Landroid/content/Context;)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;I)I
    .registers 2

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->h:I

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->g:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    return-object p0
.end method

.method private a(Ljava/util/List;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Landroid/view/View;",
            ">;)V"
        }
    .end annotation

    if-eqz p1, :cond_2d

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_9

    goto :goto_2d

    :cond_9
    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_d
    :goto_d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_2d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    if-eqz v1, :cond_25

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->i:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->setCoverClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_25
    if-eqz v0, :cond_d

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->i:Landroid/view/View$OnClickListener;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_d

    :cond_2d
    :goto_2d
    return-void
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->h:I

    return p0
.end method

.method private b(Landroid/content/Context;)V
    .registers 3

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    const v0, 0x7f0d00d6

    invoke-virtual {p1, v0, p0}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;)Landroid/view/View;

    const p1, 0x7f0a09db

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->f:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->f:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    return-object p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/ll;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b:Lcom/huawei/openalliance/ad/ppskit/ll;

    return-object p0
.end method

.method private d()V
    .registers 3

    const/4 v0, 0x0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b:Lcom/huawei/openalliance/ad/ppskit/ll;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    if-eqz v1, :cond_14

    invoke-interface {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->a()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->setLinkedLandView(Lcom/huawei/openalliance/ad/ppskit/linked/view/a;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    invoke-interface {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->setLinkedNativeAd(Lcom/huawei/openalliance/ad/ppskit/ll;)V

    :cond_14
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->e()V

    return-void
.end method

.method public static synthetic e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/b;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    return-object p0
.end method

.method private e()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->d:Ljava/util/List;

    if-eqz v0, :cond_27

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_b

    goto :goto_27

    :cond_b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->d:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_11
    :goto_11
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_24

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-eqz v1, :cond_11

    invoke-virtual {v1, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    goto :goto_11

    :cond_24
    invoke-virtual {p0, v2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_27
    :goto_27
    return-void
.end method

.method private f()V
    .registers 4

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    if-eqz v2, :cond_10

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_10
    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->d:Ljava/util/List;

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a(Ljava/util/List;)V

    return-void
.end method

.method private setNativeVideoViewClickable(Lcom/huawei/openalliance/ad/ppskit/linked/view/b;)V
    .registers 3

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    if-eqz v0, :cond_11

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a(Ljava/util/List;)V

    :cond_11
    return-void
.end method


# virtual methods
.method public a()V
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->d()V

    return-void
.end method

.method public a(Landroid/content/Context;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-direct {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;-><init>(Landroid/content/Context;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    const p1, 0x7f0a0b99

    invoke-virtual {p0, p1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/view/ViewGroup;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    if-eqz v1, :cond_3d

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-virtual {p1, v0}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->j:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->setVideoReleaseListener(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    invoke-interface {p1, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->setLinkedLandView(Lcom/huawei/openalliance/ad/ppskit/linked/view/a;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-interface {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->setLinkedNativeAd(Lcom/huawei/openalliance/ad/ppskit/ll;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->setNativeVideoViewClickable(Lcom/huawei/openalliance/ad/ppskit/linked/view/b;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->b()Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    move-result-object p1

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->e:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    :cond_3d
    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->f()V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/lm;)V
    .registers 4

    const-string v0, "LinkedLandView"

    const-string v1, "registerLinkedAd"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/ll;

    if-eqz v0, :cond_22

    move-object v0, p1

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/ll;

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b:Lcom/huawei/openalliance/ad/ppskit/ll;

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/lm;->t()Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    if-eqz v0, :cond_1b

    invoke-interface {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->a(Ljava/lang/String;)V

    :cond_1b
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->e:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;

    if-eqz v0, :cond_22

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedAppDetailView;->a(Ljava/lang/String;)V

    :cond_22
    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-virtual {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a(Landroid/content/Context;)V

    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;)V
    .registers 7

    const-string v0, "registerPPSWebView"

    const-string v1, "LinkedLandView"

    invoke-static {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    const v0, 0x7f0a0b9a

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/FrameLayout;

    if-eqz p1, :cond_55

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getCustomEmuiActionBar()Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    move-result-object v2

    if-eqz v2, :cond_55

    :try_start_18
    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getCustomEmuiActionBar()Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    move-result-object v2

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->g:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    new-instance v2, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x2

    const/4 v4, -0x1

    invoke-direct {v2, v4, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xa

    invoke-virtual {v2, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    const/4 v3, 0x2

    const v4, 0x7f0a0b99

    invoke-virtual {v2, v3, v4}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    iget-object v3, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->g:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    invoke-virtual {p0, v3, v2}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->g:Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;

    invoke-direct {v3, p0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;-><init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V

    invoke-virtual {v2, v3}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z
    :try_end_40
    .catchall {:try_start_18 .. :try_end_40} :catchall_41

    goto :goto_55

    :catchall_41
    move-exception v2

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    const/4 v4, 0x0

    aput-object v2, v3, v4

    const-string v2, "setCustomActionBar error: %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_55
    :goto_55
    invoke-virtual {v0, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->f:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    const v1, 0x7f0a0a1e

    invoke-virtual {p1, v1}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->setWebView(Landroid/view/View;)V

    return-void
.end method

.method public b()V
    .registers 3

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->o()V

    :cond_b
    return-void
.end method

.method public c()V
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    if-eqz v0, :cond_9

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->n()V

    :cond_9
    return-void
.end method

.method public onAttachedToWindow()V
    .registers 1

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "LinkedLandView"

    const-string v1, "onDetechedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    return-void
.end method

.method public setPlayModeChangeListener(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;)V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c:Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    instance-of v1, v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    if-eqz v1, :cond_b

    check-cast v0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;

    invoke-virtual {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandVideoView;->setPlayModeChangeListener(Lcom/huawei/openalliance/ad/ppskit/activity/PPSActivity$c;)V

    :cond_b
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView$1)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$1;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onClick(Landroid/view/View;)V
    .registers 2

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView$2)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/View;->getHeight()I

    move-result v1

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->a(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;I)I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)I

    move-result v0

    if-lez v0, :cond_25

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->c(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    move-result-object v0

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$2;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->b(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)I

    move-result v1

    const/4 v2, 0x0

    invoke-virtual {v0, v2, v1, v2, v2}, Landroid/view/View;->setPaddingRelative(IIII)V

    :cond_25
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView$3)
.class Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "LinkedLandView"

    const-string v1, "onVideoComplete"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/ll;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->d(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/ll;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/ll;->R()I

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    move-result-object v0

    if-eqz v0, :cond_2d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    move-result-object v0

    invoke-interface {v0}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->e()V

    :cond_2d
    return-void
.end method

.method public a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
    .registers 5

    const-string p1, "LinkedLandView"

    const-string p2, "onError"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->c(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    move-result-object p1

    if-eqz p1, :cond_18

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$3;->a:Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;->e(Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView;)Lcom/huawei/openalliance/ad/ppskit/linked/view/b;

    move-result-object p1

    invoke-interface {p1}, Lcom/huawei/openalliance/ad/ppskit/linked/view/b;->e()V

    :cond_18
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView.a (com.huawei.openalliance.ad.ppskit.linked.view.LinkedLandView$a)
.class public interface abstract Lcom/huawei/openalliance/ad/ppskit/linked/view/LinkedLandView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()V
.end method

.method public abstract a(Lcom/huawei/openalliance/ad/ppskit/mh;III)V
.end method
