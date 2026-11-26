###### Class androidx.appcompat.widget.d0 (androidx.appcompat.widget.d0)
.class public abstract Landroidx/appcompat/widget/d0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnTouchListener;
.implements Landroid/view/View$OnAttachStateChangeListener;


# instance fields
.field public final a:F

.field public final b:I

.field public final c:I

.field public final d:Landroid/view/View;

.field public e:Landroidx/appcompat/widget/d0$a;

.field public f:Landroidx/appcompat/widget/d0$b;

.field public g:Z

.field public h:I

.field public final i:[I


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x2

    new-array v1, v0, [I

    iput-object v1, p0, Landroidx/appcompat/widget/d0;->i:[I

    iput-object p1, p0, Landroidx/appcompat/widget/d0;->d:Landroid/view/View;

    const/4 v1, 0x1

    invoke-virtual {p1, v1}, Landroid/view/View;->setLongClickable(Z)V

    invoke-virtual {p1, p0}, Landroid/view/View;->addOnAttachStateChangeListener(Landroid/view/View$OnAttachStateChangeListener;)V

    invoke-virtual {p1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object p1

    invoke-static {p1}, Landroid/view/ViewConfiguration;->get(Landroid/content/Context;)Landroid/view/ViewConfiguration;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewConfiguration;->getScaledTouchSlop()I

    move-result p1

    int-to-float p1, p1

    iput p1, p0, Landroidx/appcompat/widget/d0;->a:F

    invoke-static {}, Landroid/view/ViewConfiguration;->getTapTimeout()I

    move-result p1

    iput p1, p0, Landroidx/appcompat/widget/d0;->b:I

    invoke-static {}, Landroid/view/ViewConfiguration;->getLongPressTimeout()I

    move-result v1

    add-int/2addr v1, p1

    div-int/2addr v1, v0

    iput v1, p0, Landroidx/appcompat/widget/d0;->c:I

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/d0;->f:Landroidx/appcompat/widget/d0$b;

    iget-object v1, p0, Landroidx/appcompat/widget/d0;->d:Landroid/view/View;

    if-eqz v0, :cond_9

    invoke-virtual {v1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_9
    iget-object v0, p0, Landroidx/appcompat/widget/d0;->e:Landroidx/appcompat/widget/d0$a;

    if-eqz v0, :cond_10

    invoke-virtual {v1, v0}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_10
    return-void
.end method

.method public abstract b()Landroidx/appcompat/view/menu/p;
.end method

.method public abstract c()Z
.end method

.method public d()Z
    .registers 3

    invoke-virtual {p0}, Landroidx/appcompat/widget/d0;->b()Landroidx/appcompat/view/menu/p;

    move-result-object v0

    if-eqz v0, :cond_f

    invoke-interface {v0}, Landroidx/appcompat/view/menu/p;->a()Z

    move-result v1

    if-eqz v1, :cond_f

    invoke-interface {v0}, Landroidx/appcompat/view/menu/p;->dismiss()V

    :cond_f
    const/4 v0, 0x1

    return v0
.end method

.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .registers 15

    iget-boolean p1, p0, Landroidx/appcompat/widget/d0;->g:Z

    const/4 v0, 0x3

    iget-object v1, p0, Landroidx/appcompat/widget/d0;->d:Landroid/view/View;

    const/4 v2, 0x0

    const/4 v3, 0x1

    if-eqz p1, :cond_6a

    invoke-virtual {p0}, Landroidx/appcompat/widget/d0;->b()Landroidx/appcompat/view/menu/p;

    move-result-object v4

    if-eqz v4, :cond_5e

    invoke-interface {v4}, Landroidx/appcompat/view/menu/p;->a()Z

    move-result v5

    if-nez v5, :cond_16

    goto :goto_5e

    :cond_16
    invoke-interface {v4}, Landroidx/appcompat/view/menu/p;->n()Landroid/widget/ListView;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/widget/DropDownListView;

    if-eqz v4, :cond_5e

    invoke-virtual {v4}, Landroid/view/View;->isShown()Z

    move-result v5

    if-nez v5, :cond_25

    goto :goto_5e

    :cond_25
    invoke-static {p2}, Landroid/view/MotionEvent;->obtainNoHistory(Landroid/view/MotionEvent;)Landroid/view/MotionEvent;

    move-result-object v5

    iget-object v6, p0, Landroidx/appcompat/widget/d0;->i:[I

    invoke-virtual {v1, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v1, v6, v2

    int-to-float v1, v1

    aget v7, v6, v3

    int-to-float v7, v7

    invoke-virtual {v5, v1, v7}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    invoke-virtual {v4, v6}, Landroid/view/View;->getLocationOnScreen([I)V

    aget v1, v6, v2

    neg-int v1, v1

    int-to-float v1, v1

    aget v6, v6, v3

    neg-int v6, v6

    int-to-float v6, v6

    invoke-virtual {v5, v1, v6}, Landroid/view/MotionEvent;->offsetLocation(FF)V

    iget v1, p0, Landroidx/appcompat/widget/d0;->h:I

    invoke-virtual {v4, v5, v1}, Landroidx/appcompat/widget/DropDownListView;->b(Landroid/view/MotionEvent;I)Z

    move-result v1

    invoke-virtual {v5}, Landroid/view/MotionEvent;->recycle()V

    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p2

    if-eq p2, v3, :cond_58

    if-eq p2, v0, :cond_58

    const/4 p2, 0x1

    goto :goto_59

    :cond_58
    const/4 p2, 0x0

    :goto_59
    if-eqz v1, :cond_5e

    if-eqz p2, :cond_5e

    goto :goto_64

    :cond_5e
    :goto_5e
    invoke-virtual {p0}, Landroidx/appcompat/widget/d0;->d()Z

    move-result p2

    if-nez p2, :cond_67

    :goto_64
    const/4 p2, 0x1

    goto/16 :goto_113

    :cond_67
    const/4 p2, 0x0

    goto/16 :goto_113

    :cond_6a
    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v4

    if-nez v4, :cond_72

    goto/16 :goto_fd

    :cond_72
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v4

    if-eqz v4, :cond_d1

    if-eq v4, v3, :cond_cd

    const/4 v5, 0x2

    if-eq v4, v5, :cond_81

    if-eq v4, v0, :cond_cd

    goto/16 :goto_fd

    :cond_81
    iget v0, p0, Landroidx/appcompat/widget/d0;->h:I

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->findPointerIndex(I)I

    move-result v0

    if-ltz v0, :cond_fd

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getX(I)F

    move-result v4

    invoke-virtual {p2, v0}, Landroid/view/MotionEvent;->getY(I)F

    move-result p2

    iget v0, p0, Landroidx/appcompat/widget/d0;->a:F

    neg-float v5, v0

    cmpl-float v6, v4, v5

    if-ltz v6, :cond_bb

    cmpl-float v5, p2, v5

    if-ltz v5, :cond_bb

    invoke-virtual {v1}, Landroid/view/View;->getRight()I

    move-result v5

    invoke-virtual {v1}, Landroid/view/View;->getLeft()I

    move-result v6

    sub-int/2addr v5, v6

    int-to-float v5, v5

    add-float/2addr v5, v0

    cmpg-float v4, v4, v5

    if-gez v4, :cond_bb

    invoke-virtual {v1}, Landroid/view/View;->getBottom()I

    move-result v4

    invoke-virtual {v1}, Landroid/view/View;->getTop()I

    move-result v5

    sub-int/2addr v4, v5

    int-to-float v4, v4

    add-float/2addr v4, v0

    cmpg-float p2, p2, v4

    if-gez p2, :cond_bb

    goto :goto_fd

    :cond_bb
    invoke-virtual {p0}, Landroidx/appcompat/widget/d0;->a()V

    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object p2

    invoke-interface {p2, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-virtual {p0}, Landroidx/appcompat/widget/d0;->c()Z

    move-result p2

    if-eqz p2, :cond_fd

    const/4 p2, 0x1

    goto :goto_fe

    :cond_cd
    invoke-virtual {p0}, Landroidx/appcompat/widget/d0;->a()V

    goto :goto_fd

    :cond_d1
    invoke-virtual {p2, v2}, Landroid/view/MotionEvent;->getPointerId(I)I

    move-result p2

    iput p2, p0, Landroidx/appcompat/widget/d0;->h:I

    iget-object p2, p0, Landroidx/appcompat/widget/d0;->e:Landroidx/appcompat/widget/d0$a;

    if-nez p2, :cond_e2

    new-instance p2, Landroidx/appcompat/widget/d0$a;

    invoke-direct {p2, p0}, Landroidx/appcompat/widget/d0$a;-><init>(Landroidx/appcompat/widget/d0;)V

    iput-object p2, p0, Landroidx/appcompat/widget/d0;->e:Landroidx/appcompat/widget/d0$a;

    :cond_e2
    iget-object p2, p0, Landroidx/appcompat/widget/d0;->e:Landroidx/appcompat/widget/d0$a;

    iget v0, p0, Landroidx/appcompat/widget/d0;->b:I

    int-to-long v4, v0

    invoke-virtual {v1, p2, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    iget-object p2, p0, Landroidx/appcompat/widget/d0;->f:Landroidx/appcompat/widget/d0$b;

    if-nez p2, :cond_f5

    new-instance p2, Landroidx/appcompat/widget/d0$b;

    invoke-direct {p2, p0}, Landroidx/appcompat/widget/d0$b;-><init>(Landroidx/appcompat/widget/d0;)V

    iput-object p2, p0, Landroidx/appcompat/widget/d0;->f:Landroidx/appcompat/widget/d0$b;

    :cond_f5
    iget-object p2, p0, Landroidx/appcompat/widget/d0;->f:Landroidx/appcompat/widget/d0$b;

    iget v0, p0, Landroidx/appcompat/widget/d0;->c:I

    int-to-long v4, v0

    invoke-virtual {v1, p2, v4, v5}, Landroid/view/View;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_fd
    :goto_fd
    const/4 p2, 0x0

    :goto_fe
    if-eqz p2, :cond_113

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x0

    move-wide v6, v4

    invoke-static/range {v4 .. v11}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v0}, Landroid/view/MotionEvent;->recycle()V

    :cond_113
    :goto_113
    iput-boolean p2, p0, Landroidx/appcompat/widget/d0;->g:Z

    if-nez p2, :cond_11b

    if-eqz p1, :cond_11a

    goto :goto_11b

    :cond_11a
    return v2

    :cond_11b
    :goto_11b
    return v3
.end method

.method public final onViewAttachedToWindow(Landroid/view/View;)V
    .registers 2

    return-void
.end method

.method public final onViewDetachedFromWindow(Landroid/view/View;)V
    .registers 3

    const/4 p1, 0x0

    iput-boolean p1, p0, Landroidx/appcompat/widget/d0;->g:Z

    const/4 p1, -0x1

    iput p1, p0, Landroidx/appcompat/widget/d0;->h:I

    iget-object p1, p0, Landroidx/appcompat/widget/d0;->e:Landroidx/appcompat/widget/d0$a;

    if-eqz p1, :cond_f

    iget-object v0, p0, Landroidx/appcompat/widget/d0;->d:Landroid/view/View;

    invoke-virtual {v0, p1}, Landroid/view/View;->removeCallbacks(Ljava/lang/Runnable;)Z

    :cond_f
    return-void
.end method

###### Class androidx.appcompat.widget.d0.a (androidx.appcompat.widget.d0$a)
.class public final Landroidx/appcompat/widget/d0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/widget/d0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/d0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/d0$a;->a:Landroidx/appcompat/widget/d0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/widget/d0$a;->a:Landroidx/appcompat/widget/d0;

    iget-object v0, v0, Landroidx/appcompat/widget/d0;->d:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_e

    const/4 v1, 0x1

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    :cond_e
    return-void
.end method

###### Class androidx.appcompat.widget.d0.b (androidx.appcompat.widget.d0$b)
.class public final Landroidx/appcompat/widget/d0$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Landroidx/appcompat/widget/d0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/d0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/d0$b;->a:Landroidx/appcompat/widget/d0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 13

    iget-object v0, p0, Landroidx/appcompat/widget/d0$b;->a:Landroidx/appcompat/widget/d0;

    invoke-virtual {v0}, Landroidx/appcompat/widget/d0;->a()V

    iget-object v1, v0, Landroidx/appcompat/widget/d0;->d:Landroid/view/View;

    invoke-virtual {v1}, Landroid/view/View;->isEnabled()Z

    move-result v2

    if-eqz v2, :cond_38

    invoke-virtual {v1}, Landroid/view/View;->isLongClickable()Z

    move-result v2

    if-eqz v2, :cond_14

    goto :goto_38

    :cond_14
    invoke-virtual {v0}, Landroidx/appcompat/widget/d0;->c()Z

    move-result v2

    if-nez v2, :cond_1b

    goto :goto_38

    :cond_1b
    invoke-virtual {v1}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v2

    const/4 v3, 0x1

    invoke-interface {v2, v3}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v4

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v8, 0x3

    const/4 v9, 0x0

    move-wide v6, v4

    invoke-static/range {v4 .. v11}, Landroid/view/MotionEvent;->obtain(JJIFFI)Landroid/view/MotionEvent;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    invoke-virtual {v2}, Landroid/view/MotionEvent;->recycle()V

    iput-boolean v3, v0, Landroidx/appcompat/widget/d0;->g:Z

    :cond_38
    :goto_38
    return-void
.end method
