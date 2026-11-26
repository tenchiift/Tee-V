###### Class sh.v (sh.v)
.class public final Lsh/v;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lcc/j<",
            "Ljava/lang/String;",
            "TT;>;>;"
        }
    .end annotation
.end field

.field public final b:Ljava/lang/String;

.field public final c:Z

.field public final d:I

.field public final e:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "TT;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public f:Landroid/widget/TextView;

.field public g:Landroid/widget/ListView;

.field public h:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public i:Landroid/widget/GridView;

.field public j:Landroid/widget/ArrayAdapter;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/widget/ArrayAdapter<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public k:Landroid/view/View;

.field public l:Landroid/view/View;

.field public m:Landroid/view/View;


# direct methods
.method public constructor <init>(Ljava/util/List;Ljava/lang/String;Lpc/l;I)V
    .registers 5

    and-int/lit8 p4, p4, 0x2

    if-eqz p4, :cond_5

    const/4 p2, 0x0

    :cond_5
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/v;->a:Ljava/util/List;

    iput-object p2, p0, Lsh/v;->b:Ljava/lang/String;

    const/4 p1, 0x1

    iput-boolean p1, p0, Lsh/v;->c:Z

    const/16 p1, 0x14

    iput p1, p0, Lsh/v;->d:I

    iput-object p3, p0, Lsh/v;->e:Lpc/l;

    return-void
.end method


# virtual methods
.method public final a(Z)V
    .registers 13
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    iget-object v0, p0, Lsh/v;->f:Landroid/widget/TextView;

    const/4 v1, 0x0

    if-nez v0, :cond_6

    move-object v0, v1

    :cond_6
    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v0

    iget-object v2, p0, Lsh/v;->k:Landroid/view/View;

    if-nez v2, :cond_13

    move-object v2, v1

    :cond_13
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x4

    const/4 v5, 0x0

    if-lez v3, :cond_1d

    const/4 v3, 0x0

    goto :goto_1e

    :cond_1d
    const/4 v3, 0x4

    :goto_1e
    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lsh/v;->l:Landroid/view/View;

    if-nez v2, :cond_26

    move-object v2, v1

    :cond_26
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v6, 0x2

    if-le v3, v6, :cond_2e

    const/4 v4, 0x0

    :cond_2e
    invoke-virtual {v2, v4}, Landroid/view/View;->setVisibility(I)V

    iget-object v2, p0, Lsh/v;->m:Landroid/view/View;

    if-nez v2, :cond_36

    move-object v2, v1

    :cond_36
    invoke-virtual {v2}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-nez v2, :cond_4c

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_4c

    iget-object v2, p0, Lsh/v;->m:Landroid/view/View;

    if-nez v2, :cond_47

    move-object v2, v1

    :cond_47
    const/16 v3, 0x8

    invoke-virtual {v2, v3}, Landroid/view/View;->setVisibility(I)V

    :cond_4c
    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v2

    iget-object v3, p0, Lsh/v;->a:Ljava/util/List;

    const/4 v4, 0x1

    if-nez v2, :cond_56

    goto :goto_92

    :cond_56
    check-cast v3, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_61
    :goto_61
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_91

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lcc/j;

    iget-boolean v9, p0, Lsh/v;->c:Z

    if-ne v9, v4, :cond_7b

    iget-object v8, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    invoke-static {v8, v0, v4}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v8

    goto :goto_85

    :cond_7b
    if-nez v9, :cond_8b

    iget-object v8, v8, Lcc/j;->a:Ljava/lang/Object;

    check-cast v8, Ljava/lang/CharSequence;

    invoke-static {v8, v0, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v8

    :goto_85
    if-eqz v8, :cond_61

    invoke-virtual {v2, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_61

    :cond_8b
    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1

    :cond_91
    move-object v3, v2

    :goto_92
    check-cast v3, Ljava/lang/Iterable;

    new-instance v2, Ldc/r;

    invoke-direct {v2, v3}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v7, Llh/s;

    const/4 v8, 0x1

    invoke-direct {v7, v0, v8}, Llh/s;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v7}, Lwc/q;->B(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    new-instance v7, Lah/k4;

    const/16 v8, 0x9

    invoke-direct {v7, v0, v8}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    invoke-static {v2, v7}, Lwc/q;->D(Lwc/h;Lpc/l;)Lwc/f;

    move-result-object v2

    new-instance v7, Log/q;

    const/4 v8, 0x7

    invoke-direct {v7, v8}, Log/q;-><init>(I)V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    new-instance v9, Lwc/b;

    new-instance v10, Lwc/f$a;

    invoke-direct {v10, v2}, Lwc/f$a;-><init>(Lwc/f;)V

    invoke-direct {v9, v10, v7}, Lwc/b;-><init>(Ljava/util/Iterator;Log/q;)V

    :goto_c3
    invoke-virtual {v9}, Ldc/c;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_d1

    invoke-virtual {v9}, Ldc/c;->next()Ljava/lang/Object;

    move-result-object v2

    invoke-virtual {v8, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_c3

    :cond_d1
    invoke-static {v8}, Ldc/p;->R(Ljava/util/List;)V

    invoke-virtual {v8}, Ljava/util/ArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-nez v7, :cond_e1

    sget-object v2, Ldc/u;->a:Ldc/u;

    goto :goto_107

    :cond_e1
    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-nez v8, :cond_f0

    invoke-static {v7}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    goto :goto_107

    :cond_f0
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_f8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_106

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    invoke-virtual {v8, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_f8

    :cond_106
    move-object v2, v8

    :goto_107
    if-eqz p1, :cond_158

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v7

    if-ne v7, v4, :cond_158

    instance-of v7, v3, Ljava/util/Collection;

    if-eqz v7, :cond_11d

    move-object v7, v3

    check-cast v7, Ljava/util/Collection;

    invoke-interface {v7}, Ljava/util/Collection;->isEmpty()Z

    move-result v7

    if-eqz v7, :cond_11d

    goto :goto_136

    :cond_11d
    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_121
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_136

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lcc/j;

    iget-object v8, v8, Lcc/j;->a:Ljava/lang/Object;

    invoke-static {v8, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_121

    const/4 v4, 0x0

    :cond_136
    :goto_136
    if-eqz v4, :cond_158

    iget-object v3, p0, Lsh/v;->f:Landroid/widget/TextView;

    if-nez v3, :cond_13d

    goto :goto_13e

    :cond_13d
    move-object v1, v3

    :goto_13e
    invoke-interface {v2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {p0, p1}, Lsh/v;->a(Z)V

    return-void

    :cond_158
    iget-object p1, p0, Lsh/v;->h:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_15d

    move-object p1, v1

    :cond_15d
    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->clear()V

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result p1

    if-nez p1, :cond_19d

    iget-object p1, p0, Lsh/v;->h:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_16b

    move-object p1, v1

    :cond_16b
    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v3}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v4

    invoke-direct {v0, v4}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_178
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_18c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lcc/j;

    iget-object v4, v4, Lcc/j;->a:Ljava/lang/Object;

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_178

    :cond_18c
    invoke-static {v0}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    iget v3, p0, Lsh/v;->d:I

    invoke-static {v0, v3}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    :cond_19d
    iget-object p1, p0, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_1a2

    move-object p1, v1

    :cond_1a2
    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->clear()V

    iget-object p1, p0, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_1aa

    move-object p1, v1

    :cond_1aa
    check-cast v2, Ljava/lang/Iterable;

    new-instance v0, Ljava/util/ArrayList;

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v0, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_1b9
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1d3

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-string v4, " "

    invoke-static {v3, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_1cf

    const-string v3, "\u2423"

    :cond_1cf
    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1b9

    :cond_1d3
    invoke-virtual {p1, v0}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    iget-object p1, p0, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_1db

    move-object p1, v1

    :cond_1db
    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p1

    if-lez p1, :cond_245

    iget-object p1, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez p1, :cond_1e6

    move-object p1, v1

    :cond_1e6
    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    iget-object p1, p0, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_1ee

    move-object p1, v1

    :cond_1ee
    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p1

    iget-object v0, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez v0, :cond_1f7

    move-object v0, v1

    :cond_1f7
    invoke-virtual {v0}, Landroid/widget/GridView;->getNumColumns()I

    move-result v0

    if-gt p1, v0, :cond_211

    iget-object p1, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez p1, :cond_202

    move-object p1, v1

    :cond_202
    iget-object v0, p0, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    if-nez v0, :cond_207

    goto :goto_208

    :cond_207
    move-object v1, v0

    :goto_208
    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result v0

    div-int/2addr v0, v6

    invoke-virtual {p1, v0}, Landroid/widget/GridView;->setSelection(I)V

    return-void

    :cond_211
    iget-object p1, p0, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_216

    move-object p1, v1

    :cond_216
    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p1

    iget-object v0, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez v0, :cond_21f

    move-object v0, v1

    :cond_21f
    invoke-virtual {v0}, Landroid/widget/GridView;->getNumColumns()I

    move-result v0

    div-int/2addr p1, v0

    div-int/2addr p1, v6

    iget-object v0, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez v0, :cond_22b

    move-object v2, v1

    goto :goto_22c

    :cond_22b
    move-object v2, v0

    :goto_22c
    if-nez v0, :cond_22f

    move-object v0, v1

    :cond_22f
    invoke-virtual {v0}, Landroid/widget/GridView;->getNumColumns()I

    move-result v0

    mul-int v0, v0, p1

    iget-object p1, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez p1, :cond_23a

    goto :goto_23b

    :cond_23a
    move-object v1, p1

    :goto_23b
    invoke-virtual {v1}, Landroid/widget/GridView;->getNumColumns()I

    move-result p1

    div-int/2addr p1, v6

    add-int/2addr p1, v0

    invoke-virtual {v2, p1}, Landroid/widget/GridView;->setSelection(I)V

    return-void

    :cond_245
    iget-object p1, p0, Lsh/v;->h:Landroid/widget/ArrayAdapter;

    if-nez p1, :cond_24a

    move-object p1, v1

    :cond_24a
    invoke-virtual {p1}, Landroid/widget/ArrayAdapter;->getCount()I

    move-result p1

    if-lez p1, :cond_259

    iget-object p1, p0, Lsh/v;->g:Landroid/widget/ListView;

    if-nez p1, :cond_255

    goto :goto_256

    :cond_255
    move-object v1, p1

    :goto_256
    invoke-virtual {v1}, Landroid/view/View;->requestFocus()Z

    :cond_259
    return-void
.end method

.method public final b(Landroidx/fragment/app/FragmentActivity;)V
    .registers 11
    .annotation build Landroid/annotation/SuppressLint;
        value = {
            "SetTextI18n"
        }
    .end annotation

    iget-object v0, p0, Lsh/v;->a:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v1, 0x0

    if-eqz v0, :cond_1c

    sget-boolean v0, Lvh/m1;->a:Z

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130197

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_1c
    new-instance v0, Landroidx/appcompat/app/w;

    const/4 v2, 0x0

    invoke-direct {v0, p1, v2}, Landroidx/appcompat/app/w;-><init>(Landroid/content/Context;I)V

    sget-object v3, Lkg/g3;->d4:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lkg/g3;->l(Z)Z

    move-result v3

    const/4 v5, 0x2

    if-eqz v3, :cond_35

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_35

    invoke-virtual {v3, v5}, Landroid/view/Window;->clearFlags(I)V

    :cond_35
    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_43

    new-instance v6, Landroid/graphics/drawable/ColorDrawable;

    invoke-direct {v6, v2}, Landroid/graphics/drawable/ColorDrawable;-><init>(I)V

    invoke-virtual {v3, v6}, Landroid/view/Window;->setBackgroundDrawable(Landroid/graphics/drawable/Drawable;)V

    :cond_43
    invoke-virtual {v0, v4}, Landroid/app/Dialog;->setCancelable(Z)V

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->requestWindowFeature(I)Z

    const v3, 0x7f0d01dc

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->setContentView(I)V

    invoke-virtual {v0}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v3

    if-eqz v3, :cond_59

    const/4 v6, -0x1

    invoke-virtual {v3, v6, v6}, Landroid/view/Window;->setLayout(II)V

    :cond_59
    const v3, 0x7f0a0a25

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    const/16 v6, 0x8

    if-eqz v3, :cond_7e

    sget-boolean v7, Lvh/m1;->a:Z

    new-array v7, v4, [Landroid/view/View;

    aput-object v3, v7, v2

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v7, Lcom/google/android/material/datepicker/p;

    invoke-direct {v7, v0, v5}, Lcom/google/android/material/datepicker/p;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    invoke-virtual {v3}, Landroid/view/View;->isInTouchMode()Z

    move-result v7

    if-nez v7, :cond_7e

    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    :cond_7e
    const v3, 0x7f0a0a2d

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lsh/v;->m:Landroid/view/View;

    const v3, 0x7f0a035c

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lsh/v;->k:Landroid/view/View;

    if-nez v3, :cond_93

    move-object v3, v1

    :cond_93
    sget-boolean v7, Lvh/m1;->a:Z

    new-array v7, v4, [Landroid/view/View;

    aput-object v3, v7, v2

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v7, Lcom/google/android/material/datepicker/q;

    const/4 v8, 0x3

    invoke-direct {v7, p0, v8}, Lcom/google/android/material/datepicker/q;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0a035f

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    iput-object v3, p0, Lsh/v;->l:Landroid/view/View;

    if-nez v3, :cond_b1

    move-object v3, v1

    :cond_b1
    new-array v4, v4, [Landroid/view/View;

    aput-object v3, v4, v2

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Lcom/applovin/impl/e9;

    invoke-direct {v4, p0, v5}, Lcom/applovin/impl/e9;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v3, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v3, 0x7f0a0fe5

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iget-object v4, p0, Lsh/v;->b:Ljava/lang/String;

    if-nez v4, :cond_d4

    if-nez v3, :cond_d0

    move-object v3, v1

    :cond_d0
    invoke-virtual {v3, v6}, Landroid/view/View;->setVisibility(I)V

    goto :goto_da

    :cond_d4
    if-nez v3, :cond_d7

    move-object v3, v1

    :cond_d7
    invoke-virtual {v3, v4}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    :goto_da
    const v3, 0x7f0a0fd7

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/TextView;

    iput-object v3, p0, Lsh/v;->f:Landroid/widget/TextView;

    const v3, 0x7f0a02c1

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/ListView;

    iput-object v3, p0, Lsh/v;->g:Landroid/widget/ListView;

    new-instance v3, Landroid/widget/ArrayAdapter;

    const v4, 0x7f0d01bb

    invoke-direct {v3, p1, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lsh/v;->h:Landroid/widget/ArrayAdapter;

    iget-object v4, p0, Lsh/v;->g:Landroid/widget/ListView;

    if-nez v4, :cond_ff

    move-object v4, v1

    :cond_ff
    invoke-virtual {v4, v3}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v3, p0, Lsh/v;->g:Landroid/widget/ListView;

    if-nez v3, :cond_107

    move-object v3, v1

    :cond_107
    new-instance v4, Lsh/s;

    invoke-direct {v4, p0, v0}, Lsh/s;-><init>(Lsh/v;Landroidx/appcompat/app/w;)V

    invoke-virtual {v3, v4}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    const v3, 0x7f0a02bf

    invoke-virtual {v0, v3}, Landroidx/appcompat/app/w;->findViewById(I)Landroid/view/View;

    move-result-object v3

    check-cast v3, Landroid/widget/GridView;

    iput-object v3, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez v3, :cond_11e

    move-object v4, v1

    goto :goto_11f

    :cond_11e
    move-object v4, v3

    :goto_11f
    if-nez v3, :cond_122

    move-object v3, v1

    :cond_122
    invoke-virtual {v3}, Landroid/view/View;->isInTouchMode()Z

    move-result v3

    if-eqz v3, :cond_12a

    const/4 v3, 0x5

    goto :goto_12b

    :cond_12a
    const/4 v3, 0x7

    :goto_12b
    invoke-virtual {v4, v3}, Landroid/widget/GridView;->setNumColumns(I)V

    new-instance v3, Landroid/widget/ArrayAdapter;

    const v4, 0x7f0d01ba

    invoke-direct {v3, p1, v4}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object v3, p0, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    iget-object p1, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez p1, :cond_13d

    move-object p1, v1

    :cond_13d
    invoke-virtual {p1, v3}, Landroid/widget/GridView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object p1, p0, Lsh/v;->i:Landroid/widget/GridView;

    if-nez p1, :cond_145

    goto :goto_146

    :cond_145
    move-object v1, p1

    :goto_146
    new-instance p1, Lsh/t;

    invoke-direct {p1, p0}, Lsh/t;-><init>(Lsh/v;)V

    invoke-virtual {v1, p1}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    new-instance p1, Lsh/u;

    invoke-direct {p1, p0}, Lsh/u;-><init>(Lsh/v;)V

    invoke-virtual {v0, p1}, Landroid/app/Dialog;->setOnKeyListener(Landroid/content/DialogInterface$OnKeyListener;)V

    invoke-virtual {v0}, Landroid/app/Dialog;->show()V

    new-instance p1, Lah/i4;

    const/16 v1, 0xc

    invoke-direct {p1, v0, v1}, Lah/i4;-><init>(Ljava/lang/Object;I)V

    invoke-static {p1}, Lvh/e;->b(Lpc/a;)V

    invoke-virtual {p0, v2}, Lsh/v;->a(Z)V

    return-void
.end method

###### Class sh.s (sh.s)
.class public final synthetic Lsh/s;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Lsh/v;

.field public final synthetic b:Landroidx/appcompat/app/w;


# direct methods
.method public synthetic constructor <init>(Lsh/v;Landroidx/appcompat/app/w;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/s;->a:Lsh/v;

    iput-object p2, p0, Lsh/s;->b:Landroidx/appcompat/app/w;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 7

    iget-object p1, p0, Lsh/s;->a:Lsh/v;

    iget-object p2, p1, Lsh/v;->h:Landroid/widget/ArrayAdapter;

    const/4 p4, 0x0

    if-nez p2, :cond_8

    move-object p2, p4

    :cond_8
    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_12

    const-string p2, ""

    :cond_12
    iget-object p3, p1, Lsh/v;->a:Ljava/util/List;

    check-cast p3, Ljava/lang/Iterable;

    invoke-interface {p3}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p3

    :cond_1a
    invoke-interface {p3}, Ljava/util/Iterator;->hasNext()Z

    move-result p5

    if-eqz p5, :cond_32

    invoke-interface {p3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p5

    move-object v0, p5

    check-cast v0, Lcc/j;

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-static {v0, p2}, Lxc/l;->r(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1a

    move-object p4, p5

    :cond_32
    check-cast p4, Lcc/j;

    if-nez p4, :cond_37

    return-void

    :cond_37
    iget-object p2, p0, Lsh/s;->b:Landroidx/appcompat/app/w;

    invoke-virtual {p2}, Landroidx/appcompat/app/w;->dismiss()V

    iget-object p1, p1, Lsh/v;->e:Lpc/l;

    iget-object p2, p4, Lcc/j;->b:Ljava/lang/Object;

    invoke-interface {p1, p2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

###### Class sh.t (sh.t)
.class public final synthetic Lsh/t;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Lsh/v;


# direct methods
.method public synthetic constructor <init>(Lsh/v;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/t;->a:Lsh/v;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 6

    iget-object p1, p0, Lsh/t;->a:Lsh/v;

    iget-object p2, p1, Lsh/v;->j:Landroid/widget/ArrayAdapter;

    const/4 p4, 0x0

    if-nez p2, :cond_8

    move-object p2, p4

    :cond_8
    invoke-virtual {p2, p3}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-nez p2, :cond_12

    const-string p2, ""

    :cond_12
    const-string p3, "\u2423"

    invoke-virtual {p2, p3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p3

    if-eqz p3, :cond_1c

    const-string p2, " "

    :cond_1c
    iget-object p3, p1, Lsh/v;->f:Landroid/widget/TextView;

    if-nez p3, :cond_22

    move-object p5, p4

    goto :goto_23

    :cond_22
    move-object p5, p3

    :goto_23
    if-nez p3, :cond_26

    goto :goto_27

    :cond_26
    move-object p4, p3

    :goto_27
    invoke-virtual {p4}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p3

    new-instance p4, Ljava/lang/StringBuilder;

    invoke-direct {p4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p4, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p4, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p5, p2}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/4 p2, 0x1

    invoke-virtual {p1, p2}, Lsh/v;->a(Z)V

    return-void
.end method

###### Class sh.u (sh.u)
.class public final synthetic Lsh/u;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic a:Lsh/v;


# direct methods
.method public synthetic constructor <init>(Lsh/v;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/u;->a:Lsh/v;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .registers 8

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getAction()I

    move-result p1

    const/4 v0, 0x0

    if-nez p1, :cond_92

    invoke-virtual {p3}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result p1

    if-eqz p1, :cond_f

    goto/16 :goto_92

    :cond_f
    sget-object p1, Lvh/k0;->b:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92

    sget-object p1, Lvh/k0;->a:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_92

    sget-object p1, Lvh/k0;->c:Ljava/util/Set;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {p1, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_34

    goto :goto_92

    :cond_34
    const/16 p1, 0x43

    iget-object v1, p0, Lsh/u;->a:Lsh/v;

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne p2, p1, :cond_61

    iget-object p1, v1, Lsh/v;->f:Landroid/widget/TextView;

    if-nez p1, :cond_41

    move-object p1, v3

    :cond_41
    invoke-virtual {p1}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p1

    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    if-lez p2, :cond_60

    iget-object p2, v1, Lsh/v;->f:Landroid/widget/TextView;

    if-nez p2, :cond_50

    goto :goto_51

    :cond_50
    move-object v3, p2

    :goto_51
    invoke-interface {p1}, Ljava/lang/CharSequence;->length()I

    move-result p2

    sub-int/2addr p2, v2

    invoke-static {p1, p2}, Lxc/o;->q0(Ljava/lang/CharSequence;I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v0}, Lsh/v;->a(Z)V

    :cond_60
    return v2

    :cond_61
    invoke-virtual {p3}, Landroid/view/KeyEvent;->getUnicodeChar()I

    move-result p1

    if-nez p1, :cond_68

    goto :goto_92

    :cond_68
    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    iget-object p2, v1, Lsh/v;->f:Landroid/widget/TextView;

    if-nez p2, :cond_73

    move-object p3, v3

    goto :goto_74

    :cond_73
    move-object p3, p2

    :goto_74
    if-nez p2, :cond_77

    goto :goto_78

    :cond_77
    move-object v3, p2

    :goto_78
    invoke-virtual {v3}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object p2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1, v0}, Lsh/v;->a(Z)V

    return v2

    :cond_92
    :goto_92
    return v0
.end method
