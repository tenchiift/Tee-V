###### Class ah.m4 (ah.m4)
.class public final synthetic Lah/m4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lah/m4;->a:I

    iput-object p2, p0, Lah/m4;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/m4;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 26

    move-object/from16 v0, p0

    iget v1, v0, Lah/m4;->a:I

    const/4 v2, 0x6

    const/4 v3, 0x0

    iget-object v4, v0, Lah/m4;->c:Ljava/lang/Object;

    iget-object v5, v0, Lah/m4;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_346

    check-cast v5, Ljava/lang/String;

    check-cast v4, Lwh/h;

    new-instance v1, Lkg/k1;

    invoke-direct {v1, v2, v5, v4}, Lkg/k1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lwh/a;->c(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_1c
    check-cast v5, Landroid/app/Activity;

    check-cast v4, Ljh/j;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->h:Lah/d5;

    const/16 v2, 0x18

    invoke-static {v1, v5, v4, v2}, Lah/d5;->A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2f
    check-cast v5, Lnh/l;

    check-cast v4, Landroid/view/Display$Mode;

    invoke-static {v5, v4}, Lnh/l;->a(Lnh/l;Landroid/view/Display$Mode;)Lcc/r;

    move-result-object v1

    return-object v1

    :pswitch_38
    check-cast v5, Landroid/util/JsonReader;

    check-cast v4, Ljh/g;

    new-instance v1, Ljh/g$d;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    const-string v2, ""

    iput-object v2, v1, Ljh/g$d;->a:Ljava/lang/String;

    sget-object v6, Lag/k;->a:Lcc/n;

    new-instance v6, Ljh/f;

    const/4 v7, 0x0

    invoke-direct {v6, v5, v1, v4, v7}, Ljh/f;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v5, v6}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object v5, v4, Ljh/g;->b:Ljh/j;

    iget-object v6, v4, Ljh/g;->c:Ljava/util/HashMap;

    iget-object v4, v4, Ljh/g;->a:Ljh/j;

    iget-object v7, v1, Ljh/g$d;->o:Ljava/lang/Object;

    sget-object v8, Ldc/u;->a:Ldc/u;

    if-nez v7, :cond_fc

    new-instance v5, Ljh/j;

    sget-object v7, Lng/j;->g:Lng/j;

    invoke-direct {v5, v4, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v7, v1, Ljh/g$d;->a:Ljava/lang/String;

    invoke-virtual {v5, v7}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v7, v1, Ljh/g$d;->n:Ljava/lang/Object;

    if-eqz v7, :cond_80

    invoke-static {v7}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljh/g$b;

    if-eqz v7, :cond_80

    iget-object v7, v7, Ljh/g$b;->a:Ljava/lang/String;

    if-eqz v7, :cond_80

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    if-nez v7, :cond_7f

    goto :goto_80

    :cond_7f
    move-object v2, v7

    :cond_80
    :goto_80
    iput-object v2, v5, Ljh/j;->j:Ljava/lang/String;

    invoke-static {v5, v1}, Ljh/g;->a(Ljh/j;Ljh/g$d;)V

    iget-object v2, v4, Ljh/j;->d:Lag/y;

    invoke-virtual {v2, v5}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-boolean v2, v1, Ljh/g$d;->l:Z

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v5, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v2, v1, Ljh/g$d;->k:Ljava/lang/String;

    if-eqz v2, :cond_273

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    if-nez v4, :cond_a9

    new-instance v4, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    invoke-direct {v4, v3, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v4, v2}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-virtual {v6, v2, v4}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_a9
    check-cast v4, Ljh/j;

    iget-object v2, v4, Ljh/j;->d:Lag/y;

    iget-object v1, v1, Ljh/g$d;->m:Ljava/lang/Object;

    if-nez v1, :cond_b2

    goto :goto_b3

    :cond_b2
    move-object v8, v1

    :goto_b3
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_b7
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_273

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljh/g$c;

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_c7
    move-object v8, v7

    check-cast v8, Lag/y$a;

    invoke-virtual {v8}, Lag/y$a;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_e4

    invoke-virtual {v8}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljh/j;

    iget-object v9, v9, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    iget-object v10, v6, Ljh/g$c;->a:Ljava/lang/String;

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_c7

    goto :goto_e5

    :cond_e4
    move-object v8, v3

    :goto_e5
    check-cast v8, Ljh/j;

    if-nez v8, :cond_f8

    new-instance v8, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    invoke-direct {v8, v4, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v6, v6, Ljh/g$c;->a:Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_f8
    invoke-static {v8, v5}, Ljh/b0;->a(Ljh/j;Ljh/j;)V

    goto :goto_b7

    :cond_fc
    new-instance v4, Ljh/j;

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v4, v5, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v9, v1, Ljh/g$d;->a:Ljava/lang/String;

    invoke-virtual {v4, v9}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-static {v4, v1}, Ljh/g;->a(Ljh/j;Ljh/g$d;)V

    iget-boolean v9, v1, Ljh/g$d;->l:Z

    invoke-static {v9}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v9

    iput-object v9, v4, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v5, v5, Ljh/j;->d:Lag/y;

    invoke-virtual {v5, v4}, Lag/y;->add(Ljava/lang/Object;)Z

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_11c
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_209

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljh/g$e;

    new-instance v9, Ljh/j;

    sget-object v10, Lng/j;->f:Lng/j;

    invoke-direct {v9, v4, v10}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f1303fc

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    iget v12, v7, Ljh/g$e;->a:I

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " "

    invoke-virtual {v13, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v9, v12}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v12, v9, Ljh/j;->c:Lfg/c;

    iget v13, v7, Ljh/g$e;->a:I

    iput v13, v12, Lfg/c;->j:I

    iget-object v12, v7, Ljh/g$e;->b:Ljava/lang/String;

    invoke-static {v12}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget-object v13, v9, Ljh/j;->c:Lfg/c;

    if-eqz v12, :cond_18a

    iget v14, v7, Ljh/g$e;->a:I

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v15

    invoke-virtual {v15, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    new-instance v15, Ljava/lang/StringBuilder;

    invoke-direct {v15}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v15, v14}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, " \u2014 "

    invoke-virtual {v15, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v15}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    goto :goto_198

    :cond_18a
    iget v12, v7, Ljh/g$e;->a:I

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v14

    invoke-virtual {v14, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    invoke-static {v12, v10, v11}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :goto_198
    iput-object v10, v13, Lfg/c;->l:Ljava/lang/String;

    invoke-static {v9, v1}, Ljh/g;->a(Ljh/j;Ljh/g$d;)V

    iget-boolean v10, v1, Ljh/g$d;->l:Z

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    iput-object v10, v9, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v10, v4, Ljh/j;->d:Lag/y;

    invoke-virtual {v10, v9}, Lag/y;->add(Ljava/lang/Object;)Z

    iget-object v10, v7, Ljh/g$e;->c:Ljava/lang/Object;

    if-nez v10, :cond_1af

    move-object v10, v8

    :cond_1af
    invoke-interface {v10}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_1b3
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_11c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljh/g$a;

    new-instance v12, Ljh/j;

    sget-object v13, Lng/j;->g:Lng/j;

    invoke-direct {v12, v9, v13}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v13, v4, Ljh/j;->c:Lfg/c;

    iget-object v13, v13, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v12, v13}, Ljh/j;->k(Ljava/lang/String;)V

    iget-object v13, v12, Ljh/j;->c:Lfg/c;

    iget v14, v7, Ljh/g$e;->a:I

    iput v14, v13, Lfg/c;->j:I

    iget v14, v11, Ljh/g$a;->a:I

    iput v14, v13, Lfg/c;->k:I

    iget-object v14, v11, Ljh/g$a;->b:Ljava/lang/String;

    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iput-object v14, v13, Lfg/c;->l:Ljava/lang/String;

    iget-object v11, v11, Ljh/g$a;->c:Ljava/lang/Object;

    if-eqz v11, :cond_1f5

    invoke-static {v11}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljh/g$b;

    if-eqz v11, :cond_1f5

    iget-object v11, v11, Ljh/g$b;->a:Ljava/lang/String;

    if-eqz v11, :cond_1f5

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_1f6

    :cond_1f5
    move-object v11, v2

    :cond_1f6
    iput-object v11, v12, Ljh/j;->j:Ljava/lang/String;

    invoke-static {v12, v1}, Ljh/g;->a(Ljh/j;Ljh/g$d;)V

    iget-boolean v11, v1, Ljh/g$d;->l:Z

    invoke-static {v11}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    iput-object v11, v12, Ljh/j;->o:Ljava/lang/Boolean;

    iget-object v11, v9, Ljh/j;->d:Lag/y;

    invoke-virtual {v11, v12}, Lag/y;->add(Ljava/lang/Object;)Z

    goto :goto_1b3

    :cond_209
    iget-object v2, v1, Ljh/g$d;->k:Ljava/lang/String;

    if-eqz v2, :cond_273

    invoke-virtual {v6, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    if-nez v5, :cond_220

    new-instance v5, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    invoke-direct {v5, v3, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v5, v2}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-virtual {v6, v2, v5}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_220
    check-cast v5, Ljh/j;

    iget-object v2, v5, Ljh/j;->d:Lag/y;

    iget-object v1, v1, Ljh/g$d;->m:Ljava/lang/Object;

    if-nez v1, :cond_229

    goto :goto_22a

    :cond_229
    move-object v8, v1

    :goto_22a
    invoke-interface {v8}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_22e
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_273

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljh/g$c;

    invoke-virtual {v2}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :cond_23e
    move-object v8, v7

    check-cast v8, Lag/y$a;

    invoke-virtual {v8}, Lag/y$a;->hasNext()Z

    move-result v9

    if-eqz v9, :cond_25b

    invoke-virtual {v8}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v8

    move-object v9, v8

    check-cast v9, Ljh/j;

    iget-object v9, v9, Ljh/j;->c:Lfg/c;

    iget-object v9, v9, Lfg/c;->a:Ljava/lang/String;

    iget-object v10, v6, Ljh/g$c;->a:Ljava/lang/String;

    invoke-static {v9, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_23e

    goto :goto_25c

    :cond_25b
    move-object v8, v3

    :goto_25c
    check-cast v8, Ljh/j;

    if-nez v8, :cond_26f

    new-instance v8, Ljh/j;

    sget-object v7, Lng/j;->f:Lng/j;

    invoke-direct {v8, v5, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v6, v6, Ljh/g$c;->a:Ljava/lang/String;

    invoke-virtual {v8, v6}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-virtual {v2, v8}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_26f
    invoke-static {v8, v4}, Ljh/b0;->a(Ljh/j;Ljh/j;)V

    goto :goto_22e

    :cond_273
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_276
    check-cast v5, Lstudio/scillarium/ottnavigator/StudioActivity;

    check-cast v4, Ljava/util/Map;

    sget v1, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    new-instance v6, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v7, 0x7f13046d

    invoke-virtual {v1, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v7, 0x43a00000000L    # 2.2959994458244E-311

    sget-object v9, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v6, v1, v3, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const/4 v1, 0x1

    const/4 v2, 0x1

    :goto_29a
    const/16 v3, 0xa

    if-ge v2, v3, :cond_31d

    if-eqz v4, :cond_2c1

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v4, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v3

    if-ne v3, v1, :cond_2c1

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v7, 0x7f130535

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v7, 0x44a00000000L

    :goto_2bc
    invoke-static {v7, v8, v9}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v7, v3

    goto :goto_2d4

    :cond_2c1
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v7, 0x7f13039e

    invoke-virtual {v3, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const-wide v7, 0x45a00000000L

    goto :goto_2bc

    :goto_2d4
    sget-boolean v3, Lvh/m1;->a:Z

    add-int/lit8 v3, v2, -0x1

    invoke-static {v3}, Lvh/m1;->s(I)I

    move-result v3

    new-instance v12, Lgg/a;

    invoke-direct {v12, v3}, Lgg/a;-><init>(I)V

    new-instance v3, Ljg/x0;

    invoke-direct {v3, v2, v5}, Ljg/x0;-><init>(ILstudio/scillarium/ottnavigator/StudioActivity;)V

    const v23, 0xffde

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

    move-object/from16 v21, v20

    const/16 v20, 0x0

    move-object/from16 v22, v21

    const/16 v21, 0x0

    move-object/from16 v24, v22

    move-object/from16 v22, v3

    move-object/from16 v3, v24

    invoke-static/range {v6 .. v23}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    add-int/lit8 v2, v2, 0x1

    move-object v9, v3

    goto/16 :goto_29a

    :cond_31d
    invoke-virtual {v6, v5}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_323
    check-cast v5, Ljava/lang/String;

    check-cast v4, [B

    invoke-static {}, Lcg/k;->a()Leg/d;

    move-result-object v1

    if-eqz v1, :cond_330

    invoke-virtual {v1, v5, v4, v3}, Leg/d;->j(Ljava/lang/String;[BLjava/lang/Long;)V

    :cond_330
    invoke-static {v5, v4}, Lcg/k;->m(Ljava/lang/String;[B)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_336
    check-cast v5, Lah/d5;

    check-cast v4, Lah/d5$a;

    new-instance v1, Ljh/d;

    invoke-direct {v1}, Ljh/d;-><init>()V

    invoke-virtual {v5, v1, v4}, Lah/d5;->y(Ljh/a;Lah/d5$a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_346
    .packed-switch 0x0
        :pswitch_336
        :pswitch_323
        :pswitch_276
        :pswitch_38
        :pswitch_2f
        :pswitch_1c
    .end packed-switch
.end method

###### Class jg.x0 (jg.x0)
.class public final synthetic Ljg/x0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lstudio/scillarium/ottnavigator/StudioActivity;


# direct methods
.method public synthetic constructor <init>(ILstudio/scillarium/ottnavigator/StudioActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Ljg/x0;->a:I

    iput-object p2, p0, Ljg/x0;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 11

    sget v0, Lstudio/scillarium/ottnavigator/StudioActivity;->u:I

    new-instance v0, Ljava/util/HashMap;

    sget-object v1, Lcg/l;->j:Lcg/l;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v1, v2}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v1

    if-eqz v1, :cond_14

    iget-object v1, v1, Lcg/w;->c:Ljava/util/Map;

    if-nez v1, :cond_16

    :cond_14
    sget-object v1, Ldc/v;->a:Ldc/v;

    :cond_16
    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(Ljava/util/Map;)V

    iget v1, p0, Ljg/x0;->a:I

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v1

    iget-object v3, p0, Ljg/x0;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    iget-object v3, v3, Lstudio/scillarium/ottnavigator/StudioActivity;->m:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_2c
    :goto_2c
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_48

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/ui/views/StudioVideoView;->getChannel()Lng/e;

    move-result-object v5

    if-eqz v5, :cond_41

    iget-object v5, v5, Lng/e;->a:Ljava/lang/String;

    goto :goto_42

    :cond_41
    move-object v5, v2

    :goto_42
    if-eqz v5, :cond_2c

    invoke-virtual {v4, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2c

    :cond_48
    const-wide v5, 0x43700000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v1, v3}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v1, Lcg/l;->j:Lcg/l;

    new-instance v3, Lcg/w;

    const/16 v4, 0xb

    invoke-direct {v3, v2, v0, v2, v4}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v1, v3}, Lcg/l;->a(Lcg/w;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0
.end method
