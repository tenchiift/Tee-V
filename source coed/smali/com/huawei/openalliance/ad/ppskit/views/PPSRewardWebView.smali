###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView (com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;
.super Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/nu$a;
.implements Lcom/huawei/openalliance/ad/ppskit/ym;


# static fields
.field private static final g:Ljava/lang/String; = "PPSRewardWebView"

.field private static final h:Ljava/lang/String; = "about:blank"

.field private static final i:I = 0x48

.field private static final j:I = 0x10

.field private static final k:I = 0xe


# instance fields
.field private l:Lcom/huawei/openalliance/ad/ppskit/nu;

.field private m:Ljava/util/Timer;

.field private n:Landroid/widget/ProgressBar;

.field private o:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/app/ActionBar;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;ZZ)V
    .registers 7

    invoke-direct/range {p0 .. p6}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;-><init>(Landroid/content/Context;Landroid/app/ActionBar;Lcom/huawei/openalliance/ad/ppskit/db/bean/ContentRecord;Lcom/huawei/openalliance/ad/ppskit/views/CustomEmuiActionBar$a;ZZ)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V
    .registers 5

    invoke-direct {p0, p1, p2, p3, p4}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/ProgressBar;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->n:Landroid/widget/ProgressBar;

    return-object p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/TextView;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->o:Landroid/widget/TextView;

    return-object p0
.end method

.method private o()V
    .registers 9

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/yv;->c()I

    move-result v0

    if-gtz v0, :cond_b

    return-void

    :cond_b
    const-string v0, "PPSRewardWebView"

    const-string v1, "start timer for reward gain"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v2, Ljava/util/Timer;

    invoke-direct {v2}, Ljava/util/Timer;-><init>()V

    iput-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->m:Ljava/util/Timer;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$c;

    const/4 v0, 0x0

    invoke-direct {v3, v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$c;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$1;)V

    const-wide/16 v4, 0x0

    const-wide/16 v6, 0x3e8

    invoke-virtual/range {v2 .. v7}, Ljava/util/Timer;->schedule(Ljava/util/TimerTask;JJ)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 7

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v0

    new-instance v1, Landroid/widget/TextView;

    invoke-direct {v1, v0}, Landroid/widget/TextView;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->o:Landroid/widget/TextView;

    const v2, 0x7f0a127b

    invoke-virtual {v1, v2}, Landroid/view/View;->setId(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->o:Landroid/widget/TextView;

    const v3, 0x7f13027b

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setText(I)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->o:Landroid/widget/TextView;

    const/4 v3, 0x1

    const/high16 v4, 0x41600000    # 14.0f

    invoke-virtual {v1, v3, v4}, Landroid/widget/TextView;->setTextSize(IF)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->o:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v3

    const v4, 0x7f0600b0

    invoke-virtual {v3, v4}, Landroid/content/res/Resources;->getColor(I)I

    move-result v3

    invoke-virtual {v1, v3}, Landroid/widget/TextView;->setTextColor(I)V

    new-instance v1, Landroid/widget/ProgressBar;

    invoke-direct {v1, v0}, Landroid/widget/ProgressBar;-><init>(Landroid/content/Context;)V

    iput-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->n:Landroid/widget/ProgressBar;

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v1, v3, v3}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/16 v3, 0xd

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v4, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->o:Landroid/widget/TextView;

    invoke-virtual {p0, v4, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    new-instance v1, Landroid/widget/RelativeLayout$LayoutParams;

    const/high16 v4, 0x42900000    # 72.0f

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v5

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v4

    invoke-direct {v1, v5, v4}, Landroid/widget/RelativeLayout$LayoutParams;-><init>(II)V

    const/high16 v4, 0x41800000    # 16.0f

    invoke-static {v0, v4}, Lcom/huawei/openalliance/ad/ppskit/utils/ay;->a(Landroid/content/Context;F)I

    move-result v0

    const/4 v4, 0x0

    invoke-virtual {v1, v4, v4, v4, v0}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    const/4 v0, 0x2

    invoke-virtual {v1, v0, v2}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(II)V

    invoke-virtual {v1, v3}, Landroid/widget/RelativeLayout$LayoutParams;->addRule(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->n:Landroid/widget/ProgressBar;

    invoke-virtual {p0, v0, v1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_7c

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;

    const/4 v2, 0x0

    invoke-direct {v1, p0, v2}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$1;)V

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->setWebChromeClient(Landroid/webkit/WebChromeClient;)V

    :cond_7c
    return-void
.end method

.method public a(JI)V
    .registers 4

    const-string p1, "PPSRewardWebView"

    const-string p2, "onViewShowEndRecord"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public b()V
    .registers 2

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-virtual {v0, p0}, Lcom/huawei/openalliance/ad/ppskit/yv;->a(Lcom/huawei/openalliance/ad/ppskit/ym;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-direct {v0, p0, p0}, Lcom/huawei/openalliance/ad/ppskit/nu;-><init>(Landroid/view/View;Lcom/huawei/openalliance/ad/ppskit/nu$a;)V

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->l:Lcom/huawei/openalliance/ad/ppskit/nu;

    invoke-super {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->b()V

    return-void
.end method

.method public b(JI)V
    .registers 4

    const-string p1, "PPSRewardWebView"

    const-string p2, "onViewPhysicalShowEnd"

    invoke-static {p1, p2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->m:Ljava/util/Timer;

    if-eqz p1, :cond_e

    invoke-virtual {p1}, Ljava/util/Timer;->cancel()V

    :cond_e
    return-void
.end method

.method public c()V
    .registers 3

    const-string v0, "PPSRewardWebView"

    const-string v1, "onViewShowStartRecord"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public d()V
    .registers 3

    const-string v0, "PPSRewardWebView"

    const-string v1, "onViewPhysicalShowStart"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->o()V

    return-void
.end method

.method public e()V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_b

    const-string v1, "about:blank"

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    :cond_b
    return-void
.end method

.method public onAttachedToWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onAttachedToWindow()V

    const-string v0, "PPSRewardWebView"

    const-string v1, "onAttachedToWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$a;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$a;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$1;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->a(Lcom/huawei/openalliance/ad/ppskit/k;)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->l:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_1a

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->e()V

    :cond_1a
    return-void
.end method

.method public onDetachedFromWindow()V
    .registers 3

    invoke-super {p0}, Landroid/widget/RelativeLayout;->onDetachedFromWindow()V

    const-string v0, "PPSRewardWebView"

    const-string v1, "onDetachedFromWindow"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/activity/ComplianceActivity;->i()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->l:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/nw;->f()V

    :cond_14
    return-void
.end method

.method public onVisibilityChanged(Landroid/view/View;I)V
    .registers 3

    invoke-super {p0, p1, p2}, Landroid/widget/RelativeLayout;->onVisibilityChanged(Landroid/view/View;I)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->l:Lcom/huawei/openalliance/ad/ppskit/nu;

    if-eqz p1, :cond_a

    invoke-virtual {p1}, Lcom/huawei/openalliance/ad/ppskit/nw;->g()V

    :cond_a
    return-void
.end method

.method public s()V
    .registers 1

    return-void
.end method

.method public setWebViewBackgroundColor(I)V
    .registers 3

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSWebView;->getWebView()Landroid/webkit/WebView;

    move-result-object v0

    if-eqz v0, :cond_9

    invoke-virtual {v0, p1}, Landroid/webkit/WebView;->setBackgroundColor(I)V

    :cond_9
    return-void
.end method

.method public t()V
    .registers 3

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_d

    const-string v0, "PPSRewardWebView"

    const-string v1, "onRewardTimeGained"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_d
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->m:Ljava/util/Timer;

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Ljava/util/Timer;->cancel()V

    :cond_14
    return-void
.end method

.method public u()V
    .registers 1

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView$1)
.class synthetic Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$1;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView.a (com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView$a)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$a;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/k;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$a;-><init>()V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 3

    const-string v0, "PPSRewardWebView"

    const-string v1, "activity show callback"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/yv;->a(Z)V

    return-void
.end method

.method public b()V
    .registers 3

    const-string v0, "PPSRewardWebView"

    const-string v1, "activity finish callback"

    invoke-static {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Lcom/huawei/openalliance/ad/ppskit/yv;->a(Z)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView.b (com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView$b)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;
.super Landroid/webkit/WebChromeClient;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;


# direct methods
.method private constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-direct {p0}, Landroid/webkit/WebChromeClient;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$1;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)V

    return-void
.end method


# virtual methods
.method public onProgressChanged(Landroid/webkit/WebView;I)V
    .registers 6

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    if-eqz v0, :cond_54

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/TextView;

    move-result-object v0

    if-eqz v0, :cond_54

    const/16 v0, 0x64

    const/16 v1, 0x8

    if-ne p2, v0, :cond_29

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_54

    :cond_29
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    const/4 v2, 0x0

    if-ne v0, v1, :cond_3f

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->a(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/ProgressBar;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_3f
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-ne v0, v1, :cond_54

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$b;->a:Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;->b(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_54
    :goto_54
    invoke-super {p0, p1, p2}, Landroid/webkit/WebChromeClient;->onProgressChanged(Landroid/webkit/WebView;I)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView.c (com.huawei.openalliance.ad.ppskit.views.PPSRewardWebView$c)
.class Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$c;
.super Ljava/util/TimerTask;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/util/TimerTask;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$1;)V
    .registers 2

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/PPSRewardWebView$c;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/yv;->g()V

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/lw;->a()Z

    move-result v0

    if-eqz v0, :cond_26

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/yv;->a()Lcom/huawei/openalliance/ad/ppskit/yv;

    move-result-object v0

    invoke-virtual {v0}, Lcom/huawei/openalliance/ad/ppskit/yv;->c()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x1

    new-array v1, v1, [Ljava/lang/Object;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    const-string v0, "PPSRewardWebView"

    const-string v2, "one mississippi, %d sec left"

    invoke-static {v0, v2, v1}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    :cond_26
    return-void
.end method
