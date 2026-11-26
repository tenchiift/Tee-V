###### Class com.google.android.exoplayer2.ui.DefaultTimeBar (com.google.android.exoplayer2.ui.DefaultTimeBar)
.class public Lcom/google/android/exoplayer2/ui/DefaultTimeBar;
.super Landroid/view/View;


# instance fields
.field public a:I

.field public b:J

.field public c:Z

.field public d:J

.field public e:J

.field public f:J

.field public g:J


# direct methods
.method private getPositionIncrement()J
    .registers 6

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->b:J

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-nez v4, :cond_18

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->e:J

    cmp-long v4, v0, v2

    if-nez v4, :cond_14

    const-wide/16 v0, 0x0

    return-wide v0

    :cond_14
    iget v2, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->a:I

    int-to-long v2, v2

    div-long/2addr v0, v2

    :cond_18
    return-wide v0
.end method

.method private getProgressText()Ljava/lang/String;
    .registers 6

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->f:J

    sget v2, Ld7/j0;->a:I

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v4, v0, v2

    if-nez v4, :cond_f

    const-wide/16 v0, 0x0

    :cond_f
    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    const/4 v0, 0x0

    throw v0
.end method

.method private getScrubberPosition()J
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method


# virtual methods
.method public final a(J)V
    .registers 11

    iget-wide v4, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->e:J

    const-wide/16 v0, 0x0

    cmp-long v2, v4, v0

    if-gtz v2, :cond_9

    goto :goto_20

    :cond_9
    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    if-eqz v0, :cond_11

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->d:J

    :goto_f
    move-wide v6, v0

    goto :goto_14

    :cond_11
    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->f:J

    goto :goto_f

    :goto_14
    add-long v0, v6, p1

    const-wide/16 v2, 0x0

    invoke-static/range {v0 .. v5}, Ld7/j0;->l(JJJ)J

    move-result-wide p1

    cmp-long v0, p1, v6

    if-nez v0, :cond_21

    :goto_20
    return-void

    :cond_21
    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    const/4 v1, 0x0

    if-nez v0, :cond_38

    iput-wide p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->d:J

    const/4 p1, 0x1

    iput-boolean p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    invoke-virtual {p0, p1}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    if-eqz p2, :cond_37

    invoke-interface {p2, p1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_37
    throw v1

    :cond_38
    iget-wide v2, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->d:J

    cmp-long v0, v2, p1

    if-nez v0, :cond_3f

    throw v1

    :cond_3f
    iput-wide p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->d:J

    throw v1
.end method

.method public final b()V
    .registers 4

    const/4 v0, 0x0

    invoke-virtual {p0, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    const/4 v1, 0x0

    iput-boolean v1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    invoke-virtual {p0, v1}, Landroid/view/View;->setPressed(Z)V

    invoke-virtual {p0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    if-eqz v2, :cond_13

    invoke-interface {v2, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_13
    invoke-virtual {p0}, Landroid/view/View;->invalidate()V

    throw v0
.end method

.method public final drawableStateChanged()V
    .registers 1

    invoke-super {p0}, Landroid/view/View;->drawableStateChanged()V

    return-void
.end method

.method public getPreferredUpdateDelay()J
    .registers 2

    const/4 v0, 0x0

    throw v0
.end method

.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 2

    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    const/4 p1, 0x0

    throw p1
.end method

.method public final onFocusChanged(ZILandroid/graphics/Rect;)V
    .registers 4

    invoke-super {p0, p1, p2, p3}, Landroid/view/View;->onFocusChanged(ZILandroid/graphics/Rect;)V

    iget-boolean p2, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    if-eqz p2, :cond_f

    if-eqz p1, :cond_a

    goto :goto_f

    :cond_a
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->b()V

    const/4 p1, 0x0

    throw p1

    :cond_f
    :goto_f
    return-void
.end method

.method public final onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V
    .registers 4

    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityEvent(Landroid/view/accessibility/AccessibilityEvent;)V

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityEvent;->getEventType()I

    move-result v0

    const/4 v1, 0x4

    if-ne v0, v1, :cond_15

    invoke-virtual {p1}, Landroid/view/accessibility/AccessibilityRecord;->getText()Ljava/util/List;

    move-result-object v0

    invoke-direct {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->getProgressText()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_15
    const-string v0, "android.widget.SeekBar"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityRecord;->setClassName(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V
    .registers 7

    invoke-super {p0, p1}, Landroid/view/View;->onInitializeAccessibilityNodeInfo(Landroid/view/accessibility/AccessibilityNodeInfo;)V

    const-string v0, "android.widget.SeekBar"

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setClassName(Ljava/lang/CharSequence;)V

    invoke-direct {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->getProgressText()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->setContentDescription(Ljava/lang/CharSequence;)V

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->e:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_18

    return-void

    :cond_18
    sget v0, Ld7/j0;->a:I

    const/16 v1, 0x15

    if-lt v0, v1, :cond_29

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_FORWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    sget-object v0, Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;->ACTION_SCROLL_BACKWARD:Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(Landroid/view/accessibility/AccessibilityNodeInfo$AccessibilityAction;)V

    return-void

    :cond_29
    const/16 v0, 0x1000

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    const/16 v0, 0x2000

    invoke-virtual {p1, v0}, Landroid/view/accessibility/AccessibilityNodeInfo;->addAction(I)V

    return-void
.end method

.method public final onKeyDown(ILandroid/view/KeyEvent;)Z
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_21

    invoke-direct {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->getPositionIncrement()J

    move-result-wide v0

    const/16 v2, 0x42

    if-eq p1, v2, :cond_17

    packed-switch p1, :pswitch_data_26

    goto :goto_21

    :pswitch_12
    neg-long v0, v0

    :pswitch_13
    invoke-virtual {p0, v0, v1}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->a(J)V

    goto :goto_21

    :cond_17
    :pswitch_17
    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    if-nez v0, :cond_1c

    goto :goto_21

    :cond_1c
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->b()V

    const/4 p1, 0x0

    throw p1

    :cond_21
    :goto_21
    invoke-super {p0, p1, p2}, Landroid/view/View;->onKeyDown(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1

    :pswitch_data_26
    .packed-switch 0x15
        :pswitch_12
        :pswitch_13
        :pswitch_17
    .end packed-switch
.end method

.method public final onLayout(ZIIII)V
    .registers 6

    invoke-virtual {p0}, Landroid/view/View;->getPaddingLeft()I

    invoke-virtual {p0}, Landroid/view/View;->getPaddingRight()I

    const/4 p1, 0x0

    throw p1
.end method

.method public final onMeasure(II)V
    .registers 6

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getMode(I)I

    move-result v0

    invoke-static {p2}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p2

    const/4 v1, 0x0

    if-nez v0, :cond_d

    const/4 p2, 0x0

    goto :goto_16

    :cond_d
    const/high16 v2, 0x40000000    # 2.0f

    if-ne v0, v2, :cond_12

    goto :goto_16

    :cond_12
    invoke-static {v1, p2}, Ljava/lang/Math;->min(II)I

    move-result p2

    :goto_16
    invoke-static {p1}, Landroid/view/View$MeasureSpec;->getSize(I)I

    move-result p1

    invoke-virtual {p0, p1, p2}, Landroid/view/View;->setMeasuredDimension(II)V

    return-void
.end method

.method public final onRtlPropertiesChanged(I)V
    .registers 2

    return-void
.end method

.method public final onTouchEvent(Landroid/view/MotionEvent;)Z
    .registers 7

    invoke-virtual {p0}, Landroid/view/View;->isEnabled()Z

    move-result v0

    if-eqz v0, :cond_17

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->e:J

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_f

    goto :goto_17

    :cond_f
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    const/4 p1, 0x0

    throw p1

    :cond_17
    :goto_17
    const/4 p1, 0x0

    return p1
.end method

.method public final performAccessibilityAction(ILandroid/os/Bundle;)Z
    .registers 8

    invoke-super {p0, p1, p2}, Landroid/view/View;->performAccessibilityAction(ILandroid/os/Bundle;)Z

    move-result p2

    const/4 v0, 0x1

    if-eqz p2, :cond_8

    return v0

    :cond_8
    iget-wide v1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->e:J

    const-wide/16 v3, 0x0

    cmp-long p2, v1, v3

    if-gtz p2, :cond_11

    goto :goto_2e

    :cond_11
    const/16 p2, 0x2000

    if-ne p1, p2, :cond_1e

    invoke-direct {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->getPositionIncrement()J

    move-result-wide p1

    neg-long p1, p1

    invoke-virtual {p0, p1, p2}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->a(J)V

    goto :goto_29

    :cond_1e
    const/16 p2, 0x1000

    if-ne p1, p2, :cond_2e

    invoke-direct {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->getPositionIncrement()J

    move-result-wide p1

    invoke-virtual {p0, p1, p2}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->a(J)V

    :goto_29
    const/4 p1, 0x4

    invoke-virtual {p0, p1}, Landroid/view/View;->sendAccessibilityEvent(I)V

    return v0

    :cond_2e
    :goto_2e
    const/4 p1, 0x0

    return p1
.end method

.method public setAdMarkerColor(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setBufferedColor(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setBufferedPosition(J)V
    .registers 6

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->g:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_7

    return-void

    :cond_7
    iput-wide p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->g:J

    const/4 p1, 0x0

    throw p1
.end method

.method public setDuration(J)V
    .registers 7

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->e:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_7

    return-void

    :cond_7
    iput-wide p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->e:J

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1b

    const-wide v2, -0x7fffffffffffffffL    # -4.9E-324

    cmp-long v0, p1, v2

    if-nez v0, :cond_1b

    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->b()V

    throw v1

    :cond_1b
    throw v1
.end method

.method public setEnabled(Z)V
    .registers 3

    invoke-super {p0, p1}, Landroid/view/View;->setEnabled(Z)V

    iget-boolean v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->c:Z

    if-eqz v0, :cond_f

    if-eqz p1, :cond_a

    goto :goto_f

    :cond_a
    invoke-virtual {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->b()V

    const/4 p1, 0x0

    throw p1

    :cond_f
    :goto_f
    return-void
.end method

.method public setKeyCountIncrement(I)V
    .registers 4

    if-lez p1, :cond_4

    const/4 v0, 0x1

    goto :goto_5

    :cond_4
    const/4 v0, 0x0

    :goto_5
    invoke-static {v0}, Ld7/a;->b(Z)V

    iput p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->a:I

    const-wide v0, -0x7fffffffffffffffL    # -4.9E-324

    iput-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->b:J

    return-void
.end method

.method public setKeyTimeIncrement(J)V
    .registers 6

    const-wide/16 v0, 0x0

    cmp-long v2, p1, v0

    if-lez v2, :cond_8

    const/4 v0, 0x1

    goto :goto_9

    :cond_8
    const/4 v0, 0x0

    :goto_9
    invoke-static {v0}, Ld7/a;->b(Z)V

    const/4 v0, -0x1

    iput v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->a:I

    iput-wide p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->b:J

    return-void
.end method

.method public setPlayedAdMarkerColor(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setPlayedColor(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setPosition(J)V
    .registers 6

    iget-wide v0, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->f:J

    cmp-long v2, v0, p1

    if-nez v2, :cond_7

    return-void

    :cond_7
    iput-wide p1, p0, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->f:J

    invoke-direct {p0}, Lcom/google/android/exoplayer2/ui/DefaultTimeBar;->getProgressText()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/view/View;->setContentDescription(Ljava/lang/CharSequence;)V

    const/4 p1, 0x0

    throw p1
.end method

.method public setScrubberColor(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method

.method public setUnplayedColor(I)V
    .registers 2

    const/4 p1, 0x0

    throw p1
.end method
