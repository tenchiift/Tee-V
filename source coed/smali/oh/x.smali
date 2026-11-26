###### Class oh.x (oh.x)
.class public final synthetic Loh/x;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Loh/b0;

.field public final synthetic c:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Loh/b0;Landroid/app/Activity;I)V
    .registers 4

    iput p3, p0, Loh/x;->a:I

    iput-object p1, p0, Loh/x;->b:Loh/b0;

    iput-object p2, p0, Loh/x;->c:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 24

    move-object/from16 v0, p0

    iget v1, v0, Loh/x;->a:I

    iget-object v2, v0, Loh/x;->c:Landroid/app/Activity;

    iget-object v3, v0, Loh/x;->b:Loh/b0;

    packed-switch v1, :pswitch_data_1a8

    new-instance v4, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v5, 0x7f1300ca

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lah/t2;

    const/4 v6, 0x4

    invoke-direct {v5, v6, v3, v2}, Lah/t2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-direct {v4, v1, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f1300b4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const/16 v1, 0x6bc

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v1, Lah/l4;

    const/4 v6, 0x3

    invoke-direct {v1, v6, v3, v2}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v21, 0xf7be

    const/4 v7, 0x3

    const/4 v6, 0x0

    const/4 v8, 0x3

    const/4 v7, 0x0

    const/4 v9, 0x3

    const/4 v8, 0x0

    const/4 v10, 0x3

    const/4 v9, 0x0

    const/4 v12, 0x3

    const/4 v10, 0x0

    const/4 v13, 0x3

    const/4 v12, 0x0

    const/4 v14, 0x3

    const/4 v13, 0x0

    const/4 v15, 0x3

    const/4 v14, 0x0

    const/16 v16, 0x3

    const/4 v15, 0x0

    const/16 v17, 0x3

    const/16 v16, 0x1

    const/16 v18, 0x3

    const/16 v17, 0x0

    const/16 v19, 0x3

    const/16 v18, 0x0

    const/16 v20, 0x3

    const/16 v19, 0x0

    move-object/from16 v20, v1

    const/4 v1, 0x3

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v5, 0x7f130309

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v6, 0x7f130145

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-string v7, ", "

    invoke-static {v5, v7, v6}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v6, 0x86a

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v6, Loh/y;

    invoke-direct {v6, v2, v3}, Loh/y;-><init>(Landroid/app/Activity;Loh/b0;)V

    const v21, 0xffbe

    move-object/from16 v20, v6

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/16 v16, 0x0

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f1300cc

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const v7, 0x7f13013a

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    const-string v8, ": "

    invoke-static {v5, v8, v7}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v7, 0x6ce

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v7, Lig/a;

    invoke-direct {v7, v1, v3, v2}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v8, 0x7f1300cc

    const/4 v6, 0x0

    move-object/from16 v20, v7

    const/4 v7, 0x0

    const v9, 0x7f1300cc

    const/4 v8, 0x0

    const v10, 0x7f1300cc

    const/4 v9, 0x0

    const v12, 0x7f1300cc

    const/4 v10, 0x0

    const v13, 0x7f1300cc

    const/4 v12, 0x0

    const v14, 0x7f1300cc

    const/4 v13, 0x0

    const v15, 0x7f1300cc

    const/4 v14, 0x0

    const v16, 0x7f1300cc

    const/4 v15, 0x0

    const v17, 0x7f1300cc

    const/16 v16, 0x0

    const v18, 0x7f1300cc

    const/16 v17, 0x0

    const v19, 0x7f1300cc

    const/16 v18, 0x0

    const v22, 0x7f1300cc

    const/16 v19, 0x0

    const v1, 0x7f1300cc

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->e:Lah/i0;

    const/4 v6, 0x5

    invoke-static {v5, v6}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v5

    check-cast v5, Ljava/lang/Iterable;

    instance-of v6, v5, Ljava/util/Collection;

    if-eqz v6, :cond_119

    move-object v6, v5

    check-cast v6, Ljava/util/Collection;

    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v6

    if-eqz v6, :cond_119

    goto :goto_15e

    :cond_119
    invoke-interface {v5}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_11d
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_15e

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/c;

    invoke-virtual {v6}, Lng/c;->p()Lah/r;

    move-result-object v6

    iget-object v6, v6, Lah/r;->g:Ljava/lang/String;

    if-eqz v6, :cond_11d

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v5, ": folded"

    invoke-static {v1, v5}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/16 v1, 0x24a

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    new-instance v1, Ljg/p0;

    const/4 v7, 0x3

    invoke-direct {v1, v7, v3, v2}, Ljg/p0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v21, 0xffbe

    const/4 v6, 0x0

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

    move-object/from16 v20, v1

    invoke-static/range {v4 .. v21}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_15e
    :goto_15e
    invoke-virtual {v4, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_164
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    new-instance v5, Lah/y;

    const/4 v6, 0x1

    invoke-direct {v5, v6, v1}, Lah/y;-><init>(ILjava/util/ArrayList;)V

    const/4 v6, 0x0

    invoke-virtual {v4, v6, v5}, Lah/i0;->i(Ljava/lang/Integer;Lpc/l;)V

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1300cb

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const v5, 0x7f1300b3

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-string v6, "/"

    invoke-static {v4, v6, v5}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Loh/g0;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    invoke-static {v1, v5}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    invoke-virtual {v3, v2, v4, v1}, Loh/b0;->p(Landroid/app/Activity;Ljava/lang/String;Ljava/util/List;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_1a8
    .packed-switch 0x0
        :pswitch_164
    .end packed-switch
.end method
