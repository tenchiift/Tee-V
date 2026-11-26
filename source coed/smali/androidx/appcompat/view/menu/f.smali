###### Class androidx.appcompat.view.menu.f (androidx.appcompat.view.menu.f)
.class public final Landroidx/appcompat/view/menu/f;
.super Ljava/lang/Object;

# interfaces
.implements Landroidx/appcompat/view/menu/m;
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public a:Landroid/content/Context;

.field public b:Landroid/view/LayoutInflater;

.field public c:Landroidx/appcompat/view/menu/h;

.field public d:Landroidx/appcompat/view/menu/ExpandedMenuView;

.field public e:Landroidx/appcompat/view/menu/m$a;

.field public f:Landroidx/appcompat/view/menu/f$a;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Landroidx/appcompat/view/menu/f;->a:Landroid/content/Context;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/view/menu/f;->b:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public final b(Landroidx/appcompat/view/menu/h;Z)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/f;->e:Landroidx/appcompat/view/menu/m$a;

    if-eqz v0, :cond_7

    invoke-interface {v0, p1, p2}, Landroidx/appcompat/view/menu/m$a;->b(Landroidx/appcompat/view/menu/h;Z)V

    :cond_7
    return-void
.end method

.method public final c(Landroidx/appcompat/view/menu/m$a;)V
    .registers 2

    const/4 p0, 0x0

    throw p0
.end method

.method public final d(Landroidx/appcompat/view/menu/j;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final e()V
    .registers 2

    iget-object v0, p0, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    if-eqz v0, :cond_7

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/f$a;->notifyDataSetChanged()V

    :cond_7
    return-void
.end method

.method public final f(Landroidx/appcompat/view/menu/s;)Z
    .registers 7

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/h;->hasVisibleItems()Z

    move-result v0

    iget-object v1, p1, Landroidx/appcompat/view/menu/h;->a:Landroid/content/Context;

    if-nez v0, :cond_a

    const/4 p1, 0x0

    return p1

    :cond_a
    new-instance v0, Landroidx/appcompat/view/menu/i;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object p1, v0, Landroidx/appcompat/view/menu/i;->a:Landroidx/appcompat/view/menu/s;

    new-instance v2, Landroidx/appcompat/app/g$a;

    invoke-direct {v2, v1}, Landroidx/appcompat/app/g$a;-><init>(Landroid/content/Context;)V

    new-instance v3, Landroidx/appcompat/view/menu/f;

    invoke-virtual {v2}, Landroidx/appcompat/app/g$a;->getContext()Landroid/content/Context;

    move-result-object v4

    invoke-direct {v3, v4}, Landroidx/appcompat/view/menu/f;-><init>(Landroid/content/Context;)V

    iput-object v3, v0, Landroidx/appcompat/view/menu/i;->c:Landroidx/appcompat/view/menu/f;

    iput-object v0, v3, Landroidx/appcompat/view/menu/f;->e:Landroidx/appcompat/view/menu/m$a;

    invoke-virtual {p1, v3, v1}, Landroidx/appcompat/view/menu/h;->b(Landroidx/appcompat/view/menu/m;Landroid/content/Context;)V

    iget-object v1, v0, Landroidx/appcompat/view/menu/i;->c:Landroidx/appcompat/view/menu/f;

    iget-object v3, v1, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    if-nez v3, :cond_33

    new-instance v3, Landroidx/appcompat/view/menu/f$a;

    invoke-direct {v3, v1}, Landroidx/appcompat/view/menu/f$a;-><init>(Landroidx/appcompat/view/menu/f;)V

    iput-object v3, v1, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    :cond_33
    iget-object v1, v1, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    iget-object v3, v2, Landroidx/appcompat/app/g$a;->a:Landroidx/appcompat/app/AlertController$b;

    iput-object v1, v3, Landroidx/appcompat/app/AlertController$b;->l:Ljava/lang/Object;

    iput-object v0, v3, Landroidx/appcompat/app/AlertController$b;->m:Landroid/content/DialogInterface$OnClickListener;

    iget-object v1, p1, Landroidx/appcompat/view/menu/h;->o:Landroid/view/View;

    if-eqz v1, :cond_42

    iput-object v1, v3, Landroidx/appcompat/app/AlertController$b;->e:Landroid/view/View;

    goto :goto_4b

    :cond_42
    iget-object v1, p1, Landroidx/appcompat/view/menu/h;->n:Landroid/graphics/drawable/Drawable;

    iput-object v1, v3, Landroidx/appcompat/app/AlertController$b;->c:Landroid/graphics/drawable/Drawable;

    iget-object v1, p1, Landroidx/appcompat/view/menu/h;->m:Ljava/lang/CharSequence;

    invoke-virtual {v2, v1}, Landroidx/appcompat/app/g$a;->setTitle(Ljava/lang/CharSequence;)Landroidx/appcompat/app/g$a;

    :goto_4b
    iput-object v0, v3, Landroidx/appcompat/app/AlertController$b;->k:Landroidx/appcompat/view/menu/i;

    invoke-virtual {v2}, Landroidx/appcompat/app/g$a;->create()Landroidx/appcompat/app/g;

    move-result-object v1

    iput-object v1, v0, Landroidx/appcompat/view/menu/i;->b:Landroidx/appcompat/app/g;

    invoke-virtual {v1, v0}, Landroid/app/Dialog;->setOnDismissListener(Landroid/content/DialogInterface$OnDismissListener;)V

    iget-object v1, v0, Landroidx/appcompat/view/menu/i;->b:Landroidx/appcompat/app/g;

    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v1

    const/16 v2, 0x3eb

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->type:I

    iget v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    const/high16 v3, 0x20000

    or-int/2addr v2, v3

    iput v2, v1, Landroid/view/WindowManager$LayoutParams;->flags:I

    iget-object v0, v0, Landroidx/appcompat/view/menu/i;->b:Landroidx/appcompat/app/g;

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    iget-object v0, p0, Landroidx/appcompat/view/menu/f;->e:Landroidx/appcompat/view/menu/m$a;

    if-eqz v0, :cond_77

    invoke-interface {v0, p1}, Landroidx/appcompat/view/menu/m$a;->c(Landroidx/appcompat/view/menu/h;)Z

    :cond_77
    const/4 p1, 0x1

    return p1
.end method

.method public final g(Landroidx/appcompat/view/menu/j;)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method

.method public final h()Z
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

.method public final i(Landroid/content/Context;Landroidx/appcompat/view/menu/h;)V
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/f;->a:Landroid/content/Context;

    if-eqz v0, :cond_10

    iput-object p1, p0, Landroidx/appcompat/view/menu/f;->a:Landroid/content/Context;

    iget-object v0, p0, Landroidx/appcompat/view/menu/f;->b:Landroid/view/LayoutInflater;

    if-nez v0, :cond_10

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object p1

    iput-object p1, p0, Landroidx/appcompat/view/menu/f;->b:Landroid/view/LayoutInflater;

    :cond_10
    iput-object p2, p0, Landroidx/appcompat/view/menu/f;->c:Landroidx/appcompat/view/menu/h;

    iget-object p1, p0, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    if-eqz p1, :cond_19

    invoke-virtual {p1}, Landroidx/appcompat/view/menu/f$a;->notifyDataSetChanged()V

    :cond_19
    return-void
.end method

.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/widget/AdapterView<",
            "*>;",
            "Landroid/view/View;",
            "IJ)V"
        }
    .end annotation

    iget-object p1, p0, Landroidx/appcompat/view/menu/f;->c:Landroidx/appcompat/view/menu/h;

    iget-object p2, p0, Landroidx/appcompat/view/menu/f;->f:Landroidx/appcompat/view/menu/f$a;

    invoke-virtual {p2, p3}, Landroidx/appcompat/view/menu/f$a;->b(I)Landroidx/appcompat/view/menu/j;

    move-result-object p2

    const/4 p3, 0x0

    invoke-virtual {p1, p2, p0, p3}, Landroidx/appcompat/view/menu/h;->q(Landroid/view/MenuItem;Landroidx/appcompat/view/menu/m;I)Z

    return-void
.end method

###### Class androidx.appcompat.view.menu.f.a (androidx.appcompat.view.menu.f$a)
.class public final Landroidx/appcompat/view/menu/f$a;
.super Landroid/widget/BaseAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public final synthetic b:Landroidx/appcompat/view/menu/f;


# direct methods
.method public constructor <init>(Landroidx/appcompat/view/menu/f;)V
    .registers 2

    iput-object p1, p0, Landroidx/appcompat/view/menu/f$a;->b:Landroidx/appcompat/view/menu/f;

    invoke-direct {p0}, Landroid/widget/BaseAdapter;-><init>()V

    const/4 p1, -0x1

    iput p1, p0, Landroidx/appcompat/view/menu/f$a;->a:I

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/f$a;->a()V

    return-void
.end method


# virtual methods
.method public final a()V
    .registers 6

    iget-object v0, p0, Landroidx/appcompat/view/menu/f$a;->b:Landroidx/appcompat/view/menu/f;

    iget-object v0, v0, Landroidx/appcompat/view/menu/f;->c:Landroidx/appcompat/view/menu/h;

    iget-object v1, v0, Landroidx/appcompat/view/menu/h;->v:Landroidx/appcompat/view/menu/j;

    if-eqz v1, :cond_22

    invoke-virtual {v0}, Landroidx/appcompat/view/menu/h;->i()V

    iget-object v0, v0, Landroidx/appcompat/view/menu/h;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    const/4 v3, 0x0

    :goto_12
    if-ge v3, v2, :cond_22

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroidx/appcompat/view/menu/j;

    if-ne v4, v1, :cond_1f

    iput v3, p0, Landroidx/appcompat/view/menu/f$a;->a:I

    return-void

    :cond_1f
    add-int/lit8 v3, v3, 0x1

    goto :goto_12

    :cond_22
    const/4 v0, -0x1

    iput v0, p0, Landroidx/appcompat/view/menu/f$a;->a:I

    return-void
.end method

.method public final b(I)Landroidx/appcompat/view/menu/j;
    .registers 4

    iget-object v0, p0, Landroidx/appcompat/view/menu/f$a;->b:Landroidx/appcompat/view/menu/f;

    iget-object v1, v0, Landroidx/appcompat/view/menu/f;->c:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/h;->i()V

    iget-object v1, v1, Landroidx/appcompat/view/menu/h;->j:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Landroidx/appcompat/view/menu/f$a;->a:I

    if-ltz v0, :cond_14

    if-lt p1, v0, :cond_14

    add-int/lit8 p1, p1, 0x1

    :cond_14
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroidx/appcompat/view/menu/j;

    return-object p1
.end method

.method public final getCount()I
    .registers 3

    iget-object v0, p0, Landroidx/appcompat/view/menu/f$a;->b:Landroidx/appcompat/view/menu/f;

    iget-object v1, v0, Landroidx/appcompat/view/menu/f;->c:Landroidx/appcompat/view/menu/h;

    invoke-virtual {v1}, Landroidx/appcompat/view/menu/h;->i()V

    iget-object v1, v1, Landroidx/appcompat/view/menu/h;->j:Ljava/util/ArrayList;

    invoke-virtual {v1}, Ljava/util/ArrayList;->size()I

    move-result v1

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget v0, p0, Landroidx/appcompat/view/menu/f$a;->a:I

    if-gez v0, :cond_15

    return v1

    :cond_15
    add-int/lit8 v1, v1, -0x1

    return v1
.end method

.method public final bridge synthetic getItem(I)Ljava/lang/Object;
    .registers 2

    invoke-virtual {p0, p1}, Landroidx/appcompat/view/menu/f$a;->b(I)Landroidx/appcompat/view/menu/j;

    move-result-object p1

    return-object p1
.end method

.method public final getItemId(I)J
    .registers 4

    int-to-long v0, p1

    return-wide v0
.end method

.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 6

    if-nez p2, :cond_e

    iget-object p2, p0, Landroidx/appcompat/view/menu/f$a;->b:Landroidx/appcompat/view/menu/f;

    iget-object p2, p2, Landroidx/appcompat/view/menu/f;->b:Landroid/view/LayoutInflater;

    const v0, 0x7f0d0010

    const/4 v1, 0x0

    invoke-virtual {p2, v0, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    :cond_e
    move-object p3, p2

    check-cast p3, Landroidx/appcompat/view/menu/n$a;

    invoke-virtual {p0, p1}, Landroidx/appcompat/view/menu/f$a;->b(I)Landroidx/appcompat/view/menu/j;

    move-result-object p1

    invoke-interface {p3, p1}, Landroidx/appcompat/view/menu/n$a;->c(Landroidx/appcompat/view/menu/j;)V

    return-object p2
.end method

.method public final notifyDataSetChanged()V
    .registers 1

    invoke-virtual {p0}, Landroidx/appcompat/view/menu/f$a;->a()V

    invoke-super {p0}, Landroid/widget/BaseAdapter;->notifyDataSetChanged()V

    return-void
.end method
