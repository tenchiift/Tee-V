###### Class androidx.appcompat.widget.u0 (androidx.appcompat.widget.u0)
.class public final Landroidx/appcompat/widget/u0;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final a:Landroidx/appcompat/view/menu/a;

.field public final synthetic b:Landroidx/appcompat/widget/v0;


# direct methods
.method public constructor <init>(Landroidx/appcompat/widget/v0;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/widget/u0;->b:Landroidx/appcompat/widget/v0;

    new-instance v0, Landroidx/appcompat/view/menu/a;

    iget-object v1, p1, Landroidx/appcompat/widget/v0;->a:Landroidx/appcompat/widget/Toolbar;

    invoke-virtual {v1}, Landroid/view/View;->getContext()Landroid/content/Context;

    move-result-object v1

    iget-object p1, p1, Landroidx/appcompat/widget/v0;->h:Ljava/lang/CharSequence;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const/16 v2, 0x1000

    iput v2, v0, Landroidx/appcompat/view/menu/a;->e:I

    iput v2, v0, Landroidx/appcompat/view/menu/a;->g:I

    const/4 v2, 0x0

    iput-object v2, v0, Landroidx/appcompat/view/menu/a;->l:Landroid/content/res/ColorStateList;

    iput-object v2, v0, Landroidx/appcompat/view/menu/a;->m:Landroid/graphics/PorterDuff$Mode;

    const/4 v2, 0x0

    iput-boolean v2, v0, Landroidx/appcompat/view/menu/a;->n:Z

    iput-boolean v2, v0, Landroidx/appcompat/view/menu/a;->o:Z

    const/16 v2, 0x10

    iput v2, v0, Landroidx/appcompat/view/menu/a;->p:I

    iput-object v1, v0, Landroidx/appcompat/view/menu/a;->i:Landroid/content/Context;

    iput-object p1, v0, Landroidx/appcompat/view/menu/a;->a:Ljava/lang/CharSequence;

    iput-object v0, p0, Landroidx/appcompat/widget/u0;->a:Landroidx/appcompat/view/menu/a;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Landroidx/appcompat/widget/u0;->b:Landroidx/appcompat/widget/v0;

    iget-object v0, p1, Landroidx/appcompat/widget/v0;->k:Landroid/view/Window$Callback;

    if-eqz v0, :cond_10

    iget-boolean p1, p1, Landroidx/appcompat/widget/v0;->l:Z

    if-eqz p1, :cond_10

    const/4 p1, 0x0

    iget-object v1, p0, Landroidx/appcompat/widget/u0;->a:Landroidx/appcompat/view/menu/a;

    invoke-interface {v0, p1, v1}, Landroid/view/Window$Callback;->onMenuItemSelected(ILandroid/view/MenuItem;)Z

    :cond_10
    return-void
.end method
