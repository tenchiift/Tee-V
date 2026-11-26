###### Class ah.w2 (ah.w2)
.class public final synthetic Lah/w2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/w2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    iget v1, v0, Lah/w2;->a:I

    const-string v2, "1"

    const-string v3, "0"

    const-string v4, "-1"

    const/4 v5, 0x7

    const v6, 0x7f130497

    const-string v7, ")"

    const-string v8, " ("

    const/4 v9, 0x2

    const/4 v10, 0x3

    sget-object v11, Lxa/k;->a:[Ljava/lang/String;

    const/4 v12, 0x0

    const/4 v13, 0x1

    packed-switch v1, :pswitch_data_42a

    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x889

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_26
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v2, "vod"

    invoke-virtual {v1, v2}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-nez v1, :cond_64

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-lez v2, :cond_64

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v12}, Ljava/lang/String;->charAt(I)C

    move-result v3

    invoke-static {v3}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v4

    if-eqz v4, :cond_5c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v4

    invoke-static {v3, v4}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    goto :goto_60

    :cond_5c
    invoke-static {v3}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v3

    :goto_60
    invoke-static {v2, v3, v1, v13}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    :cond_64
    invoke-static {}, Ljh/b0;->d()Ljava/lang/String;

    move-result-object v2

    invoke-static {}, Ljh/b0;->c()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_8a
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13045b

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_9c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2, v13}, Lah/d5;->f(Z)Lah/d5$a;

    move-result-object v2

    new-instance v3, Lsh/b3;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lah/c1;

    invoke-direct {v6, v2, v5}, Lah/c1;-><init>(Ljava/lang/Object;I)V

    invoke-direct {v3, v4, v6}, Lsh/b3;-><init>(Ljava/lang/String;Lpc/a;)V

    iget-object v1, v1, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {v3, v1}, Lsh/b3;->a(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_c7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130446

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130035

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v8, v3, v7}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    const-string v5, "name"

    invoke-direct {v3, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f130034

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v8, v2, v7}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    const-string v5, "name_cat"

    invoke-direct {v2, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f130490

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    invoke-virtual {v5, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    invoke-static {v1, v8, v4, v7}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    const-string v5, "tvg"

    invoke-direct {v4, v5, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v10, [Lcc/j;

    aput-object v3, v1, v12

    aput-object v2, v1, v13

    aput-object v4, v1, v9

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_137
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13005c

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_149
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lkg/g3;->P0:Lkg/g3;

    invoke-virtual {v1, v13}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    if-ltz v2, :cond_157

    const/4 v12, 0x1

    :cond_157
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_15c
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v5, 0x7f130428

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f130424

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f130429

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v10, [Lcc/j;

    aput-object v5, v1, v12

    aput-object v4, v1, v13

    aput-object v3, v1, v9

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_19f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130127

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const v2, 0x7f13017e

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v8, v2, v7}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1c0
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300c3

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-string v2, "\u2302 "

    invoke-virtual {v2, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_1d8
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x36

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_1e4
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    xor-int/2addr v1, v13

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_1f4
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x877800000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lkg/g3;->y0:Lkg/g3;

    invoke-virtual {v1, v13}, Lkg/g3;->t(Z)J

    move-result-wide v1

    long-to-int v2, v1

    const/4 v1, -0x1

    if-eq v2, v1, :cond_212

    if-eq v2, v13, :cond_20f

    const/16 v1, 0x6e7

    goto :goto_214

    :cond_20f
    const/16 v1, 0x858

    goto :goto_214

    :cond_212
    const/16 v1, 0x4b1

    :goto_214
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_219
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x895b00000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f1300eb

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x895f00000000L

    invoke-static {v2, v3, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_23b
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0x88c800000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0x68d

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_24e
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130336

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_260
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-string v2, "-"

    invoke-static {v1, v2, v12}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_270

    invoke-static {v13, v1}, Lxc/o;->n0(ILjava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_270
    invoke-static {v1}, Lkg/d0;->a(Ljava/lang/String;)Lcc/j;

    move-result-object v1

    iget-object v2, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v1, v1, Lcc/j;->b:Ljava/lang/Object;

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_27f

    move-object v2, v1

    :cond_27f
    return-object v2

    :pswitch_280
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130322

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_292
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/16 v2, 0xa

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v4, 0x14

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v6, 0x1e

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    const/16 v7, 0x28

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/16 v8, 0x32

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    const/16 v11, 0x3c

    invoke-static {v11}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    const/16 v14, 0x46

    invoke-static {v14}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    const/16 v15, 0x50

    invoke-static {v15}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v16, 0x5a

    invoke-static/range {v16 .. v16}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v16

    const/16 v17, 0x64

    invoke-static/range {v17 .. v17}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v17

    const/16 p1, 0xa

    const/16 v2, 0xb

    new-array v2, v2, [Ljava/lang/Integer;

    aput-object v1, v2, v12

    aput-object v3, v2, v13

    aput-object v4, v2, v9

    aput-object v6, v2, v10

    const/4 v1, 0x4

    aput-object v7, v2, v1

    const/4 v1, 0x5

    aput-object v8, v2, v1

    const/4 v1, 0x6

    aput-object v11, v2, v1

    aput-object v14, v2, v5

    const/16 v1, 0x8

    aput-object v15, v2, v1

    const/16 v1, 0x9

    aput-object v16, v2, v1

    aput-object v17, v2, p1

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v2

    invoke-static {v2}, Ldc/a0;->c(I)I

    move-result v2

    const/16 v3, 0x10

    if-ge v2, v3, :cond_30d

    const/16 v2, 0x10

    :cond_30d
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_316
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_341

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->intValue()I

    move-result v2

    rsub-int/lit8 v4, v2, 0x64

    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "%"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v3, v4, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_316

    :cond_341
    return-object v3

    :pswitch_342
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const/16 v1, 0x11b

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_34d
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v2, v1, Lkg/k;->e:Z

    if-eqz v2, :cond_35a

    iget-boolean v1, v1, Lkg/k;->h:Z

    if-nez v1, :cond_35a

    const/4 v12, 0x1

    :cond_35a
    invoke-static {v12}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_35f
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v5, 0x7f130180

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f130187

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v4, Lcc/j;

    invoke-direct {v4, v3, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const v1, 0x7f1303af

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v1, v10, [Lcc/j;

    aput-object v5, v1, v12

    aput-object v4, v1, v13

    aput-object v3, v1, v9

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_3a2
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xb7b400000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/16 v1, 0x229

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_3b5
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    const-wide v1, 0xb8ec00000000L

    invoke-static {v1, v2, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130060

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0xb8f000000000L

    invoke-static {v2, v3, v11}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_3d7
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    new-instance v1, Lgg/a;

    const/16 v2, 0x29

    invoke-direct {v1, v2}, Lgg/a;-><init>(I)V

    return-object v1

    :pswitch_3e3
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    iget-boolean v1, v1, Lkg/k;->h:Z

    xor-int/2addr v1, v13

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_3ef
    move-object/from16 v1, p1

    check-cast v1, Lkg/k;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13050f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_401
    move-object/from16 v1, p1

    check-cast v1, Lfh/c$a;

    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_410
    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-string v2, "epgb/"

    invoke-static {v1, v2, v12}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_41f
    move-object/from16 v1, p1

    check-cast v1, Lah/d1$a;

    invoke-interface {v1}, Lah/d1$a;->m()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    nop

    :pswitch_data_42a
    .packed-switch 0x0
        :pswitch_41f
        :pswitch_410
        :pswitch_401
        :pswitch_3ef
        :pswitch_3e3
        :pswitch_3d7
        :pswitch_3b5
        :pswitch_3a2
        :pswitch_35f
        :pswitch_34d
        :pswitch_342
        :pswitch_292
        :pswitch_280
        :pswitch_260
        :pswitch_24e
        :pswitch_23b
        :pswitch_219
        :pswitch_1f4
        :pswitch_1e4
        :pswitch_1d8
        :pswitch_1c0
        :pswitch_19f
        :pswitch_15c
        :pswitch_149
        :pswitch_137
        :pswitch_c7
        :pswitch_9c
        :pswitch_8a
        :pswitch_26
    .end packed-switch
.end method
