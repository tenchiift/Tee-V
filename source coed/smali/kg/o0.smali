###### Class kg.o0 (kg.o0)
.class public final synthetic Lkg/o0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lkg/o0;->a:I

    iput-object p1, p0, Lkg/o0;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/o0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/o0;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/ArrayList;Lkg/k;Lkg/c3;)V
    .registers 5

    const/4 v0, 0x1

    iput v0, p0, Lkg/o0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/o0;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/o0;->d:Ljava/lang/Object;

    iput-object p2, p0, Lkg/o0;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 30

    move-object/from16 v0, p0

    iget v1, v0, Lkg/o0;->a:I

    const/4 v2, 0x1

    const/4 v3, 0x2

    const/4 v4, 0x0

    packed-switch v1, :pswitch_data_20c

    iget-object v1, v0, Lkg/o0;->b:Ljava/lang/Object;

    check-cast v1, Lch/m;

    iget-object v2, v0, Lkg/o0;->c:Ljava/lang/Object;

    check-cast v2, Lag/y;

    iget-object v3, v0, Lkg/o0;->d:Ljava/lang/Object;

    check-cast v3, Log/a0$a;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1f
    :goto_1f
    move-object v5, v2

    check-cast v5, Lag/y$a;

    invoke-virtual {v5}, Lag/y$a;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_4b

    invoke-virtual {v5}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v5

    instance-of v6, v5, Lng/e;

    if-eqz v6, :cond_3a

    move-object v6, v5

    check-cast v6, Lng/e;

    iget v6, v6, Lng/e;->m:I

    iget v7, v3, Log/a0$a;->a:I

    if-ne v6, v7, :cond_1f

    goto :goto_47

    :cond_3a
    instance-of v6, v5, Ljh/j;

    if-eqz v6, :cond_1f

    move-object v6, v5

    check-cast v6, Ljh/j;

    iget v6, v6, Ljh/j;->e:I

    iget v7, v3, Log/a0$a;->a:I

    if-ne v6, v7, :cond_1f

    :goto_47
    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1f

    :cond_4b
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2, v4}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2}, Lch/m;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_56
    iget-object v1, v0, Lkg/o0;->b:Ljava/lang/Object;

    check-cast v1, Lnh/u;

    iget-object v2, v0, Lkg/o0;->c:Ljava/lang/Object;

    move-object v7, v2

    check-cast v7, Lng/h;

    iget-object v2, v0, Lkg/o0;->d:Ljava/lang/Object;

    move-object v8, v2

    check-cast v8, Lng/e;

    iget-object v5, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v1, v8, Lng/e;->f:Lng/c;

    new-instance v9, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_6f

    iget-object v4, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_73

    :cond_6f
    if-eqz v1, :cond_73

    iget-object v4, v1, Lng/c;->c:Ljava/lang/String;

    :cond_73
    :goto_73
    iget-object v1, v8, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v9, v4, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v13, 0x0

    const/16 v14, 0x70

    const/4 v6, 0x1

    const/4 v10, 0x0

    const-wide/16 v11, 0x0

    invoke-static/range {v5 .. v14}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_85
    iget-object v1, v0, Lkg/o0;->b:Ljava/lang/Object;

    move-object v10, v1

    check-cast v10, Log/a0$a;

    iget-object v1, v0, Lkg/o0;->c:Ljava/lang/Object;

    move-object v6, v1

    check-cast v6, Landroid/app/Activity;

    iget-object v1, v0, Lkg/o0;->d:Ljava/lang/Object;

    check-cast v1, Loh/h3;

    new-instance v9, Loh/a3;

    invoke-direct {v9, v10, v6, v1}, Loh/a3;-><init>(Log/a0$a;Landroid/app/Activity;Loh/h3;)V

    new-instance v11, Lsh/h;

    iget-object v1, v10, Log/a0$a;->d:Ljava/lang/String;

    const/4 v5, 0x6

    invoke-direct {v11, v1, v4, v5}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v1, v10, Log/a0$a;->e:Ljava/lang/String;

    const/4 v5, 0x4

    invoke-static {v10, v1, v4, v5}, Lvh/y0;->d(Log/a0$a;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v13

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v7, 0x7f13014f

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v7, 0x767e00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Lah/l4;

    invoke-direct {v7, v5, v9, v13}, Lah/l4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v28, 0xfffc

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v27, v7

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v5, 0x7f13006b

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-wide v7, 0x768e00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v13, v10, Log/a0$a;->d:Ljava/lang/String;

    new-instance v5, Ljh/v;

    invoke-direct {v5, v10, v6, v9, v3}, Ljh/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    move-object/from16 v27, v5

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    sget-object v3, Log/a0;->a:Log/a0;

    sget-object v3, Log/a0;->b:Ljava/lang/Object;

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->size()I

    move-result v7

    if-le v7, v2, :cond_158

    iget-object v2, v10, Log/a0$a;->d:Ljava/lang/String;

    const/16 v3, 0x20

    invoke-static {v2, v3}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/text/TextUtils;->isDigitsOnly(Ljava/lang/CharSequence;)Z

    move-result v3

    if-eqz v3, :cond_11e

    move-object v8, v2

    goto :goto_11f

    :cond_11e
    move-object v8, v4

    :goto_11f
    const v2, 0x7f130144

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v12

    const-wide v2, 0x769e00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v5, Loh/b3;

    invoke-direct/range {v5 .. v10}, Loh/b3;-><init>(Landroid/app/Activity;ILjava/lang/String;Loh/a3;Log/a0$a;)V

    const v28, 0xfffc

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    move-object/from16 v27, v5

    move-object v13, v8

    invoke-static/range {v11 .. v28}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    :cond_158
    invoke-virtual {v11, v6}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_15e
    iget-object v1, v0, Lkg/o0;->b:Ljava/lang/Object;

    check-cast v1, Landroid/app/Activity;

    iget-object v5, v0, Lkg/o0;->c:Ljava/lang/Object;

    check-cast v5, Lpc/l;

    iget-object v6, v0, Lkg/o0;->d:Ljava/lang/Object;

    check-cast v6, Lng/e;

    new-instance v7, Lah/w4;

    invoke-direct {v7, v3, v5, v6}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    sget-object v5, Lkg/g3;->Y:Lkg/g3;

    invoke-virtual {v5, v2}, Lkg/g3;->l(Z)Z

    move-result v5

    if-eqz v5, :cond_1a4

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v5

    if-eqz v5, :cond_1a4

    sget-object v5, Lah/x3;->a:Lcc/n;

    invoke-static {v3}, Lah/x3;->c(I)Z

    move-result v5

    if-eqz v5, :cond_1a4

    sget-boolean v5, Lvh/m1;->a:Z

    const v5, 0x7f130185

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v1, v5, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    new-instance v4, Lng/a;

    invoke-direct {v4, v7, v2}, Lng/a;-><init>(Lpc/a;I)V

    invoke-static {v1, v3, v2, v4}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    goto :goto_1a7

    :cond_1a4
    invoke-virtual {v7}, Lah/w4;->invoke()Ljava/lang/Object;

    :goto_1a7
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1aa
    iget-object v1, v0, Lkg/o0;->c:Ljava/lang/Object;

    move-object v2, v1

    check-cast v2, Ljava/util/ArrayList;

    iget-object v1, v0, Lkg/o0;->d:Ljava/lang/Object;

    check-cast v1, Lkg/c3;

    iget-object v3, v0, Lkg/o0;->b:Ljava/lang/Object;

    move-object v8, v3

    check-cast v8, Lkg/k;

    invoke-virtual {v2, v1}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v9, Lkg/g3;->o4:Lkg/g3;

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, ";"

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v9, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    invoke-static {v8}, Lkg/n1;->a(Lkg/k;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1d7
    iget-object v1, v0, Lkg/o0;->b:Ljava/lang/Object;

    check-cast v1, Lkg/k;

    iget-object v2, v0, Lkg/o0;->c:Ljava/lang/Object;

    check-cast v2, Lkg/z0;

    iget-object v3, v0, Lkg/o0;->d:Ljava/lang/Object;

    check-cast v3, Lkg/z0;

    iget-object v5, v1, Lkg/k;->a:Landroid/app/Activity;

    const-wide v6, 0x180a00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v6, Lkg/v0;->d:Lwh/n0;

    if-eqz v6, :cond_1f7

    invoke-virtual {v6, v5}, Lwh/n0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_209

    :cond_1f7
    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v5

    invoke-virtual {v5}, Ldh/j;->b()I

    sget-object v5, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    const/16 v5, 0x8

    invoke-static {v1, v2, v3, v4, v5}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_209
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_20c
    .packed-switch 0x0
        :pswitch_1d7
        :pswitch_1aa
        :pswitch_15e
        :pswitch_85
        :pswitch_56
    .end packed-switch
.end method

###### Class oh.b3 (oh.b3)
.class public final synthetic Loh/b3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/String;

.field public final synthetic d:Loh/a3;

.field public final synthetic e:Log/a0$a;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;ILjava/lang/String;Loh/a3;Log/a0$a;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/b3;->a:Landroid/app/Activity;

    iput p2, p0, Loh/b3;->b:I

    iput-object p3, p0, Loh/b3;->c:Ljava/lang/String;

    iput-object p4, p0, Loh/b3;->d:Loh/a3;

    iput-object p5, p0, Loh/b3;->e:Log/a0$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 21

    move-object/from16 v0, p0

    new-instance v1, Lsh/h;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130144

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x766e00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v3, 0x0

    const/4 v4, 0x6

    invoke-direct {v1, v2, v3, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    new-instance v2, Luc/f;

    iget v3, v0, Loh/b3;->b:I

    const/4 v4, 0x1

    add-int/2addr v3, v4

    invoke-direct {v2, v4, v3, v4}, Luc/d;-><init>(III)V

    invoke-virtual {v2}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_2d
    move-object/from16 v2, v19

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_99

    move-object/from16 v2, v19

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    iget-object v3, v0, Loh/b3;->c:Ljava/lang/String;

    if-eqz v3, :cond_73

    const/16 v4, 0xa

    invoke-static {v4, v3}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    if-nez v4, :cond_4a

    goto :goto_73

    :cond_4a
    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    if-ne v4, v2, :cond_73

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lah/w;

    const/16 v4, 0xe

    invoke-direct {v3, v4}, Lah/w;-><init>(I)V

    const v18, 0xf7fe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x1

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2d

    :cond_73
    :goto_73
    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Loh/d3;

    iget-object v6, v0, Loh/b3;->d:Loh/a3;

    iget-object v7, v0, Loh/b3;->e:Log/a0$a;

    invoke-direct {v5, v6, v3, v2, v7}, Loh/d3;-><init>(Loh/a3;Ljava/lang/String;ILog/a0$a;)V

    const v18, 0xfffe

    const/4 v3, 0x0

    move-object v2, v4

    const/4 v4, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v6, 0x0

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

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2d

    :cond_99
    iget-object v2, v0, Loh/b3;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

###### Class oh.d3 (oh.d3)
.class public final synthetic Loh/d3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:Loh/a3;

.field public final synthetic b:Ljava/lang/String;

.field public final synthetic c:I

.field public final synthetic d:Log/a0$a;


# direct methods
.method public synthetic constructor <init>(Loh/a3;Ljava/lang/String;ILog/a0$a;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/d3;->a:Loh/a3;

    iput-object p2, p0, Loh/d3;->b:Ljava/lang/String;

    iput p3, p0, Loh/d3;->c:I

    iput-object p4, p0, Loh/d3;->d:Log/a0$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget-object v0, p0, Loh/d3;->b:Ljava/lang/String;

    iget v1, p0, Loh/d3;->c:I

    iget-object v2, p0, Loh/d3;->d:Log/a0$a;

    if-nez v0, :cond_11

    iget-object v0, v2, Log/a0$a;->d:Ljava/lang/String;

    const-string v2, " "

    invoke-static {v1, v2, v0}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_1c

    :cond_11
    iget-object v2, v2, Log/a0$a;->d:Ljava/lang/String;

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    const/4 v3, 0x0

    invoke-static {v2, v0, v1, v3}, Lxc/l;->u(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object v0

    :goto_1c
    iget-object v1, p0, Loh/d3;->a:Loh/a3;

    invoke-virtual {v1, v0}, Loh/a3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
