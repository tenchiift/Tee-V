###### Class oh.n2 (oh.n2)
.class public final synthetic Loh/n2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Loh/n2;->a:I

    iput-object p2, p0, Loh/n2;->b:Ljava/lang/Object;

    iput-object p3, p0, Loh/n2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    iget v1, v0, Loh/n2;->a:I

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    const/4 v3, 0x1

    iget-object v4, v0, Loh/n2;->c:Ljava/lang/Object;

    iget-object v5, v0, Loh/n2;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_136

    check-cast v4, Lth/h;

    move-object/from16 v6, p1

    check-cast v6, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1304de

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v6, v1}, Lsh/h;->i(Ljava/lang/String;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13045d

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    move-object v1, v5

    check-cast v1, Lng/e;

    invoke-virtual {v1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v8

    new-instance v12, Lgg/a;

    const/16 v3, 0x55

    invoke-direct {v12, v3}, Lgg/a;-><init>(I)V

    new-instance v9, Lah/r2;

    invoke-direct {v9, v4, v5}, Lah/r2;-><init>(Lth/h;Ljava/lang/Object;)V

    const v23, 0xffcc

    move-object/from16 v22, v9

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    iget-object v1, v1, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_6c

    iget-object v1, v1, Lng/c;->b:Ljava/lang/String;

    :goto_6a
    move-object v8, v1

    goto :goto_6e

    :cond_6c
    const/4 v1, 0x0

    goto :goto_6a

    :goto_6e
    new-instance v12, Lgg/a;

    invoke-direct {v12, v3}, Lgg/a;-><init>(I)V

    new-instance v1, Lah/c1;

    invoke-direct {v1, v4, v5}, Lah/c1;-><init>(Lth/h;Ljava/lang/Object;)V

    const v23, 0xffcc

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x1

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lth/h;->h()Ljava/util/List;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_da

    const v2, 0x7f130154

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Lgg/a;

    const/16 v1, 0x4a

    invoke-direct {v12, v1}, Lgg/a;-><init>(I)V

    new-instance v1, Lah/e;

    const/16 v2, 0x12

    invoke-direct {v1, v2}, Lah/e;-><init>(I)V

    const v23, 0xffdc

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    move-object/from16 v22, v1

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_da
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_dd
    check-cast v5, Lsh/q1;

    check-cast v4, Lsh/q1$c;

    move-object/from16 v1, p1

    check-cast v1, Lsh/h$c;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lsh/q1;->s()Ljava/util/List;

    move-result-object v2

    iget-object v4, v4, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-interface {v2, v4}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    xor-int/2addr v2, v3

    invoke-virtual {v1, v2}, Lsh/h$c;->a(Z)V

    invoke-virtual {v5}, Lsh/q1;->r()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_fc
    check-cast v5, Landroid/app/Activity;

    check-cast v4, Loh/h3;

    move-object/from16 v1, p1

    check-cast v1, Lsh/b2;

    const-wide v6, 0x773b00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Lcg/d;

    const/4 v3, 0x7

    invoke-direct {v2, v1, v5, v4, v3}, Lcg/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_118
    check-cast v5, Loh/s2$a;

    check-cast v4, Loh/s2;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-wide v6, 0x7b6e00000000L

    invoke-static {v6, v7, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v5, Loh/s2$a;->f:Landroid/widget/TextView;

    invoke-virtual {v2, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v5, v2}, Loh/s2$a;->a(Landroid/view/View;)V

    invoke-virtual {v4, v3}, Loh/s2;->Y(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_136
    .packed-switch 0x0
        :pswitch_118
        :pswitch_fc
        :pswitch_dd
    .end packed-switch
.end method
