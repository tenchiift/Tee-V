###### Class gh.j (gh.j)
.class public final synthetic Lgh/j;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lgh/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lstudio/scillarium/ottnavigator/b;)V
    .registers 2

    const/4 p1, 0x1

    iput p1, p0, Lgh/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 31

    move-object/from16 v0, p0

    iget v1, v0, Lgh/j;->a:I

    const/4 v2, 0x6

    const/4 v3, 0x1

    const/4 v4, 0x2

    const/4 v5, 0x5

    packed-switch v1, :pswitch_data_2f4

    sget-boolean v1, Lkg/a;->a:Z

    new-instance v6, Lkg/z0;

    new-instance v8, Log/u;

    invoke-direct {v8, v5}, Log/u;-><init>(I)V

    new-instance v11, Loh/v3;

    invoke-direct {v11, v2}, Loh/v3;-><init>(I)V

    new-instance v1, Lsh/x1;

    invoke-direct {v1, v4}, Lsh/x1;-><init>(I)V

    const/16 v28, 0x0

    const v29, 0x7f7fed

    const/4 v7, 0x0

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

    const/16 v21, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v22, v1

    invoke-direct/range {v6 .. v29}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    return-object v6

    :pswitch_46
    const-wide v1, 0x2a4700000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_52
    const-wide v1, 0xeec00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_5e
    sget-object v1, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->b()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/Context;->getApplicationInfo()Landroid/content/pm/ApplicationInfo;

    move-result-object v1

    return-object v1

    :pswitch_69
    const-wide v1, 0x289700000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_75
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f130336

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_83
    sget-object v1, Lsh/q1;->j:Lsh/q1$c;

    invoke-static {}, Lsh/q1$a;->c()Ljava/util/LinkedHashMap;

    move-result-object v1

    return-object v1

    :pswitch_8a
    sget-object v1, Log/a0;->a:Log/a0;

    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    check-cast v1, Ljava/util/Collection;

    invoke-interface {v1}, Ljava/util/Collection;->isEmpty()Z

    move-result v1

    xor-int/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    return-object v1

    :pswitch_9a
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_9d
    new-instance v1, Ljava/io/File;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    const-string v3, "tmdb"

    invoke-direct {v1, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v1}, Ljava/io/File;->exists()Z

    move-result v2

    if-nez v2, :cond_b7

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    :cond_b7
    return-object v1

    :pswitch_b8
    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v6, 0x218e00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v6, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v9, 0x219400000000L

    invoke-static {v9, v10, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v9, Lcc/j;

    invoke-direct {v9, v6, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v6, 0x219a00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v10, Lcc/j;

    invoke-direct {v10, v6, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x21a400000000L

    invoke-static {v11, v12, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lcc/j;

    invoke-direct {v11, v6, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v12, 0x21ab00000000L

    invoke-static {v12, v13, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v12, Lcc/j;

    invoke-direct {v12, v6, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x21b200000000L

    invoke-static {v13, v14, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v13, Lcc/j;

    invoke-direct {v13, v6, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v6, 0x21ba00000000L

    invoke-static {v6, v7, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x3

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    new-instance v15, Lcc/j;

    invoke-direct {v15, v6, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v6, 0x6

    const/16 v16, 0x1

    const-wide v2, 0x21bf00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x5

    const/16 v17, 0x2

    const-wide v4, 0x21c700000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v4, v14}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v4, v3

    const/4 v14, 0x5

    const-wide v2, 0x21ce00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/16 v18, 0x4

    invoke-static/range {v18 .. v18}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const/16 v19, 0x6

    new-instance v6, Lcc/j;

    invoke-direct {v6, v2, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v2, v8

    const/16 v20, 0x3

    const-wide v7, 0x21d500000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v7, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v3, v15

    const/4 v7, 0x5

    const-wide v14, 0x21db00000000L

    invoke-static {v14, v15, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v15

    const/16 v21, 0x5

    new-instance v7, Lcc/j;

    invoke-direct {v7, v14, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v14, v2

    move-object/from16 v22, v3

    const-wide v2, 0x21e300000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v23, v3

    const-wide v2, 0x21ee00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v2, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 v24, v3

    const-wide v2, 0x21fa00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v1, v15}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0xf

    new-array v1, v1, [Lcc/j;

    const/4 v3, 0x0

    aput-object v14, v1, v3

    aput-object v9, v1, v16

    aput-object v10, v1, v17

    aput-object v11, v1, v20

    aput-object v12, v1, v18

    aput-object v13, v1, v21

    aput-object v22, v1, v19

    const/4 v3, 0x7

    aput-object v4, v1, v3

    const/16 v3, 0x8

    aput-object v5, v1, v3

    const/16 v3, 0x9

    aput-object v6, v1, v3

    const/16 v3, 0xa

    aput-object v8, v1, v3

    const/16 v3, 0xb

    aput-object v7, v1, v3

    const/16 v3, 0xc

    aput-object v23, v1, v3

    const/16 v3, 0xd

    aput-object v24, v1, v3

    const/16 v3, 0xe

    aput-object v2, v1, v3

    invoke-static {v1}, Ldc/b0;->g([Lcc/j;)Ljava/util/Map;

    move-result-object v1

    return-object v1

    :pswitch_1f2
    new-instance v1, Lng/c;

    sget-object v2, Log/i;->t:Log/i;

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const-wide v4, 0x1a6600000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130331

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x1a6f00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v1, v2, v4, v5}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    return-object v1

    :pswitch_21a
    sget-object v1, Lstudio/scillarium/ottnavigator/c$b;->f:Lstudio/scillarium/ottnavigator/c$b;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v1

    return-object v1

    :pswitch_223
    sget-object v1, Lah/b3;->b:Ldg/a;

    iget-object v1, v1, Ldg/a;->b:Ljava/lang/String;

    return-object v1

    :pswitch_228
    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    sget-object v2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v2

    if-eqz v2, :cond_23c

    const-wide v2, 0x903b00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_255

    :cond_23c
    invoke-static {}, Lvh/p;->j()Z

    move-result v2

    if-eqz v2, :cond_24c

    const-wide v2, 0x904100000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    goto :goto_255

    :cond_24c
    const-wide v2, 0x904700000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :goto_255
    return-object v1

    :pswitch_256
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13002f

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x8aca00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :pswitch_26e
    const-wide v1, 0x8b1a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    return-object v1

    :pswitch_27a
    const/16 v1, 0x492

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    return-object v1

    :pswitch_281
    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    sget-object v1, Llg/a;->a:Lag/x;

    sget-object v1, Lnl;->a:Lnl;

    invoke-virtual {v1}, Lnl;->n()I

    move-result v1

    const v2, 0x10d080

    if-eq v1, v2, :cond_2a2

    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v1, 0x196f00000000L

    invoke-static {v1, v2}, Lxa/k;->a(J)Ljava/lang/String;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/e2;->g()V

    :cond_2a2
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2a5
    const-string v8, "4k"

    const-string v9, "orig"

    const-string v2, "sd"

    const-string v3, "hd"

    const-string v4, "hd 50fps"

    const-string v5, "fhd"

    const-string v6, "50fps"

    const-string v7, "uhd"

    filled-new-array/range {v2 .. v9}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-direct {v2, v3}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_2cc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2ea

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, " "

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2cc

    :cond_2ea
    new-instance v1, Lgh/l$b;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-static {v2, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v1

    return-object v1

    :pswitch_data_2f4
    .packed-switch 0x0
        :pswitch_2a5
        :pswitch_281
        :pswitch_27a
        :pswitch_26e
        :pswitch_256
        :pswitch_228
        :pswitch_223
        :pswitch_21a
        :pswitch_1f2
        :pswitch_b8
        :pswitch_9d
        :pswitch_9a
        :pswitch_8a
        :pswitch_83
        :pswitch_75
        :pswitch_69
        :pswitch_5e
        :pswitch_52
        :pswitch_46
    .end packed-switch
.end method
