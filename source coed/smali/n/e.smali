###### Class n.e (n.e)
.class public final Ln/e;
.super Landroid/view/ActionMode;


# instance fields
.field public final a:Landroid/content/Context;

.field public final b:Ln/a;


# direct methods
.method public constructor <init>(Landroid/content/Context;Ln/a;)V
    .registers 3

    invoke-direct {p0}, Landroid/view/ActionMode;-><init>()V

    iput-object p1, p0, Ln/e;->a:Landroid/content/Context;

    iput-object p2, p0, Ln/e;->b:Ln/a;

    return-void
.end method


# virtual methods
.method public final finish()V
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0}, Ln/a;->c()V

    return-void
.end method

.method public final getCustomView()Landroid/view/View;
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0}, Ln/a;->d()Landroid/view/View;

    move-result-object v0

    return-object v0
.end method

.method public final getMenu()Landroid/view/Menu;
    .registers 4

    new-instance v0, Landroidx/appcompat/view/menu/o;

    iget-object v1, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v1}, Ln/a;->e()Landroidx/appcompat/view/menu/h;

    move-result-object v1

    iget-object v2, p0, Ln/e;->a:Landroid/content/Context;

    invoke-direct {v0, v2, v1}, Landroidx/appcompat/view/menu/o;-><init>(Landroid/content/Context;Ln0/a;)V

    return-object v0
.end method

.method public final getMenuInflater()Landroid/view/MenuInflater;
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0}, Ln/a;->f()Landroid/view/MenuInflater;

    move-result-object v0

    return-object v0
.end method

.method public final getSubtitle()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0}, Ln/a;->g()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public final getTag()Ljava/lang/Object;
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    iget-object v0, v0, Ln/a;->a:Ljava/lang/Object;

    return-object v0
.end method

.method public final getTitle()Ljava/lang/CharSequence;
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0}, Ln/a;->h()Ljava/lang/CharSequence;

    move-result-object v0

    return-object v0
.end method

.method public final getTitleOptionalHint()Z
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    iget-boolean v0, v0, Ln/a;->b:Z

    return v0
.end method

.method public final invalidate()V
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0}, Ln/a;->i()V

    return-void
.end method

.method public final isTitleOptional()Z
    .registers 2

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0}, Ln/a;->j()Z

    move-result v0

    return v0
.end method

.method public final setCustomView(Landroid/view/View;)V
    .registers 3

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0, p1}, Ln/a;->k(Landroid/view/View;)V

    return-void
.end method

.method public final setSubtitle(I)V
    .registers 3

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0, p1}, Ln/a;->l(I)V

    return-void
.end method

.method public final setSubtitle(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0, p1}, Ln/a;->m(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setTag(Ljava/lang/Object;)V
    .registers 3

    iget-object v0, p0, Ln/e;->b:Ln/a;

    iput-object p1, v0, Ln/a;->a:Ljava/lang/Object;

    return-void
.end method

.method public final setTitle(I)V
    .registers 3

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0, p1}, Ln/a;->n(I)V

    return-void
.end method

.method public final setTitle(Ljava/lang/CharSequence;)V
    .registers 3

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0, p1}, Ln/a;->o(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public final setTitleOptionalHint(Z)V
    .registers 3

    iget-object v0, p0, Ln/e;->b:Ln/a;

    invoke-virtual {v0, p1}, Ln/a;->p(Z)V

    return-void
.end method

###### Class n.e.a (n.e$a)
.class public final Ln/e$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation


# instance fields
.field public final a:Landroid/view/ActionMode$Callback;

.field public final b:Landroid/content/Context;

.field public final c:Ljava/util/ArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/ArrayList<",
            "Ln/e;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lv/g;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lv/g<",
            "Landroid/view/Menu;",
            "Landroid/view/Menu;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/content/Context;Landroid/view/ActionMode$Callback;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ln/e$a;->b:Landroid/content/Context;

    iput-object p2, p0, Ln/e$a;->a:Landroid/view/ActionMode$Callback;

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    iput-object p1, p0, Ln/e$a;->c:Ljava/util/ArrayList;

    new-instance p1, Lv/g;

    invoke-direct {p1}, Lv/g;-><init>()V

    iput-object p1, p0, Ln/e$a;->d:Lv/g;

    return-void
.end method


# virtual methods
.method public final a(Ln/a;)Ln/e;
    .registers 7

    iget-object v0, p0, Ln/e$a;->c:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v2, 0x0

    :goto_7
    if-ge v2, v1, :cond_19

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ln/e;

    if-eqz v3, :cond_16

    iget-object v4, v3, Ln/e;->b:Ln/a;

    if-ne v4, p1, :cond_16

    return-object v3

    :cond_16
    add-int/lit8 v2, v2, 0x1

    goto :goto_7

    :cond_19
    new-instance v1, Ln/e;

    iget-object v2, p0, Ln/e$a;->b:Landroid/content/Context;

    invoke-direct {v1, v2, p1}, Ln/e;-><init>(Landroid/content/Context;Ln/a;)V

    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    return-object v1
.end method

.method public final b(Ln/a;Landroid/view/MenuItem;)Z
    .registers 5

    invoke-virtual {p0, p1}, Ln/e$a;->a(Ln/a;)Ln/e;

    move-result-object p1

    new-instance v0, Landroidx/appcompat/view/menu/MenuItemWrapperICS;

    iget-object v1, p0, Ln/e$a;->b:Landroid/content/Context;

    check-cast p2, Ln0/b;

    invoke-direct {v0, v1, p2}, Landroidx/appcompat/view/menu/MenuItemWrapperICS;-><init>(Landroid/content/Context;Ln0/b;)V

    iget-object p2, p0, Ln/e$a;->a:Landroid/view/ActionMode$Callback;

    invoke-interface {p2, p1, v0}, Landroid/view/ActionMode$Callback;->onActionItemClicked(Landroid/view/ActionMode;Landroid/view/MenuItem;)Z

    move-result p1

    return p1
.end method

.method public final c(Ln/a;Landroid/view/Menu;)Z
    .registers 7

    invoke-virtual {p0, p1}, Ln/e$a;->a(Ln/a;)Ln/e;

    move-result-object p1

    iget-object v0, p0, Ln/e$a;->d:Lv/g;

    invoke-virtual {v0, p2}, Lv/g;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/Menu;

    if-nez v1, :cond_1b

    new-instance v1, Landroidx/appcompat/view/menu/o;

    iget-object v2, p0, Ln/e$a;->b:Landroid/content/Context;

    move-object v3, p2

    check-cast v3, Ln0/a;

    invoke-direct {v1, v2, v3}, Landroidx/appcompat/view/menu/o;-><init>(Landroid/content/Context;Ln0/a;)V

    invoke-virtual {v0, p2, v1}, Lv/g;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1b
    iget-object p2, p0, Ln/e$a;->a:Landroid/view/ActionMode$Callback;

    invoke-interface {p2, p1, v1}, Landroid/view/ActionMode$Callback;->onCreateActionMode(Landroid/view/ActionMode;Landroid/view/Menu;)Z

    move-result p1

    return p1
.end method
