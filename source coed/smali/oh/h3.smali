###### Class oh.h3 (oh.h3)
.class public final Loh/h3;
.super Lsh/d;


# instance fields
.field public e:Landroid/widget/ListView;

.field public f:Loh/h3$a;

.field public g:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

.field public final h:Lcc/n;

.field public final i:Lcc/n;


# direct methods
.method public constructor <init>()V
    .registers 3

    const/16 v0, 0xc

    invoke-direct {p0, v0}, Lsh/d;-><init>(I)V

    new-instance v0, Lah/q1;

    const/4 v1, 0x4

    invoke-direct {v0, p0, v1}, Lah/q1;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Loh/h3;->h:Lcc/n;

    new-instance v0, Loh/z2;

    const/4 v1, 0x0

    invoke-direct {v0, p0, v1}, Loh/z2;-><init>(Loh/h3;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Loh/h3;->i:Lcc/n;

    return-void
.end method

.method public static o(Loh/h3;Landroid/app/Activity;)V
    .registers 2

    invoke-super {p0}, Lsh/d;->d()V

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lkg/v0;->g(Landroid/app/Activity;Z)V

    return-void
.end method

.method public static p(Loh/h3;Landroid/app/Activity;)V
    .registers 2

    invoke-super {p0}, Lsh/d;->d()V

    const/4 p0, 0x0

    invoke-static {p1, p0}, Lkg/v0;->g(Landroid/app/Activity;Z)V

    return-void
.end method

.method public static q(Lkotlin/jvm/internal/w;Loh/h3;Landroid/app/Activity;ILandroid/view/KeyEvent;)Z
    .registers 8

    const-wide v0, 0x763a00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x764700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result v0

    const/16 v1, 0x15

    const/4 v2, 0x1

    if-nez v0, :cond_26

    invoke-virtual {p4}, Landroid/view/KeyEvent;->getRepeatCount()I

    move-result v0

    if-nez v0, :cond_26

    if-ne p3, v1, :cond_26

    iput-boolean v2, p0, Lkotlin/jvm/internal/w;->a:Z

    return v2

    :cond_26
    invoke-virtual {p4}, Landroid/view/KeyEvent;->getAction()I

    move-result p4

    const/4 v0, 0x0

    if-ne p4, v2, :cond_3a

    if-ne p3, v1, :cond_3a

    iget-boolean p0, p0, Lkotlin/jvm/internal/w;->a:Z

    if-eqz p0, :cond_3a

    invoke-super {p1}, Lsh/d;->d()V

    invoke-static {p2, v0}, Lkg/v0;->g(Landroid/app/Activity;Z)V

    return v2

    :cond_3a
    return v0
.end method


# virtual methods
.method public final h()I
    .registers 2

    const v0, 0x7f0d01a7

    return v0
.end method

.method public final m(Landroid/app/Activity;)V
    .registers 16

    const-wide v0, 0x754900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_f

    return-void

    :cond_f
    invoke-super {p0, p1}, Lsh/d;->m(Landroid/app/Activity;)V

    new-instance v0, Lkotlin/jvm/internal/w;

    invoke-direct {v0}, Lkotlin/jvm/internal/w;-><init>()V

    new-instance v1, Loh/c3;

    invoke-direct {v1, v0, p0, p1}, Loh/c3;-><init>(Lkotlin/jvm/internal/w;Loh/h3;Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    const/4 v3, 0x0

    if-eqz v0, :cond_22

    goto :goto_23

    :cond_22
    move-object v0, v3

    :goto_23
    const v4, 0x7f0a0be4

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    sget-boolean v4, Lkg/a;->a:Z

    new-instance v4, Loh/p2;

    const/4 v5, 0x1

    invoke-direct {v4, v5, p0, p1}, Loh/p2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-instance v4, Loh/e3;

    invoke-direct {v4, v1}, Loh/e3;-><init>(Loh/c3;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    sget-boolean v4, Lvh/m1;->a:Z

    new-array v4, v5, [Landroid/view/View;

    const/4 v6, 0x0

    aput-object v0, v4, v6

    invoke-static {v4}, Lvh/m1;->a([Landroid/view/View;)V

    iget-object v0, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v0, :cond_4c

    goto :goto_4d

    :cond_4c
    move-object v0, v3

    :goto_4d
    const v4, 0x7f0a04ec

    invoke-virtual {v0, v4}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v0

    new-instance v4, Ljg/v1;

    invoke-direct {v4, v5, p0, p1}, Ljg/v1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    const v0, 0x7f1304bc

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const v4, 0x7f1304bd

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/4 v7, 0x2

    new-array v8, v7, [Ljava/lang/Integer;

    aput-object v0, v8, v6

    aput-object v4, v8, v5

    invoke-static {v8}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    move-object v8, v0

    check-cast v8, Ljava/lang/Iterable;

    const-wide v9, 0x755200000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v12, Lkg/t1;

    const/16 v0, 0x1d

    invoke-direct {v12, v0}, Lkg/t1;-><init>(I)V

    const/16 v13, 0x1e

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v13}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v0

    iget-object v4, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v4, :cond_95

    goto :goto_96

    :cond_95
    move-object v4, v3

    :goto_96
    const v8, 0x7f0a0efc

    invoke-virtual {v4, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Landroid/widget/TextView;

    invoke-virtual {v4, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v4, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v4, :cond_a7

    goto :goto_a8

    :cond_a7
    move-object v4, v3

    :goto_a8
    const v8, 0x7f0a0be7

    invoke-virtual {v4, v8}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    iput-object v4, p0, Loh/h3;->g:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-eqz v4, :cond_ba

    const/16 v8, 0x3d

    invoke-virtual {v4, v8}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    :cond_ba
    invoke-static {v3}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v4

    if-nez v4, :cond_dc

    iget-object v4, p0, Loh/h3;->g:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-eqz v4, :cond_dc

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    const v9, 0x7f13045b

    invoke-virtual {v8, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x755500000000L

    invoke-static {v9, v10, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4, v8, v5}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_dc
    iget-object v4, p0, Loh/h3;->g:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-eqz v4, :cond_e8

    new-instance v8, Lcom/applovin/impl/ya;

    invoke-direct {v8, p1, v7}, Lcom/applovin/impl/ya;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v8}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    :cond_e8
    iget-object v4, p0, Loh/h3;->g:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    new-array v7, v5, [Landroid/view/View;

    aput-object v4, v7, v6

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    iget-object v4, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v4, :cond_f6

    goto :goto_f7

    :cond_f6
    move-object v4, v3

    :goto_f7
    const v7, 0x7f0a0efa

    invoke-virtual {v4, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const-wide v7, 0x756400000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Loh/f3;

    invoke-direct {v7, p1, v0, p0}, Loh/f3;-><init>(Landroid/app/Activity;Ljava/lang/String;Loh/h3;)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v7, v5, [Landroid/view/View;

    aput-object v4, v7, v6

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    new-instance v4, Loh/h3$a;

    invoke-static {p1}, Landroid/view/LayoutInflater;->from(Landroid/content/Context;)Landroid/view/LayoutInflater;

    move-result-object v7

    const-wide v8, 0x757600000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v4, p0, v7, p1}, Loh/h3$a;-><init>(Loh/h3;Landroid/view/LayoutInflater;Landroid/app/Activity;)V

    iput-object v4, p0, Loh/h3;->f:Loh/h3$a;

    iget-object v4, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v4, :cond_12d

    goto :goto_12e

    :cond_12d
    move-object v4, v3

    :goto_12e
    const v7, 0x7f0a0efb

    invoke-virtual {v4, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    const-wide v7, 0x758000000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v4, Landroid/widget/ListView;

    iput-object v4, p0, Loh/h3;->e:Landroid/widget/ListView;

    iget-object v7, p0, Loh/h3;->f:Loh/h3$a;

    if-nez v7, :cond_14e

    const-wide v7, 0x759700000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v3

    :cond_14e
    invoke-virtual {v4, v7}, Landroid/widget/ListView;->setAdapter(Landroid/widget/ListAdapter;)V

    iget-object v4, p0, Loh/h3;->e:Landroid/widget/ListView;

    if-nez v4, :cond_15e

    const-wide v7, 0x759f00000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v4, v3

    :cond_15e
    new-instance v7, Loh/g3;

    invoke-direct {v7, p0, p1}, Loh/g3;-><init>(Loh/h3;Landroid/app/Activity;)V

    invoke-virtual {v4, v7}, Landroid/widget/AdapterView;->setOnItemClickListener(Landroid/widget/AdapterView$OnItemClickListener;)V

    iget-object v4, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v4, :cond_16b

    goto :goto_16c

    :cond_16b
    move-object v4, v3

    :goto_16c
    const v7, 0x7f0a0be5

    invoke-virtual {v4, v7}, Landroid/app/Dialog;->findViewById(I)Landroid/view/View;

    move-result-object v4

    check-cast v4, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    invoke-static {}, Lvh/m1;->n()Z

    move-result v7

    if-eqz v7, :cond_17d

    const/4 v7, 0x0

    goto :goto_17f

    :cond_17d
    const/16 v7, 0x8

    :goto_17f
    invoke-virtual {v4, v7}, Landroid/view/View;->setVisibility(I)V

    const/16 v7, 0xe

    invoke-virtual {v4, v7}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->setIcon-QDZElBA(I)V

    invoke-static {v3}, Lvh/m1;->p(Landroid/view/View;)Z

    move-result v7

    if-nez v7, :cond_1a5

    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v8, 0x7f13043c

    invoke-virtual {v7, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x75a500000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v4, v7, v5}, Lstudio/scillarium/ottnavigator/ui/views/IconWithText;->a(Ljava/lang/String;Z)V

    :cond_1a5
    new-instance v7, Loh/m2;

    invoke-direct {v7, p1, v5}, Loh/m2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v7}, Landroid/view/View;->setOnClickListener(Landroid/view/View$OnClickListener;)V

    new-array v7, v5, [Landroid/view/View;

    aput-object v4, v7, v6

    invoke-static {v7}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {p0}, Loh/h3;->r()V

    iget-object v4, p0, Loh/h3;->e:Landroid/widget/ListView;

    if-nez v4, :cond_1c4

    const-wide v7, 0x75b400000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v4, v3

    :cond_1c4
    new-instance v2, Loh/w2;

    invoke-direct {v2, v1, v6}, Loh/w2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {v4, v2}, Landroid/view/View;->setOnKeyListener(Landroid/view/View$OnKeyListener;)V

    iget-object v1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_1d1

    goto :goto_1d2

    :cond_1d1
    move-object v1, v3

    :goto_1d2
    invoke-virtual {v1}, Lsh/w4;->show()V

    iget-object v1, p0, Lsh/d;->b:Lsh/w4;

    if-eqz v1, :cond_1da

    goto :goto_1db

    :cond_1da
    move-object v1, v3

    :goto_1db
    invoke-virtual {v1}, Landroid/app/Dialog;->getWindow()Landroid/view/Window;

    move-result-object v1

    if-eqz v1, :cond_1e5

    invoke-virtual {v1}, Landroid/view/Window;->getDecorView()Landroid/view/View;

    move-result-object v3

    :cond_1e5
    move-object v6, v3

    const/16 v1, 0x78

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->longValue()J

    move-result-wide v7

    const/4 v10, 0x0

    const/16 v11, 0x2c

    const/4 v9, 0x1

    invoke-static/range {v6 .. v11}, Lvh/e;->c(Landroid/view/View;JZZI)V

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    const-wide/16 v3, 0x3e8

    long-to-double v3, v3

    mul-double v1, v1, v3

    double-to-long v1, v1

    new-instance v3, Ljava/lang/ref/WeakReference;

    invoke-direct {v3, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    new-instance v4, Loh/h3$c;

    invoke-direct {v4, v3, p0, p1, v0}, Loh/h3$c;-><init>(Ljava/lang/ref/WeakReference;Loh/h3;Landroid/app/Activity;Ljava/lang/String;)V

    const-wide/16 v5, 0x0

    cmp-long p1, v1, v5

    if-gtz p1, :cond_223

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_223
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v4, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method public final n()I
    .registers 2

    const v0, 0x7f0d01a8

    return v0
.end method

.method public final r()V
    .registers 6

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    iget-object v1, p0, Loh/h3;->f:Loh/h3$a;

    const/4 v2, 0x0

    if-nez v1, :cond_10

    const-wide v3, 0x75b900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v1, v2

    :cond_10
    invoke-virtual {v1}, Landroid/widget/ArrayAdapter;->clear()V

    iget-object v1, p0, Loh/h3;->f:Loh/h3$a;

    if-nez v1, :cond_20

    const-wide v3, 0x75c100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_21

    :cond_20
    move-object v2, v1

    :goto_21
    sget-object v0, Log/a0;->a:Log/a0;

    sget-object v0, Log/a0;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/Collection;

    invoke-virtual {v2, v0}, Landroid/widget/ArrayAdapter;->addAll(Ljava/util/Collection;)V

    iget-object v0, p0, Loh/h3;->g:Lstudio/scillarium/ottnavigator/ui/views/IconWithText;

    if-eqz v0, :cond_3b

    invoke-static {}, Log/a0;->e()Z

    move-result v1

    if-eqz v1, :cond_36

    const/4 v1, 0x0

    goto :goto_38

    :cond_36
    const/16 v1, 0x8

    :goto_38
    invoke-virtual {v0, v1}, Landroid/view/View;->setVisibility(I)V

    :cond_3b
    return-void
.end method

.method public final s(Landroid/app/Activity;Ljava/lang/String;)V
    .registers 6

    const-wide v0, 0x75c900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_f

    return-void

    :cond_f
    new-instance v0, Lqh/a;

    new-instance v1, Lmg/s;

    const/4 v2, 0x2

    invoke-direct {v1, v2, p0, p1}, Lmg/s;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v0, p1, p0, v1}, Lqh/a;-><init>(Landroid/app/Activity;Loh/h3;Lmg/s;)V

    invoke-virtual {v0, p2}, Lqh/a;->a(Ljava/lang/String;)V

    return-void
.end method

###### Class oh.h3.a (oh.h3$a)
.class public final Loh/h3$a;
.super Landroid/widget/ArrayAdapter;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Landroid/widget/ArrayAdapter<",
        "Log/a0$a;",
        ">;"
    }
.end annotation


# instance fields
.field public final a:Landroid/view/LayoutInflater;

.field public final synthetic b:Loh/h3;


# direct methods
.method public constructor <init>(Loh/h3;Landroid/view/LayoutInflater;Landroid/app/Activity;)V
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/view/LayoutInflater;",
            "Landroid/app/Activity;",
            ")V"
        }
    .end annotation

    const-wide v0, 0x774100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x774400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, p0, Loh/h3$a;->b:Loh/h3;

    const/4 p1, 0x0

    invoke-direct {p0, p3, p1}, Landroid/widget/ArrayAdapter;-><init>(Landroid/content/Context;I)V

    iput-object p2, p0, Loh/h3$a;->a:Landroid/view/LayoutInflater;

    return-void
.end method


# virtual methods
.method public final getView(ILandroid/view/View;Landroid/view/ViewGroup;)Landroid/view/View;
    .registers 9

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    const-wide v1, 0x774d00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v1, 0x0

    const v2, 0x7f0a11a1

    if-nez p2, :cond_2a

    iget-object p2, p0, Loh/h3$a;->a:Landroid/view/LayoutInflater;

    const v3, 0x7f0d01a6

    invoke-virtual {p2, v3, p3, v1}, Landroid/view/LayoutInflater;->inflate(ILandroid/view/ViewGroup;Z)Landroid/view/View;

    move-result-object p2

    const-wide v3, 0x775400000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p3, Loh/h3$b;

    invoke-direct {p3, p2}, Loh/h3$b;-><init>(Landroid/view/View;)V

    invoke-virtual {p2, v2, p3}, Landroid/view/View;->setTag(ILjava/lang/Object;)V

    goto :goto_38

    :cond_2a
    invoke-virtual {p2, v2}, Landroid/view/View;->getTag(I)Ljava/lang/Object;

    move-result-object p3

    const-wide v2, 0x776100000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p3, Loh/h3$b;

    :goto_38
    sget-boolean v0, Lvh/m1;->a:Z

    const/4 v0, 0x1

    new-array v0, v0, [Landroid/view/View;

    aput-object p2, v0, v1

    invoke-static {v0}, Lvh/m1;->a([Landroid/view/View;)V

    invoke-virtual {p0, p1}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Log/a0$a;

    if-nez p1, :cond_4b

    return-object p2

    :cond_4b
    sget-object v0, Log/a0;->a:Log/a0;

    sget-object v0, Log/a0;->b:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v0

    const/4 v1, 0x2

    if-ge v0, v1, :cond_65

    iget-object v0, p0, Loh/h3$a;->b:Loh/h3;

    iget-object v0, v0, Loh/h3;->h:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_86

    :cond_65
    iget-boolean v0, p1, Log/a0$a;->k:Z

    if-eqz v0, :cond_78

    iget-object v0, p0, Loh/h3$a;->b:Loh/h3;

    iget-object v0, v0, Loh/h3;->i:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    goto :goto_86

    :cond_78
    iget-object v0, p0, Loh/h3$a;->b:Loh/h3;

    iget-object v0, v0, Loh/h3;->h:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    :goto_86
    iget-object v1, p3, Loh/h3$b;->a:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    invoke-virtual {v1, v0}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setColor(I)V

    iget-object v1, p3, Loh/h3$b;->a:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-boolean v2, p1, Log/a0$a;->k:Z

    invoke-static {v2}, Lvh/m1;->h(Z)I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v1, v2}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    iget-object v1, p3, Loh/h3$b;->b:Landroid/widget/TextView;

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setTextColor(I)V

    iget-object p3, p3, Loh/h3$b;->b:Landroid/widget/TextView;

    iget-object p1, p1, Log/a0$a;->d:Ljava/lang/String;

    invoke-virtual {p3, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-object p2
.end method

###### Class oh.h3.b (oh.h3$b)
.class public final Loh/h3$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:Lnet/steamcrafted/materialiconlib/MaterialIconView;

.field public final b:Landroid/widget/TextView;


# direct methods
.method public constructor <init>(Landroid/view/View;)V
    .registers 7

    const-wide v0, 0x744900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const v0, 0x7f0a0ef8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object v0

    const-wide v3, 0x744b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast v0, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iput-object v0, p0, Loh/h3$b;->a:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    const v0, 0x7f0a0ef9

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    const-wide v0, 0x745d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Loh/h3$b;->b:Landroid/widget/TextView;

    return-void
.end method

###### Class oh.h3.c (oh.h3$c)
.class public final Loh/h3$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Loh/h3;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Loh/h3;Landroid/app/Activity;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h3$c;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Loh/h3$c;->b:Loh/h3;

    iput-object p3, p0, Loh/h3$c;->c:Landroid/app/Activity;

    iput-object p4, p0, Loh/h3$c;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Loh/h3$c;->b:Loh/h3;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Loh/h3$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    if-eqz v2, :cond_39

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_39

    iget-object v2, v0, Loh/h3;->f:Loh/h3$a;

    if-nez v2, :cond_22

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const-wide v3, 0x744100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v1

    :cond_22
    invoke-virtual {v2}, Landroid/widget/BaseAdapter;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_39

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Loh/h3$d;

    iget-object v4, p0, Loh/h3$c;->c:Landroid/app/Activity;

    iget-object v5, p0, Loh/h3$c;->d:Ljava/lang/String;

    invoke-direct {v3, v4, v5, v0}, Loh/h3$d;-><init>(Landroid/app/Activity;Ljava/lang/String;Loh/h3;)V

    invoke-static {v2, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_36} :catch_37

    return-void

    :catch_37
    move-exception v0

    goto :goto_3a

    :cond_39
    return-void

    :goto_3a
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.h3.d (oh.h3$d)
.class public final Loh/h3$d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lpc/a<",
        "Lcc/r;",
        ">;"
    }
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Loh/h3;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/lang/String;Loh/h3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h3$d;->a:Landroid/app/Activity;

    iput-object p3, p0, Loh/h3$d;->b:Loh/h3;

    iput-object p2, p0, Loh/h3$d;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 12

    sget-object v0, Log/a0;->a:Log/a0;

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    const/4 v1, 0x0

    if-nez v0, :cond_65

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->g:Z

    if-nez v0, :cond_65

    sget-boolean v0, Lkg/a;->a:Z

    sget-object v0, Lvh/f1;->A:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    const-string v2, "#EXTM3U"

    invoke-static {v0, v2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_21
    :goto_21
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_65

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    const/16 v4, 0x1e

    :try_start_3b
    invoke-static {v3, v1, v1, v4}, Lbg/f;->a(Ljava/lang/String;Ljava/util/Map;Ljava/lang/Integer;I)Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_42

    goto :goto_21

    :cond_42
    const/4 v5, 0x0

    invoke-static {v4, v2, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v2

    if-eqz v2, :cond_21

    const-string v2, "_playlist"

    new-instance v4, Log/a0$a;

    sget-object v5, Lvh/f1;->B:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-static {v2}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v6

    invoke-direct {v4, v2, v5, v6}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    iput-object v3, v4, Log/a0$a;->e:Ljava/lang/String;

    const/4 v2, 0x1

    iput-boolean v2, v4, Log/a0$a;->k:Z
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_3b .. :try_end_61} :catch_63

    move-object v7, v4

    goto :goto_66

    :catch_63
    nop

    goto :goto_21

    :cond_65
    move-object v7, v1

    :goto_66
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    iget-object v9, p0, Loh/h3$d;->a:Landroid/app/Activity;

    if-eqz v9, :cond_7a

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, v9}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_7a
    move-object v6, v1

    new-instance v5, Loh/l3;

    iget-object v8, p0, Loh/h3$d;->b:Loh/h3;

    iget-object v10, p0, Loh/h3$d;->c:Ljava/lang/String;

    invoke-direct/range {v5 .. v10}, Loh/l3;-><init>(Ljava/lang/ref/WeakReference;Log/a0$a;Loh/h3;Landroid/app/Activity;Ljava/lang/String;)V

    const-wide/16 v0, 0x0

    cmp-long v4, v2, v0

    if-gtz v4, :cond_96

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_a1

    :cond_96
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_a1
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method

###### Class oh.h3.e (oh.h3$e)
.class public final Loh/h3$e;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/h3;


# direct methods
.method public constructor <init>(Loh/h3;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h3$e;->a:Loh/h3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/h3$e;->a:Loh/h3;

    invoke-virtual {v0}, Loh/h3;->r()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.h3.f (oh.h3$f)
.class public final Loh/h3$f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/h3;


# direct methods
.method public constructor <init>(Loh/h3;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h3$f;->a:Loh/h3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/h3$f;->a:Loh/h3;

    invoke-virtual {v0}, Loh/h3;->r()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.h3.g (oh.h3$g)
.class public final Loh/h3$g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Loh/h3;


# direct methods
.method public constructor <init>(Loh/h3;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/h3$g;->a:Loh/h3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Loh/h3$g;->a:Loh/h3;

    invoke-virtual {v0}, Loh/h3;->r()V
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_5} :catch_6

    return-void

    :catch_6
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.e3 (oh.e3)
.class public final synthetic Loh/e3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnKeyListener;


# instance fields
.field public final synthetic a:Loh/c3;


# direct methods
.method public synthetic constructor <init>(Loh/c3;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/e3;->a:Loh/c3;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/view/View;ILandroid/view/KeyEvent;)Z
    .registers 5

    iget-object v0, p0, Loh/e3;->a:Loh/c3;

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p2

    invoke-virtual {v0, p1, p2, p3}, Loh/c3;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    return p1
.end method

###### Class oh.f3 (oh.f3)
.class public final synthetic Loh/f3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:Loh/h3;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;Ljava/lang/String;Loh/h3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Loh/f3;->a:Loh/h3;

    iput-object p1, p0, Loh/f3;->b:Landroid/app/Activity;

    iput-object p2, p0, Loh/f3;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 4

    iget-object p1, p0, Loh/f3;->b:Landroid/app/Activity;

    iget-object v0, p0, Loh/f3;->c:Ljava/lang/String;

    iget-object v1, p0, Loh/f3;->a:Loh/h3;

    invoke-virtual {v1, p1, v0}, Loh/h3;->s(Landroid/app/Activity;Ljava/lang/String;)V

    return-void
.end method

###### Class oh.g3 (oh.g3)
.class public final synthetic Loh/g3;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/widget/AdapterView$OnItemClickListener;


# instance fields
.field public final synthetic a:Loh/h3;

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Loh/h3;Landroid/app/Activity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/g3;->a:Loh/h3;

    iput-object p2, p0, Loh/g3;->b:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final onItemClick(Landroid/widget/AdapterView;Landroid/view/View;IJ)V
    .registers 30

    move-object/from16 v0, p0

    iget-object v1, v0, Loh/g3;->a:Loh/h3;

    iget-object v2, v1, Loh/h3;->f:Loh/h3$a;

    const/4 v3, 0x0

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    if-nez v2, :cond_14

    const-wide v5, 0x76c300000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v2, v3

    :cond_14
    move/from16 v5, p3

    invoke-virtual {v2, v5}, Landroid/widget/ArrayAdapter;->getItem(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/a0$a;

    if-nez v2, :cond_1f

    return-void

    :cond_1f
    new-instance v5, Lsh/h;

    iget-object v6, v2, Log/a0$a;->d:Ljava/lang/String;

    const/4 v7, 0x6

    invoke-direct {v5, v6, v3, v7}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    invoke-virtual {v2}, Log/a0$a;->a()Z

    move-result v3

    const/4 v6, 0x3

    iget-object v7, v0, Loh/g3;->b:Landroid/app/Activity;

    if-eqz v3, :cond_a6

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v8, 0x7f13006b

    invoke-virtual {v3, v8}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x76cc00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v8, 0x8fe

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v8, Lhh/t;

    invoke-direct {v8, v7, v2, v1, v6}, Lhh/t;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xffbe

    move-object v9, v7

    const/4 v7, 0x0

    move-object/from16 v21, v8

    const/4 v8, 0x0

    move-object v10, v9

    const/4 v9, 0x0

    move-object v11, v10

    const/4 v10, 0x0

    move-object v13, v11

    const/4 v11, 0x0

    move-object v14, v13

    const/4 v13, 0x0

    move-object v15, v14

    const/4 v14, 0x0

    move-object/from16 v16, v15

    const/4 v15, 0x0

    move-object/from16 v17, v16

    const/16 v16, 0x0

    move-object/from16 v18, v17

    const/16 v17, 0x0

    move-object/from16 v19, v18

    const/16 v18, 0x0

    move-object/from16 v20, v19

    const/16 v19, 0x0

    move-object/from16 v23, v20

    const/16 v20, 0x0

    move-object v6, v3

    move-object/from16 v3, v23

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v6, 0x7f130068

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x76dc00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v7, 0x35b

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v7, Log/h0;

    const/4 v8, 0x4

    invoke-direct {v7, v8, v3, v2}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_a7

    :cond_a6
    move-object v3, v7

    :goto_a7
    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130136

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x76ec00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v11, Lgg/a;

    const/16 v7, 0x21

    invoke-direct {v11, v7}, Lgg/a;-><init>(I)V

    new-instance v7, Lkg/o0;

    const/4 v8, 0x3

    invoke-direct {v7, v2, v3, v1, v8}, Lkg/o0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xffde

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-boolean v6, v2, Log/a0$a;->k:Z

    if-eqz v6, :cond_120

    const v6, 0x7f13045b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x76fc00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v11, Lgg/a;

    const/16 v7, 0x3d

    invoke-direct {v11, v7}, Lgg/a;-><init>(I)V

    new-instance v7, Loh/x2;

    invoke-direct {v7, v2, v3, v1}, Loh/x2;-><init>(Log/a0$a;Landroid/app/Activity;Loh/h3;)V

    const v22, 0xffde

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_120
    iget-boolean v6, v2, Log/a0$a;->k:Z

    const/4 v7, 0x1

    if-ne v6, v7, :cond_139

    const v6, 0x7f130069

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x770c00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_14e

    :cond_139
    if-nez v6, :cond_1a2

    const v6, 0x7f130066

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x771c00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_14e
    iget-boolean v7, v2, Log/a0$a;->k:Z

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v16

    new-instance v7, Lkg/q0;

    const/4 v8, 0x3

    invoke-direct {v7, v2, v3, v1, v8}, Lkg/q0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xfbfe

    move-object/from16 v21, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v6, 0x7f13006a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v7, 0x772c00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v4, 0x1bf

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v12

    new-instance v4, Loh/y2;

    const/4 v7, 0x0

    invoke-direct {v4, v3, v2, v1, v7}, Loh/y2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xffbe

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/16 v16, 0x0

    move-object/from16 v21, v4

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-virtual {v5, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void

    :cond_1a2
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1
.end method

###### Class oh.x2 (oh.x2)
.class public final synthetic Loh/x2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Loh/h3;


# direct methods
.method public synthetic constructor <init>(Log/a0$a;Landroid/app/Activity;Loh/h3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/x2;->a:Log/a0$a;

    iput-object p2, p0, Loh/x2;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/x2;->c:Loh/h3;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    new-instance v0, Lsh/a;

    new-instance v1, Lah/f0;

    const/16 v2, 0xb

    iget-object v3, p0, Loh/x2;->c:Loh/h3;

    invoke-direct {v1, v3, v2}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    const/4 v2, 0x6

    iget-object v3, p0, Loh/x2;->a:Log/a0$a;

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object v1, p0, Loh/x2;->b:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/a;->m(Landroid/app/Activity;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
