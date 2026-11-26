###### Class studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar (studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar)
.class public Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;
.super Landroidx/appcompat/widget/AppCompatSeekBar;


# instance fields
.field public b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroidx/appcompat/widget/AppCompatSeekBar;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    return-void
.end method


# virtual methods
.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 4

    const/high16 v0, -0x3d4c0000    # -90.0f

    invoke-virtual {p1, v0}, Landroid/graphics/Canvas;->rotate(F)V

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    neg-int v0, v0

    int-to-float v0, v0

    const/4 v1, 0x0

    invoke-virtual {p1, v0, v1}, Landroid/graphics/Canvas;->translate(FF)V

    invoke-super {p0, p1}, Landroidx/appcompat/widget/AppCompatSeekBar;->onDraw(Landroid/graphics/Canvas;)V

    return-void
.end method

.method public final declared-synchronized onMeasure(II)V
    .registers 3

    monitor-enter p0

    :try_start_1
    invoke-super {p0, p2, p1}, Landroid/widget/SeekBar;->onMeasure(II)V

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredHeight()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getMeasuredWidth()I

    move-result p2

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V
    :try_end_f
    .catchall {:try_start_1 .. :try_end_f} :catchall_11

    monitor-exit p0

    return-void

    :catchall_11
    move-exception p1

    :try_start_12
    monitor-exit p0
    :try_end_13
    .catchall {:try_start_12 .. :try_end_13} :catchall_11

    throw p1
.end method

.method public final onSizeChanged(IIII)V
    .registers 5

    invoke-super {p0, p2, p1, p4, p3}, Landroid/widget/SeekBar;->onSizeChanged(IIII)V

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    const/4 v1, 0x0

    if-nez v0, :cond_8

    return v1

    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_15

    if-eq v0, v2, :cond_15

    const/4 v3, 0x2

    if-eq v0, v3, :cond_15

    return v2

    :cond_15
    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v0

    invoke-virtual {p0}, Landroid/widget/ProgressBar;->getMax()I

    move-result v3

    int-to-float v3, v3

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result p1

    mul-float p1, p1, v3

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr p1, v3

    float-to-int p1, p1

    sub-int/2addr v0, p1

    invoke-virtual {p0, v0}, Landroid/widget/ProgressBar;->setProgress(I)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;->b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;

    if-eqz p1, :cond_36

    invoke-interface {p1, v0}, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;->onProgress(I)V

    :cond_36
    invoke-virtual {p0}, Landroid/view/View;->getWidth()I

    move-result p1

    invoke-virtual {p0}, Landroid/view/View;->getHeight()I

    move-result v0

    invoke-super {p0, v0, p1, v1, v1}, Landroid/widget/SeekBar;->onSizeChanged(IIII)V

    return v2
.end method

.method public setListener(Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;)V
    .registers 2

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar;->b:Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;

    return-void
.end method

###### Class studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar.a (studio.scillarium.ottnavigator.ui.widget.VerticalSeekBar$a)
.class public interface abstract Lstudio/scillarium/ottnavigator/ui/widget/VerticalSeekBar$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract onProgress(I)V
.end method
