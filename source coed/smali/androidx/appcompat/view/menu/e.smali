###### Class androidx.appcompat.view.menu.e (androidx.appcompat.view.menu.e)
.class public final Landroidx/appcompat/view/menu/e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroidx/appcompat/view/menu/d$d;

.field public final synthetic b:Landroidx/appcompat/view/menu/j;

.field public final synthetic c:Landroidx/appcompat/view/menu/h;

.field public final synthetic d:Landroidx/appcompat/view/menu/d$c;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/d$c;Landroidx/appcompat/view/menu/d$d;Landroidx/appcompat/view/menu/j;Landroidx/appcompat/view/menu/h;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/e;->d:Landroidx/appcompat/view/menu/d$c;

    iput-object p2, p0, Landroidx/appcompat/view/menu/e;->a:Landroidx/appcompat/view/menu/d$d;

    iput-object p3, p0, Landroidx/appcompat/view/menu/e;->b:Landroidx/appcompat/view/menu/j;

    iput-object p4, p0, Landroidx/appcompat/view/menu/e;->c:Landroidx/appcompat/view/menu/h;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Landroidx/appcompat/view/menu/e;->d:Landroidx/appcompat/view/menu/d$c;

    iget-object v0, v0, Landroidx/appcompat/view/menu/d$c;->a:Landroidx/appcompat/view/menu/d;

    iget-object v1, p0, Landroidx/appcompat/view/menu/e;->a:Landroidx/appcompat/view/menu/d$d;

    if-eqz v1, :cond_13

    const/4 v2, 0x1

    iput-boolean v2, v0, Landroidx/appcompat/view/menu/d;->z:Z

    iget-object v1, v1, Landroidx/appcompat/view/menu/d$d;->b:Landroidx/appcompat/view/menu/h;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroidx/appcompat/view/menu/h;->c(Z)V

    iput-boolean v2, v0, Landroidx/appcompat/view/menu/d;->z:Z

    :cond_13
    iget-object v0, p0, Landroidx/appcompat/view/menu/e;->b:Landroidx/appcompat/view/menu/j;

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/j;->isEnabled()Z

    move-result v1

    if-eqz v1, :cond_28

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/j;->hasSubMenu()Z

    move-result v1

    if-eqz v1, :cond_28

    const/4 v1, 0x4

    const/4 v2, 0x0

    iget-object v3, p0, Landroidx/appcompat/view/menu/e;->c:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v3, v0, v2, v1}, Landroidx/appcompat/view/menu/h;->q(Landroid/view/MenuItem;Landroidx/appcompat/view/menu/m;I)Z

    :cond_28
    return-void
.end method
