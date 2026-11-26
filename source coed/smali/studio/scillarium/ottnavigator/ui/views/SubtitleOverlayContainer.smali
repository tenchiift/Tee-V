###### Class studio.scillarium.ottnavigator.ui.views.SubtitleOverlayContainer (studio.scillarium.ottnavigator.ui.views.SubtitleOverlayContainer)
.class public final Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;
.super Landroid/widget/FrameLayout;


# static fields
.field public static final synthetic d:I


# instance fields
.field public final a:Ljava/util/LinkedHashMap;

.field public final b:Ljava/util/LinkedList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedList<",
            "Landroid/widget/TextView;",
            ">;"
        }
    .end annotation
.end field

.field public c:I


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0, p1}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    new-instance p1, Ljava/util/LinkedHashMap;

    invoke-direct {p1}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a:Ljava/util/LinkedHashMap;

    new-instance p1, Ljava/util/LinkedList;

    invoke-direct {p1}, Ljava/util/LinkedList;-><init>()V

    iput-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->b:Ljava/util/LinkedList;

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p0, p1}, Landroid/view/View;->setFocusable(Z)V

    return-void
.end method

.method private final getOrCreateTextView()Landroid/widget/TextView;
    .registers 6

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->b:Ljava/util/LinkedList;

    invoke-virtual {v0}, Ljava/util/LinkedList;->poll()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    if-nez v0, :cond_9c

    new-instance v0, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    const/4 v2, 0x0

    const/4 v3, 0x6

    const/4 v4, 0x0

    invoke-direct {v0, v1, v2, v3, v4}, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    sget-object v1, Lvh/m1;->b:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/Typeface;

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    sget-object v1, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    sget-object v1, Lkg/d3;->e:Lcc/n;

    sget-object v1, Lkg/f3;->Y:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v1

    if-eqz v1, :cond_34

    iget v1, v1, Lkg/d3$a$a;->d:I

    goto :goto_37

    :cond_34
    const v1, 0xffffff

    :goto_37
    const/16 v2, 0x64

    invoke-static {v1, v2}, Lkg/x2;->c(II)I

    move-result v1

    sget-object v2, Lkg/f3;->Z:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lkg/d3$a;->a(Ljava/lang/String;)Lkg/d3$a$a;

    move-result-object v2

    if-eqz v2, :cond_4b

    iget v4, v2, Lkg/d3$a$a;->d:I

    :cond_4b
    sget-object v2, Lkg/f3;->a0:Lcg/z;

    invoke-virtual {v2}, Lcg/z;->d()I

    move-result v2

    invoke-static {v4, v2}, Lkg/x2;->c(II)I

    move-result v2

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setTextColor(I)V

    invoke-virtual {v0, v2}, Landroid/view/View;->setBackgroundColor(I)V

    const/16 v1, 0x10

    const/16 v2, 0x8

    invoke-virtual {v0, v1, v2, v1, v2}, Landroid/view/View;->setPadding(IIII)V

    sget-object v1, Lkg/f3;->b0:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->d()I

    move-result v1

    int-to-float v1, v1

    const/high16 v2, 0x42c80000    # 100.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x41900000    # 18.0f

    mul-float v1, v1, v2

    const/4 v2, 0x2

    invoke-virtual {v0, v2, v1}, Landroid/widget/TextView;->setTextSize(IF)V

    const/high16 v1, 0x40000000    # 2.0f

    const/high16 v2, -0x1000000

    const/high16 v3, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1, v3, v3, v2}, Landroid/widget/TextView;->setShadowLayer(FFFI)V

    const/16 v1, 0x11

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setGravity(I)V

    const/4 v1, 0x4

    invoke-virtual {v0, v1}, Landroid/view/View;->setTextAlignment(I)V

    invoke-virtual {v0}, Landroid/view/View;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->widthPixels:I

    int-to-double v1, v1

    const-wide v3, 0x3feccccccccccccdL    # 0.9

    mul-double v1, v1, v3

    double-to-int v1, v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setMaxWidth(I)V

    :cond_9c
    iget v1, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->c:I

    add-int/lit8 v2, v1, 0x1

    iput v2, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->c:I

    invoke-virtual {v0, v1}, Landroid/view/View;->setId(I)V

    return-object v0
.end method


# virtual methods
.method public final a()V
    .registers 6

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Landroid/view/View;->setVisibility(I)V

    iget-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a:Ljava/util/LinkedHashMap;

    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->values()Ljava/util/Collection;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v4, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->b:Ljava/util/LinkedList;

    invoke-virtual {v4, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    goto :goto_11

    :cond_2e
    invoke-virtual {v1}, Ljava/util/LinkedHashMap;->clear()V

    return-void
.end method

.method public final b(Ljava/util/List;)V
    .registers 15
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lxg/e;",
            ">;)V"
        }
    .end annotation

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    const/16 v1, 0x8

    if-eqz v0, :cond_d

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    :cond_d
    move-object v8, p0

    goto/16 :goto_ee

    :cond_10
    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    const/4 v2, 0x0

    const/4 v3, 0x0

    :goto_1d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    iget-object v5, p0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a:Ljava/util/LinkedHashMap;

    if-eqz v4, :cond_84

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v6, v3, 0x1

    if-ltz v3, :cond_7e

    move-object v10, v4

    check-cast v10, Lxg/e;

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    invoke-virtual {v5, v4}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    if-nez v4, :cond_51

    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->getOrCreateTextView()Landroid/widget/TextView;

    move-result-object v4

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v5, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    invoke-virtual {p0, v4}, Landroid/view/ViewGroup;->addView(Landroid/view/View;)V

    :cond_51
    move-object v9, v4

    iget-object v3, v10, Lxg/e;->a:Ljava/lang/CharSequence;

    invoke-virtual {v9, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    new-instance v12, Landroid/widget/FrameLayout$LayoutParams;

    const/4 v3, -0x2

    invoke-direct {v12, v3, v3}, Landroid/widget/FrameLayout$LayoutParams;-><init>(II)V

    iget-object v3, v10, Lxg/e;->e:Ljava/lang/Integer;

    if-eqz v3, :cond_6d

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    add-int/lit8 v3, v3, -0x1

    int-to-float v3, v3

    const/high16 v4, 0x41400000    # 12.0f

    div-float/2addr v3, v4

    :goto_6b
    move v11, v3

    goto :goto_70

    :cond_6d
    iget v3, v10, Lxg/e;->b:F

    goto :goto_6b

    :goto_70
    new-instance v7, Lrh/y;

    move-object v8, p0

    invoke-direct/range {v7 .. v12}, Lrh/y;-><init>(Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;Landroid/widget/TextView;Lxg/e;FLandroid/widget/FrameLayout$LayoutParams;)V

    invoke-virtual {p0, v7}, Landroid/view/View;->post(Ljava/lang/Runnable;)Z

    invoke-virtual {v9, v2}, Landroid/view/View;->setVisibility(I)V

    move v3, v6

    goto :goto_1d

    :cond_7e
    move-object v8, p0

    invoke-static {}, Ldc/l;->N()V

    const/4 p1, 0x0

    throw p1

    :cond_84
    move-object v8, p0

    invoke-virtual {v5}, Ljava/util/LinkedHashMap;->keySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_94

    invoke-static {p1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    goto :goto_b2

    :cond_94
    new-instance v3, Ljava/util/LinkedHashSet;

    invoke-direct {v3}, Ljava/util/LinkedHashSet;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_9d
    :goto_9d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_b1

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    invoke-interface {v0, v4}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_9d

    invoke-interface {v3, v4}, Ljava/util/Collection;->add(Ljava/lang/Object;)Z

    goto :goto_9d

    :cond_b1
    move-object p1, v3

    :goto_b2
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b6
    :goto_b6
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ea

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/util/LinkedHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    if-eqz v3, :cond_b6

    invoke-virtual {v3, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v4, ""

    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, v3}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    iget-object v4, v8, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->b:Ljava/util/LinkedList;

    invoke-virtual {v4, v3}, Ljava/util/LinkedList;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {v5, v0}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b6

    :cond_ea
    invoke-virtual {p0, v2}, Landroid/view/View;->setVisibility(I)V

    return-void

    :goto_ee
    invoke-virtual {p0}, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->a()V

    invoke-virtual {p0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method

###### Class rh.y (rh.y)
.class public final synthetic Lrh/y;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

.field public final synthetic b:Landroid/widget/TextView;

.field public final synthetic c:Lxg/e;

.field public final synthetic d:F

.field public final synthetic e:Landroid/widget/FrameLayout$LayoutParams;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;Landroid/widget/TextView;Lxg/e;FLandroid/widget/FrameLayout$LayoutParams;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/y;->a:Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    iput-object p2, p0, Lrh/y;->b:Landroid/widget/TextView;

    iput-object p3, p0, Lrh/y;->c:Lxg/e;

    iput p4, p0, Lrh/y;->d:F

    iput-object p5, p0, Lrh/y;->e:Landroid/widget/FrameLayout$LayoutParams;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    sget v0, Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;->d:I

    iget-object v0, p0, Lrh/y;->a:Lstudio/scillarium/ottnavigator/ui/views/SubtitleOverlayContainer;

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    if-lez v1, :cond_4e

    if-lez v0, :cond_4e

    const/high16 v2, -0x80000000

    invoke-static {v1, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v3

    invoke-static {v0, v2}, Landroid/view/View$MeasureSpec;->makeMeasureSpec(II)I

    move-result v2

    iget-object v4, p0, Lrh/y;->b:Landroid/widget/TextView;

    invoke-virtual {v4, v3, v2}, Landroid/view/View;->measure(II)V

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredWidth()I

    move-result v2

    invoke-virtual {v4}, Landroid/view/View;->getMeasuredHeight()I

    move-result v3

    sub-int/2addr v1, v2

    int-to-float v2, v1

    iget-object v5, p0, Lrh/y;->c:Lxg/e;

    iget v6, v5, Lxg/e;->c:F

    mul-float v2, v2, v6

    float-to-int v2, v2

    sub-int/2addr v0, v3

    int-to-float v3, v0

    iget v6, p0, Lrh/y;->d:F

    mul-float v3, v3, v6

    float-to-int v3, v3

    const/4 v6, 0x0

    invoke-static {v2, v6, v1}, Luc/j;->q(III)I

    move-result v1

    iget-object v2, p0, Lrh/y;->e:Landroid/widget/FrameLayout$LayoutParams;

    iput v1, v2, Landroid/widget/FrameLayout$LayoutParams;->leftMargin:I

    invoke-static {v3, v6, v0}, Luc/j;->q(III)I

    move-result v0

    iput v0, v2, Landroid/widget/FrameLayout$LayoutParams;->topMargin:I

    invoke-virtual {v4, v2}, Landroid/view/View;->setLayoutParams(Landroid/view/ViewGroup$LayoutParams;)V

    iget v0, v5, Lxg/e;->d:I

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setGravity(I)V

    :cond_4e
    return-void
.end method
