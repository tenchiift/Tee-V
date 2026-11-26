###### Class studio.scillarium.ottnavigator.ui.views.ScrollingTextView (studio.scillarium.ottnavigator.ui.views.ScrollingTextView)
.class public final Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;
.super Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

# interfaces
.implements Ljava/lang/Runnable;


# static fields
.field public static final synthetic j:I


# instance fields
.field public final e:Landroid/widget/Scroller;

.field public final f:F

.field public g:Z

.field public h:Z

.field public i:Z


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const/high16 p2, 0x3f800000    # 1.0f

    iput p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->f:F

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p2

    if-eqz p2, :cond_10

    const/4 p2, -0x1

    goto :goto_18

    :cond_10
    sget-object p2, Lkg/g3;->v0:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int p2, v0

    :goto_18
    if-gtz p2, :cond_1d

    const/high16 p2, 0x447a0000    # 1000.0f

    goto :goto_22

    :cond_1d
    const/high16 v0, 0x42c80000    # 100.0f

    int-to-float p2, p2

    div-float p2, v0, p2

    :goto_22
    iput p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->f:F

    new-instance p2, Landroid/widget/Scroller;

    new-instance v0, Landroid/view/animation/LinearInterpolator;

    invoke-direct {v0}, Landroid/view/animation/LinearInterpolator;-><init>()V

    invoke-direct {p2, p1, v0}, Landroid/widget/Scroller;-><init>(Landroid/content/Context;Landroid/view/animation/Interpolator;)V

    iput-object p2, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->e:Landroid/widget/Scroller;

    invoke-virtual {p0, p2}, Landroid/widget/TextView;->setScroller(Landroid/widget/Scroller;)V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 5

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-virtual {p0}, Landroid/view/View;->getPaddingBottom()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/view/View;->getPaddingTop()I

    move-result v1

    sub-int/2addr v0, v1

    invoke-virtual {p0}, Landroid/widget/TextView;->getLineHeight()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {p0}, Landroid/widget/TextView;->getLineCount()I

    move-result v2

    int-to-float v2, v2

    int-to-float v0, v0

    div-float/2addr v0, v1

    cmpl-float v2, v2, v0

    if-lez v2, :cond_46

    invoke-virtual {p0}, Landroid/widget/TextView;->getLineCount()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v2, v0

    mul-float v2, v2, v1

    float-to-int v0, v2

    int-to-float v1, v0

    const/high16 v2, 0x41c80000    # 25.0f

    mul-float v1, v1, v2

    iget v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->f:F

    mul-float v1, v1, v2

    float-to-int v1, v1

    const/4 v3, 0x0

    invoke-virtual {p0, v3, v3}, Landroid/view/View;->scrollTo(II)V

    const/4 v3, 0x1

    iput-boolean v3, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->g:Z

    new-instance v3, Lrh/n;

    invoke-direct {v3, p0, v0, v1}, Lrh/n;-><init>(Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;II)V

    const-wide/16 v0, 0x1388

    long-to-float v0, v0

    mul-float v0, v0, v2

    float-to-long v0, v0

    invoke-virtual {p0, v3, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_46
    return-void
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    invoke-super/range {p0 .. p5}, Landroid/widget/TextView;->onLayout(ZIIII)V

    move-object p1, p0

    iget-object p2, p1, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->e:Landroid/widget/Scroller;

    if-eqz p2, :cond_21

    invoke-virtual {p2}, Landroid/widget/Scroller;->isFinished()Z

    move-result p2

    if-eqz p2, :cond_21

    iget-boolean p2, p1, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->g:Z

    if-nez p2, :cond_21

    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->a()V

    iget-boolean p2, p1, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->i:Z

    if-nez p2, :cond_21

    const/4 p2, 0x1

    iput-boolean p2, p1, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->i:Z

    const-wide/16 p2, 0x3e8

    invoke-virtual {p0, p0, p2, p3}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_21
    return-void
.end method

.method public final run()V
    .registers 4

    invoke-virtual {p0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->i:Z

    return-void

    :cond_a
    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->e:Landroid/widget/Scroller;

    if-eqz v0, :cond_36

    invoke-virtual {v0}, Landroid/widget/Scroller;->isFinished()Z

    move-result v0

    if-eqz v0, :cond_36

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->g:Z

    if-nez v0, :cond_36

    invoke-virtual {p0}, Landroid/view/View;->getVisibility()I

    move-result v0

    if-nez v0, :cond_36

    iget-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->h:Z

    if-nez v0, :cond_36

    const/4 v0, 0x1

    iput-boolean v0, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->h:Z

    new-instance v0, Landroidx/appcompat/widget/r0;

    const/4 v1, 0x2

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/widget/r0;-><init>(Ljava/lang/Object;I)V

    const-wide/16 v1, 0x2710

    long-to-float v1, v1

    iget v2, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->f:F

    mul-float v1, v1, v2

    float-to-long v1, v1

    invoke-virtual {p0, v0, v1, v2}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_36
    const-wide/16 v0, 0x3e8

    invoke-virtual {p0, p0, v0, v1}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V
    .registers 4

    invoke-virtual {p0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-super {p0, p1, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;Landroid/widget/TextView$BufferType;)V

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_24

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->e:Landroid/widget/Scroller;

    if-eqz p1, :cond_1c

    invoke-virtual {p1}, Landroid/widget/Scroller;->abortAnimation()V

    :cond_1c
    const/4 p1, 0x0

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->g:Z

    iput-boolean p1, p0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->h:Z

    invoke-virtual {p0, p1, p1}, Landroid/view/View;->scrollTo(II)V

    :cond_24
    return-void
.end method

###### Class rh.n (rh.n)
.class public final synthetic Lrh/n;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;

.field public final synthetic b:I

.field public final synthetic c:I


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;II)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/n;->a:Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;

    iput p2, p0, Lrh/n;->b:I

    iput p3, p0, Lrh/n;->c:I

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lrh/n;->a:Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;

    iget-boolean v1, v0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->g:Z

    if-eqz v1, :cond_21

    invoke-virtual {v0}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-eqz v1, :cond_21

    const/4 v1, 0x0

    iput-boolean v1, v0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->g:Z

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/view/View;->scrollBy(II)V

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/ui/views/ScrollingTextView;->e:Landroid/widget/Scroller;

    if-eqz v3, :cond_21

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v5, 0x0

    iget v7, p0, Lrh/n;->b:I

    iget v8, p0, Lrh/n;->c:I

    invoke-virtual/range {v3 .. v8}, Landroid/widget/Scroller;->startScroll(IIIII)V

    :cond_21
    return-void
.end method
