###### Class studio.scillarium.ottnavigator.ui.views.StackedIconView (studio.scillarium.ottnavigator.ui.views.StackedIconView)
.class public final Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;
.super Landroid/widget/LinearLayout;


# static fields
.field public static final synthetic e:I


# instance fields
.field public a:I

.field public b:I

.field public c:I

.field public final d:Lcc/n;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 4

    const/4 v0, 0x4

    invoke-direct {p0, p1, p2, v0}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    return-void
.end method

.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V
    .registers 4

    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_5

    const/4 p2, 0x0

    :cond_5
    const/4 p3, 0x0

    invoke-direct {p0, p1, p2, p3}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    sget-boolean p2, Lvh/m1;->a:Z

    const/16 p2, 0x2e

    invoke-static {p2}, Lvh/m1;->m(I)I

    move-result p2

    iput p2, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a:I

    new-instance p2, Lrh/v;

    invoke-direct {p2, p1, p3}, Lrh/v;-><init>(Landroid/content/Context;I)V

    new-instance p3, Lcc/n;

    invoke-direct {p3, p2}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p3, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->d:Lcc/n;

    invoke-virtual {p0}, Landroid/view/View;->isInEditMode()Z

    move-result p2

    if-eqz p2, :cond_44

    new-instance p2, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-direct {p2, p1}, Lnet/steamcrafted/materialiconlib/MaterialIconView;-><init>(Landroid/content/Context;)V

    const/16 p1, 0x7e0

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p2, p1}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    const/4 p1, -0x1

    invoke-virtual {p2, p1}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setColor(I)V

    sget-object p3, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p2, p3}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    new-instance p3, Landroid/widget/LinearLayout$LayoutParams;

    invoke-direct {p3, p1, p1}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    invoke-virtual {p0, p2, p3}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    :cond_44
    return-void
.end method

.method public static a(Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;Ljava/lang/String;ILjava/lang/Integer;Lah/v2;I)Landroid/view/View;
    .registers 11

    and-int/lit8 v0, p5, 0x4

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    const/4 v0, 0x0

    goto :goto_9

    :cond_7
    const/16 v0, 0x8

    :goto_9
    and-int/lit8 v2, p5, 0x8

    const/4 v3, 0x0

    if-eqz v2, :cond_f

    move-object p3, v3

    :cond_f
    and-int/lit8 p5, p5, 0x10

    if-eqz p5, :cond_14

    move-object p4, v3

    :cond_14
    invoke-virtual {p0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 p5, 0x0

    :goto_18
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge p5, v2, :cond_3a

    add-int/lit8 v2, p5, 0x1

    invoke-virtual {p0, p5}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object p5

    if-eqz p5, :cond_34

    invoke-virtual {p5}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v4

    invoke-static {v4, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_32

    move-object v3, p5

    goto :goto_3a

    :cond_32
    move p5, v2

    goto :goto_18

    :cond_34
    new-instance p0, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p0}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p0

    :cond_3a
    :goto_3a
    if-eqz v3, :cond_40

    invoke-virtual {v3, v0}, Landroid/view/View;->setVisibility(I)V

    return-object v3

    :cond_40
    new-instance p5, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {p0}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-direct {p5, v2}, Lnet/steamcrafted/materialiconlib/MaterialIconView;-><init>(Landroid/content/Context;)V

    invoke-virtual {p5, v0}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {p5, p1}, Landroid/view/View;->setTag(Ljava/lang/Object;)V

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-virtual {p5, p1}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    if-eqz p3, :cond_5d

    invoke-virtual {p3}, Ljava/lang/Integer;->intValue()I

    move-result p1

    goto :goto_61

    :cond_5d
    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->getItemColor()I

    move-result p1

    :goto_61
    invoke-virtual {p5, p1}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setColor(I)V

    sget-object p1, Landroid/widget/ImageView$ScaleType;->CENTER_INSIDE:Landroid/widget/ImageView$ScaleType;

    invoke-virtual {p5, p1}, Landroid/widget/ImageView;->setScaleType(Landroid/widget/ImageView$ScaleType;)V

    if-eqz p4, :cond_7a

    const/4 p1, 0x1

    invoke-virtual {p5, p1}, Landroid/view/View;->setClickable(Z)V

    invoke-virtual {p5, v1}, Landroid/view/View;->setFocusable(Z)V

    new-instance p2, Loh/s1;

    invoke-direct {p2, p4, p1}, Loh/s1;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p5, p2}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_7a
    iget p1, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c:I

    invoke-virtual {p5, p1, p1, p1, p1}, Landroid/view/View;->setPadding(IIII)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    iget p2, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a:I

    invoke-direct {p1, p2, p2}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iget p2, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->b:I

    invoke-virtual {p1, p2, p2, p2, p2}, Landroid/view/ViewGroup$MarginLayoutParams;->setMargins(IIII)V

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p0, p5, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    return-object p5
.end method

.method private final getItemColor()I
    .registers 2

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->d:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    return v0
.end method


# virtual methods
.method public final b(Ljava/lang/String;)V
    .registers 6

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_a

    const/4 v2, 0x1

    goto :goto_b

    :cond_a
    const/4 v2, 0x0

    :goto_b
    if-eqz v2, :cond_28

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    goto :goto_29

    :cond_20
    move v1, v2

    goto :goto_2

    :cond_22
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    :cond_28
    const/4 v1, 0x0

    :goto_29
    if-eqz v1, :cond_2e

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_2e
    return-void
.end method

.method public final c(ILjava/lang/String;)V
    .registers 7

    const/4 v0, 0x0

    const/4 v1, 0x0

    :goto_2
    invoke-virtual {p0}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v2

    if-ge v1, v2, :cond_a

    const/4 v2, 0x1

    goto :goto_b

    :cond_a
    const/4 v2, 0x0

    :goto_b
    if-eqz v2, :cond_28

    add-int/lit8 v2, v1, 0x1

    invoke-virtual {p0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    if-eqz v1, :cond_22

    invoke-virtual {v1}, Landroid/view/View;->getTag()Ljava/lang/Object;

    move-result-object v3

    invoke-static {v3, p2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_20

    goto :goto_29

    :cond_20
    move v1, v2

    goto :goto_2

    :cond_22
    new-instance p1, Ljava/lang/IndexOutOfBoundsException;

    invoke-direct {p1}, Ljava/lang/IndexOutOfBoundsException;-><init>()V

    throw p1

    :cond_28
    const/4 v1, 0x0

    :goto_29
    if-eqz v1, :cond_2e

    invoke-virtual {v1, p1}, Landroid/view/View;->setVisibility(I)V

    :cond_2e
    return-void
.end method

.method public final getItemMarginPx()I
    .registers 2

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->b:I

    return v0
.end method

.method public final getItemPaddingPx()I
    .registers 2

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c:I

    return v0
.end method

.method public final getItemSizePx()I
    .registers 2

    iget v0, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a:I

    return v0
.end method

.method public final setItemMarginPx(I)V
    .registers 2

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->b:I

    return-void
.end method

.method public final setItemPaddingPx(I)V
    .registers 2

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->c:I

    return-void
.end method

.method public final setItemSizePx(I)V
    .registers 2

    iput p1, p0, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->a:I

    return-void
.end method
