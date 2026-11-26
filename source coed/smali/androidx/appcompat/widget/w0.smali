###### Class androidx.appcompat.widget.w0 (androidx.appcompat.widget.w0)
.class public final Landroidx/appcompat/widget/w0;
.super Ljava/lang/Object;


# direct methods
.method public static a(Landroid/view/View;Ljava/lang/CharSequence;)V
    .registers 4

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x1a

    if-lt v0, v1, :cond_a

    invoke-static {p0, p1}, Landroidx/appcompat/widget/w0$a;->a(Landroid/view/View;Ljava/lang/CharSequence;)V

    return-void

    :cond_a
    sget-object v0, Landroidx/appcompat/widget/z0;->k:Landroidx/appcompat/widget/z0;

    const/4 v1, 0x0

    if-eqz v0, :cond_16

    iget-object v0, v0, Landroidx/appcompat/widget/z0;->a:Landroid/view/View;

    if-ne v0, p0, :cond_16

    invoke-static {v1}, Landroidx/appcompat/widget/z0;->b(Landroidx/appcompat/widget/z0;)V

    :cond_16
    invoke-static {p1}, Landroid/text/TextUtils;->isEmpty(Ljava/lang/CharSequence;)Z

    move-result v0

    if-eqz v0, :cond_32

    sget-object p1, Landroidx/appcompat/widget/z0;->l:Landroidx/appcompat/widget/z0;

    if-eqz p1, :cond_27

    iget-object v0, p1, Landroidx/appcompat/widget/z0;->a:Landroid/view/View;

    if-ne v0, p0, :cond_27

    invoke-virtual {p1}, Landroidx/appcompat/widget/z0;->a()V

    :cond_27
    invoke-virtual {p0, v1}, Landroid/view/View;->setOnLongClickListener(Landroid/view/View$OnLongClickListener;)V

    const/4 p1, 0x0

    invoke-virtual {p0, p1}, Landroid/view/View;->setLongClickable(Z)V

    invoke-virtual {p0, v1}, Landroid/view/View;->setOnHoverListener(Landroid/view/View$OnHoverListener;)V

    return-void

    :cond_32
    new-instance v0, Landroidx/appcompat/widget/z0;

    invoke-direct {v0, p0, p1}, Landroidx/appcompat/widget/z0;-><init>(Landroid/view/View;Ljava/lang/CharSequence;)V

    return-void
.end method

###### Class androidx.appcompat.widget.w0.a (androidx.appcompat.widget.w0$a)
.class public final Landroidx/appcompat/widget/w0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/view/View;Ljava/lang/CharSequence;)V
    .registers 2

    invoke-virtual {p0, p1}, Landroid/view/View;->setTooltipText(Ljava/lang/CharSequence;)V

    return-void
.end method
