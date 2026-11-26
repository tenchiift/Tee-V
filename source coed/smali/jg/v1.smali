###### Class jg.v1 (jg.v1)
.class public final synthetic Ljg/v1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Ljg/v1;->a:I

    iput-object p2, p0, Ljg/v1;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljg/v1;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 25

    move-object/from16 v0, p0

    iget v1, v0, Ljg/v1;->a:I

    iget-object v2, v0, Ljg/v1;->c:Ljava/lang/Object;

    iget-object v3, v0, Ljg/v1;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_be

    check-cast v3, Luh/b;

    check-cast v2, Luh/g;

    iget-object v1, v3, Luh/b;->f:Lng/e;

    if-eqz v1, :cond_1a

    iget-object v3, v2, Luh/g;->f:Luh/d;

    iget-object v3, v3, Luh/d;->b:Ljava/util/List;

    invoke-virtual {v2, v3, v1}, Luh/g;->g(Ljava/util/List;Lng/e;)V

    :cond_1a
    return-void

    :pswitch_1b
    check-cast v3, Landroid/app/Activity;

    check-cast v2, Lsh/a3;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    const/4 v4, 0x0

    if-nez v1, :cond_35

    sget-boolean v1, Lvh/m1;->a:Z

    const v1, 0x7f1301de

    invoke-static {v1, v3, v4}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    goto :goto_80

    :cond_35
    new-instance v5, Lsh/h;

    const v1, 0x7f1300be

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const/4 v6, 0x6

    invoke-direct {v5, v1, v4, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v1, v2, Lsh/a3;->k:Ljava/util/List;

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_4e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7d

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    move-object v6, v4

    check-cast v6, Ljava/lang/String;

    new-instance v4, Lag/i;

    const/4 v7, 0x7

    invoke-direct {v4, v2, v6, v3, v7}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v22, 0xfffe

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    move-object/from16 v21, v4

    invoke-static/range {v5 .. v22}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_4e

    :cond_7d
    invoke-virtual {v5, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    :goto_80
    return-void

    :pswitch_81
    check-cast v3, Loh/h3;

    check-cast v2, Landroid/app/Activity;

    invoke-static {v3, v2}, Loh/h3;->p(Loh/h3;Landroid/app/Activity;)V

    return-void

    :pswitch_89
    check-cast v3, Lstudio/scillarium/ottnavigator/i$d;

    check-cast v2, Lstudio/scillarium/ottnavigator/i$g;

    if-nez p1, :cond_90

    goto :goto_bc

    :cond_90
    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iget-object v1, v3, Lstudio/scillarium/ottnavigator/i$d;->e:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    iget-object v1, v3, Lstudio/scillarium/ottnavigator/i$d;->c:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Boolean;

    invoke-virtual {v1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v1

    if-nez v1, :cond_ae

    iget-object v1, v2, Lstudio/scillarium/ottnavigator/i$g;->a:Landroid/view/View;

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_bc

    :cond_ae
    iget-object v1, v2, Lstudio/scillarium/ottnavigator/i$g;->b:Lmh/p;

    if-eqz v1, :cond_bc

    iget-object v2, v1, Lmh/p;->i:Landroidx/recyclerview/widget/RecyclerView$f;

    invoke-virtual {v2}, Landroidx/recyclerview/widget/RecyclerView$f;->notifyDataSetChanged()V

    iget-object v1, v1, Lmh/p;->k:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {v1}, Landroid/view/View;->invalidate()V

    :cond_bc
    :goto_bc
    return-void

    nop

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_89
        :pswitch_81
        :pswitch_1b
    .end packed-switch
.end method
