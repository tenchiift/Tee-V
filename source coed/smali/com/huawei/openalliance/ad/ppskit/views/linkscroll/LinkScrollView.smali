###### Class com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollView (com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollView)
.class public Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;
.super Landroid/widget/LinearLayout;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/b;


# static fields
.field private static final a:Ljava/lang/String; = "LinkScrollView"

.field private static final b:I = 0x1

.field private static final c:I = -0x1

.field private static final d:I


# instance fields
.field private e:Landroid/view/View;

.field private f:Landroid/view/View;

.field private g:I

.field private h:Landroid/widget/OverScroller;

.field private i:I

.field private j:I

.field private k:Landroid/widget/Scroller;

.field private l:Landroid/view/View;

.field private m:I

.field private n:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    const/4 p2, 0x0

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->m:I

    new-instance p2, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;

    invoke-direct {p2, p0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;-><init>(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->n:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView$a;

    const/4 p2, 0x1

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setOrientation(I)V

    new-instance p2, Landroid/widget/OverScroller;

    invoke-direct {p2, p1}, Landroid/widget/OverScroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->h:Landroid/widget/OverScroller;

    new-instance p2, Landroid/widget/Scroller;

    invoke-direct {p2, p1}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;)V

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->k:Landroid/widget/Scroller;

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMaximumFlingVelocity()I

    move-result p2

    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->i:I

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledMinimumFlingVelocity()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->j:I

    return-void
.end method

.method private a(F)V
    .registers 12

    invoke-static {p1}, Ljava/lang/Math;->abs(F)F

    move-result v0

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->j:I

    int-to-float v1, v1

    cmpl-float v0, v0, v1

    if-lez v0, :cond_2b

    const/4 v0, 0x0

    cmpl-float v0, p1, v0

    if-lez v0, :cond_12

    const/4 v0, 0x1

    goto :goto_13

    :cond_12
    const/4 v0, -0x1

    :goto_13
    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->m:I

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->h:Landroid/widget/OverScroller;

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v3

    float-to-int v5, p1

    const/high16 v8, -0x80000000

    const v9, 0x7fffffff

    const/4 v2, 0x0

    const/4 v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-virtual/range {v1 .. v9}, Landroid/widget/OverScroller;->fling(IIIIIIII)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_2b
    return-void
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;F)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a(F)V

    return-void
.end method

.method private a()Z
    .registers 2

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    if-lez v0, :cond_c

    const/4 v0, 0x1

    return v0

    :cond_c
    const/4 v0, 0x0

    return v0
.end method

.method private a(I)Z
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->e:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getMeasuredHeight()I

    move-result v0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    const/4 v1, 0x0

    if-lez v0, :cond_17

    if-lez p1, :cond_17

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    if-ge p1, v0, :cond_17

    const/4 p1, 0x1

    return p1

    :cond_17
    return v1
.end method

.method private a(Landroid/view/View;I)Z
    .registers 3

    if-gez p2, :cond_10

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p2

    if-ltz p2, :cond_10

    const/4 p2, -0x1

    invoke-virtual {p1, p2}, Landroid/view/View;->canScrollVertically(I)Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    return p1

    :cond_10
    const/4 p1, 0x0

    return p1
.end method

.method public static synthetic a(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)Z
    .registers 1

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a()Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->m:I

    return p0
.end method

.method private b()V
    .registers 2

    const/4 v0, 0x0

    iput v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->m:I

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->k:Landroid/widget/Scroller;

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->h:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->abortAnimation()V

    return-void
.end method

.method private b(F)V
    .registers 11

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->k:Landroid/widget/Scroller;

    float-to-int v4, p1

    const/high16 v7, -0x80000000

    const v8, 0x7fffffff

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v8}, Landroid/widget/Scroller;->fling(IIIIIIII)V

    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    return-void
.end method

.method public static synthetic c(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)I
    .registers 1

    iget p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    return p0
.end method

.method public static synthetic d(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)Landroid/widget/Scroller;
    .registers 1

    iget-object p0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->k:Landroid/widget/Scroller;

    return-object p0
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public a(Landroid/view/View;IIII)V
    .registers 6

    return-void
.end method

.method public a(Landroid/view/View;II[I)V
    .registers 5

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a()Z

    move-result p2

    if-eqz p2, :cond_24

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a(I)Z

    move-result p2

    if-nez p2, :cond_12

    invoke-direct {p0, p1, p3}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a(Landroid/view/View;I)Z

    move-result p1

    if-eqz p1, :cond_24

    :cond_12
    if-gez p3, :cond_1d

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    add-int p2, p3, p1

    if-gez p2, :cond_1d

    neg-int p3, p1

    :cond_1d
    const/4 p1, 0x0

    invoke-virtual {p0, p1, p3}, Landroid/view/View;->scrollBy(II)V

    const/4 p1, 0x1

    aput p3, p4, p1

    :cond_24
    return-void
.end method

.method public a(Landroid/view/View;FF)Z
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result p1

    const/4 p2, 0x0

    const/4 v0, 0x1

    cmpl-float p2, p3, p2

    if-lez p2, :cond_c

    const/4 p2, 0x1

    goto :goto_d

    :cond_c
    const/4 p2, -0x1

    :goto_d
    iput p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->m:I

    iget p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    if-ne p1, p2, :cond_18

    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->b(F)V

    const/4 p1, 0x0

    return p1

    :cond_18
    invoke-direct {p0, p3}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a(F)V

    return v0
.end method

.method public a(Landroid/view/View;FFZ)Z
    .registers 5

    const/4 p1, 0x0

    return p1
.end method

.method public a(Landroid/view/View;Landroid/view/View;I)Z
    .registers 4

    const/4 p1, 0x1

    return p1
.end method

.method public b(Landroid/view/View;Landroid/view/View;I)V
    .registers 4

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->b()V

    return-void
.end method

.method public computeScroll()V
    .registers 4

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->h:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->computeScrollOffset()Z

    move-result v0

    if-eqz v0, :cond_4d

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->h:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrY()I

    move-result v0

    const/4 v1, 0x0

    if-gez v0, :cond_12

    const/4 v0, 0x0

    :cond_12
    iget v2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    if-le v0, v2, :cond_17

    move v0, v2

    :cond_17
    invoke-virtual {p0, v1, v0}, Landroid/view/View;->scrollTo(II)V

    invoke-virtual {p0}, Landroid/view/View;->getScrollY()I

    move-result v0

    invoke-direct {p0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a()Z

    move-result v1

    if-eqz v1, :cond_4a

    iget v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    if-ne v0, v1, :cond_4a

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->h:Landroid/widget/OverScroller;

    invoke-virtual {v0}, Landroid/widget/OverScroller;->getCurrVelocity()F

    move-result v0

    float-to-int v0, v0

    const-string v1, "LinkScrollView"

    const-string v2, "webView fling"

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->h:Landroid/widget/OverScroller;

    invoke-virtual {v1}, Landroid/widget/OverScroller;->abortAnimation()V

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->l:Landroid/view/View;

    instance-of v2, v1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    if-eqz v2, :cond_46

    check-cast v1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    invoke-virtual {v1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;->b(I)V

    :cond_46
    int-to-float v0, v0

    invoke-direct {p0, v0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->b(F)V

    :cond_4a
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    :cond_4d
    return-void
.end method

.method public getLinkScrollAxes()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public onFinishInflate()V
    .registers 3

    invoke-super {p0}, Landroid/widget/LinearLayout;->onFinishInflate()V

    const v0, 0x7f0a0b99

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->e:Landroid/view/View;

    const v0, 0x7f0a0b9a

    invoke-virtual {p0, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->f:Landroid/view/View;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->e:Landroid/view/View;

    const/4 v1, 0x2

    invoke-virtual {v0, v1}, Landroid/view/View;->setOverScrollMode(I)V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->f:Landroid/view/View;

    invoke-virtual {v0, v1}, Landroid/view/View;->setOverScrollMode(I)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOverScrollMode(I)V

    return-void
.end method

.method public onMeasure(II)V
    .registers 4

    invoke-super {p0, p1, p2}, Landroid/widget/LinearLayout;->onMeasure(II)V

    iget-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->e:Landroid/view/View;

    const/4 v0, 0x0

    invoke-static {v0, v0}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v0

    invoke-virtual {p2, p1, v0}, Landroid/view/View;->measure(II)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->f:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getLayoutParams()Landroid/view/ViewGroup$LayoutParams;

    move-result-object p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p2

    iput p2, p1, Landroid/view/ViewGroup$LayoutParams;->height:I

    return-void
.end method

.method public onSizeChanged(IIII)V
    .registers 5

    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/LinearLayout;->onSizeChanged(IIII)V

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->e:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    iput p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->g:I

    return-void
.end method

.method public setWebView(Landroid/view/View;)V
    .registers 3

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->l:Landroid/view/View;

    instance-of v0, p1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    if-eqz v0, :cond_d

    check-cast p1, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->n:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView$a;

    invoke-virtual {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView;->setScrollListener(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView$a;)V

    :cond_d
    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollView.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.views.linkscroll.LinkScrollView$1)
.class Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollWebView$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;


# direct methods
.method public constructor <init>(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)V
    .registers 2

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(Landroid/view/View;)V
    .registers 3

    if-nez p1, :cond_3

    goto :goto_57

    :cond_3
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)Z

    move-result p1

    if-nez p1, :cond_c

    goto :goto_57

    :cond_c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->b(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)I

    move-result p1

    const/4 v0, -0x1

    if-eq p1, v0, :cond_1d

    const-string p1, "LinkScrollView"

    const-string v0, "fling orientation invalid, parent can not fling."

    invoke-static {p1, v0}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    return-void

    :cond_1d
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->c(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)I

    move-result p1

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-virtual {v0}, Landroid/view/View;->getScrollY()I

    move-result v0

    if-eq p1, v0, :cond_2c

    goto :goto_57

    :cond_2c
    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->d(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)Landroid/widget/Scroller;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Scroller;->computeScrollOffset()Z

    move-result p1

    if-eqz p1, :cond_57

    iget-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-static {p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->d(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)Landroid/widget/Scroller;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/Scroller;->getCurrVelocity()F

    move-result p1

    const/4 v0, 0x0

    cmpg-float v0, p1, v0

    if-gez v0, :cond_48

    goto :goto_49

    :cond_48
    neg-float p1, p1

    :goto_49
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->d(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;)Landroid/widget/Scroller;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/Scroller;->abortAnimation()V

    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView$1;->a:Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;

    invoke-static {v0, p1}, Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;->a(Lcom/huawei/openalliance/ad/ppskit/views/linkscroll/LinkScrollView;F)V

    :cond_57
    :goto_57
    return-void
.end method
