###### Class sh.b3 (sh.b3)
.class public final Lsh/b3;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;>;"
        }
    .end annotation
.end field

.field public c:Landroid/widget/TextView;

.field public final d:Landroid/os/Handler;

.field public e:Landroidx/appcompat/widget/r0;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lpc/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/b3;->a:Ljava/lang/String;

    iput-object p2, p0, Lsh/b3;->b:Lpc/a;

    new-instance p1, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object p2

    invoke-direct {p1, p2}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object p1, p0, Lsh/b3;->d:Landroid/os/Handler;

    return-void
.end method


# virtual methods
.method public final a(Landroid/app/Activity;)V
    .registers 6

    new-instance v0, Lsh/b3$a;

    invoke-direct {v0, p1, p0}, Lsh/b3$a;-><init>(Landroid/app/Activity;Lsh/b3;)V

    sget-object v1, Lkg/g3;->d4:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_18

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_18

    const/4 v3, 0x2

    invoke-virtual {v1, v3}, Landroid/view/Window;->clearFlags(I)V

    :cond_18
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_24

    const v3, 0x106000d

    invoke-virtual {v1, v3}, Landroid/view/Window;->setBackgroundDrawableResource(I)V

    :cond_24
    invoke-virtual {v0, v2}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    invoke-virtual {v0, v2}, Landroid/app/Dialog;->setCancelable(Z)V

    sget-boolean v1, Lvh/m1;->a:Z

    invoke-static {p1}, Lvh/m1;->y(Landroid/app/Activity;)Z

    move-result p1

    if-eqz p1, :cond_36

    const p1, 0x7f0d01c4

    goto :goto_39

    :cond_36
    const p1, 0x7f0d01c3

    :goto_39
    invoke-virtual {v0, p1}, Landroidx/appcompat/app/w;->setContentView(I)V

    const p1, 0x7f0a1136

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iget-object v1, p0, Lsh/b3;->a:Ljava/lang/String;

    if-nez v1, :cond_4f

    const/16 v1, 0x8

    invoke-virtual {p1, v1}, Landroid/view/View;->setVisibility(I)V

    goto :goto_52

    :cond_4f
    invoke-virtual {p1, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_52
    const p1, 0x7f0a114d

    invoke-virtual {v0, p1}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Lsh/b3;->c:Landroid/widget/TextView;

    invoke-virtual {p0}, Lsh/b3;->b()V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    new-instance p1, Lah/m2;

    const/16 v1, 0x12

    invoke-direct {p1, v0, v1}, Lah/m2;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Lvh/e;->b(Lpc/a;)V

    return-void
.end method

.method public final b()V
    .registers 11

    const/4 v0, 0x0

    iget-object v1, p0, Lsh/b3;->b:Lpc/a;

    if-nez v1, :cond_e

    iget-object v1, p0, Lsh/b3;->c:Landroid/widget/TextView;

    if-nez v1, :cond_a

    move-object v1, v0

    :cond_a
    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_e
    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    if-eqz v2, :cond_40

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_20

    goto :goto_40

    :cond_20
    iget-object v2, p0, Lsh/b3;->c:Landroid/widget/TextView;

    if-nez v2, :cond_26

    move-object v3, v0

    goto :goto_27

    :cond_26
    move-object v3, v2

    :goto_27
    move-object v4, v1

    check-cast v4, Ljava/lang/Iterable;

    if-nez v2, :cond_2d

    goto :goto_2e

    :cond_2d
    move-object v0, v2

    :goto_2e
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0x38

    const-string v5, "\n"

    const-string v7, "\n"

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :cond_40
    :goto_40
    new-instance v0, Landroidx/appcompat/widget/r0;

    const/4 v1, 0x3

    invoke-direct {v0, p0, v1}, Landroidx/appcompat/widget/r0;-><init>(Ljava/lang/Object;I)V

    iget-object v1, p0, Lsh/b3;->d:Landroid/os/Handler;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    iput-object v0, p0, Lsh/b3;->e:Landroidx/appcompat/widget/r0;

    return-void
.end method

###### Class sh.b3.a (sh.b3$a)
.class public final Lsh/b3$a;
.super Landroidx/appcompat/app/w;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic f:Lsh/b3;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Lsh/b3;)V
    .registers 3

    iput-object p2, p0, Lsh/b3$a;->f:Lsh/b3;

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Landroidx/appcompat/app/w;-><init>(Landroid/content/Context;I)V

    return-void
.end method


# virtual methods
.method public final onKeyUp(ILandroid/view/KeyEvent;)Z
    .registers 5

    sget-object v0, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1f

    iget-object p1, p0, Lsh/b3$a;->f:Lsh/b3;

    iget-object p2, p1, Lsh/b3;->e:Landroidx/appcompat/widget/r0;

    if-eqz p2, :cond_1a

    iget-object v0, p1, Lsh/b3;->d:Landroid/os/Handler;

    invoke-virtual {v0, p2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    const/4 p2, 0x0

    iput-object p2, p1, Lsh/b3;->e:Landroidx/appcompat/widget/r0;

    :cond_1a
    invoke-virtual {p0}, Landroidx/appcompat/app/w;->dismiss()V

    const/4 p1, 0x1

    return p1

    :cond_1f
    invoke-super {p0, p1, p2}, Landroid/app/Dialog;->onKeyUp(ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
