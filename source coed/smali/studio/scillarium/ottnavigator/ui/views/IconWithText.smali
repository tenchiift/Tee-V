###### Class studio.scillarium.ottnavigator.ui.views.IconWithText (studio.scillarium.ottnavigator.ui.views.IconWithText)
.class public final Lstudio/scillarium/ottnavigator/ui/views/IconWithText;
.super Landroid/widget/LinearLayout;


# instance fields
.field public final a:Lstudio/scillarium/icon/IconView;

.field public final b:Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/util/AttributeSet;)V
    .registers 12

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, v0}, Landroid/widget/LinearLayout;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    invoke-virtual {p0, v0}, Landroid/widget/LinearLayout;->setOrientation(I)V

    const/16 p2, 0x10

    invoke-virtual {p0, p2}, Landroid/widget/LinearLayout;->setGravity(I)V

    sget-boolean v1, Lvh/m1;->a:Z

    const/16 v1, 0x32

    invoke-static {v1}, Lvh/m1;->m(I)I

    move-result v1

    invoke-virtual {p0, v1}, Landroid/view/View;->setMinimumWidth(I)V

    new-instance v1, Lstudio/scillarium/icon/IconView;

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-direct {v1, p1, v2, v3}, Lstudio/scillarium/icon/IconView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;I)V

    const v4, 0x7f04027c

    invoke-static {v4, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v5

    sget-object v6, Landroid/graphics/PorterDuff$Mode;->SRC_IN:Landroid/graphics/PorterDuff$Mode;

    invoke-virtual {v1, v5, v6}, Landroid/widget/ImageView;->setColorFilter(ILandroid/graphics/PorterDuff$Mode;)V

    const/16 v5, 0x8

    invoke-static {v5}, Lvh/m1;->m(I)I

    move-result v6

    invoke-virtual {v1, v6, v6, v6, v6}, Landroid/view/View;->setPadding(IIII)V

    new-instance v6, Landroid/widget/LinearLayout$LayoutParams;

    const/16 v7, 0x30

    invoke-static {v7}, Lvh/m1;->m(I)I

    move-result v8

    invoke-static {v7}, Lvh/m1;->m(I)I

    move-result v7

    invoke-direct {v6, v8, v7}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput p2, v6, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    sget-object v7, Lcc/r;->a:Lcc/r;

    invoke-virtual {p0, v1, v6}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a:Lstudio/scillarium/icon/IconView;

    new-instance v1, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    invoke-direct {v1, p1, v2, v3, v0}, Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;-><init>(Landroid/content/Context;Landroid/util/AttributeSet;II)V

    invoke-virtual {v1, v5}, Landroid/view/View;->setVisibility(I)V

    const/high16 v2, 0x7f090000

    invoke-static {v2, p1}, Lk0/h;->b(ILandroid/content/Context;)Landroid/graphics/Typeface;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTypeface(Landroid/graphics/Typeface;)V

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setIncludeFontPadding(Z)V

    invoke-static {v5}, Lvh/m1;->m(I)I

    move-result v2

    invoke-virtual {v1, v0, v0, v2, v0}, Landroid/view/View;->setPadding(IIII)V

    invoke-static {v4, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextColor(I)V

    const v2, 0x3f666666    # 0.9f

    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setTextScaleX(F)V

    const v2, 0x7f0402b4

    invoke-static {v2, p1}, Lvh/m1;->d(ILandroid/content/Context;)F

    move-result p1

    invoke-virtual {v1, v0, p1}, Landroid/widget/TextView;->setTextSize(IF)V

    new-instance p1, Landroid/widget/LinearLayout$LayoutParams;

    const/4 v0, -0x2

    invoke-direct {p1, v0, v0}, Landroid/widget/LinearLayout$LayoutParams;-><init>(II)V

    iput p2, p1, Landroid/widget/LinearLayout$LayoutParams;->gravity:I

    invoke-virtual {p0, v1, p1}, Landroid/view/ViewGroup;->addView(Landroid/view/View;Landroid/view/ViewGroup$LayoutParams;)V

    iput-object v1, p0, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->b:Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;Z)V
    .registers 6

    iget-object v0, p0, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->b:Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    const/4 v2, 0x0

    if-nez p2, :cond_19

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    if-nez p1, :cond_14

    goto :goto_15

    :cond_14
    const/4 v1, 0x0

    :goto_15
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    return-void

    :cond_19
    invoke-virtual {p0}, Landroid/view/View;->isFocused()Z

    move-result p2

    if-eqz p2, :cond_2a

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    if-nez p2, :cond_26

    goto :goto_27

    :cond_26
    const/4 v1, 0x0

    :goto_27
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_2a
    new-instance p2, Lrh/g;

    invoke-direct {p2, p0, p1}, Lrh/g;-><init>(Lstudio/scillarium/ottnavigator/ui/views/IconWithText;Ljava/lang/String;)V

    invoke-virtual {p0, p2}, Landroid/view/View;->setOnFocusChangeListener(Landroid/view/View$OnFocusChangeListener;)V

    return-void
.end method

.method public final setIcon-QDZElBA(I)V
    .registers 3

    new-instance v0, Lgg/a;

    invoke-direct {v0, p1}, Lgg/a;-><init>(I)V

    iget-object p1, p0, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a:Lstudio/scillarium/icon/IconView;

    invoke-virtual {p1, v0}, Lstudio/scillarium/icon/IconView;->setIcon-gaSuzFI(Lgg/a;)V

    return-void
.end method

###### Class rh.g (rh.g)
.class public final synthetic Lrh/g;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnFocusChangeListener;


# instance fields
.field public final synthetic a:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/ui/views/IconWithText;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lrh/g;->a:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object p2, p0, Lrh/g;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onFocusChange(Landroid/view/View;Z)V
    .registers 3

    iget-object p1, p0, Lrh/g;->a:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iget-object p1, p1, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->b:Lstudio/scillarium/ottnavigator/ui/views/OutlineTextView;

    if-eqz p2, :cond_10

    iget-object p2, p0, Lrh/g;->b:Ljava/lang/String;

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-lez p2, :cond_10

    const/4 p2, 0x0

    goto :goto_12

    :cond_10
    const/16 p2, 0x8

    :goto_12
    invoke-virtual {p1, p2}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
