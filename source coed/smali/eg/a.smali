###### Class eg.a (eg.a)
.class public final synthetic Leg/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Leg/a;->a:I

    iput-object p1, p0, Leg/a;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Leg/a;->a:I

    const/4 v1, 0x3

    const/4 v2, 0x2

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-object v6, p0, Leg/a;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_29c

    check-cast v6, Lvh/r0;

    invoke-virtual {v6}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14
    move-object v1, v6

    check-cast v1, Lvg/g0;

    const-wide v6, 0x3d2200000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x3d2700000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Lcc/j;

    invoke-direct {v7, v4, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v8, 0x3d3400000000L

    invoke-static {v8, v9, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v8, 0x3d3b00000000L

    invoke-static {v8, v9, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v6, Lcc/j;

    invoke-direct {v6, v4, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v2, [Lcc/j;

    aput-object v7, v0, v3

    aput-object v6, v0, v5

    invoke-static {v0}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v2

    const/4 v6, 0x0

    const/16 v7, 0x3e

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v7}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5d
    check-cast v6, Lvg/t;

    new-instance v0, Lvg/e1;

    const/16 v1, 0x2c

    invoke-direct {v0, v4, v1}, Lvg/e1;-><init>(Ljava/lang/String;I)V

    iget-object v1, v6, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_6b

    move-object v4, v1

    :cond_6b
    iput-object v4, v0, Log/m;->a:Log/a0$a;

    return-object v0

    :pswitch_6e
    check-cast v6, Lqh/a;

    iget-object v0, v6, Lqh/a;->b:Loh/h3;

    invoke-virtual {v0}, Loh/h3;->r()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_78
    check-cast v6, Loh/k4;

    invoke-virtual {v6}, Loh/k4;->a()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_80
    check-cast v6, Loh/p1;

    iget-object v0, v6, Landroidx/fragment/app/c;->f:Landroid/os/Bundle;

    if-eqz v0, :cond_8d

    const-string v1, "is_series"

    invoke-virtual {v0, v1, v3}, Landroid/os/Bundle;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    goto :goto_8e

    :cond_8d
    const/4 v0, 0x0

    :goto_8e
    if-eqz v0, :cond_9c

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0, v4}, Lah/d5;->C(Ljava/lang/Boolean;)Ljava/util/ArrayList;

    move-result-object v0

    goto :goto_a7

    :cond_9c
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0, v4}, Lah/d5;->B(Ljava/lang/Boolean;)Ljava/util/ArrayList;

    move-result-object v0

    :goto_a7
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_b0
    :goto_b0
    if-ge v3, v2, :cond_cc

    invoke-virtual {v0, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v3, v3, 0x1

    move-object v7, v5

    check-cast v7, Ljh/j;

    sget-object v8, Lah/e2;->a:Lah/e2;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v8, Lah/e2;->h:Lah/d5;

    invoke-virtual {v8, v7}, Lah/d5;->z(Ljh/j;)Z

    move-result v7

    if-nez v7, :cond_b0

    invoke-virtual {v1, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b0

    :cond_cc
    invoke-virtual {v1}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_d3

    move-object v4, v1

    :cond_d3
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Loh/p1$d;

    invoke-direct {v2, v6, v4}, Loh/p1$d;-><init>(Loh/p1;Ljava/util/ArrayList;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_f5

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_100

    :cond_f5
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_100
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_103
    check-cast v6, Landroid/util/JsonReader;

    new-instance v0, Log/a0$a;

    invoke-direct {v0}, Log/a0$a;-><init>()V

    new-instance v2, Lkotlin/jvm/internal/z;

    invoke-direct {v2}, Lkotlin/jvm/internal/z;-><init>()V

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lah/u4;

    invoke-direct {v3, v0, v6, v2, v1}, Lah/u4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v6, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-wide v3, v2, Lkotlin/jvm/internal/z;->a:J

    const-wide v5, 0x16be26be410L

    cmp-long v1, v3, v5

    if-gez v1, :cond_126

    iput-wide v5, v2, Lkotlin/jvm/internal/z;->a:J

    :cond_126
    iget-wide v1, v2, Lkotlin/jvm/internal/z;->a:J

    iput-wide v1, v0, Log/a0$a;->b:J

    return-object v0

    :pswitch_12b
    check-cast v6, Lnh/d0;

    invoke-static {v6, v4, v1}, Lnh/d0;->e(Lnh/d0;Lng/e;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_133
    check-cast v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;

    new-instance v0, Lkg/e1;

    invoke-direct {v0}, Lkg/e1;-><init>()V

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/ui/LauncherButtons;->a:Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v0, v1, v4}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_142
    check-cast v6, Lstudio/scillarium/ottnavigator/i;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1304a3

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget v1, v1, Lstudio/scillarium/ottnavigator/f;->s:I

    const v2, 0x7f130405

    packed-switch v1, :pswitch_data_2b8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1a5

    :pswitch_164
    const v1, 0x7f130131

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1a5

    :pswitch_170
    const-string v1, "18:9"

    goto :goto_1a5

    :pswitch_173
    const-string v1, "21:9"

    goto :goto_1a5

    :pswitch_176
    const-string v1, "16:9"

    goto :goto_1a5

    :pswitch_179
    const v1, 0x7f130408

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1a5

    :pswitch_185
    const v1, 0x7f130407

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1a5

    :pswitch_191
    const v1, 0x7f130404

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    goto :goto_1a5

    :pswitch_19d
    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    :goto_1a5
    const-string v2, " ("

    const-string v3, ")"

    invoke-static {v0, v2, v1, v3}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1ae
    check-cast v6, Lstudio/scillarium/ottnavigator/f;

    iget-object v0, v6, Lstudio/scillarium/ottnavigator/f;->q:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    double-to-int v0, v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-object v1, v6, Lstudio/scillarium/ottnavigator/f;->r:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v1

    double-to-int v1, v1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v2

    :pswitch_1d8
    check-cast v6, Ljg/c;

    iget-object v0, v6, Landroidx/fragment/app/c;->w:Landroidx/fragment/app/c;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/c;

    if-eqz v1, :cond_1e3

    move-object v4, v0

    check-cast v4, Lstudio/scillarium/ottnavigator/c;

    :cond_1e3
    if-eqz v4, :cond_1e9

    const/4 v0, 0x4

    invoke-static {v4, v5, v5, v0}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    :cond_1e9
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1ec
    check-cast v6, Leg/d;

    new-instance v0, Ljava/util/LinkedHashSet;

    invoke-direct {v0}, Ljava/util/LinkedHashSet;-><init>()V

    iget-object v1, v6, Leg/d;->e:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v1}, Lj$/util/concurrent/ConcurrentHashMap;->values()Ljava/util/Collection;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_1ff
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_222

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Leg/d$a;

    iget-short v7, v4, Leg/d$a;->a:S

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    iget-byte v4, v4, Leg/d$a;->f:B

    and-int/lit8 v4, v4, 0x7f

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    new-instance v8, Lcc/j;

    invoke-direct {v8, v7, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_1ff

    :cond_222
    const/4 v1, 0x0

    :goto_223
    const/16 v4, 0x200

    if-ge v1, v4, :cond_240

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    iget-object v7, v6, Leg/d;->f:[B

    aget-byte v7, v7, v1

    and-int/lit8 v7, v7, 0x7f

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v1, v1, 0x1

    goto :goto_223

    :cond_240
    iget-object v1, v6, Leg/d;->a:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v1

    if-eqz v1, :cond_295

    array-length v4, v1

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_24b
    if-ge v6, v4, :cond_294

    aget-object v8, v1, v6

    invoke-virtual {v8}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v9

    new-array v10, v5, [C

    const/16 v11, 0x2e

    aput-char v11, v10, v3

    const/4 v11, 0x6

    invoke-static {v9, v10, v11}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v9

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v10

    if-ne v10, v2, :cond_291

    invoke-interface {v9, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    const/16 v11, 0xa

    invoke-static {v11, v10}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v10

    if-eqz v10, :cond_291

    invoke-interface {v9, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v11, v9}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v9

    if-eqz v9, :cond_291

    new-instance v11, Lcc/j;

    invoke-direct {v11, v10, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    invoke-interface {v0, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_291

    invoke-virtual {v8}, Ljava/io/File;->length()J

    invoke-virtual {v8}, Ljava/io/File;->delete()Z

    add-int/lit8 v7, v7, 0x1

    :cond_291
    add-int/lit8 v6, v6, 0x1

    goto :goto_24b

    :cond_294
    move v3, v7

    :cond_295
    if-lez v3, :cond_299

    sget-object v0, Lag/g0;->c:Lcc/n;

    :cond_299
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_29c
    .packed-switch 0x0
        :pswitch_1ec
        :pswitch_1d8
        :pswitch_1ae
        :pswitch_142
        :pswitch_133
        :pswitch_12b
        :pswitch_103
        :pswitch_80
        :pswitch_78
        :pswitch_6e
        :pswitch_5d
        :pswitch_14
    .end packed-switch

    :pswitch_data_2b8
    .packed-switch 0x1
        :pswitch_19d
        :pswitch_191
        :pswitch_185
        :pswitch_179
        :pswitch_176
        :pswitch_173
        :pswitch_170
        :pswitch_164
    .end packed-switch
.end method
