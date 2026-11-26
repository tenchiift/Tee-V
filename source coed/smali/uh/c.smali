###### Class uh.c (uh.c)
.class public final Luh/c;
.super Luh/b;


# instance fields
.field public final h:Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

.field public final i:Landroid/widget/TextView;

.field public final j:Landroid/widget/TextView;

.field public final k:Lnet/steamcrafted/materialiconlib/MaterialIconView;

.field public final l:Landroid/view/View;

.field public m:Lch/g;

.field public n:Lng/h;


# direct methods
.method public constructor <init>(Landroid/app/Dialog;)V
    .registers 4

    const v0, 0x7f0a05ed

    invoke-direct {p0, p1, v0}, Luh/b;-><init>(Landroid/app/Dialog;I)V

    iget-object p1, p0, Luh/b;->a:Landroid/view/View;

    const v0, 0x7f0a05f4

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

    iput-object p1, p0, Luh/c;->h:Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

    iget-object p1, p0, Luh/b;->a:Landroid/view/View;

    const v0, 0x7f0a05f8

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Luh/c;->i:Landroid/widget/TextView;

    iget-object p1, p0, Luh/b;->a:Landroid/view/View;

    const v0, 0x7f0a05f7

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Landroid/widget/TextView;

    iput-object p1, p0, Luh/c;->j:Landroid/widget/TextView;

    iget-object p1, p0, Luh/b;->a:Landroid/view/View;

    const v0, 0x7f0a05f9

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    check-cast p1, Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iput-object p1, p0, Luh/c;->k:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    iget-object p1, p0, Luh/b;->a:Landroid/view/View;

    const v0, 0x7f0a05f3

    invoke-virtual {p1, v0}, Landroid/view/View;->findViewById(I)Landroid/view/View;

    move-result-object p1

    iput-object p1, p0, Luh/c;->l:Landroid/view/View;

    sget-object v0, Lkg/g3;->i4:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_53

    const/16 v0, 0x8

    invoke-virtual {p1, v0}, Landroid/view/View;->setVisibility(I)V

    :cond_53
    return-void
.end method


# virtual methods
.method public final b(Luh/d;Lng/h;)V
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    const/4 v2, 0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    iput-object v1, v0, Luh/c;->n:Lng/h;

    iget-object v4, v0, Luh/c;->m:Lch/g;

    if-eqz v4, :cond_12

    invoke-virtual {v4, v1}, Lch/g;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_12
    const/4 v4, 0x4

    iget-object v5, v0, Luh/c;->j:Landroid/widget/TextView;

    iget-object v6, v0, Luh/c;->h:Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;

    iget-object v7, v0, Luh/c;->i:Landroid/widget/TextView;

    iget-object v8, v0, Luh/c;->k:Lnet/steamcrafted/materialiconlib/MaterialIconView;

    if-eqz v1, :cond_e9

    invoke-virtual {v1}, Lng/h;->x()Z

    move-result v9

    if-eqz v9, :cond_25

    goto/16 :goto_e9

    :cond_25
    invoke-virtual {v1}, Lng/h;->r()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v1}, Lng/h;->u()J

    move-result-wide v9

    invoke-virtual {v1}, Lng/h;->v()J

    move-result-wide v11

    sget-object v7, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    const/4 v7, 0x0

    cmp-long v15, v9, v13

    if-gtz v15, :cond_47

    cmp-long v9, v13, v11

    if-gtz v9, :cond_47

    goto :goto_48

    :cond_47
    const/4 v2, 0x0

    :goto_48
    invoke-virtual {v6, v1, v2}, Lstudio/scillarium/ottnavigator/ui/views/CurrentShowView;->b(Lng/h;Z)V

    invoke-virtual {v1}, Lng/h;->u()J

    move-result-wide v9

    invoke-virtual {v1}, Lng/h;->v()J

    move-result-wide v11

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v13

    sget-wide v15, Lag/g0;->a:J

    add-long/2addr v13, v15

    cmp-long v2, v9, v13

    if-gtz v2, :cond_98

    cmp-long v2, v13, v11

    if-gtz v2, :cond_98

    invoke-virtual {v8, v4}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1}, Lng/h;->v()J

    move-result-wide v1

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v6

    sget-wide v8, Lag/g0;->a:J

    add-long/2addr v6, v8

    sub-long/2addr v1, v6

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    div-long/2addr v1, v3

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f13033c

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_e5

    :cond_98
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v9

    sget-wide v11, Lag/g0;->a:J

    add-long/2addr v9, v11

    invoke-virtual {v1}, Lng/h;->u()J

    move-result-wide v11

    cmp-long v2, v9, v11

    if-gez v2, :cond_d1

    const/16 v2, 0x68c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v8, v2}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    move-object/from16 v2, p1

    iget-object v2, v2, Luh/d;->a:Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v2

    invoke-virtual {v1}, Lng/h;->u()J

    move-result-wide v6

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v8

    sget-wide v10, Lag/g0;->a:J

    add-long/2addr v8, v10

    sub-long/2addr v6, v8

    invoke-static {v3}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide v3

    div-long/2addr v6, v3

    invoke-static {v6, v7, v2}, Lvh/j1;->g(JLandroid/content/res/Resources;)Ljava/lang/String;

    move-result-object v1

    goto :goto_e5

    :cond_d1
    const/16 v2, 0x2d9

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v8, v2}, Lnet/steamcrafted/materialiconlib/MaterialIconView;->setIcon(Ljava/lang/Integer;)V

    invoke-virtual {v8, v7}, Landroid/view/View;->setVisibility(I)V

    invoke-virtual {v1}, Lng/h;->u()J

    move-result-wide v1

    invoke-static {v1, v2}, Lvh/j1;->m(J)Ljava/lang/String;

    move-result-object v1

    :goto_e5
    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void

    :cond_e9
    :goto_e9
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1303a2

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v7, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    const/16 v1, 0x8

    invoke-virtual {v6, v1}, Landroid/view/View;->setVisibility(I)V

    const-string v1, ""

    invoke-virtual {v5, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v8, v4}, Landroid/view/View;->setVisibility(I)V

    return-void
.end method
