###### Class androidx.mediarouter.app.OverlayListView (androidx.mediarouter.app.OverlayListView)
.class final Landroidx/mediarouter/app/OverlayListView;
.super Landroid/widget/ListView;


# instance fields
.field public final a:Ljava/util/ArrayList;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 3

    invoke-direct {p0, p1, p2}, Landroid/widget/ListView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;)V

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Landroidx/mediarouter/app/OverlayListView;->a:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final onDraw(Landroid/graphics/Canvas;)V
    .registers 12

    invoke-super {p0, p1}, Landroid/widget/ListView;->onDraw(Landroid/graphics/Canvas;)V

    iget-object v0, p0, Landroidx/mediarouter/app/OverlayListView;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-lez v1, :cond_a1

    invoke-virtual {v0}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_f
    :goto_f
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_a1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroidx/mediarouter/app/OverlayListView$a;

    iget-object v2, v1, Landroidx/mediarouter/app/OverlayListView$a;->a:Landroid/graphics/drawable/BitmapDrawable;

    if-eqz v2, :cond_22

    invoke-virtual {v2, p1}, Landroid/graphics/drawable/BitmapDrawable;->draw(Landroid/graphics/Canvas;)V

    :cond_22
    invoke-virtual {p0}, Landroid/view/View;->getDrawingTime()J

    move-result-wide v2

    iget-object v4, v1, Landroidx/mediarouter/app/OverlayListView$a;->a:Landroid/graphics/drawable/BitmapDrawable;

    iget-object v5, v1, Landroidx/mediarouter/app/OverlayListView$a;->c:Landroid/graphics/Rect;

    iget-boolean v6, v1, Landroidx/mediarouter/app/OverlayListView$a;->k:Z

    if-eqz v6, :cond_30

    const/4 v1, 0x0

    goto :goto_9a

    :cond_30
    iget-wide v6, v1, Landroidx/mediarouter/app/OverlayListView$a;->i:J

    sub-long/2addr v2, v6

    long-to-float v2, v2

    iget-wide v6, v1, Landroidx/mediarouter/app/OverlayListView$a;->e:J

    long-to-float v3, v6

    div-float/2addr v2, v3

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/4 v6, 0x0

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iget-boolean v7, v1, Landroidx/mediarouter/app/OverlayListView$a;->j:Z

    if-nez v7, :cond_48

    goto :goto_49

    :cond_48
    move v6, v2

    :goto_49
    iget-object v2, v1, Landroidx/mediarouter/app/OverlayListView$a;->d:Landroid/view/animation/Interpolator;

    if-nez v2, :cond_4f

    move v2, v6

    goto :goto_53

    :cond_4f
    invoke-interface {v2, v6}, Landroid/animation/TimeInterpolator;->getInterpolation(F)F

    move-result v2

    :goto_53
    iget v7, v1, Landroidx/mediarouter/app/OverlayListView$a;->g:I

    int-to-float v7, v7

    mul-float v7, v7, v2

    float-to-int v7, v7

    iget-object v8, v1, Landroidx/mediarouter/app/OverlayListView$a;->f:Landroid/graphics/Rect;

    iget v9, v8, Landroid/graphics/Rect;->top:I

    add-int/2addr v9, v7

    iput v9, v5, Landroid/graphics/Rect;->top:I

    iget v8, v8, Landroid/graphics/Rect;->bottom:I

    add-int/2addr v8, v7

    iput v8, v5, Landroid/graphics/Rect;->bottom:I

    iget v7, v1, Landroidx/mediarouter/app/OverlayListView$a;->h:F

    invoke-static {v7, v3, v2, v3}, Landroidx/appcompat/view/menu/r;->d(FFFF)F

    move-result v2

    iput v2, v1, Landroidx/mediarouter/app/OverlayListView$a;->b:F

    if-eqz v4, :cond_7a

    const/high16 v7, 0x437f0000    # 255.0f

    mul-float v2, v2, v7

    float-to-int v2, v2

    invoke-virtual {v4, v2}, Landroid/graphics/drawable/BitmapDrawable;->setAlpha(I)V

    invoke-virtual {v4, v5}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_7a
    iget-boolean v2, v1, Landroidx/mediarouter/app/OverlayListView$a;->j:Z

    const/4 v4, 0x1

    if-eqz v2, :cond_97

    cmpl-float v2, v6, v3

    if-ltz v2, :cond_97

    iput-boolean v4, v1, Landroidx/mediarouter/app/OverlayListView$a;->k:Z

    iget-object v2, v1, Landroidx/mediarouter/app/OverlayListView$a;->l:Landroidx/mediarouter/app/c;

    if-eqz v2, :cond_97

    iget-object v3, v2, Landroidx/mediarouter/app/c;->b:Landroidx/mediarouter/app/f;

    iget-object v5, v3, Landroidx/mediarouter/app/f;->I:Ljava/util/HashSet;

    iget-object v2, v2, Landroidx/mediarouter/app/c;->a:Landroidx/mediarouter/media/w$g;

    invoke-virtual {v5, v2}, Ljava/util/HashSet;->remove(Ljava/lang/Object;)Z

    iget-object v2, v3, Landroidx/mediarouter/app/f;->E:Landroidx/mediarouter/app/f$m;

    invoke-virtual {v2}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    :cond_97
    iget-boolean v1, v1, Landroidx/mediarouter/app/OverlayListView$a;->k:Z

    xor-int/2addr v1, v4

    :goto_9a
    if-nez v1, :cond_f

    invoke-interface {v0}, Ljava/util/Iterator;->remove()V

    goto/16 :goto_f

    :cond_a1
    return-void
.end method

###### Class androidx.mediarouter.app.OverlayListView.a (androidx.mediarouter.app.OverlayListView$a)
.class public final Landroidx/mediarouter/app/OverlayListView$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/graphics/drawable/BitmapDrawable;

.field public b:F

.field public final c:Landroid/graphics/Rect;

.field public d:Landroid/view/animation/Interpolator;

.field public e:J

.field public final f:Landroid/graphics/Rect;

.field public g:I

.field public h:F

.field public i:J

.field public j:Z

.field public k:Z

.field public l:Landroidx/mediarouter/app/c;


# direct methods
.method public constructor <init>(Landroid/graphics/drawable/BitmapDrawable;Landroid/graphics/Rect;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/high16 v0, 0x3f800000    # 1.0f

    iput v0, p0, Landroidx/mediarouter/app/OverlayListView$a;->b:F

    iput v0, p0, Landroidx/mediarouter/app/OverlayListView$a;->h:F

    iput-object p1, p0, Landroidx/mediarouter/app/OverlayListView$a;->a:Landroid/graphics/drawable/BitmapDrawable;

    iput-object p2, p0, Landroidx/mediarouter/app/OverlayListView$a;->f:Landroid/graphics/Rect;

    new-instance v0, Landroid/graphics/Rect;

    invoke-direct {v0, p2}, Landroid/graphics/Rect;-><init>(Landroid/graphics/Rect;)V

    iput-object v0, p0, Landroidx/mediarouter/app/OverlayListView$a;->c:Landroid/graphics/Rect;

    if-eqz p1, :cond_23

    iget p2, p0, Landroidx/mediarouter/app/OverlayListView$a;->b:F

    const/high16 v1, 0x437f0000    # 255.0f

    mul-float p2, p2, v1

    float-to-int p2, p2

    invoke-virtual {p1, p2}, Landroid/graphics/drawable/BitmapDrawable;->setAlpha(I)V

    invoke-virtual {p1, v0}, Landroid/graphics/drawable/Drawable;->setBounds(Landroid/graphics/Rect;)V

    :cond_23
    return-void
.end method
