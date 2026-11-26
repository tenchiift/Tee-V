###### Class ah.p1 (ah.p1)
.class public final synthetic Lah/p1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/p1;->a:I

    iput-object p1, p0, Lah/p1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lah/p1;->a:I

    const/4 v1, 0x3

    const/4 v2, 0x4

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x2

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x1

    iget-object v8, p0, Lah/p1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_256

    check-cast v8, Lvg/m0;

    invoke-virtual {v8}, Lvg/m0;->O()Lvg/g0;

    move-result-object v0

    return-object v0

    :pswitch_16
    check-cast v8, Lvg/g0;

    const-wide v0, 0x3cf800000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x3cfd00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x3d0a00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v9, 0x3d1100000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v9, Lcc/j;

    invoke-direct {v9, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v0, v4, [Lcc/j;

    aput-object v2, v0, v6

    aput-object v9, v0, v7

    invoke-static {v0}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v7

    const/4 v11, 0x0

    const/16 v12, 0x3e

    move-object v6, v8

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    invoke-static/range {v6 .. v12}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_62

    move-object v5, v0

    :cond_62
    if-eqz v5, :cond_7f

    invoke-static {v5}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_7f

    const-wide v1, 0x3d1f00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/h0;->v(Lorg/json/JSONObject;Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    if-eqz v0, :cond_7f

    invoke-virtual {v6, v0}, Lvg/g0;->p(Lorg/json/JSONObject;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_81

    :cond_7f
    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_81
    return-object v0

    :pswitch_82
    check-cast v8, Luh/g;

    iget-boolean v0, v8, Luh/g;->h:Z

    if-nez v0, :cond_8e

    iget-boolean v0, v8, Luh/g;->i:Z

    if-nez v0, :cond_8e

    const/4 v1, 0x4

    goto :goto_93

    :cond_8e
    iget-boolean v0, v8, Luh/g;->j:Z

    if-eqz v0, :cond_93

    const/4 v1, 0x2

    :cond_93
    :goto_93
    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_98
    check-cast v8, Lkotlin/jvm/internal/w;

    iput-boolean v7, v8, Lkotlin/jvm/internal/w;->a:Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_9f
    check-cast v8, Lsh/r;

    new-instance v0, Lgh/k;

    const/16 v1, 0xa

    invoke-direct {v0, v8, v1}, Lgh/k;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_ae
    check-cast v8, Lsh/h;

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v8, Lsh/h;->h:Landroid/app/Activity;

    if-nez v0, :cond_b7

    goto :goto_b8

    :cond_b7
    move-object v5, v0

    :goto_b8
    const v0, 0x7f04027c

    invoke-static {v0, v5}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    const v5, -0x5f0f60

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const v8, -0xf5f60

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v8

    int-to-long v9, v0

    const-wide/32 v11, 0xffffff

    and-long/2addr v9, v11

    const-wide v11, 0xa0000000L

    or-long/2addr v9, v11

    long-to-int v0, v9

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    new-array v2, v2, [Ljava/lang/Integer;

    aput-object v3, v2, v6

    aput-object v5, v2, v7

    aput-object v8, v2, v4

    aput-object v0, v2, v1

    invoke-static {v2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_f0
    check-cast v8, Lqh/a;

    iget-object v0, v8, Lqh/a;->c:Lmg/s;

    sget-object v1, Log/a0;->a:Log/a0;

    const-wide v1, 0x790200000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Log/a0;->p(Ljava/lang/String;)Log/v;

    move-result-object v1

    invoke-virtual {v0, v1}, Lmg/s;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_109
    check-cast v8, Loh/k4;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->u4:Lkg/g3;

    const-string v2, "card"

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    iget-object v0, v8, Loh/k4;->a:Loh/d4;

    invoke-virtual {v0, v6}, Loh/d4;->X(Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_11c
    check-cast v8, Loh/i2;

    iget-object v0, v8, Loh/i2;->b:Loh/h3;

    iget-object v1, v8, Loh/i2;->a:Landroid/app/Activity;

    invoke-virtual {v0, v1, v5}, Loh/h3;->s(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_128
    check-cast v8, Ljh/j;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->h:Lah/d5;

    invoke-virtual {v0, v8}, Lah/d5;->z(Ljh/j;)Z

    move-result v1

    xor-int/2addr v1, v7

    invoke-virtual {v0, v8, v1}, Lah/d5;->x(Ljh/j;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_13c
    check-cast v8, Lhh/k;

    invoke-virtual {v8}, Lhh/k;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_144
    check-cast v8, Lng/c;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/16 v1, 0x3e

    invoke-static {v0, v8, v6, v1}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    return-object v0

    :pswitch_154
    check-cast v8, Ljava/util/ArrayList;

    invoke-virtual {v8}, Ljava/util/ArrayList;->size()I

    move-result v0

    if-eqz v0, :cond_17d

    if-eq v0, v7, :cond_176

    new-instance v0, Lfh/c0;

    invoke-direct {v0, v4}, Lfh/c0;-><init>(I)V

    new-instance v1, Log/g0;

    invoke-direct {v1, v0}, Log/g0;-><init>(Lfh/c0;)V

    invoke-static {v8, v1}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lqg/d;

    sget-object v0, Lag/g0;->c:Lcc/n;

    goto :goto_17d

    :cond_176
    invoke-static {v8}, Ldc/s;->b0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v0

    move-object v5, v0

    check-cast v5, Lqg/d;

    :cond_17d
    :goto_17d
    return-object v5

    :pswitch_17e
    check-cast v8, Log/a0$a;

    iget-object v0, v8, Log/a0$a;->h:Ljava/lang/String;

    if-nez v0, :cond_185

    goto :goto_1b9

    :cond_185
    const-wide v6, 0x5b5200000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v2, v1, v5}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v4, 0x5b5f00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v4, 0x5b6800000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-string v2, ".m3u"

    invoke-virtual {v0, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v5

    :goto_1b9
    return-object v5

    :pswitch_1ba
    check-cast v8, Lkg/k;

    iget-object v0, v8, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_1c3

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_1c3
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1c6
    check-cast v8, Lstudio/scillarium/ottnavigator/i;

    new-instance v0, Lsh/x;

    iget-object v1, v8, Lstudio/scillarium/ottnavigator/i;->a:Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-direct {v0, v1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v1, Ljg/y0;

    invoke-direct {v1, v7, v8, v0}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1da
    check-cast v8, Lstudio/scillarium/ottnavigator/c;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    invoke-virtual {v8, v7, v6}, Lstudio/scillarium/ottnavigator/c;->m0(ZZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1e4
    check-cast v8, Lah/v1;

    new-instance v0, Lvh/i1;

    invoke-direct {v0}, Lvh/i1;-><init>()V

    iget-object v1, v8, Lah/v1;->b:Lag/z;

    invoke-virtual {v1}, Lag/z;->e()Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1fc
    :goto_1fc
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_217

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Lag/z$a;

    iget-object v4, v4, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v4, Lah/m1;

    invoke-virtual {v4}, Lah/m1;->c()Z

    move-result v4

    if-nez v4, :cond_1fc

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1fc

    :cond_217
    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v1

    invoke-static {v1}, Ldc/a0;->c(I)I

    move-result v1

    const/16 v3, 0x10

    if-ge v1, v3, :cond_225

    const/16 v1, 0x10

    :cond_225
    new-instance v3, Ljava/util/LinkedHashMap;

    invoke-direct {v3, v1}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    :goto_22e
    if-ge v6, v1, :cond_246

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v6, v6, 0x1

    check-cast v4, Lag/z$a;

    iget-object v7, v4, Lag/z$a;->a:Ljava/lang/Object;

    iget-object v4, v4, Lag/z$a;->b:Ljava/lang/Object;

    check-cast v4, Lah/m1;

    invoke-virtual {v4, v0}, Lah/m1;->g(Lvh/i1;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_22e

    :cond_246
    sget-object v0, Lcg/l;->o:Lcg/l;

    new-instance v1, Lcg/w;

    const/16 v2, 0xb

    invoke-direct {v1, v5, v3, v5, v2}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    invoke-virtual {v0, v1}, Lcg/l;->a(Lcg/w;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_256
    .packed-switch 0x0
        :pswitch_1e4
        :pswitch_1da
        :pswitch_1c6
        :pswitch_1ba
        :pswitch_17e
        :pswitch_154
        :pswitch_144
        :pswitch_13c
        :pswitch_128
        :pswitch_11c
        :pswitch_109
        :pswitch_f0
        :pswitch_ae
        :pswitch_9f
        :pswitch_98
        :pswitch_82
        :pswitch_16
    .end packed-switch
.end method

###### Class og.g0 (og.g0)
.class public final synthetic Log/g0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic a:Lfh/c0;


# direct methods
.method public synthetic constructor <init>(Lfh/c0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/g0;->a:Lfh/c0;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    iget-object v0, p0, Log/g0;->a:Lfh/c0;

    invoke-virtual {v0, p1, p2}, Lfh/c0;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    return p1
.end method
