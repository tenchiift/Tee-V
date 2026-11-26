###### Class g9.d (g9.d)
.class public final Lg9/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/h;)V
    .registers 11

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x0

    iput v0, p0, Lg9/d;->a:I

    iput v0, p0, Lg9/d;->b:I

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Ljava/util/ArrayList;->clear()V

    iput v0, p0, Lg9/d;->a:I

    iput v0, p0, Lg9/d;->b:I

    const/4 v2, 0x0

    :goto_15
    iget-object v3, p1, Landroidx/appcompat/view/menu/h;->f:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result v3

    const/4 v4, 0x1

    if-ge v2, v3, :cond_8f

    invoke-virtual {p1, v2}, Landroidx/appcompat/view/menu/h;->getItem(I)Landroid/view/MenuItem;

    move-result-object v3

    invoke-interface {v3}, Landroid/view/MenuItem;->hasSubMenu()Z

    move-result v5

    if-eqz v5, :cond_79

    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_44

    invoke-static {v4, v1}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object v5

    instance-of v5, v5, Lg9/a;

    if-nez v5, :cond_44

    invoke-interface {v3}, Landroid/view/MenuItem;->isVisible()Z

    move-result v5

    if-eqz v5, :cond_44

    new-instance v5, Lg9/a;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_44
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v3}, Landroid/view/MenuItem;->getSubMenu()Landroid/view/SubMenu;

    move-result-object v5

    const/4 v6, 0x0

    :goto_4c
    invoke-interface {v5}, Landroid/view/Menu;->size()I

    move-result v7

    if-ge v6, v7, :cond_70

    invoke-interface {v5, v6}, Landroid/view/Menu;->getItem(I)Landroid/view/MenuItem;

    move-result-object v7

    invoke-interface {v3}, Landroid/view/MenuItem;->isVisible()Z

    move-result v8

    if-nez v8, :cond_5f

    invoke-interface {v7, v0}, Landroid/view/MenuItem;->setVisible(Z)Landroid/view/MenuItem;

    :cond_5f
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v7}, Landroid/view/MenuItem;->isVisible()Z

    move-result v7

    if-eqz v7, :cond_6d

    iget v7, p0, Lg9/d;->a:I

    add-int/2addr v7, v4

    iput v7, p0, Lg9/d;->a:I

    :cond_6d
    add-int/lit8 v6, v6, 0x1

    goto :goto_4c

    :cond_70
    new-instance v3, Lg9/a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_8c

    :cond_79
    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-interface {v3}, Landroid/view/MenuItem;->isVisible()Z

    move-result v3

    if-eqz v3, :cond_8c

    iget v3, p0, Lg9/d;->a:I

    add-int/2addr v3, v4

    iput v3, p0, Lg9/d;->a:I

    iget v3, p0, Lg9/d;->b:I

    add-int/2addr v3, v4

    iput v3, p0, Lg9/d;->b:I

    :cond_8c
    :goto_8c
    add-int/lit8 v2, v2, 0x1

    goto :goto_15

    :cond_8f
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_a5

    invoke-static {v4, v1}, La9/b;->b(ILjava/util/ArrayList;)Ljava/lang/Object;

    move-result-object p1

    instance-of p1, p1, Lg9/a;

    if-eqz p1, :cond_a5

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result p1

    sub-int/2addr p1, v4

    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->remove(I)Ljava/lang/Object;

    :cond_a5
    return-void
.end method
