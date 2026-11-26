###### Class uh.i (uh.i)
.class public final Luh/i;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Dialog;

.field public final b:Landroid/widget/TextView;

.field public final c:Landroid/view/View;

.field public final d:Landroid/widget/LinearLayout;

.field public final e:Ljava/util/ArrayList;

.field public final f:Luh/c;

.field public final g:Ljava/util/ArrayList;

.field public final h:Landroid/view/View;

.field public final i:Landroid/view/View;

.field public final j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

.field public final k:Landroid/view/View;

.field public final l:Landroid/view/View;

.field public final m:Landroid/widget/TextView;

.field public final n:Landroid/view/View;

.field public final o:Landroid/view/View;


# direct methods
.method public constructor <init>(Lsh/w4;)V
    .registers 16

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a05f0

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    check-cast v0, Landroid/widget/TextView;

    iput-object v0, p0, Luh/i;->b:Landroid/widget/TextView;

    const v0, 0x7f0a12a4

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    iput-object v0, p0, Luh/i;->c:Landroid/view/View;

    const v0, 0x7f0a120a

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/LinearLayout;

    iput-object p1, p0, Luh/i;->d:Landroid/widget/LinearLayout;

    const p1, 0x7f0a0aec

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    const v0, 0x7f0a0aed

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const v1, 0x7f0a0aee

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const v2, 0x7f0a0aef

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v3, 0x4

    new-array v4, v3, [Ljava/lang/Integer;

    const/4 v5, 0x0

    aput-object p1, v4, v5

    const/4 p1, 0x1

    aput-object v0, v4, p1

    const/4 v0, 0x2

    aput-object v1, v4, v0

    const/4 v1, 0x3

    aput-object v2, v4, v1

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    check-cast v2, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v6

    invoke-direct {v4, v6}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_62
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_7d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/Number;

    invoke-virtual {v6}, Ljava/lang/Number;->intValue()I

    move-result v6

    new-instance v7, Luh/b;

    iget-object v8, p0, Luh/i;->a:Landroid/app/Dialog;

    invoke-direct {v7, v8, v6}, Luh/b;-><init>(Landroid/app/Dialog;I)V

    invoke-virtual {v4, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_62

    :cond_7d
    iput-object v4, p0, Luh/i;->e:Ljava/util/ArrayList;

    new-instance v2, Luh/c;

    iget-object v4, p0, Luh/i;->a:Landroid/app/Dialog;

    invoke-direct {v2, v4}, Luh/c;-><init>(Landroid/app/Dialog;)V

    iput-object v2, p0, Luh/i;->f:Luh/c;

    const v2, 0x7f0a0af0

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const v4, 0x7f0a0af1

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const v6, 0x7f0a0af2

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const v7, 0x7f0a0af3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const v8, 0x7f0a0af4

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const v9, 0x7f0a0af5

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    const v10, 0x7f0a0af6

    invoke-static {v10}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v10

    const v11, 0x7f0a0af7

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const v12, 0x7f0a0af8

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    const/16 v13, 0x9

    new-array v13, v13, [Ljava/lang/Integer;

    aput-object v2, v13, v5

    aput-object v4, v13, p1

    aput-object v6, v13, v0

    aput-object v7, v13, v1

    aput-object v8, v13, v3

    const/4 p1, 0x5

    aput-object v9, v13, p1

    const/4 p1, 0x6

    aput-object v10, v13, p1

    const/4 p1, 0x7

    aput-object v11, v13, p1

    const/16 p1, 0x8

    aput-object v12, v13, p1

    invoke-static {v13}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {p1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-direct {v0, v1}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_f5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_110

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    new-instance v2, Luh/b;

    iget-object v3, p0, Luh/i;->a:Landroid/app/Dialog;

    invoke-direct {v2, v3, v1}, Luh/b;-><init>(Landroid/app/Dialog;I)V

    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f5

    :cond_110
    iput-object v0, p0, Luh/i;->g:Ljava/util/ArrayList;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a0947

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/i;->h:Landroid/view/View;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a0946

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/i;->i:Landroid/view/View;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a0948

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iput-object p1, p0, Luh/i;->j:Lstudio/scillarium/ottnavigator/ui/views/ShowDescriptionView;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a12a7

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/i;->k:Landroid/view/View;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a12a8

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/i;->l:Landroid/view/View;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a12a3

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Luh/i;->m:Landroid/widget/TextView;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a12a6

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/i;->n:Landroid/view/View;

    iget-object p1, p0, Luh/i;->a:Landroid/app/Dialog;

    const v0, 0x7f0a12a5

    invoke-virtual {p1, v0}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/i;->o:Landroid/view/View;

    return-void
.end method
