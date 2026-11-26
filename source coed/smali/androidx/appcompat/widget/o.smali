###### Class androidx.appcompat.widget.o (androidx.appcompat.widget.o)
.class public final Landroidx/appcompat/widget/o;
.super Landroidx/appcompat/widget/d0;


# instance fields
.field public final synthetic j:Landroidx/appcompat/widget/AppCompatSpinner$e;

.field public final synthetic k:Landroidx/appcompat/widget/AppCompatSpinner;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner;Landroidx/appcompat/widget/AppCompatSpinner$e;)V
    .registers 4

    iput-object p1, p0, Landroidx/appcompat/widget/o;->k:Landroidx/appcompat/widget/AppCompatSpinner;

    iput-object p3, p0, Landroidx/appcompat/widget/o;->j:Landroidx/appcompat/widget/AppCompatSpinner$e;

    invoke-direct {p0, p2}, Landroidx/appcompat/widget/d0;-><init>(Landroid/view/View;)V

    return-void
.end method


# virtual methods
.method public final b()Landroidx/appcompat/view/menu/p;
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/widget/o;->j:Landroidx/appcompat/widget/AppCompatSpinner$e;

    return-object v0
.end method

.method public final c()Z
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/widget/o;->k:Landroidx/appcompat/widget/AppCompatSpinner;

    invoke-virtual {v0}, Landroidx/appcompat/widget/AppCompatSpinner;->getInternalPopup()Landroidx/appcompat/widget/AppCompatSpinner$f;

    move-result-object v1

    invoke-interface {v1}, Landroidx/appcompat/widget/AppCompatSpinner$f;->a()Z

    move-result v1

    if-nez v1, :cond_19

    iget-object v1, v0, Landroidx/appcompat/widget/AppCompatSpinner;->f:Landroidx/appcompat/widget/AppCompatSpinner$f;

    invoke-virtual {v0}, Landroid/view/View;->getTextDirection()I

    move-result v2

    invoke-virtual {v0}, Landroid/view/View;->getTextAlignment()I

    move-result v0

    invoke-interface {v1, v2, v0}, Landroidx/appcompat/widget/AppCompatSpinner$f;->j(II)V

    :cond_19
    const/4 v0, 0x1

    return v0
.end method
