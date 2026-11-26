###### Class ah.s1 (ah.s1)
.class public final synthetic Lah/s1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/s1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 25

    move-object/from16 v1, p0

    iget v0, v1, Lah/s1;->a:I

    const-string v5, "\u2026"

    const-string v6, " "

    const v7, 0x7f1302d0

    const/16 v9, 0x10

    const/4 v10, 0x0

    sget-object v12, Lxa/k;->a:[Ljava/lang/String;

    const/4 v14, 0x1

    packed-switch v0, :pswitch_data_570

    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f1304de

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_26
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    new-instance v0, Luc/f;

    const/16 v2, 0x18

    invoke-direct {v0, v14, v2, v14}, Luc/d;-><init>(III)V

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    if-ge v2, v9, :cond_3c

    goto :goto_3d

    :cond_3c
    move v9, v2

    :goto_3d
    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-direct {v2, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v0}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_46
    move-object v3, v0

    check-cast v3, Luc/e;

    iget-boolean v3, v3, Luc/e;->c:Z

    if-eqz v3, :cond_78

    move-object v3, v0

    check-cast v3, Luc/e;

    invoke-virtual {v3}, Luc/e;->nextInt()I

    move-result v3

    invoke-static {v3}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_46

    :cond_78
    return-object v2

    :pswitch_79
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f1301e8

    invoke-static {v0, v5}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_87
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v0, v14}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    if-ltz v0, :cond_9f

    sget-object v0, Lkg/g3;->p3:Lkg/g3;

    invoke-virtual {v0, v14}, Lkg/g3;->t(Z)J

    move-result-wide v2

    long-to-int v0, v2

    if-ltz v0, :cond_9f

    const/4 v13, 0x1

    goto :goto_a0

    :cond_9f
    const/4 v13, 0x0

    :goto_a0
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_a5
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    const-string v5, ")"

    const-string v6, " ("

    if-eqz v0, :cond_c7

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v7, 0x7f1303a7

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-static {v6, v0, v5}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_c9

    :cond_c7
    const-string v0, ""

    :goto_c9
    sget-object v7, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v9, 0x7f130484

    invoke-virtual {v7, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v9, Lcc/j;

    const-string v10, "list"

    invoke-direct {v9, v10, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    const v10, 0x7f13016a

    invoke-virtual {v7, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v12, Lcc/j;

    const-string v15, "list_s"

    invoke-direct {v12, v15, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-string v7, " 2"

    invoke-static {v10, v7}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v10, Lcc/j;

    const-string v15, "list_s2"

    invoke-direct {v10, v15, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v7, 0x7f1302e2

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v15

    invoke-virtual {v15, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v7

    new-instance v15, Lcc/j;

    const/16 v16, 0x3

    const-string v4, "card_l"

    invoke-direct {v15, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v4, 0x7f1304d4

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v7, Lcc/j;

    const/16 v17, 0x7

    const-string v8, "card_s"

    invoke-direct {v7, v8, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v4, 0x7f1304f9

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    invoke-virtual {v8, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lcc/j;

    const/16 v18, 0x0

    const-string v13, "card_xs"

    invoke-direct {v8, v13, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v4, 0x7f130534

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v13

    invoke-virtual {v13, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v13, Lcc/j;

    const/16 v19, 0x4

    const-string v3, "cards_xxs"

    invoke-direct {v13, v3, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1302e9

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const/16 v20, 0x1

    new-instance v14, Lcc/j;

    const/16 v21, 0x2

    const-string v11, "sbs"

    invoke-direct {v14, v11, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    const v11, 0x7f1301ec

    const/16 v22, 0x5

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v6, v2, v5, v0}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    const-string v11, "sbs_s"

    invoke-direct {v3, v11, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v11, 0x7f1301eb

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v2, v6, v4, v5, v0}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lcc/j;

    const-string v11, "sbs_l"

    invoke-direct {v4, v11, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v11, 0x7f1302e9

    invoke-virtual {v2, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const v11, 0x7f1301ea

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v6, v1, v5, v0}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcc/j;

    const-string v2, "sbs_h"

    invoke-direct {v1, v2, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0xb

    new-array v0, v0, [Lcc/j;

    aput-object v9, v0, v18

    aput-object v12, v0, v20

    aput-object v10, v0, v21

    aput-object v15, v0, v16

    aput-object v7, v0, v19

    aput-object v8, v0, v22

    const/4 v2, 0x6

    aput-object v13, v0, v2

    aput-object v14, v0, v17

    const/16 v2, 0x8

    aput-object v3, v0, v2

    const/16 v2, 0x9

    aput-object v4, v0, v2

    const/16 v2, 0xa

    aput-object v1, v0, v2

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    :pswitch_1eb
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const v0, 0x7f1300e2

    invoke-static {v0, v5}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1f9
    const/16 v22, 0x5

    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lkg/f3;->X:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    if-nez v0, :cond_240

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/4 v1, 0x5

    invoke-static {v0, v1}, Lah/i0;->j(Lah/i0;I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_219
    :goto_219
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_240

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/c;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->i:Lah/v1;

    invoke-virtual {v2, v1}, Lah/v1;->k(Lng/c;)Lah/r;

    move-result-object v1

    iget-object v3, v1, Lah/r;->g:Ljava/lang/String;

    if-eqz v3, :cond_235

    goto :goto_236

    :cond_235
    move-object v1, v10

    :goto_236
    if-eqz v1, :cond_219

    iput-object v10, v1, Lah/r;->g:Ljava/lang/String;

    sget-object v1, Lcc/r;->a:Lcc/r;

    invoke-virtual {v2}, Lah/v1;->m()V

    goto :goto_219

    :cond_240
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_243
    const/16 v21, 0x2

    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    new-instance v0, Lgg/a;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    return-object v0

    :pswitch_250
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1302f0

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_262
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lkg/e1;->x:Lkg/z0;

    const/16 v0, 0x452

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_26f
    const/16 v18, 0x0

    const/16 v19, 0x4

    const/16 v20, 0x1

    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    iget-boolean v1, v0, Lkg/k;->e:Z

    if-nez v1, :cond_280

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_2a8

    :cond_280
    new-instance v1, Lsh/a3;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13041d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    const/4 v4, 0x1

    invoke-direct {v1, v2, v4, v10, v3}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v0, Lkg/k;->a:Landroid/app/Activity;

    new-instance v3, Lkg/c1;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v4}, Lkg/c1;-><init>(Lkg/k;I)V

    new-instance v0, Lah/m5;

    const/16 v4, 0x13

    invoke-direct {v0, v4}, Lah/m5;-><init>(I)V

    invoke-virtual {v1, v2, v3, v0}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_2a8
    return-object v0

    :pswitch_2a9
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    const-string v0, "TMDB (themoviedb) API Key"

    return-object v0

    :pswitch_2b0
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    const-wide v0, 0x89cd00000000L

    invoke-static {v0, v1, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1300bc

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x89d100000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_2d2
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    const-wide v0, 0x88e700000000L

    invoke-static {v0, v1, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    const/4 v4, 0x1

    invoke-virtual {v0, v4}, Lkg/g3;->l(Z)Z

    move-result v0

    if-nez v0, :cond_2f9

    sget-object v0, Lkg/g3;->d0:Lkg/g3;

    invoke-virtual {v0, v4}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2f9

    const/4 v13, 0x1

    goto :goto_2fa

    :cond_2f9
    const/4 v13, 0x0

    :goto_2fa
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_2ff
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130491

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_311
    const/16 v17, 0x7

    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    new-instance v0, Luc/f;

    const/16 v1, 0x16

    const/4 v4, 0x1

    invoke-direct {v0, v4, v1, v4}, Luc/d;-><init>(III)V

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    if-ge v1, v9, :cond_32a

    goto :goto_32b

    :cond_32a
    move v9, v1

    :goto_32b
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v0}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_334
    move-object v2, v0

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_366

    move-object v2, v0

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_334

    :cond_366
    new-instance v0, Luc/f;

    const/4 v2, 0x7

    const/4 v4, 0x1

    invoke-direct {v0, v4, v2, v4}, Luc/d;-><init>(III)V

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-virtual {v0}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_37a
    move-object v3, v0

    check-cast v3, Luc/e;

    iget-boolean v3, v3, Luc/e;->c:Z

    if-eqz v3, :cond_3a3

    move-object v3, v0

    check-cast v3, Luc/e;

    invoke-virtual {v3}, Luc/e;->nextInt()I

    move-result v3

    mul-int/lit8 v4, v3, 0x18

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v7, 0x7f130174

    invoke-virtual {v5, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v6, v5}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v4, v3, v2}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    goto :goto_37a

    :cond_3a3
    invoke-static {v1, v2}, Ldc/b0;->k(Ljava/util/Map;Ljava/util/ArrayList;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    :pswitch_3a8
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    new-instance v0, Luc/f;

    const/16 v1, 0x14

    const/4 v2, 0x1

    const/4 v4, 0x0

    invoke-direct {v0, v4, v1, v2}, Luc/d;-><init>(III)V

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    if-ge v1, v9, :cond_3c0

    goto :goto_3c1

    :cond_3c0
    move v9, v1

    :goto_3c1
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1, v9}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v0}, Luc/d;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_3ca
    move-object v2, v0

    check-cast v2, Luc/e;

    iget-boolean v2, v2, Luc/e;->c:Z

    if-eqz v2, :cond_3e4

    move-object v2, v0

    check-cast v2, Luc/e;

    invoke-virtual {v2}, Luc/e;->nextInt()I

    move-result v2

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_3ca

    :cond_3e4
    return-object v1

    :pswitch_3e5
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    new-instance v0, Lgg/a;

    const/16 v1, 0x50

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    return-object v0

    :pswitch_3f1
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v0, " (AmLogic)"

    const v1, 0x7f1300d6

    invoke-static {v1, v0}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_401
    const/16 v16, 0x3

    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130180

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lcc/j;

    const-string v2, "-1"

    invoke-direct {v1, v2, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v0, 0x7f130187

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Lcc/j;

    const-string v3, "0"

    invoke-direct {v2, v3, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v0, 0x7f1303af

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Lcc/j;

    const-string v4, "1"

    invoke-direct {v3, v4, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v0, 0x3

    new-array v0, v0, [Lcc/j;

    const/16 v18, 0x0

    aput-object v1, v0, v18

    const/16 v20, 0x1

    aput-object v2, v0, v20

    const/16 v21, 0x2

    aput-object v3, v0, v21

    invoke-static {v0}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v0

    return-object v0

    :pswitch_453
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    const-wide v1, 0xb86f00000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Landroid/content/Intent;

    const-wide v2, 0xb87300000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-wide v2, 0xb89700000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const-wide v2, 0xb8b800000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setType(Ljava/lang/String;)Landroid/content/Intent;

    const/16 v2, 0x41

    invoke-virtual {v1, v2}, Landroid/content/Intent;->setFlags(I)Landroid/content/Intent;

    :try_start_48a
    iget-object v2, v0, Lkg/k;->a:Landroid/app/Activity;

    const/16 v3, 0x3f5

    invoke-virtual {v2, v1, v3}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_491
    .catch Ljava/lang/Exception; {:try_start_48a .. :try_end_491} :catch_492

    goto :goto_4ae

    :catch_492
    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v0, v0, Lkg/k;->a:Landroid/app/Activity;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130195

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0xb8c400000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0, v1, v10}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_4ae
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_4b1
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    const-wide v0, 0xb93000000000L

    invoke-static {v0, v1, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f13046c

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0xb93400000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v1, " (API)"

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_4d9
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const-string v0, ". 2131952560"

    const v1, 0x7f1304cd

    invoke-static {v1, v0}, Lcom/applovin/impl/mediation/ads/d;->c(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_4e9
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {}, Lvh/m1;->n()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_4f8
    move-object/from16 v0, p1

    check-cast v0, Lkg/k;

    const/16 v0, 0x5d0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_503
    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/String;

    const-wide v1, 0x1fb200000000L

    invoke-static {v1, v2, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_514
    move-object/from16 v0, p1

    check-cast v0, Lcg/z;

    iget-boolean v0, v0, Lcg/z;->b:Z

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_51f
    move-object/from16 v0, p1

    check-cast v0, Lng/e;

    invoke-static {}, Loe/g;->a()Loe/a;

    move-result-object v1

    :try_start_527
    new-instance v2, Lag/n;

    invoke-direct {v2, v1}, Lag/n;-><init>(Loe/i;)V

    const/4 v3, 0x2

    invoke-virtual {v2, v3}, Lag/n;->c(B)V

    invoke-static {v2, v0}, Lmg/v;->a(Lag/n;Lng/e;)V

    invoke-virtual {v1}, Loe/a;->F()[B

    move-result-object v0
    :try_end_537
    .catchall {:try_start_527 .. :try_end_537} :catchall_54d

    invoke-virtual {v1}, Loe/i;->close()V

    sget-object v1, Lcg/l;->g:Lcg/l;

    new-instance v2, Lcg/w;

    new-instance v3, Lcg/s;

    invoke-direct {v3, v0}, Lcg/s;-><init>([B)V

    const/4 v0, 0x7

    invoke-direct {v2, v10, v10, v3, v0}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v1, v2}, Lcg/l;->a(Lcg/w;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :catchall_54d
    move-exception v0

    move-object v2, v0

    :try_start_54f
    throw v2
    :try_end_550
    .catchall {:try_start_54f .. :try_end_550} :catchall_550

    :catchall_550
    move-exception v0

    invoke-static {v1, v2}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0

    :pswitch_555
    move-object/from16 v0, p1

    check-cast v0, Ljh/j;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_55c
    const/16 v18, 0x0

    const/16 v20, 0x1

    move-object/from16 v0, p1

    check-cast v0, Lng/e;

    iget v0, v0, Lng/e;->p:I

    if-lez v0, :cond_56a

    const/4 v13, 0x1

    goto :goto_56b

    :cond_56a
    const/4 v13, 0x0

    :goto_56b
    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_data_570
    .packed-switch 0x0
        :pswitch_55c
        :pswitch_555
        :pswitch_51f
        :pswitch_514
        :pswitch_503
        :pswitch_4f8
        :pswitch_4e9
        :pswitch_4d9
        :pswitch_4b1
        :pswitch_453
        :pswitch_401
        :pswitch_3f1
        :pswitch_3e5
        :pswitch_3a8
        :pswitch_311
        :pswitch_2ff
        :pswitch_2d2
        :pswitch_2b0
        :pswitch_2a9
        :pswitch_26f
        :pswitch_262
        :pswitch_250
        :pswitch_243
        :pswitch_1f9
        :pswitch_1eb
        :pswitch_a5
        :pswitch_87
        :pswitch_79
        :pswitch_26
    .end packed-switch
.end method
