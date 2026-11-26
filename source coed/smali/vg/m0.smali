###### Class vg.m0 (vg.m0)
.class public final Lvg/m0;
.super Log/m;


# instance fields
.field public final b:Ljava/lang/String;

.field public final c:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Log/a0$a;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lpc/q;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/q<",
            "Lng/e;",
            "Lng/h;",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Z

.field public f:Lcc/n;

.field public g:I

.field public h:Z

.field public i:Ljava/lang/String;

.field public j:Ljh/j;

.field public k:Ljh/j;

.field public final l:Lvg/i0;


# direct methods
.method public constructor <init>(Ljava/lang/String;Lkg/f2;Log/s;I)V
    .registers 7

    and-int/lit8 v0, p4, 0x1

    const/4 v1, 0x0

    if-eqz v0, :cond_6

    move-object p1, v1

    :cond_6
    and-int/lit8 v0, p4, 0x2

    if-eqz v0, :cond_b

    move-object p2, v1

    :cond_b
    and-int/lit8 v0, p4, 0x4

    if-eqz v0, :cond_10

    move-object p3, v1

    :cond_10
    and-int/lit8 p4, p4, 0x10

    const/4 v0, 0x1

    if-eqz p4, :cond_17

    const/4 p4, 0x1

    goto :goto_18

    :cond_17
    const/4 p4, 0x0

    :goto_18
    invoke-direct {p0}, Log/m;-><init>()V

    iput-object p1, p0, Lvg/m0;->b:Ljava/lang/String;

    iput-object p2, p0, Lvg/m0;->c:Lpc/l;

    iput-object p3, p0, Lvg/m0;->d:Lpc/q;

    iput-boolean p4, p0, Lvg/m0;->e:Z

    new-instance p1, Lah/p1;

    const/16 p2, 0x11

    invoke-direct {p1, p0, p2}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    new-instance p2, Lcc/n;

    invoke-direct {p2, p1}, Lcc/n;-><init>(Lpc/a;)V

    iput-object p2, p0, Lvg/m0;->f:Lcc/n;

    iput-boolean v0, p0, Lvg/m0;->h:Z

    new-instance p1, Lvg/i0;

    invoke-direct {p1, p0}, Lvg/i0;-><init>(Lvg/m0;)V

    iput-object p1, p0, Lvg/m0;->l:Lvg/i0;

    return-void
.end method

.method public static S(Ljava/lang/String;)Ljava/lang/String;
    .registers 4

    const-wide v0, 0x422300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_12

    const/4 p0, 0x0

    :cond_12
    return-object p0
.end method


# virtual methods
.method public final C(Lng/e;)Ljava/lang/String;
    .registers 3

    if-eqz p1, :cond_c

    const-string v0, "st_tech"

    invoke-virtual {p1, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_b

    goto :goto_c

    :cond_b
    return-object p1

    :cond_c
    :goto_c
    const/4 p1, 0x0

    return-object p1
.end method

.method public final F()Ljava/util/List;
    .registers 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lng/e;",
            ">;"
        }
    .end annotation

    move-object/from16 v2, p0

    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    iget-object v0, v0, Lvg/g0;->n:Ljava/lang/String;

    sget-object v1, Ldc/u;->a:Ldc/u;

    const/4 v6, 0x0

    if-nez v0, :cond_32

    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    invoke-virtual {v0, v6}, Lvg/g0;->a(Z)Z

    move-result v0

    if-nez v0, :cond_32

    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    iget-object v0, v0, Lvg/g0;->p:Ljava/lang/String;

    const-string v3, "no auth: "

    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lvg/m0;->i:Ljava/lang/String;

    return-object v1

    :cond_32
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    iget-object v4, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    move-object v7, v4

    check-cast v7, Lvg/g0;

    invoke-virtual {v7}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v4, 0x3a2200000000L

    sget-object v14, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v8, 0x3a2700000000L

    invoke-static {v8, v9, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v8, Lcc/j;

    invoke-direct {v8, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v4, 0x3a2b00000000L

    invoke-static {v4, v5, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v9, 0x3a3200000000L

    invoke-static {v9, v10, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    new-instance v9, Lcc/j;

    invoke-direct {v9, v4, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v15, 0x2

    new-array v4, v15, [Lcc/j;

    aput-object v8, v4, v6

    const/4 v5, 0x1

    aput-object v9, v4, v5

    invoke-static {v4}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v8

    const/4 v12, 0x0

    const/16 v13, 0x3e

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v7 .. v13}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v4

    const/16 v7, 0x7b

    invoke-static {v4, v7}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    if-nez v7, :cond_9a

    const/4 v7, 0x0

    const/4 v13, 0x0

    goto/16 :goto_141

    :cond_9a
    invoke-static {v4}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v4

    if-eqz v4, :cond_af

    const-wide v9, 0x41e900000000L

    invoke-static {v9, v10, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v4

    if-nez v4, :cond_b2

    :cond_af
    const/4 v13, 0x0

    goto/16 :goto_140

    :cond_b2
    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v7

    const/4 v9, 0x0

    :goto_b7
    if-ge v9, v7, :cond_139

    invoke-virtual {v4, v9}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v10

    const-wide v11, 0x41ec00000000L

    invoke-static {v11, v12, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v12, 0x41ef00000000L

    invoke-static {v12, v13, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move/from16 v16, v7

    const/4 v13, 0x0

    const-wide v6, 0x41f500000000L

    invoke-static {v6, v7, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    move v10, v9

    const-wide v8, 0x41fe00000000L

    invoke-static {v8, v9, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v11, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_fe

    invoke-virtual {v4}, Lorg/json/JSONArray;->length()I

    move-result v8

    if-le v8, v5, :cond_fe

    goto :goto_131

    :cond_fe
    new-instance v8, Lng/c;

    sget-object v9, Log/i;->e:Log/i;

    invoke-direct {v8, v9, v11, v12}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v9, v10, 0x1

    iput v9, v8, Lng/c;->f:I

    move-object v11, v8

    const-wide v7, 0x420000000000L

    invoke-static {v7, v8, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_11f

    invoke-virtual {v3, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v6, Log/i;->i:Log/i;

    goto :goto_12c

    :cond_11f
    sget-object v6, Lng/d;->f:Lng/d$a;

    sget-object v7, Lng/d;->h:Lng/d;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v12, v7}, Lng/d$a;->a(Ljava/lang/String;Lng/d;)Lng/d;

    move-result-object v6

    iget-object v6, v6, Lng/d;->a:Log/i;

    :goto_12c
    iput-object v6, v11, Lng/c;->a:Log/i;

    invoke-virtual {v0, v11}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_131
    add-int/lit8 v6, v10, 0x1

    move v9, v6

    move/from16 v7, v16

    const/4 v6, 0x0

    goto/16 :goto_b7

    :cond_139
    const/4 v13, 0x0

    new-instance v7, Lcc/j;

    invoke-direct {v7, v0, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_141

    :goto_140
    const/4 v7, 0x0

    :goto_141
    if-eqz v7, :cond_14e

    iget-object v0, v7, Lcc/j;->a:Ljava/lang/Object;

    move-object v3, v0

    check-cast v3, Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_151

    :cond_14e
    const/4 v7, 0x0

    goto/16 :goto_321

    :cond_151
    iget-object v0, v7, Lcc/j;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Ljava/util/List;

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Lcom/applovin/impl/mediation/x;

    const/4 v10, 0x3

    invoke-direct {v8, v2, v3, v6, v10}, Lcom/applovin/impl/mediation/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v0, Lah/y1;

    const/4 v11, 0x1

    const/4 v5, 0x1

    invoke-direct/range {v0 .. v5}, Lah/y1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    sget-object v1, Lkg/g3;->F1:Lkg/g3;

    invoke-virtual {v1, v11}, Lkg/g3;->l(Z)Z

    move-result v1

    const/4 v3, 0x6

    if-eqz v1, :cond_181

    new-instance v1, Lcom/applovin/adview/a;

    invoke-direct {v1, v3, v2, v7}, Lcom/applovin/adview/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    goto :goto_182

    :cond_181
    const/4 v1, 0x0

    :goto_182
    new-array v5, v10, [Ljava/lang/Runnable;

    aput-object v8, v5, v13

    aput-object v0, v5, v11

    aput-object v1, v5, v15

    invoke-static {v5}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    new-instance v1, Ldc/r;

    invoke-direct {v1, v0}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v5, Loh/r1;

    invoke-direct {v5, v3}, Loh/r1;-><init>(I)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v0, 0x4

    invoke-static {v1, v5, v0}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    invoke-virtual {v6, v4}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v6, v7}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_31d

    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v3, 0x3f5d00000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v1, Lkotlin/jvm/internal/w;

    invoke-direct {v1}, Lkotlin/jvm/internal/w;-><init>()V

    const-wide v3, 0x3f6d00000000L

    invoke-static {v3, v4, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v4, 0x3f7100000000L

    invoke-static {v4, v5, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_1da
    :goto_1da
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_28c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    iget-boolean v5, v1, Lkotlin/jvm/internal/w;->a:Z

    if-nez v5, :cond_1da

    iget-object v5, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvg/g0;

    const-wide v7, 0x3f7800000000L

    invoke-static {v7, v8, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v7, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v4, 0x3

    const-wide v9, 0x3f7d00000000L

    invoke-static {v9, v10, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v10, v8

    const-wide v7, 0x3f8400000000L

    invoke-static {v7, v8, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v9, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v9, 0x0

    const-wide v12, 0x3f9500000000L

    invoke-static {v12, v13, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    move-object v13, v8

    const-wide v7, 0x3f9e00000000L

    invoke-static {v7, v8, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v12, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v7, v10

    const/4 v12, 0x0

    const-wide v9, 0x3fa000000000L

    invoke-static {v9, v10, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    move-object v10, v13

    const/16 v17, 0x0

    const-wide v12, 0x3fa700000000L

    invoke-static {v12, v13, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lcc/j;

    invoke-direct {v13, v9, v12}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v9, 0x1

    const-wide v11, 0x3fad00000000L

    invoke-static {v11, v12, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    move-object v12, v10

    const/16 v18, 0x1

    const-wide v9, 0x3fb300000000L

    invoke-static {v9, v10, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v11, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v9, 0x5

    new-array v9, v9, [Lcc/j;

    aput-object v7, v9, v17

    aput-object v12, v9, v18

    aput-object v8, v9, v15

    aput-object v13, v9, v4

    aput-object v10, v9, v0

    invoke-static {v9}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v7

    new-instance v8, Lah/s4;

    const/16 v9, 0x9

    invoke-direct {v8, v1, v9}, Lah/s4;-><init>(Ljava/lang/Object;I)V

    const/16 v9, 0xd8

    const/4 v12, 0x0

    invoke-static {v5, v7, v12, v8, v9}, Lvg/g0;->n(Lvg/g0;Ljava/util/LinkedHashMap;Lah/u3;Lpc/l;I)V

    const/4 v10, 0x3

    const/4 v11, 0x1

    const/4 v13, 0x0

    goto/16 :goto_1da

    :cond_28c
    const/16 v17, 0x0

    const/16 v18, 0x1

    iget-boolean v0, v1, Lkotlin/jvm/internal/w;->a:Z

    if-eqz v0, :cond_31d

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x3f6500000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Lng/e;

    invoke-direct {v0}, Lng/e;-><init>()V

    iget-object v9, v2, Log/m;->a:Log/a0$a;

    if-eqz v9, :cond_2a8

    goto :goto_2a9

    :cond_2a8
    const/4 v9, 0x0

    :goto_2a9
    iget-object v1, v9, Log/a0$a;->d:Ljava/lang/String;

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v4, "vod"

    invoke-virtual {v3, v4}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-nez v3, :cond_2eb

    const v3, 0x7f130497

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v4

    if-lez v4, :cond_2eb

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v13, 0x0

    invoke-virtual {v3, v13}, Ljava/lang/String;->charAt(I)C

    move-result v5

    invoke-static {v5}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v8

    if-eqz v8, :cond_2e2

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-static {v5, v8}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v5

    :goto_2e0
    const/4 v9, 0x1

    goto :goto_2e7

    :cond_2e2
    invoke-static {v5}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v5

    goto :goto_2e0

    :goto_2e7
    invoke-static {v4, v5, v3, v9}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v3

    :cond_2eb
    const-string v4, " ("

    const-string v5, ")"

    invoke-static {v1, v4, v3, v5}, Lcom/applovin/impl/v8;->d(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iget v3, v0, Lng/e;->m:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v5, "_"

    invoke-direct {v4, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "_vod"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v0, v3, v1}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    iput-object v1, v0, Lng/e;->c:Ljava/lang/String;

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    sget-object v3, Ldc/v;->a:Ldc/v;

    invoke-static {v3, v1}, Log/m;->D(Ljava/util/Map;Ljava/util/Map;)Lng/c;

    move-result-object v1

    iput-object v1, v0, Lng/e;->f:Lng/c;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_31d
    const/4 v7, 0x0

    iput-object v7, v2, Lvg/m0;->i:Ljava/lang/String;

    return-object v6

    :goto_321
    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    iget-object v3, v0, Lvg/g0;->l:Lag/z;

    invoke-virtual {v3}, Lag/z;->a()V

    iput-object v7, v0, Lvg/g0;->n:Ljava/lang/String;

    iput-object v7, v0, Lvg/g0;->o:Ljava/lang/Integer;

    const-wide v3, 0x34ca00000000L

    invoke-static {v3, v4, v14}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Lvg/g0;->p:Ljava/lang/String;

    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    iget-boolean v0, v0, Lvg/g0;->s:Z

    if-eqz v0, :cond_371

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v3, 0x3f5500000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    const/4 v13, 0x0

    iput-boolean v13, v0, Lvg/g0;->s:Z

    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    invoke-virtual {v0, v13}, Lvg/g0;->a(Z)Z

    move-result v0

    if-eqz v0, :cond_37c

    invoke-virtual {v2}, Lvg/m0;->F()Ljava/util/List;

    move-result-object v0

    return-object v0

    :cond_371
    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    const/4 v9, 0x1

    iput-boolean v9, v0, Lvg/g0;->s:Z

    :cond_37c
    iget-object v0, v2, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    iget-object v0, v0, Lvg/g0;->p:Ljava/lang/String;

    const-string v3, "no categories: "

    invoke-static {v3, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Lvg/m0;->i:Ljava/lang/String;

    return-object v1
.end method

.method public final G(Ljh/j;Lah/d5$a;)Ljava/util/List;
    .registers 24
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljh/j;",
            "Lah/d5$a;",
            ")",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0x431e00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v2, 0x1

    const/4 v3, 0x0

    const/4 v5, 0x0

    if-nez v1, :cond_146

    iput-object v5, v0, Lvg/m0;->j:Ljh/j;

    iput-object v5, v0, Lvg/m0;->k:Ljh/j;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvg/g0;

    const-wide v7, 0x432200000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lvg/g0;->l(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_38

    goto :goto_39

    :cond_38
    move-object v6, v5

    :goto_39
    const-string v7, "_bt"

    if-eqz v6, :cond_b2

    new-instance v8, Ljh/j;

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v8, v5, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v9, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v10, "vod-video"

    invoke-virtual {v9, v10}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_81

    const v9, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    invoke-virtual {v10, v9}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-lez v10, :cond_81

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v3}, Ljava/lang/String;->charAt(I)C

    move-result v11

    invoke-static {v11}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v12

    if-eqz v12, :cond_79

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v12

    invoke-static {v11, v12}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v11

    goto :goto_7d

    :cond_79
    invoke-static {v11}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v11

    :goto_7d
    invoke-static {v10, v11, v9, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v9

    :cond_81
    invoke-virtual {v8, v9}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v9, 0x22f

    invoke-static {v9}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v9

    iput-object v9, v8, Ljh/j;->g:Ljava/lang/Integer;

    const-wide v9, 0x432600000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v8, v7, v9}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v9, v8, Ljh/j;->d:Lag/y;

    invoke-virtual {v9, v6}, Lag/y;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v9

    const/4 v10, 0x0

    :goto_a2
    if-ge v10, v9, :cond_af

    invoke-virtual {v6, v10}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v11

    add-int/lit8 v10, v10, 0x1

    check-cast v11, Ljh/j;

    iput-object v8, v11, Ljh/j;->a:Ljh/j;

    goto :goto_a2

    :cond_af
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_b2
    iget-object v6, v0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvg/g0;

    const-wide v8, 0x432f00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Lvg/g0;->l(Ljava/lang/String;)Ljava/util/ArrayList;

    move-result-object v6

    invoke-virtual {v6}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_ce

    goto :goto_cf

    :cond_ce
    move-object v6, v5

    :goto_cf
    if-eqz v6, :cond_145

    new-instance v8, Ljh/j;

    sget-object v9, Lng/j;->f:Lng/j;

    invoke-direct {v8, v5, v9}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v9, "vod-series"

    invoke-virtual {v5, v9}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_115

    const v5, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v9

    invoke-virtual {v9, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v9

    if-lez v9, :cond_115

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/String;->charAt(I)C

    move-result v10

    invoke-static {v10}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v11

    if-eqz v11, :cond_10d

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v11

    invoke-static {v10, v11}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v10

    goto :goto_111

    :cond_10d
    invoke-static {v10}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v10

    :goto_111
    invoke-static {v9, v10, v5, v2}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v5

    :cond_115
    invoke-virtual {v8, v5}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v2, 0x331

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v8, Ljh/j;->g:Ljava/lang/Integer;

    const-wide v9, 0x433600000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v8, v7, v2}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v2, v8, Ljh/j;->d:Lag/y;

    invoke-virtual {v2, v6}, Lag/y;->addAll(Ljava/util/Collection;)Z

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v2

    :goto_135
    if-ge v3, v2, :cond_142

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    check-cast v4, Ljh/j;

    iput-object v8, v4, Ljh/j;->a:Ljh/j;

    goto :goto_135

    :cond_142
    invoke-virtual {v1, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_145
    return-object v1

    :cond_146
    iget-object v6, v1, Ljh/j;->b:Lng/j;

    sget-object v7, Lng/j;->d:Lng/j;

    const/4 v8, 0x3

    const/4 v9, 0x6

    const/16 v10, 0x3a

    const/4 v11, 0x2

    if-ne v6, v7, :cond_391

    iget-object v6, v0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvg/g0;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v12, 0x3bb700000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v6, v1, Ljh/j;->l:Ljava/lang/String;

    if-eqz v6, :cond_176

    const-wide v12, 0x3bbb00000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v6, v12, v3}, Lxc/l;->q(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    goto :goto_177

    :cond_176
    const/4 v6, 0x0

    :goto_177
    if-eqz v6, :cond_391

    iget-object v5, v0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v5}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v5

    move-object v12, v5

    check-cast v12, Lvg/g0;

    invoke-virtual {v12}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v5, 0x3bc200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v5, 0x3bc700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    iget-object v6, v1, Ljh/j;->l:Ljava/lang/String;

    if-eqz v6, :cond_5a8

    new-array v7, v2, [C

    aput-char v10, v7, v3

    invoke-static {v6, v7, v9}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v6, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-interface {v6, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const-wide v13, 0x396d00000000L

    invoke-static {v13, v14, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v13, 0x397300000000L

    invoke-static {v13, v14, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v10, Lkotlin/jvm/internal/y;

    invoke-direct {v10}, Ljava/lang/Object;-><init>()V

    iput v11, v10, Lkotlin/jvm/internal/y;->a:I

    const-wide v13, 0x397800000000L

    invoke-static {v13, v14, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lcc/j;

    invoke-direct {v14, v13, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v13, v12

    const/16 p2, 0x2

    const-wide v11, 0x397d00000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const/16 v19, 0x1

    const/16 v20, 0x0

    const-wide v2, 0x398400000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v11, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x39a100000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v11, Lcc/j;

    invoke-direct {v11, v2, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    new-array v2, v8, [Lcc/j;

    aput-object v14, v2, v20

    aput-object v3, v2, v19

    aput-object v11, v2, p2

    invoke-static {v2}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v2

    new-instance v3, Lah/r4;

    const/16 v6, 0x8

    invoke-direct {v3, v10, v6}, Lah/r4;-><init>(Ljava/lang/Object;I)V

    const/16 v17, 0x0

    const/16 v18, 0x36

    const/4 v14, 0x0

    const/4 v15, 0x0

    move-object/from16 v16, v3

    move-object v12, v13

    move-object v13, v2

    invoke-static/range {v12 .. v18}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v2

    move-object v13, v12

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-nez v2, :cond_233

    goto/16 :goto_5a8

    :cond_233
    invoke-static {v2}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_5a8

    const-wide v10, 0x3bcb00000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_24a

    goto/16 :goto_5a8

    :cond_24a
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v8

    const/4 v10, 0x0

    :goto_254
    if-ge v10, v8, :cond_2a1

    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v11

    const-wide v14, 0x3bce00000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v14, 0x3bd100000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v12, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    const-wide v14, 0x3bd300000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v12, v14}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_29e

    const-wide v14, 0x3bd500000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v11, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-nez v11, :cond_29b

    const-wide v14, 0x3bdb00000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    :cond_29b
    invoke-static {v12, v11, v3}, Landroidx/appcompat/view/menu/r;->i(Ljava/lang/String;Ljava/lang/String;Ljava/util/ArrayList;)V

    :cond_29e
    add-int/lit8 v10, v10, 0x1

    goto :goto_254

    :cond_2a1
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v8, Lah/e2;->a:Lah/e2;

    new-instance v10, Ldc/r;

    invoke-direct {v10, v3}, Ldc/r;-><init>(Ljava/lang/Iterable;)V

    new-instance v3, Ljh/x;

    const/4 v11, 0x1

    invoke-direct {v3, v13, v9, v7, v11}, Ljh/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10, v3, v6}, Lah/e2;->b(Lwc/h;Lpc/l;I)Lag/y;

    move-result-object v3

    invoke-virtual {v3}, Lag/y;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :goto_2be
    move-object v6, v3

    check-cast v6, Lag/y$a;

    invoke-virtual {v6}, Lag/y$a;->hasNext()Z

    move-result v8

    const v10, 0x7f1300b4

    const-string v11, ":"

    if-eqz v8, :cond_318

    invoke-virtual {v6}, Lag/y$a;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lcc/j;

    iget-object v8, v6, Lcc/j;->a:Ljava/lang/Object;

    check-cast v8, Ljava/lang/String;

    iget-object v6, v6, Lcc/j;->b:Ljava/lang/Object;

    check-cast v6, Ljava/lang/String;

    new-instance v12, Ljh/j;

    sget-object v13, Lng/j;->d:Lng/j;

    invoke-direct {v12, v1, v13}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const-wide v13, 0x3bdd00000000L

    invoke-static {v13, v14, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v6, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_309

    const/4 v13, 0x2

    iput v13, v12, Ljh/j;->q:I

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v6

    const-wide v13, 0x3be000000000L

    invoke-static {v13, v14, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v12, v6}, Ljh/j;->k(Ljava/lang/String;)V

    goto :goto_30c

    :cond_309
    invoke-virtual {v12, v6}, Ljh/j;->k(Ljava/lang/String;)V

    :goto_30c
    invoke-static {v7, v11, v9, v11, v8}, Landroidx/appcompat/app/s;->f(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iput-object v6, v12, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v2, v12}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/16 p2, 0x2

    goto :goto_2be

    :cond_318
    new-instance v3, Ljh/j;

    sget-object v6, Lng/j;->d:Lng/j;

    invoke-direct {v3, v1, v6}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const/4 v8, 0x1

    iput v8, v3, Ljh/j;->q:I

    sget-object v8, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v8

    const v12, 0x7f1300bf

    invoke-virtual {v8, v12}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v8

    const-wide v12, 0x3bf000000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v3, v8}, Ljh/j;->k(Ljava/lang/String;)V

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, ":__new__"

    invoke-virtual {v8, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v3, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    new-instance v3, Ljh/j;

    invoke-direct {v3, v1, v6}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    const/4 v13, 0x2

    iput v13, v3, Ljh/j;->q:I

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v10}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v12, 0x3c0000000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v3, v1}, Ljh/j;->k(Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ":*"

    invoke-virtual {v1, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v5, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5, v2}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    return-object v5

    :cond_391
    const/16 v20, 0x0

    iget-object v2, v1, Ljh/j;->b:Lng/j;

    if-ne v2, v7, :cond_5a8

    iget-object v2, v1, Ljh/j;->l:Ljava/lang/String;

    if-eqz v2, :cond_5a8

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    iget-object v3, v1, Ljh/j;->m:Ljava/lang/String;

    if-nez v3, :cond_3a5

    goto :goto_3dd

    :cond_3a5
    const/16 v6, 0x7b

    invoke-static {v3, v6}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v6

    if-nez v6, :cond_3ae

    goto :goto_3dd

    :cond_3ae
    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v3, Lvg/q0;

    const-string v6, "id"

    invoke-virtual {v5, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "m"

    invoke-virtual {v5, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-string v11, "sn"

    invoke-virtual {v5, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "ep"

    invoke-virtual {v5, v12}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {v3, v6, v7, v11, v5}, Lvg/q0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    move-object v5, v3

    :goto_3dd
    iget-object v3, v1, Ljh/j;->l:Ljava/lang/String;

    const-wide v6, 0x434200000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v11, 0x1

    new-array v6, v11, [C

    aput-char v10, v6, v20

    invoke-static {v3, v6, v9}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v3

    const/4 v6, 0x0

    invoke-interface {v3, v6}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v3, v11}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    const/4 v13, 0x2

    invoke-interface {v3, v13}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-wide v9, 0x437500000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v9, v7}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v11, 0x437a00000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v11, 0x438100000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v11, Lcc/j;

    invoke-direct {v11, v7, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v13, 0x2

    new-array v7, v13, [Lcc/j;

    const/16 v20, 0x0

    aput-object v10, v7, v20

    const/16 v19, 0x1

    aput-object v11, v7, v19

    invoke-static {v7}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v13

    const v7, 0x7fffffff

    if-eqz v5, :cond_502

    const-wide v8, 0x439200000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v5, Lvg/q0;->b:Ljava/lang/String;

    invoke-interface {v13, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x439b00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v5, Lvg/q0;->c:Ljava/lang/String;

    if-nez v9, :cond_461

    const-wide v9, 0x43a500000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    :cond_461
    invoke-interface {v13, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x43a700000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-wide v9, 0x43b200000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v13, v8, v9}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x43b400000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v13, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x43bd00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v8, 0x43c300000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v3, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4a6

    const-wide v8, 0x43cb00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    :cond_4a6
    invoke-interface {v13, v6, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x43cd00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x43d100000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v13, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x43d300000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x43da00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v13, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x43e000000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x43ea00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v13, v3, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x43ec00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v8, 0x43ef00000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v13, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4fd
    const v15, 0x7fffffff

    goto/16 :goto_58d

    :cond_502
    const-wide v9, 0x43f100000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-static {v3, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_573

    const-wide v9, 0x43f900000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v9, 0x440200000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_533

    const-wide v9, 0x440a00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    goto :goto_534

    :cond_533
    move-object v7, v6

    :goto_534
    invoke-interface {v13, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v9, 0x440c00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v9, 0x441300000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v13, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v9, 0x441900000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v9, 0x441f00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v13, v3, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v9, 0x442100000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_571

    const/4 v8, 0x5

    :cond_571
    move v15, v8

    goto :goto_58d

    :cond_573
    const-wide v8, 0x442900000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v13, v8, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    const-wide v8, 0x443200000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-interface {v13, v4, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_4fd

    :goto_58d
    iget-object v3, v0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    move-object v12, v3

    check-cast v12, Lvg/g0;

    if-eqz v5, :cond_59b

    const/16 v16, 0x1

    goto :goto_59d

    :cond_59b
    const/16 v16, 0x0

    :goto_59d
    new-instance v14, Lvg/l0;

    invoke-direct {v14, v0, v1, v2, v5}, Lvg/l0;-><init>(Lvg/m0;Ljh/j;Ljava/util/ArrayList;Lvg/q0;)V

    const/16 v17, 0x4

    invoke-static/range {v12 .. v17}, Lvg/g0;->o(Lvg/g0;Ljava/util/LinkedHashMap;Lpc/l;IZI)V

    return-object v2

    :cond_5a8
    :goto_5a8
    sget-object v1, Ldc/u;->a:Ldc/u;

    return-object v1
.end method

.method public final H(Ljava/util/List;Lhh/o;Lhh/n;)V
    .registers 12

    const-wide v0, 0x420200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x420b00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x421100000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v0, Lwg/a;

    iget-object v1, p0, Log/m;->a:Log/a0$a;

    const/4 v3, 0x0

    if-eqz v1, :cond_22

    goto :goto_23

    :cond_22
    move-object v1, v3

    :goto_23
    iget-object v4, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v4}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lvg/g0;

    invoke-direct {v0, v1, v4, p2}, Lwg/a;-><init>(Log/a0$a;Lvg/g0;Lhh/o;)V

    const-wide v4, 0x29e200000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x29ed00000000L

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    new-instance p2, Ljava/util/ArrayList;

    invoke-direct {p2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_49
    :goto_49
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const/4 v2, 0x1

    const/4 v4, 0x0

    if-eqz v1, :cond_83

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Lng/e;

    invoke-virtual {v5}, Lng/e;->q()Lah/m1;

    move-result-object v6

    iget-object v6, v6, Lah/m1;->s:Ljava/lang/Boolean;

    sget-object v7, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-static {v6, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_68

    :goto_66
    const/4 v2, 0x0

    goto :goto_7d

    :cond_68
    iget-object v5, v5, Lng/e;->f:Lng/c;

    if-eqz v5, :cond_79

    invoke-virtual {v5}, Lng/c;->p()Lah/r;

    move-result-object v5

    if-eqz v5, :cond_79

    iget-object v5, v5, Lah/r;->c:Ljava/lang/Boolean;

    invoke-static {v5, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    goto :goto_7a

    :cond_79
    const/4 v5, 0x0

    :goto_7a
    if-eqz v5, :cond_7d

    goto :goto_66

    :cond_7d
    :goto_7d
    if-eqz v2, :cond_49

    invoke-virtual {p2, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_49

    :cond_83
    new-instance p1, Lwg/a$d;

    invoke-direct {p1, v0}, Lwg/a$d;-><init>(Lwg/a;)V

    new-instance v1, Lwg/a$b;

    invoke-direct {v1, v0}, Lwg/a$b;-><init>(Lwg/a;)V

    new-instance v5, Lwg/a$a;

    invoke-direct {v5, v0}, Lwg/a$a;-><init>(Lwg/a;)V

    const/4 v0, 0x3

    new-array v0, v0, [Lwg/a$e;

    aput-object p1, v0, v4

    aput-object v1, v0, v2

    const/4 p1, 0x2

    aput-object v5, v0, p1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    instance-of v0, p1, Ljava/util/Collection;

    if-eqz v0, :cond_af

    move-object v0, p1

    check-cast v0, Ljava/util/Collection;

    invoke-interface {v0}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_ce

    :cond_af
    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_ce

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lwg/a$e;

    :try_start_bf
    invoke-virtual {v0, p2, p3}, Lwg/a$e;->a(Ljava/util/Collection;Lhh/n;)Z

    move-result v0
    :try_end_c3
    .catch Ljava/io/IOException; {:try_start_bf .. :try_end_c3} :catch_ca
    .catch Ljava/lang/Exception; {:try_start_bf .. :try_end_c3} :catch_c4

    goto :goto_cc

    :catch_c4
    move-exception v0

    invoke-static {v0, v3}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_c8
    const/4 v0, 0x0

    goto :goto_cc

    :catch_ca
    nop

    goto :goto_c8

    :goto_cc
    if-eqz v0, :cond_b3

    :cond_ce
    return-void
.end method

.method public final I()V
    .registers 3

    new-instance v0, Lah/f0;

    const/16 v1, 0x12

    invoke-direct {v0, p0, v1}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    iput-object v1, p0, Lvg/m0;->f:Lcc/n;

    const/4 v0, 0x0

    iput v0, p0, Lvg/m0;->g:I

    const/4 v0, 0x1

    iput-boolean v0, p0, Lvg/m0;->h:Z

    const/4 v0, 0x0

    iput-object v0, p0, Lvg/m0;->i:Ljava/lang/String;

    return-void
.end method

.method public final M()Z
    .registers 2

    iget-object v0, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->k()Z

    move-result v0

    if-nez v0, :cond_a

    const/4 v0, 0x0

    return v0

    :cond_a
    iget-object v0, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    iget-object v0, v0, Lvg/g0;->p:Ljava/lang/String;

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method

.method public final N(Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Z)V
    .registers 21
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/util/List<",
            "+",
            "Lng/c;",
            ">;",
            "Ljava/util/ArrayList<",
            "Lng/e;",
            ">;Z)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    const-wide v2, 0x3fb500000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    if-nez v2, :cond_19

    goto/16 :goto_208

    :cond_19
    const-wide v5, 0x3fb800000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    const-wide v5, 0x3fc400000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-interface {v1, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_3b

    goto/16 :goto_208

    :cond_3b
    const-wide v6, 0x3fc900000000L

    invoke-static {v6, v7, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-interface {v1, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    if-eqz v6, :cond_208

    invoke-static {v6}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v7

    if-eqz v7, :cond_54

    goto/16 :goto_208

    :cond_54
    const-wide v7, 0x3fcd00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v1, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    if-nez v7, :cond_6e

    const-wide v7, 0x3fdf00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :cond_6e
    const-wide v8, 0x3fe100000000L

    invoke-static {v8, v9, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-interface {v1, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    new-instance v9, Lng/e;

    invoke-direct {v9}, Lng/e;-><init>()V

    iget-object v10, v0, Log/m;->a:Log/a0$a;

    const/4 v11, 0x0

    if-eqz v10, :cond_88

    goto :goto_89

    :cond_88
    move-object v10, v11

    :goto_89
    iget-wide v12, v10, Log/a0$a;->b:J

    const-wide v14, 0x178deca7ee0L

    cmp-long v10, v12, v14

    if-gez v10, :cond_98

    invoke-virtual {v9, v2, v5}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_9b

    :cond_98
    invoke-virtual {v9, v11, v5}, Lng/e;->w(Ljava/lang/String;Ljava/lang/String;)V

    :goto_9b
    iput-object v2, v9, Lng/e;->b:Ljava/lang/String;

    iput-object v5, v9, Lng/e;->c:Ljava/lang/String;

    move-object/from16 v2, p2

    check-cast v2, Ljava/lang/Iterable;

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_a7
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_bd

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    move-object v10, v5

    check-cast v10, Lng/c;

    iget-object v10, v10, Lng/c;->c:Ljava/lang/String;

    invoke-static {v10, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_a7

    move-object v11, v5

    :cond_bd
    check-cast v11, Lng/c;

    iput-object v11, v9, Lng/e;->f:Lng/c;

    const/4 v2, 0x0

    if-nez p4, :cond_e2

    const-wide v10, 0x3fe600000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-nez v3, :cond_e2

    const-wide v10, 0x3feb00000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v6, v3, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_117

    :cond_e2
    iget-object v3, v9, Lng/e;->f:Lng/c;

    if-nez v3, :cond_109

    invoke-static/range {p2 .. p2}, Ldc/s;->c0(Ljava/util/List;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/c;

    if-nez v3, :cond_107

    new-instance v3, Lng/c;

    sget-object v5, Log/i;->p:Log/i;

    const-wide v10, 0x3fef00000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x3ff500000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-direct {v3, v5, v10, v11}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    :cond_107
    iput-object v3, v9, Lng/e;->f:Lng/c;

    :cond_109
    const-wide v10, 0x3ffb00000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "type"

    invoke-virtual {v9, v5, v3}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_117
    const-wide v10, 0x400100000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v7, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_12c

    const-string v3, "!"

    invoke-virtual {v3, v6}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :cond_12c
    iput-object v6, v9, Lng/e;->g:Ljava/lang/String;

    const-wide v5, 0x400300000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    const-wide v5, 0x401500000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v3, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_17f

    const-wide v5, 0x401700000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_17f

    invoke-virtual {v3}, Ljava/lang/String;->length()I

    move-result v5

    if-nez v5, :cond_162

    goto :goto_17f

    :cond_162
    invoke-static {v2, v3}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v3

    if-lez v3, :cond_17f

    iget v5, v0, Lvg/m0;->g:I

    if-le v3, v5, :cond_16e

    iput v3, v0, Lvg/m0;->g:I

    :cond_16e
    int-to-long v5, v3

    const-wide/16 v10, 0x3e8

    mul-long v5, v5, v10

    const/16 v3, 0x3c

    int-to-long v10, v3

    mul-long v5, v5, v10

    mul-long v5, v5, v10

    iput-wide v5, v9, Lng/e;->l:J

    const/4 v3, 0x1

    iput-boolean v3, v9, Lng/e;->k:Z

    :cond_17f
    :goto_17f
    const-wide v5, 0x402b00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_1a1

    invoke-static {v3}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-eqz v5, :cond_19b

    goto :goto_1a1

    :cond_19b
    invoke-static {v2, v3}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v3

    iput v3, v9, Lng/e;->p:I

    :cond_1a1
    :goto_1a1
    const-wide v5, 0x403200000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v9, Lng/e;->h:Ljava/lang/String;

    if-eqz v8, :cond_203

    invoke-static {v8}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1bf

    goto :goto_203

    :cond_1bf
    const-wide v5, 0x403b00000000L

    invoke-static {v5, v6, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_1cf

    goto :goto_1df

    :cond_1cf
    iget-object v1, v0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvg/g0;

    iget-object v1, v1, Lvg/g0;->b:Ljava/lang/String;

    const-string v3, "misc/logos/320/"

    invoke-static {v1, v3, v8}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :goto_1df
    if-eqz v8, :cond_203

    invoke-static {v8}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_1e8

    goto :goto_203

    :cond_1e8
    const-string v1, "://"

    invoke-static {v8, v1, v2}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_1f1

    goto :goto_203

    :cond_1f1
    const-string v1, "http"

    invoke-static {v8, v1, v2}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-nez v1, :cond_1fa

    goto :goto_203

    :cond_1fa
    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_201

    goto :goto_203

    :cond_201
    iput-object v1, v9, Lng/e;->e:Ljava/lang/String;

    :cond_203
    :goto_203
    move-object/from16 v1, p3

    invoke-virtual {v1, v9}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_208
    :goto_208
    return-void
.end method

.method public final O()Lvg/g0;
    .registers 18

    move-object/from16 v0, p0

    iget-object v1, v0, Log/m;->a:Log/a0$a;

    const/4 v2, 0x0

    if-eqz v1, :cond_8

    goto :goto_9

    :cond_8
    move-object v1, v2

    :goto_9
    iget-object v1, v1, Log/a0$a;->f:Ljava/lang/String;

    const/4 v3, 0x1

    const/16 v4, 0x3a

    if-eqz v1, :cond_18

    invoke-static {v1, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-ne v1, v3, :cond_18

    move-object v8, v2

    goto :goto_21

    :cond_18
    iget-object v1, v0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_1d

    goto :goto_1e

    :cond_1d
    move-object v1, v2

    :goto_1e
    iget-object v1, v1, Log/a0$a;->f:Ljava/lang/String;

    move-object v8, v1

    :goto_21
    iget-object v1, v0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_26

    goto :goto_27

    :cond_26
    move-object v1, v2

    :goto_27
    iget-object v1, v1, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v1, :cond_33

    invoke-static {v1, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v1

    if-ne v1, v3, :cond_33

    move-object v9, v2

    goto :goto_3c

    :cond_33
    iget-object v1, v0, Log/m;->a:Log/a0$a;

    if-eqz v1, :cond_38

    goto :goto_39

    :cond_38
    move-object v1, v2

    :goto_39
    iget-object v1, v1, Log/a0$a;->g:Ljava/lang/String;

    move-object v9, v1

    :goto_3c
    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v5, v0, Lvg/m0;->c:Lpc/l;

    if-eqz v5, :cond_53

    iget-object v6, v0, Log/m;->a:Log/a0$a;

    if-eqz v6, :cond_47

    goto :goto_48

    :cond_47
    move-object v6, v2

    :goto_48
    invoke-interface {v5, v6}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_51

    goto :goto_53

    :cond_51
    :goto_51
    move-object v10, v5

    goto :goto_92

    :cond_53
    :goto_53
    iget-object v5, v0, Log/m;->a:Log/a0$a;

    if-eqz v5, :cond_59

    move-object v6, v5

    goto :goto_5a

    :cond_59
    move-object v6, v2

    :goto_5a
    iget-object v6, v6, Log/a0$a;->h:Ljava/lang/String;

    if-nez v6, :cond_91

    if-eqz v5, :cond_61

    goto :goto_62

    :cond_61
    move-object v5, v2

    :goto_62
    iget-object v5, v5, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v5, :cond_75

    invoke-static {v5, v4}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-ne v4, v3, :cond_75

    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_71

    goto :goto_72

    :cond_71
    move-object v3, v2

    :goto_72
    iget-object v5, v3, Log/a0$a;->f:Ljava/lang/String;

    goto :goto_51

    :cond_75
    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_7a

    goto :goto_7b

    :cond_7a
    move-object v3, v2

    :goto_7b
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x3f3200000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    goto :goto_51

    :cond_91
    move-object v10, v6

    :goto_92
    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_97

    goto :goto_98

    :cond_97
    move-object v3, v2

    :goto_98
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x3f3600000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_b2

    goto :goto_b3

    :cond_b2
    move-object v3, v2

    :goto_b3
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x3f3900000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_cd

    goto :goto_ce

    :cond_cd
    move-object v3, v2

    :goto_ce
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x3f3f00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_e8

    goto :goto_e9

    :cond_e8
    move-object v3, v2

    :goto_e9
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x3f4600000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_103

    goto :goto_104

    :cond_103
    move-object v3, v2

    :goto_104
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x3f4b00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_11e

    goto :goto_11f

    :cond_11e
    move-object v3, v2

    :goto_11f
    iget-object v3, v3, Log/a0$a;->m:Lag/z;

    const-wide v4, 0x3f5000000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v3, v4}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v16

    new-instance v5, Lvg/g0;

    iget-object v3, v0, Log/m;->a:Log/a0$a;

    if-eqz v3, :cond_13c

    move-object v6, v3

    goto :goto_13d

    :cond_13c
    move-object v6, v2

    :goto_13d
    iget-object v4, v0, Lvg/m0;->b:Ljava/lang/String;

    if-nez v4, :cond_151

    if-eqz v3, :cond_144

    move-object v2, v3

    :cond_144
    iget-object v4, v2, Log/a0$a;->e:Ljava/lang/String;

    if-nez v4, :cond_151

    const-wide v2, 0x3f5400000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_151
    invoke-static {v4}, La8/d;->m(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-direct/range {v5 .. v16}, Lvg/g0;-><init>(Log/a0$a;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    return-object v5
.end method

.method public final P(Ljh/j;Lorg/json/JSONObject;)V
    .registers 13

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    const-wide v1, 0x422700000000L    # 3.5935998719997E-310

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lfg/c;->b:Ljava/lang/String;

    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    const-wide v1, 0x423300000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide/16 v4, 0x0

    invoke-virtual {p2, v1, v4, v5}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v1

    const-wide/32 v4, 0xea60

    mul-long v1, v1, v4

    iput-wide v1, v0, Lfg/c;->h:J

    const-wide v0, 0x423800000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_52

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    invoke-static {v0}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v1, Lfg/c;->e:Ljava/util/List;

    :cond_52
    const-wide v0, 0x424100000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x6

    const/16 v2, 0x2c

    const/4 v4, 0x1

    const/4 v5, 0x0

    if-eqz v0, :cond_a1

    iget-object v6, p1, Ljh/j;->c:Lfg/c;

    new-array v7, v4, [C

    aput-char v2, v7, v5

    invoke-static {v0, v7, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_87
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_9f

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_87

    :cond_9f
    iput-object v7, v6, Lfg/c;->d:Ljava/util/List;

    :cond_a1
    const-wide v6, 0x424800000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_e8

    const/16 v6, 0x28

    invoke-static {v0, v6}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v6

    if-eqz v6, :cond_d4

    const/16 v6, 0x29

    invoke-static {v0, v6}, Lxc/n;->B(Ljava/lang/String;C)Z

    move-result v6

    if-eqz v6, :cond_d4

    invoke-static {v4, v4, v0}, Landroidx/appcompat/widget/z;->d(IILjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-wide v6, 0x424d00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_d4
    const/16 v6, 0x2d

    invoke-static {v0, v6}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v7

    if-eqz v7, :cond_e0

    invoke-static {v0, v6}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v0

    :cond_e0
    iget-object v6, p1, Ljh/j;->c:Lfg/c;

    invoke-static {v5, v0}, Landroidx/lifecycle/s;->t(ILjava/lang/String;)I

    move-result v0

    iput v0, v6, Lfg/c;->f:I

    :cond_e8
    const-wide v6, 0x425c00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_132

    iget-object v6, p1, Ljh/j;->c:Lfg/c;

    new-array v7, v4, [C

    aput-char v2, v7, v5

    invoke-static {v0, v7, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-static {v0}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v8

    invoke-direct {v7, v8}, Ljava/util/ArrayList;-><init>(I)V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_118
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_130

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-static {v8}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_118

    :cond_130
    iput-object v7, v6, Lfg/c;->n:Ljava/util/List;

    :cond_132
    const-wide v6, 0x426400000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_178

    iget-object v6, p1, Ljh/j;->c:Lfg/c;

    const-wide v7, 0x427300000000L

    invoke-static {v7, v8, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v0, v7, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v7

    if-eqz v7, :cond_15b

    goto :goto_176

    :cond_15b
    iget-object v7, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lvg/g0;

    iget-object v7, v7, Lvg/g0;->b:Ljava/lang/String;

    const-wide v8, 0x427700000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v0, v8}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v7, v0}, La9/a;->d(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_176
    iput-object v0, v6, Lfg/c;->p:Ljava/lang/String;

    :cond_178
    const-wide v6, 0x428700000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1a1

    iget-object v6, p1, Ljh/j;->c:Lfg/c;

    sget-object v7, Lhh/b;->a:Lcc/n;

    new-array v7, v4, [C

    aput-char v2, v7, v5

    invoke-static {v0, v7, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lhh/b;->a(Ljava/util/List;)Ljava/util/List;

    move-result-object v0

    iput-object v0, v6, Lfg/c;->c:Ljava/util/List;

    :cond_1a1
    const-wide v0, 0x429200000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1c6

    invoke-static {v0}, Lxc/k;->l(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_1c6

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iput-wide v0, v2, Lfg/c;->q:D

    :cond_1c6
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-wide v0, v0, Lfg/c;->q:D

    const-wide/high16 v6, 0x3ff0000000000000L    # 1.0

    cmpg-double v2, v0, v6

    if-gez v2, :cond_1f5

    const-wide v0, 0x42a300000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_1f5

    invoke-static {v0}, Lxc/k;->l(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object v0

    if-eqz v0, :cond_1f5

    invoke-virtual {v0}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v0

    iget-object v2, p1, Ljh/j;->c:Lfg/c;

    iput-wide v0, v2, Lfg/c;->q:D

    :cond_1f5
    const-wide v0, 0x42af00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvg/m0;->S(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_210

    iget-object v1, p1, Ljh/j;->c:Lfg/c;

    iput-object v0, v1, Lfg/c;->s:Ljava/lang/String;

    :cond_210
    const-wide v0, 0x42b700000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_291

    const/4 v0, 0x2

    new-array v1, v0, [C

    fill-array-data v1, :array_292

    invoke-static {p2, v1}, Lxc/n;->Y(Ljava/lang/String;[C)Lwc/t;

    move-result-object p2

    invoke-static {p2}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result v1

    const/4 v2, 0x3

    if-lt v1, v2, :cond_291

    invoke-interface {p2, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    const/16 v2, 0xa

    invoke-static {v2, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_24b

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_24c

    :cond_24b
    const/4 v1, 0x0

    :goto_24c
    invoke-interface {p2, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v2, v3}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v3

    if-eqz v3, :cond_25d

    invoke-virtual {v3}, Ljava/lang/Integer;->intValue()I

    move-result v3

    goto :goto_25e

    :cond_25d
    const/4 v3, 0x0

    :goto_25e
    invoke-interface {p2, v0}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {v2, p2}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p2

    if-eqz p2, :cond_26e

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v5

    :cond_26e
    const/16 p2, 0x7da

    if-lt v1, p2, :cond_291

    if-gt v4, v3, :cond_291

    const/16 p2, 0xd

    if-ge v3, p2, :cond_291

    if-gt v4, v5, :cond_291

    const/16 p2, 0x20

    if-ge v5, p2, :cond_291

    invoke-static {}, Ljava/util/Calendar;->getInstance()Ljava/util/Calendar;

    move-result-object p2

    invoke-virtual {p2, v1, v3, v5}, Ljava/util/Calendar;->set(III)V

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    invoke-virtual {p2}, Ljava/util/Calendar;->getTimeInMillis()J

    move-result-wide v0

    const-wide/16 v2, 0x3e8

    div-long/2addr v0, v2

    long-to-int p2, v0

    iput p2, p1, Lfg/c;->r:I

    :cond_291
    return-void

    :array_292
    .array-data 2
        0x2ds
        0x20s
    .end array-data
.end method

.method public final Q(Lorg/json/JSONArray;Ljh/j;Ljava/util/ArrayList;Lvg/q0;ZLjava/lang/String;)V
    .registers 27
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONArray;",
            "Ljh/j;",
            "Ljava/util/ArrayList<",
            "Ljh/j;",
            ">;",
            "Lvg/q0;",
            "Z",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p2

    move-object/from16 v4, p6

    invoke-virtual/range {p1 .. p1}, Lorg/json/JSONArray;->length()I

    move-result v5

    const/4 v6, 0x0

    const/4 v7, 0x0

    :goto_c
    if-ge v7, v5, :cond_3bc

    move-object/from16 v8, p1

    invoke-virtual {v8, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v9

    const-wide v10, 0x443800000000L

    sget-object v12, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_2e

    :goto_25
    move-object v2, v1

    move v13, v5

    move/from16 v16, v7

    move-object/from16 v7, p3

    :goto_2b
    move-object v1, v0

    goto/16 :goto_3b1

    :cond_2e
    const-wide v13, 0x443c00000000L

    invoke-static {v13, v14, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v10, v11, v6}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v11

    const-string v13, ".mpg"

    if-eqz v11, :cond_52

    const-wide v10, 0x444f00000000L

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "ffmpeg /media/"

    invoke-static {v11, v10, v13}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_52
    const-wide v14, 0x445200000000L

    invoke-static {v14, v15, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v9, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-wide v14, 0x445700000000L

    invoke-static {v14, v15, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-static {v14}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-nez v14, :cond_77

    goto :goto_89

    :cond_77
    if-nez v11, :cond_7a

    goto :goto_88

    :cond_7a
    const/16 v15, 0x5f

    invoke-static {v11, v15}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v16

    if-eqz v16, :cond_89

    invoke-static {v14, v15}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v15

    if-nez v15, :cond_89

    :goto_88
    move-object v11, v14

    :cond_89
    :goto_89
    if-nez v11, :cond_8c

    goto :goto_25

    :cond_8c
    const-wide v14, 0x445e00000000L

    invoke-static {v14, v15, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    invoke-virtual {v9, v14}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    move/from16 v16, v7

    const-wide v6, 0x446100000000L

    invoke-static {v6, v7, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v9, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    const-wide v7, 0x446800000000L

    invoke-static {v7, v8, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    move v8, v5

    move-object/from16 v17, v6

    const-wide v5, 0x447200000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v9, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v2, 0x447b00000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v5, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    const-wide v5, 0x447d00000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v7, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    const-string v5, "m"

    const-string v6, "id"

    if-eqz v3, :cond_ee

    if-eqz v17, :cond_f3

    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-nez v3, :cond_ee

    goto :goto_f3

    :cond_ee
    move-object/from16 v7, p3

    move/from16 v18, v2

    goto :goto_13e

    :cond_f3
    :goto_f3
    new-instance v3, Ljh/j;

    sget-object v7, Lng/j;->d:Lng/j;

    invoke-direct {v3, v1, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v3, v11}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->o:Ljava/lang/Boolean;

    invoke-virtual {v0, v3, v9}, Lvg/m0;->P(Ljh/j;Lorg/json/JSONObject;)V

    if-eqz p5, :cond_111

    if-eqz v4, :cond_111

    const-string v2, ":*:*"

    invoke-virtual {v4, v2}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_120

    :cond_111
    if-eqz v1, :cond_117

    iget-object v2, v1, Ljh/j;->l:Ljava/lang/String;

    if-nez v2, :cond_120

    :cond_117
    const-wide v9, 0x447f00000000L

    invoke-static {v9, v10, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    :cond_120
    :goto_120
    iput-object v2, v3, Ljh/j;->l:Ljava/lang/String;

    new-instance v2, Lorg/json/JSONObject;

    invoke-direct {v2}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v2, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v14, :cond_12f

    invoke-virtual {v2, v5, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_12f
    invoke-virtual {v2}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->m:Ljava/lang/String;

    move-object/from16 v7, p3

    invoke-virtual {v7, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object v2, v1

    move v13, v8

    goto/16 :goto_2b

    :goto_13e
    const-wide v2, 0x448a00000000L

    invoke-static {v2, v3, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v9, v2}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v2

    const-string v3, "sn"

    if-eqz v2, :cond_271

    sget-object v2, Lag/g0;->c:Lcc/n;

    const-wide v10, 0x449500000000L

    invoke-static {v10, v11}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v2, Ljh/j;

    sget-object v10, Lng/j;->g:Lng/j;

    invoke-direct {v2, v1, v10}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    if-eqz v1, :cond_16a

    iget-object v10, v1, Ljh/j;->c:Lfg/c;

    if-eqz v10, :cond_16a

    iget-object v10, v10, Lfg/c;->a:Ljava/lang/String;

    if-nez v10, :cond_199

    :cond_16a
    const-wide v10, 0x449d00000000L

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_199

    const-wide v10, 0x44a900000000L

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v9, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    if-nez v10, :cond_199

    const-wide v10, 0x44ae00000000L    # 3.73089299967514E-310

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    :cond_199
    invoke-virtual {v2, v10}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v10

    iput-object v10, v2, Ljh/j;->o:Ljava/lang/Boolean;

    if-eqz v1, :cond_1ac

    iget-object v10, v2, Ljh/j;->c:Lfg/c;

    iget-object v11, v1, Ljh/j;->c:Lfg/c;

    iget v11, v11, Lfg/c;->j:I

    iput v11, v10, Lfg/c;->j:I

    :cond_1ac
    invoke-virtual {v0, v2, v9}, Lvg/m0;->P(Ljh/j;Lorg/json/JSONObject;)V

    move-object/from16 v11, p4

    if-eqz p4, :cond_1b6

    iget-object v10, v11, Lvg/q0;->b:Ljava/lang/String;

    goto :goto_1b7

    :cond_1b6
    const/4 v10, 0x0

    :goto_1b7
    const-string v15, "/media/"

    invoke-static {v15, v10, v13}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    iput-object v10, v2, Ljh/j;->j:Ljava/lang/String;

    iget-object v10, v2, Ljh/j;->c:Lfg/c;

    move v13, v8

    const-wide v7, 0x44b000000000L

    invoke-static {v7, v8, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v9, v7}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v7

    iput v7, v10, Lfg/c;->k:I

    iget-object v7, v2, Ljh/j;->c:Lfg/c;

    const-wide v10, 0x44be00000000L

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_1f7

    const-wide v10, 0x44ca00000000L

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-static {v8}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    :cond_1f7
    iput-object v8, v7, Lfg/c;->l:Ljava/lang/String;

    const-string v7, "ep"

    if-eqz v1, :cond_20a

    iget-object v8, v1, Ljh/j;->m:Ljava/lang/String;

    if-nez v8, :cond_202

    goto :goto_20a

    :cond_202
    const/16 v10, 0x7b

    invoke-static {v8, v10}, Lxc/n;->Z(Ljava/lang/CharSequence;C)Z

    move-result v10

    if-nez v10, :cond_20c

    :cond_20a
    :goto_20a
    const/4 v8, 0x0

    goto :goto_232

    :cond_20c
    new-instance v10, Lorg/json/JSONObject;

    invoke-direct {v10, v8}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    new-instance v8, Lvg/q0;

    invoke-virtual {v10, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-static {v15}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    invoke-virtual {v10, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v18

    invoke-static/range {v18 .. v18}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v10, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-static {v10}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    invoke-direct {v8, v11, v15, v4, v10}, Lvg/q0;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    :goto_232
    if-eqz v8, :cond_237

    iget-object v10, v8, Lvg/q0;->b:Ljava/lang/String;

    goto :goto_238

    :cond_237
    const/4 v10, 0x0

    :goto_238
    const-wide v0, 0x44cf00000000L

    invoke-static {v0, v1, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v1, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v10, :cond_256

    invoke-virtual {v1, v5, v10}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_256
    if-eqz v0, :cond_25b

    invoke-virtual {v1, v3, v0}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_25b
    if-eqz v14, :cond_260

    invoke-virtual {v1, v7, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_260
    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Ljh/j;->m:Ljava/lang/String;

    move-object/from16 v7, p3

    invoke-virtual {v7, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    goto/16 :goto_3b1

    :cond_271
    move v13, v8

    const-wide v0, 0x44d900000000L

    invoke-static {v0, v1, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v9, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_329

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x44e300000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v0, Ljh/j;

    sget-object v1, Lng/j;->d:Lng/j;

    move-object/from16 v2, p2

    invoke-direct {v0, v2, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    if-eqz v2, :cond_29c

    iget-object v1, v2, Ljh/j;->c:Lfg/c;

    iget-object v1, v1, Lfg/c;->a:Ljava/lang/String;

    if-nez v1, :cond_2a5

    :cond_29c
    const-wide v10, 0x44eb00000000L    # 3.74383717400003E-310

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_2a5
    invoke-virtual {v0, v1}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    iput-object v1, v0, Ljh/j;->o:Ljava/lang/Boolean;

    move-object/from16 v1, p0

    invoke-virtual {v1, v0, v9}, Lvg/m0;->P(Ljh/j;Lorg/json/JSONObject;)V

    iget-object v4, v0, Ljh/j;->c:Lfg/c;

    const-wide v10, 0x44ed00000000L

    invoke-static {v10, v11, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v9, v8}, Lorg/json/JSONObject;->optInt(Ljava/lang/String;)I

    move-result v8

    iput v8, v4, Lfg/c;->j:I

    iget-object v4, v0, Ljh/j;->c:Lfg/c;

    iget v8, v4, Lfg/c;->j:I

    sget-object v10, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v10

    const v11, 0x7f1303fc

    invoke-virtual {v10, v11}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v10

    move-object v15, v5

    move-object/from16 v19, v6

    const-wide v5, 0x44fc00000000L

    invoke-static {v5, v6, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-string v5, " "

    invoke-static {v8, v5, v10}, Landroidx/appcompat/widget/z;->e(ILjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    iput-object v5, v4, Lfg/c;->l:Ljava/lang/String;

    if-eqz v2, :cond_2ee

    iget-object v4, v2, Ljh/j;->l:Ljava/lang/String;

    if-nez v4, :cond_2f7

    :cond_2ee
    const-wide v4, 0x450b00000000L

    invoke-static {v4, v5, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    :cond_2f7
    iput-object v4, v0, Ljh/j;->l:Ljava/lang/String;

    const-wide v4, 0x451600000000L

    invoke-static {v4, v5, v12}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v9, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lorg/json/JSONObject;

    invoke-direct {v5}, Lorg/json/JSONObject;-><init>()V

    move-object/from16 v6, v19

    invoke-virtual {v5, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    if-eqz v4, :cond_319

    invoke-virtual {v5, v15, v4}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_319
    if-eqz v14, :cond_31e

    invoke-virtual {v5, v3, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    :cond_31e
    invoke-virtual {v5}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Ljh/j;->m:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto/16 :goto_3b1

    :cond_329
    move-object/from16 v1, p0

    move-object/from16 v2, p2

    if-eqz v17, :cond_38b

    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v3, 0x1

    if-lt v0, v3, :cond_38b

    new-instance v0, Ljh/j;

    sget-object v3, Lng/j;->f:Lng/j;

    invoke-direct {v0, v2, v3}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v0, v11}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-object v3, v0, Ljh/j;->o:Ljava/lang/Boolean;

    invoke-virtual/range {v17 .. v17}, Lorg/json/JSONArray;->length()I

    move-result v3

    const/4 v4, 0x0

    :goto_34b
    if-ge v4, v3, :cond_384

    move-object/from16 v5, v17

    invoke-virtual {v5, v4}, Lorg/json/JSONArray;->optInt(I)I

    move-result v8

    if-eqz v8, :cond_37f

    new-instance v11, Ljh/j;

    sget-object v12, Lng/j;->g:Lng/j;

    invoke-direct {v11, v0, v12}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v12, v0, Ljh/j;->c:Lfg/c;

    iget-object v12, v12, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v11, v12}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-virtual {v1, v11, v9}, Lvg/m0;->P(Ljh/j;Lorg/json/JSONObject;)V

    iget-object v12, v11, Ljh/j;->c:Lfg/c;

    iput v8, v12, Lfg/c;->k:I

    iput-object v10, v11, Ljh/j;->j:Ljava/lang/String;

    new-instance v8, Lorg/json/JSONObject;

    invoke-direct {v8}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v8, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v8}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v8

    iput-object v8, v11, Ljh/j;->m:Ljava/lang/String;

    iget-object v8, v0, Ljh/j;->d:Lag/y;

    invoke-virtual {v8, v11}, Lag/y;->add(Ljava/lang/Object;)Z

    :cond_37f
    add-int/lit8 v4, v4, 0x1

    move-object/from16 v17, v5

    goto :goto_34b

    :cond_384
    invoke-virtual {v1, v0, v9}, Lvg/m0;->P(Ljh/j;Lorg/json/JSONObject;)V

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3b1

    :cond_38b
    new-instance v0, Ljh/j;

    sget-object v3, Lng/j;->g:Lng/j;

    invoke-direct {v0, v2, v3}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v0, v11}, Ljh/j;->k(Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v3

    iput-object v3, v0, Ljh/j;->o:Ljava/lang/Boolean;

    iput-object v10, v0, Ljh/j;->j:Ljava/lang/String;

    invoke-virtual {v1, v0, v9}, Lvg/m0;->P(Ljh/j;Lorg/json/JSONObject;)V

    new-instance v3, Lorg/json/JSONObject;

    invoke-direct {v3}, Lorg/json/JSONObject;-><init>()V

    invoke-virtual {v3, v6, v14}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    invoke-virtual {v3}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v0, Ljh/j;->m:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_3b1
    add-int/lit8 v0, v16, 0x1

    move-object/from16 v4, p6

    move v7, v0

    move-object v0, v1

    move-object v1, v2

    move v5, v13

    const/4 v6, 0x0

    goto/16 :goto_c

    :cond_3bc
    move-object v1, v0

    return-void
.end method

.method public final R()Ljava/util/ArrayList;
    .registers 13

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    :try_start_7
    iget-object v2, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lvg/g0;

    const-wide v4, 0x40d900000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v4, 0x40de00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lcc/j;

    invoke-direct {v5, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v6, 0x40e400000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v6, 0x40eb00000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lcc/j;

    invoke-direct {v6, v2, v4}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x2

    new-array v2, v2, [Lcc/j;

    const/4 v10, 0x0

    aput-object v5, v2, v10

    const/4 v11, 0x1

    aput-object v6, v2, v11

    invoke-static {v2}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v4

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v3 .. v9}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_fb

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_5f

    goto/16 :goto_fb

    :cond_5f
    const/16 v3, 0x7b

    invoke-static {v2, v3}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-nez v3, :cond_69

    goto/16 :goto_fb

    :cond_69
    invoke-static {v2}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-nez v2, :cond_71

    goto/16 :goto_fb

    :cond_71
    const-wide v3, 0x40f600000000L    # 3.52887900037525E-310

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->has(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_a0

    const-wide v3, 0x40f900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v3

    instance-of v3, v3, Ljava/lang/String;

    if-eqz v3, :cond_a0

    const-wide v3, 0x40fc00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v2, v0}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    return-object v1

    :catch_9e
    move-exception v0

    goto :goto_fc

    :cond_a0
    const-wide v3, 0x40ff00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v2

    if-nez v2, :cond_b0

    goto :goto_fb

    :cond_b0
    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v3

    :goto_b4
    if-ge v10, v3, :cond_fb

    invoke-virtual {v2, v10}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    const-wide v5, 0x410200000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x410500000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v6, 0x410b00000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_ea

    invoke-virtual {v2}, Lorg/json/JSONArray;->length()I

    move-result v6

    if-le v6, v11, :cond_ea

    goto :goto_f8

    :cond_ea
    new-instance v6, Lng/c;

    sget-object v7, Log/i;->p:Log/i;

    invoke-direct {v6, v7, v5, v4}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    add-int/lit8 v4, v10, 0x1

    iput v4, v6, Lng/c;->f:I

    invoke-virtual {v1, v6}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z
    :try_end_f8
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_f8} :catch_9e

    :goto_f8
    add-int/lit8 v10, v10, 0x1

    goto :goto_b4

    :cond_fb
    :goto_fb
    return-object v1

    :goto_fc
    invoke-virtual {v0}, Ljava/lang/Throwable;->printStackTrace()V

    return-object v1
.end method

.method public final a()Log/m$a;
    .registers 5

    iget-object v0, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->k()Z

    move-result v0

    if-nez v0, :cond_d

    invoke-super {p0}, Log/m;->a()Log/m$a;

    move-result-object v0

    return-object v0

    :cond_d
    new-instance v0, Log/m$a;

    iget-object v1, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lvg/g0;

    iget-object v1, v1, Lvg/g0;->o:Ljava/lang/Integer;

    const/4 v2, 0x0

    const/16 v3, 0xd

    invoke-direct {v0, v1, v2, v3}, Log/m$a;-><init>(Ljava/lang/Integer;Ljava/lang/String;I)V

    return-object v0
.end method

.method public final b()Z
    .registers 2

    iget-boolean v0, p0, Lvg/m0;->h:Z

    return v0
.end method

.method public final d()D
    .registers 3

    iget v0, p0, Lvg/m0;->g:I

    int-to-double v0, v0

    return-wide v0
.end method

.method public final f(Lng/e;)Ljava/lang/String;
    .registers 13

    const-string v0, "st_tech"

    const-string v1, "https://"

    const-string v2, "http://"

    const-wide v3, 0x410d00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v3, p1, Lng/e;->g:Ljava/lang/String;

    const/4 v4, 0x0

    if-nez v3, :cond_17

    goto/16 :goto_214

    :cond_17
    const-wide v6, 0x411500000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v7, 0x0

    invoke-static {v3, v6, v7}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v6

    const/16 v8, 0x20

    if-nez v6, :cond_89

    const-wide v0, 0x411700000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_77

    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, p1, Lng/e;->c:Ljava/lang/String;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13019a

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x412400000000L

    invoke-static {v2, v3, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " tmp_link error. "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v4, v0, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    iget-object v0, p1, Lng/e;->g:Ljava/lang/String;

    const-string v1, "!"

    invoke-static {v1, v0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lng/e;->g:Ljava/lang/String;

    invoke-virtual {p0, p1}, Lvg/m0;->f(Lng/e;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_77
    const-wide v0, 0x413300000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v8, p1, p1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_89
    iget-object v6, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvg/g0;

    const/4 v9, 0x1

    invoke-virtual {v6, v9}, Lvg/g0;->a(Z)Z

    move-result v6

    if-nez v6, :cond_b0

    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x413500000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    const-wide v0, 0x413d00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_b0
    const-wide v9, 0x413f00000000L

    :try_start_b5
    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v6, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvg/g0;

    invoke-virtual {v6, v3}, Lvg/g0;->e(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v9, 0x414100000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v3, v6, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v6

    if-eqz v6, :cond_da

    goto/16 :goto_214

    :cond_da
    invoke-static {v3}, Lag/h0;->C(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_214

    const-wide v9, 0x414900000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v3

    if-nez v3, :cond_f1

    goto/16 :goto_214

    :cond_f1
    const-wide v9, 0x414c00000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_102

    goto/16 :goto_214

    :cond_102
    invoke-virtual {p1, v0}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_1a2

    invoke-static {v3, v8}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->hashCode()I

    move-result v9

    sparse-switch v9, :sswitch_data_21a

    goto/16 :goto_192

    :sswitch_115
    const-wide v9, 0x416b00000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_179

    goto/16 :goto_192

    :catch_126
    move-exception p1

    goto/16 :goto_215

    :sswitch_129
    const-wide v9, 0x415a00000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_194

    goto :goto_192

    :sswitch_139
    const-wide v9, 0x416000000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_194

    goto :goto_192

    :sswitch_149
    const-wide v9, 0x416600000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_179

    goto :goto_192

    :sswitch_159
    const-wide v9, 0x417100000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_179

    goto :goto_192

    :sswitch_169
    const-wide v9, 0x415000000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_179

    goto :goto_192

    :cond_179
    const-wide v9, 0x417900000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    goto :goto_19d

    :sswitch_183
    const-wide v9, 0x415300000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v6, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_194

    :goto_192
    move-object v6, v4

    goto :goto_19d

    :cond_194
    const-wide v9, 0x417500000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    :goto_19d
    if-eqz v6, :cond_1a2

    invoke-virtual {p1, v0, v6}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    :cond_1a2
    const-wide v9, 0x417c00000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1cb

    const-wide v0, 0x418400000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f8

    :cond_1cb
    const-wide v9, 0x418c00000000L

    invoke-static {v9, v10, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_1f4

    const-wide v6, 0x419500000000L

    invoke-static {v6, v7, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v3, v0}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_1f8

    :cond_1f4
    invoke-static {v8, v3, v3}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_1f8
    iget-object v1, p0, Lvg/m0;->d:Lpc/q;

    if-eqz v1, :cond_213

    invoke-interface {v1, p1, v4, v0}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_212

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x419e00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;
    :try_end_212
    .catch Ljava/lang/Exception; {:try_start_b5 .. :try_end_212} :catch_126

    :cond_212
    return-object p1

    :cond_213
    return-object v0

    :cond_214
    :goto_214
    return-object v4

    :goto_215
    invoke-static {p1, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-object v4

    nop

    :sswitch_data_21a
    .sparse-switch
        -0x4c2115bb -> :sswitch_183
        0xcc7 -> :sswitch_169
        0x1ba6e -> :sswitch_159
        0x2feb02 -> :sswitch_149
        0x5cd7570 -> :sswitch_139
        0x5cd7571 -> :sswitch_129
        0x5cd7572 -> :sswitch_115
    .end sparse-switch
.end method

.method public final g()Lpc/p;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/p<",
            "Lng/e;",
            "Ljava/lang/Long;",
            "Ljava/util/List<",
            "Lfg/c;",
            ">;>;"
        }
    .end annotation

    new-instance v0, Lvg/k0;

    invoke-direct {v0, p0}, Lvg/k0;-><init>(Lvg/m0;)V

    return-object v0
.end method

.method public final k()Lpc/r;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lpc/r<",
            "Ljava/lang/Integer;",
            "Ljava/util/concurrent/atomic/AtomicInteger;",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            "Ljava/util/List<",
            "Ljh/j;",
            ">;>;"
        }
    .end annotation

    iget-object v0, p0, Lvg/m0;->l:Lvg/i0;

    return-object v0
.end method

.method public final m(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 9

    const-wide v0, 0x41cc00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x41d400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-boolean v0, p0, Lvg/m0;->e:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_1d

    new-instance v0, Lvg/m0$b;

    invoke-direct {v0, p0}, Lvg/m0$b;-><init>(Lvg/m0;)V

    goto :goto_1e

    :cond_1d
    move-object v0, v1

    :goto_1e
    new-instance v2, Lvg/m0$c;

    invoke-direct {v2, p0}, Lvg/m0$c;-><init>(Lvg/m0;)V

    const/4 v3, 0x2

    new-array v3, v3, [Lvg/m0$a;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v2, v3, v0

    invoke-static {v3}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v2

    :cond_34
    if-ge v4, v2, :cond_68

    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v3

    add-int/lit8 v4, v4, 0x1

    check-cast v3, Lvg/m0$a;

    invoke-interface {v3, p1, p2, p3}, Lvg/m0$a;->a(Lng/e;Lng/h;I)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_34

    sget-object p3, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x41d900000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    iget-object p3, p0, Lvg/m0;->d:Lpc/q;

    if-eqz p3, :cond_67

    invoke-interface {p3, p1, p2, v3}, Lpc/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_66

    const-wide p2, 0x41e100000000L

    invoke-static {p2, p3}, Lxa/k;->a(J)Ljava/lang/String;

    :cond_66
    return-object p1

    :cond_67
    return-object v3

    :cond_68
    return-object v1
.end method

.method public final p(Lng/e;)Ljava/lang/String;
    .registers 6

    const/4 v0, 0x0

    if-eqz p1, :cond_a

    const-string v1, "ua"

    invoke-virtual {p1, v1}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    goto :goto_b

    :cond_a
    move-object p1, v0

    :goto_b
    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_62

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_16

    goto :goto_17

    :cond_16
    move-object p1, v0

    :goto_17
    iget-object p1, p1, Log/a0$a;->m:Lag/z;

    const-wide v1, 0x421a00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_62

    iget-object p1, p0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_35

    move-object v0, p1

    :cond_35
    iget-object p1, v0, Log/a0$a;->m:Lag/z;

    const-wide v0, 0x422000000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_62

    iget-object p1, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lvg/g0;

    iget-object p1, p1, Lvg/g0;->m:Lvg/o0;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v0, 0x54f900000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_62
    return-object p1
.end method

.method public final q(Ljh/j;)Ljava/lang/String;
    .registers 14

    const-wide v0, 0x41a600000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Ljh/j;->j:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_11

    goto/16 :goto_c0

    :cond_11
    iget-object v3, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvg/g0;

    const/4 v4, 0x1

    invoke-virtual {v3, v4}, Lvg/g0;->a(Z)Z

    move-result v3

    if-nez v3, :cond_22

    goto/16 :goto_c0

    :cond_22
    iget-object v3, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lvg/g0;

    new-instance v5, Lvg/p0$d;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    new-instance v6, Lvg/p0$c;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    new-instance v7, Lvg/p0$a;

    invoke-direct {v7, v4}, Lvg/p0$a;-><init>(Z)V

    new-instance v8, Lvg/p0$b;

    invoke-direct {v8}, Ljava/lang/Object;-><init>()V

    new-instance v9, Lvg/p0$a;

    const/4 v10, 0x0

    invoke-direct {v9, v10}, Lvg/p0$a;-><init>(Z)V

    const/4 v11, 0x5

    new-array v11, v11, [Lvg/p0$e;

    aput-object v5, v11, v10

    aput-object v6, v11, v4

    const/4 v4, 0x2

    aput-object v7, v11, v4

    const/4 v4, 0x3

    aput-object v8, v11, v4

    const/4 v4, 0x4

    aput-object v9, v11, v4

    invoke-static {v11}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_5e
    :goto_5e
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_76

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lvg/p0$e;

    :try_start_6a
    invoke-interface {v5, v3, p1}, Lvg/p0$e;->a(Lvg/g0;Ljh/j;)Ljava/lang/String;

    move-result-object v5

    sget-object v6, Lag/g0;->c:Lcc/n;
    :try_end_70
    .catch Ljava/lang/Exception; {:try_start_6a .. :try_end_70} :catch_73

    if-eqz v5, :cond_5e

    goto :goto_77

    :catch_73
    sget-object v5, Lag/g0;->c:Lcc/n;

    goto :goto_5e

    :cond_76
    move-object v5, v1

    :goto_77
    if-eqz v5, :cond_7a

    return-object v5

    :cond_7a
    const-wide v3, 0x41aa00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v10}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_9d

    const-wide v3, 0x41b200000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "http://"

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_9d
    const-wide v3, 0x41ba00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, v10}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-eqz p1, :cond_c0

    const-wide v3, 0x41c300000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lxc/n;->d0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "https://"

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_c0
    :goto_c0
    return-object v1
.end method

.method public final r()Z
    .registers 2

    const/4 v0, 0x1

    return v0
.end method

.method public final t()Z
    .registers 5

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    const/4 v1, 0x0

    if-eqz v0, :cond_7

    move-object v2, v0

    goto :goto_8

    :cond_7
    move-object v2, v1

    :goto_8
    iget-object v2, v2, Log/a0$a;->h:Ljava/lang/String;

    const/4 v3, 0x1

    if-nez v2, :cond_48

    iget-object v2, p0, Lvg/m0;->c:Lpc/l;

    if-eqz v2, :cond_1c

    if-eqz v0, :cond_14

    goto :goto_15

    :cond_14
    move-object v0, v1

    :goto_15
    invoke-interface {v2, v0}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    goto :goto_1d

    :cond_1c
    move-object v0, v1

    :goto_1d
    if-eqz v0, :cond_20

    goto :goto_48

    :cond_20
    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_25

    goto :goto_26

    :cond_25
    move-object v0, v1

    :goto_26
    iget-object v0, v0, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v0, :cond_33

    const/16 v2, 0x3a

    invoke-static {v0, v2}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v0

    if-ne v0, v3, :cond_33

    goto :goto_48

    :cond_33
    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_39

    move-object v2, v0

    goto :goto_3a

    :cond_39
    move-object v2, v1

    :goto_3a
    iget-object v2, v2, Log/a0$a;->f:Ljava/lang/String;

    if-eqz v2, :cond_46

    if-eqz v0, :cond_41

    move-object v1, v0

    :cond_41
    iget-object v0, v1, Log/a0$a;->g:Ljava/lang/String;

    if-eqz v0, :cond_46

    goto :goto_48

    :cond_46
    const/4 v0, 0x0

    return v0

    :cond_48
    :goto_48
    return v3
.end method

.method public final u(Ljh/j;)Ljh/j;
    .registers 7

    iget-object p1, p0, Lvg/m0;->k:Ljh/j;

    if-eqz p1, :cond_5

    return-object p1

    :cond_5
    new-instance p1, Ljh/j;

    sget-object v0, Lng/j;->f:Lng/j;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_12

    move-object v1, v0

    :cond_12
    iget v0, v1, Log/a0$a;->a:I

    iput v0, p1, Ljh/j;->e:I

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v1, "vod-video"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_55

    const v0, 0x7f130527

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_55

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v2, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_50

    :cond_4c
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_50
    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_55
    invoke-virtual {p1, v0}, Ljh/j;->k(Ljava/lang/String;)V

    const-wide v0, 0x462200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_bt"

    invoke-virtual {p1, v1, v0}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    const-wide v3, 0x462b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lvg/g0;->g(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p1, Ljh/j;->d:Lag/y;

    invoke-virtual {v1, v0}, Lag/y;->addAll(Ljava/util/Collection;)Z

    iput-object p1, p0, Lvg/m0;->k:Ljh/j;

    return-object p1
.end method

.method public final v(Ljh/j;)Ljh/j;
    .registers 7

    iget-object p1, p0, Lvg/m0;->j:Ljh/j;

    if-eqz p1, :cond_5

    return-object p1

    :cond_5
    new-instance p1, Ljh/j;

    sget-object v0, Lng/j;->f:Lng/j;

    const/4 v1, 0x0

    invoke-direct {p1, v1, v0}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    iget-object v0, p0, Log/m;->a:Log/a0$a;

    if-eqz v0, :cond_12

    move-object v1, v0

    :cond_12
    iget v0, v1, Log/a0$a;->a:I

    iput v0, p1, Ljh/j;->e:I

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->h:Ljava/util/HashMap;

    const-string v1, "vod-series"

    invoke-virtual {v0, v1}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_55

    const v0, 0x7f130528

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-lez v1, :cond_55

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/lang/String;->charAt(I)C

    move-result v2

    invoke-static {v2}, Ljava/lang/Character;->isLowerCase(C)Z

    move-result v3

    if-eqz v3, :cond_4c

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-static {v2, v3}, La4/c;->q(CLjava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    goto :goto_50

    :cond_4c
    invoke-static {v2}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v2

    :goto_50
    const/4 v3, 0x1

    invoke-static {v1, v2, v0, v3}, La0/g;->e(Ljava/lang/StringBuilder;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v0

    :cond_55
    invoke-virtual {p1, v0}, Ljh/j;->k(Ljava/lang/String;)V

    const-wide v0, 0x460f00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "_bt"

    invoke-virtual {p1, v1, v0}, Ljh/j;->b(Ljava/lang/String;Ljava/lang/String;)V

    iget-object v0, p0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lvg/g0;

    const-wide v3, 0x461b00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p1}, Lvg/g0;->g(Ljava/lang/String;Ljh/j;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    iget-object v1, p1, Ljh/j;->d:Lag/y;

    invoke-virtual {v1, v0}, Lag/y;->addAll(Ljava/util/Collection;)Z

    iput-object p1, p0, Lvg/m0;->j:Ljh/j;

    return-object p1
.end method

.method public final y()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lvg/m0;->i:Ljava/lang/String;

    return-object v0
.end method

.method public final z(Lsh/h;Lvh/r0;Ljava/lang/String;)V
    .registers 15

    const-wide v0, 0x457700000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x457a00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x457d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x458500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p3, v0}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_132

    const-wide v0, 0x458d00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Lsh/h;->i(Ljava/lang/String;)V

    const-wide v0, 0x459400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v0, 0x459e00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/4 v8, 0x0

    const/16 v9, 0x38

    const/4 v7, 0x0

    move-object v4, p1

    move-object v3, p2

    invoke-static/range {v3 .. v9}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v0, 0x45a400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v0, 0x45a700000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v3 .. v9}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v0, 0x45aa00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v0, 0x45b500000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v3 .. v9}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v0, 0x45bc00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v0, 0x45c000000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v3 .. v9}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v0, 0x45c400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v0, 0x45d600000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static/range {v3 .. v9}, Lvh/r0;->g(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Lgg/a;Ljava/lang/Integer;I)V

    const-wide v0, 0x45db00000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v0, 0x45e400000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v0, 0x45e900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130074

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x45eb00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v0, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v0

    const-wide v3, 0x45fa00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v3, 0x460100000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide v7, 0x460800000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, v3, v2}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/LinkedHashMap;

    invoke-static {v1}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    const/16 v4, 0x10

    if-ge v3, v4, :cond_10d

    const/16 v3, 0x10

    :cond_10d
    invoke-direct {v2, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_114
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_125

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v4, v3

    check-cast v4, Ljava/lang/String;

    invoke-interface {v2, v3, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_114

    :cond_125
    invoke-static {v0, v2}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v7

    const/4 v9, 0x0

    const/16 v10, 0x70

    const/4 v8, 0x0

    move-object v4, p1

    move-object v3, p2

    invoke-static/range {v3 .. v10}, Lvh/r0;->b(Lvh/r0;Lsh/h;Ljava/lang/String;Ljava/lang/String;Ljava/util/Map;Lgg/a;Ljava/lang/Integer;I)V

    :cond_132
    return-void
.end method

###### Class vg.m0.a (vg.m0$a)
.class public interface abstract Lvg/m0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lng/e;Lng/h;I)Ljava/lang/String;
.end method

###### Class vg.m0.b (vg.m0$b)
.class public final Lvg/m0$b;
.super Ljava/lang/Object;

# interfaces
.implements Lvg/m0$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "b"
.end annotation


# instance fields
.field public final synthetic a:Lvg/m0;


# direct methods
.method public constructor <init>(Lvg/m0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/m0$b;->a:Lvg/m0;

    return-void
.end method


# virtual methods
.method public final a(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 16

    const-wide v0, 0x4bc100000000L

    sget-object p3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x4bc900000000L

    invoke-static {v0, v1, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v0, p2, Lng/h;->c:I

    int-to-long v0, v0

    invoke-virtual {p2}, Lng/h;->q()I

    move-result v2

    const/4 v3, 0x2

    div-int/2addr v2, v3

    int-to-long v4, v2

    add-long/2addr v0, v4

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v4

    invoke-static {v4, v5}, Lvh/j1;->b(J)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v4

    const/16 v6, 0xc

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v6

    invoke-static {v6}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v7

    sub-long/2addr v4, v7

    invoke-static {v4, v5}, Lvh/j1;->b(J)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p2}, Lng/h;->u()J

    move-result-wide v7

    invoke-static {v6}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v5

    add-long/2addr v5, v7

    invoke-static {v5, v6}, Lvh/j1;->b(J)Ljava/lang/String;

    move-result-object p2

    filled-new-array {v2, v4, p2}, [Ljava/lang/String;

    move-result-object p2

    invoke-static {p2}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p2

    check-cast p2, Ljava/lang/Iterable;

    invoke-static {p2}, Ldc/s;->V(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_57
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ee

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    new-instance v4, Lkotlin/jvm/internal/a0;

    invoke-direct {v4}, Lkotlin/jvm/internal/a0;-><init>()V

    iget-object v5, p0, Lvg/m0$b;->a:Lvg/m0;

    iget-object v6, v5, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v6}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lvg/g0;

    const-wide v7, 0x4bce00000000L

    invoke-static {v7, v8, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v8, 0x4bd300000000L

    invoke-static {v8, v9, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v9, Lcc/j;

    invoke-direct {v9, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0x4bd700000000L

    invoke-static {v7, v8, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    const-wide v10, 0x4bde00000000L

    invoke-static {v10, v11, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lcc/j;

    invoke-direct {v10, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0x4bf400000000L

    invoke-static {v7, v8, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    iget-object v8, p1, Lng/e;->b:Ljava/lang/String;

    if-nez v8, :cond_af

    iget-object v8, p1, Lng/e;->a:Ljava/lang/String;

    :cond_af
    new-instance v11, Lcc/j;

    invoke-direct {v11, v7, v8}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v7, 0x4bfa00000000L

    invoke-static {v7, v8, p3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Lcc/j;

    invoke-direct {v8, v7, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/4 v2, 0x4

    new-array v2, v2, [Lcc/j;

    const/4 v7, 0x0

    aput-object v9, v2, v7

    const/4 v9, 0x1

    aput-object v10, v2, v9

    aput-object v11, v2, v3

    const/4 v9, 0x3

    aput-object v8, v2, v9

    invoke-static {v2}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v2

    new-instance v8, Lah/u3;

    const/16 v9, 0xe

    invoke-direct {v8, v4, v9}, Lah/u3;-><init>(Ljava/lang/Object;I)V

    new-instance v9, Lvg/n0;

    invoke-direct {v9, v0, v1, v5, v4}, Lvg/n0;-><init>(JLvg/m0;Lkotlin/jvm/internal/a0;)V

    const/16 v10, 0xce

    invoke-static {v6, v2, v8, v9, v10}, Lvg/g0;->n(Lvg/g0;Ljava/util/LinkedHashMap;Lah/u3;Lpc/l;I)V

    iget-object v2, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-eqz v2, :cond_57

    iput-boolean v7, v5, Lvg/m0;->h:Z

    check-cast v2, Ljava/lang/String;

    return-object v2

    :cond_ee
    const/4 p1, 0x0

    return-object p1
.end method

###### Class vg.n0 (vg.n0)
.class public final synthetic Lvg/n0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:J

.field public final synthetic b:Lvg/m0;

.field public final synthetic c:Lkotlin/jvm/internal/a0;


# direct methods
.method public synthetic constructor <init>(JLvg/m0;Lkotlin/jvm/internal/a0;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lvg/n0;->a:J

    iput-object p3, p0, Lvg/n0;->b:Lvg/m0;

    iput-object p4, p0, Lvg/n0;->c:Lkotlin/jvm/internal/a0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    check-cast v1, Lorg/json/JSONArray;

    const-wide v2, 0x4bff00000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v2

    const/4 v5, 0x0

    :goto_15
    if-ge v5, v2, :cond_1e8

    invoke-virtual {v1, v5}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-wide v7, 0x4c0300000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    const-wide/16 v8, 0x0

    if-nez v7, :cond_35

    :goto_33
    move-wide v10, v8

    goto :goto_3c

    :cond_35
    :try_start_35
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v10
    :try_end_39
    .catch Ljava/lang/NumberFormatException; {:try_start_35 .. :try_end_39} :catch_3a

    goto :goto_3c

    :catch_3a
    nop

    goto :goto_33

    :goto_3c
    const-wide v12, 0x4c1300000000L

    invoke-static {v12, v13, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-static {v7}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    if-nez v7, :cond_53

    goto :goto_59

    :cond_53
    :try_start_53
    invoke-static {v7}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8
    :try_end_57
    .catch Ljava/lang/NumberFormatException; {:try_start_53 .. :try_end_57} :catch_58

    goto :goto_59

    :catch_58
    nop

    :goto_59
    iget-wide v12, v0, Lvg/n0;->a:J

    cmp-long v7, v10, v12

    if-gtz v7, :cond_72

    cmp-long v7, v12, v8

    if-gtz v7, :cond_72

    const-wide v7, 0x4c2200000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    if-nez v6, :cond_78

    :cond_72
    move-object v6, v1

    move v15, v2

    const/16 v16, 0x0

    goto/16 :goto_1e2

    :cond_78
    iget-object v7, v0, Lvg/n0;->b:Lvg/m0;

    iget-object v7, v7, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v7}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v7

    move-object v8, v7

    check-cast v8, Lvg/g0;

    invoke-virtual {v8}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v9, 0x39af00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v7, Lkotlin/jvm/internal/y;

    invoke-direct {v7}, Ljava/lang/Object;-><init>()V

    const/4 v9, 0x2

    iput v9, v7, Lkotlin/jvm/internal/y;->a:I

    const-wide v10, 0x39b500000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v11, 0x39ba00000000L

    invoke-static {v11, v12, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v12, Lcc/j;

    invoke-direct {v12, v10, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x39c500000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-wide v13, 0x39cc00000000L

    invoke-static {v13, v14, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    new-instance v13, Lcc/j;

    invoke-direct {v13, v10, v11}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v10, 0x39d800000000L

    invoke-static {v10, v11, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "auto /media/"

    const-string v14, ".mpg"

    invoke-static {v11, v6, v14}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v11, Lcc/j;

    invoke-direct {v11, v10, v6}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v14, 0x39dc00000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v14, 0x39e300000000L

    invoke-static {v14, v15, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v14, Lcc/j;

    invoke-direct {v14, v6, v10}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 p1, 0x2

    const-wide v9, 0x39e400000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide v9, 0x39f300000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lcc/j;

    invoke-direct {v10, v6, v9}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object v6, v1

    move v15, v2

    const-wide v1, 0x39f400000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const/16 v16, 0x0

    const-wide v2, 0x39ff00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x3a0100000000L    # 3.15095155000433E-310

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object v9, v3

    const-wide v2, 0x3a0a00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v1, 0x3a0c00000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    move-object/from16 v17, v3

    const-wide v2, 0x3a2000000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lcc/j;

    invoke-direct {v3, v1, v2}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v1, 0x8

    new-array v1, v1, [Lcc/j;

    aput-object v12, v1, v16

    const/4 v2, 0x1

    aput-object v13, v1, v2

    aput-object v11, v1, p1

    const/4 v2, 0x3

    aput-object v14, v1, v2

    const/4 v11, 0x4

    aput-object v10, v1, v11

    const/4 v10, 0x5

    aput-object v9, v1, v10

    const/4 v9, 0x6

    aput-object v17, v1, v9

    const/4 v9, 0x7

    aput-object v3, v1, v9

    invoke-static {v1}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v9

    new-instance v12, Lmg/c;

    invoke-direct {v12, v7, v2}, Lmg/c;-><init>(Ljava/lang/Object;I)V

    const/4 v13, 0x0

    const/16 v14, 0x36

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v8 .. v14}, Lvg/g0;->c(Lvg/g0;Ljava/util/LinkedHashMap;ZZLpc/l;ZI)Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x431b00000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Lorg/json/JSONObject;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_19c

    const-wide v7, 0x42bd00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_19c
    invoke-direct {v3, v1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Lorg/json/JSONObject;->opt(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v1

    if-nez v1, :cond_1ab

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    goto :goto_1c1

    :cond_1ab
    instance-of v2, v1, Lorg/json/JSONObject;

    if-nez v2, :cond_1bf

    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v1, 0x42c000000000L

    invoke-static {v1, v2}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1}, Lorg/json/JSONObject;-><init>()V

    goto :goto_1c1

    :cond_1bf
    check-cast v1, Lorg/json/JSONObject;

    :goto_1c1
    const-wide v2, 0x4c2500000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_1d1

    goto :goto_1e2

    :cond_1d1
    const/16 v2, 0x20

    invoke-static {v1, v2}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v3

    if-eqz v3, :cond_1dd

    invoke-static {v2, v1, v1}, Lxc/n;->c0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_1dd
    iget-object v2, v0, Lvg/n0;->c:Lkotlin/jvm/internal/a0;

    iput-object v1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_1e8

    :goto_1e2
    add-int/lit8 v5, v5, 0x1

    move-object v1, v6

    move v2, v15

    goto/16 :goto_15

    :cond_1e8
    :goto_1e8
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method

###### Class vg.m0.c (vg.m0$c)
.class public final Lvg/m0$c;
.super Ljava/lang/Object;

# interfaces
.implements Lvg/m0$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x11
    name = "c"
.end annotation


# instance fields
.field public final synthetic a:Lvg/m0;


# direct methods
.method public constructor <init>(Lvg/m0;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/m0$c;->a:Lvg/m0;

    return-void
.end method


# virtual methods
.method public final a(Lng/e;Lng/h;I)Ljava/lang/String;
    .registers 14

    const-wide v0, 0x23c100000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x23c900000000L

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p0, Lvg/m0$c;->a:Lvg/m0;

    invoke-virtual {v0, p1}, Lvg/m0;->f(Lng/e;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_bd

    iget v1, p2, Lng/h;->c:I

    int-to-long v3, v1

    int-to-long v5, p3

    add-long/2addr v3, v5

    invoke-virtual {p2}, Lng/h;->q()I

    move-result p2

    sub-int/2addr p2, p3

    const-wide v5, 0x23ce00000000L

    invoke-static {v5, v6, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    const/4 v1, 0x0

    invoke-static {p1, p3, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p3

    const-string v5, "-"

    const-string v6, "/index-"

    const/4 v7, 0x1

    if-eqz p3, :cond_5b

    iput-boolean v7, v0, Lvg/m0;->h:Z

    const-wide v7, 0x23d500000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, p2, v1}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_5b
    const-wide v8, 0x23dc00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p3

    if-eqz p3, :cond_8c

    iput-boolean v7, v0, Lvg/m0;->h:Z

    const-wide v7, 0x23e300000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, p2, v1}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_8c
    const-wide v8, 0x23ea00000000L

    invoke-static {v8, v9, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    invoke-static {p1, p3, v1}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p3

    if-eqz p3, :cond_bd

    iput-boolean v7, v0, Lvg/m0;->h:Z

    const-wide v7, 0x23f000000000L

    invoke-static {v7, v8, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p3, p2, v1}, Lxc/l;->t(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_bd
    const/4 p1, 0x0

    return-object p1
.end method

###### Class vg.m0.d (vg.m0$d)
.class public final Lvg/m0$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# direct methods
.method public static a()Ljava/util/List;
    .registers 17

    new-instance v0, Log/o;

    const-wide v1, 0x281600000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lgh/j;

    const/16 v4, 0xf

    invoke-direct {v2, v4}, Lgh/j;-><init>(I)V

    invoke-direct {v0, v1, v2}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v1, Log/o;

    const-wide v4, 0x281c00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Lah/w;

    const/16 v5, 0x14

    invoke-direct {v4, v5}, Lah/w;-><init>(I)V

    invoke-direct {v1, v2, v4}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v2, Log/o;

    const-wide v6, 0x281f00000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Lag/d0;

    const/16 v7, 0x10

    invoke-direct {v6, v7}, Lag/d0;-><init>(I)V

    invoke-direct {v2, v4, v6}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v4, Log/o;

    const-wide v8, 0x282600000000L

    invoke-static {v8, v9, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v8, Lag/e0;

    const/16 v9, 0x12

    invoke-direct {v8, v9}, Lag/e0;-><init>(I)V

    invoke-direct {v4, v6, v8}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v6, Log/o;

    const-wide v10, 0x283000000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Lah/z;

    const/16 v11, 0x11

    invoke-direct {v10, v11}, Lah/z;-><init>(I)V

    invoke-direct {v6, v8, v10}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v8, Log/o;

    const-wide v12, 0x283c00000000L

    invoke-static {v12, v13, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Lah/q2;

    invoke-direct {v12, v7}, Lah/q2;-><init>(I)V

    invoke-direct {v8, v10, v12}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v7, Log/o;

    const-wide v12, 0x284900000000L

    invoke-static {v12, v13, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v12, Lag/d;

    invoke-direct {v12, v5}, Lag/d;-><init>(I)V

    invoke-direct {v7, v10, v12}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v10, Log/o;

    const-wide v12, 0x284d00000000L

    invoke-static {v12, v13, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    new-instance v13, Lah/l;

    invoke-direct {v13, v11}, Lah/l;-><init>(I)V

    invoke-direct {v10, v12, v13}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v12, Log/o;

    const-wide v13, 0x285f00000000L

    invoke-static {v13, v14, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lah/m0;

    invoke-direct {v14, v5}, Lah/m0;-><init>(I)V

    invoke-direct {v12, v13, v14}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v13, Log/o;

    const-wide v14, 0x286a00000000L

    invoke-static {v14, v15, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lah/q0;

    invoke-direct {v15, v5}, Lah/q0;-><init>(I)V

    invoke-direct {v13, v14, v15}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v5, Log/o;

    const-wide v14, 0x287900000000L

    invoke-static {v14, v15, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    new-instance v15, Lah/a3;

    invoke-direct {v15, v9}, Lah/a3;-><init>(I)V

    invoke-direct {v5, v14, v15}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v14, Log/o;

    move-object/from16 v16, v10

    const-wide v9, 0x288900000000L

    invoke-static {v9, v10, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    new-instance v10, Lah/s;

    invoke-direct {v10, v11}, Lah/s;-><init>(I)V

    invoke-direct {v14, v9, v10}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v9, Log/o;

    const-wide v10, 0x288e00000000L

    invoke-static {v10, v11, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    new-instance v11, Lah/r1;

    const/16 v15, 0x12

    invoke-direct {v11, v15}, Lah/r1;-><init>(I)V

    invoke-direct {v9, v10, v11}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-instance v10, Log/o;

    move-object v11, v0

    move-object v15, v1

    const-wide v0, 0x289100000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Lfh/e;

    const/16 v3, 0xe

    invoke-direct {v1, v3}, Lfh/e;-><init>(I)V

    invoke-direct {v10, v0, v1}, Log/o;-><init>(Ljava/lang/String;Lpc/a;)V

    new-array v0, v3, [Log/o;

    const/4 v1, 0x0

    aput-object v11, v0, v1

    const/4 v1, 0x1

    aput-object v15, v0, v1

    const/4 v1, 0x2

    aput-object v2, v0, v1

    const/4 v1, 0x3

    aput-object v4, v0, v1

    const/4 v1, 0x4

    aput-object v6, v0, v1

    const/4 v1, 0x5

    aput-object v8, v0, v1

    const/4 v1, 0x6

    aput-object v7, v0, v1

    const/4 v1, 0x7

    aput-object v16, v0, v1

    const/16 v1, 0x8

    aput-object v12, v0, v1

    const/16 v1, 0x9

    aput-object v13, v0, v1

    const/16 v1, 0xa

    aput-object v5, v0, v1

    const/16 v1, 0xb

    aput-object v14, v0, v1

    const/16 v1, 0xc

    aput-object v9, v0, v1

    const/16 v1, 0xd

    aput-object v10, v0, v1

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0
.end method

###### Class vg.i0 (vg.i0)
.class public final synthetic Lvg/i0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/r;


# instance fields
.field public final synthetic a:Lvg/m0;


# direct methods
.method public synthetic constructor <init>(Lvg/m0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/i0;->a:Lvg/m0;

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 23

    move-object/from16 v0, p1

    check-cast v0, Ljava/lang/Integer;

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v6

    move-object/from16 v7, p2

    check-cast v7, Ljava/util/concurrent/atomic/AtomicInteger;

    move-object/from16 v0, p3

    check-cast v0, Ljava/lang/String;

    move-object/from16 v1, p4

    check-cast v1, Ljava/lang/Integer;

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const-wide v1, 0x469c00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x46a800000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const-wide v4, 0x46aa00000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v4, 0x46ae00000000L

    invoke-static {v4, v5, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    filled-new-array {v1, v4}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v9

    :goto_4d
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_172

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v5, v1

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v1

    if-ge v1, v3, :cond_172

    move-object/from16 v10, p0

    iget-object v4, v10, Lvg/i0;->a:Lvg/m0;

    iget-object v1, v4, Lvg/m0;->f:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    move-object v11, v1

    check-cast v11, Lvg/g0;

    const-wide v12, 0x46b500000000L

    invoke-static {v12, v13, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v12, Lcc/j;

    invoke-direct {v12, v1, v5}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v13, 0x46ba00000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-wide v13, 0x46c100000000L

    invoke-static {v13, v14, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    new-instance v14, Lcc/j;

    invoke-direct {v14, v1, v13}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 p1, v2

    const-wide v1, 0x46d200000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    move-object/from16 p2, v0

    const-wide v0, 0x46d900000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 p3, v2

    const-wide v1, 0x46e200000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x46e400000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 p4, v2

    const-wide v1, 0x46ea00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x46ec00000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v13, v2

    const-wide v1, 0x46f300000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x46f800000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object v15, v2

    const-wide v1, 0x46fc00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x46fe00000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v16, v2

    const-wide v1, 0x470100000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const-wide v0, 0x470300000000L

    invoke-static {v0, v1, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    move-object/from16 v17, v2

    const-wide v1, 0x470d00000000L

    invoke-static {v1, v2, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Lcc/j;

    invoke-direct {v2, v0, v1}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    const/16 v0, 0x9

    new-array v0, v0, [Lcc/j;

    const/4 v1, 0x0

    aput-object v12, v0, v1

    const/4 v1, 0x1

    aput-object v14, v0, v1

    const/4 v12, 0x2

    aput-object p3, v0, v12

    const/4 v12, 0x3

    aput-object p4, v0, v12

    const/4 v12, 0x4

    aput-object v13, v0, v12

    const/4 v12, 0x5

    aput-object v15, v0, v12

    const/4 v12, 0x6

    aput-object v16, v0, v12

    const/4 v12, 0x7

    aput-object v17, v0, v12

    const/16 v12, 0x8

    aput-object v2, v0, v12

    invoke-static {v0}, Ldc/b0;->f([Lcc/j;)Ljava/util/LinkedHashMap;

    move-result-object v12

    div-int/lit8 v0, v3, 0xe

    add-int/lit8 v14, v0, 0x1

    new-instance v13, Lvg/j0;

    move-object/from16 v2, p1

    move-object v1, v13

    invoke-direct/range {v1 .. v7}, Lvg/j0;-><init>(Ljava/util/ArrayList;ILvg/m0;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicInteger;)V

    const/4 v15, 0x0

    const/16 v16, 0x14

    invoke-static/range {v11 .. v16}, Lvg/g0;->o(Lvg/g0;Ljava/util/LinkedHashMap;Lpc/l;IZI)V

    move-object/from16 v0, p2

    goto/16 :goto_4d

    :cond_172
    move-object/from16 v10, p0

    return-object v2
.end method

###### Class vg.j0 (vg.j0)
.class public final synthetic Lvg/j0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:I

.field public final synthetic c:Lvg/m0;

.field public final synthetic d:Ljava/lang/String;

.field public final synthetic e:I

.field public final synthetic f:Ljava/util/concurrent/atomic/AtomicInteger;


# direct methods
.method public synthetic constructor <init>(Ljava/util/ArrayList;ILvg/m0;Ljava/lang/String;ILjava/util/concurrent/atomic/AtomicInteger;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/j0;->a:Ljava/util/ArrayList;

    iput p2, p0, Lvg/j0;->b:I

    iput-object p3, p0, Lvg/j0;->c:Lvg/m0;

    iput-object p4, p0, Lvg/j0;->d:Ljava/lang/String;

    iput p5, p0, Lvg/j0;->e:I

    iput-object p6, p0, Lvg/j0;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    move-object v1, p1

    check-cast v1, Lorg/json/JSONArray;

    const-wide v2, 0x469a00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v3, p0, Lvg/j0;->a:Ljava/util/ArrayList;

    invoke-virtual {v3}, Ljava/util/ArrayList;->size()I

    move-result p1

    iget v0, p0, Lvg/j0;->b:I

    if-lt p1, v0, :cond_1a

    sget-object p1, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    return-object p1

    :cond_1a
    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-object v0, p0, Lvg/j0;->c:Lvg/m0;

    const/4 v2, 0x0

    iget-object v6, p0, Lvg/j0;->d:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lvg/m0;->Q(Lorg/json/JSONArray;Ljh/j;Ljava/util/ArrayList;Lvg/q0;ZLjava/lang/String;)V

    iget-object p1, p0, Lvg/j0;->f:Ljava/util/concurrent/atomic/AtomicInteger;

    invoke-virtual {p1}, Ljava/util/concurrent/atomic/AtomicInteger;->get()I

    move-result p1

    iget v0, p0, Lvg/j0;->e:I

    if-ne v0, p1, :cond_30

    const/4 p1, 0x1

    goto :goto_31

    :cond_30
    const/4 p1, 0x0

    :goto_31
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method

###### Class vg.k0 (vg.k0)
.class public final synthetic Lvg/k0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lvg/m0;


# direct methods
.method public synthetic constructor <init>(Lvg/m0;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/k0;->a:Lvg/m0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget-object v0, p0, Lvg/k0;->a:Lvg/m0;

    move-object v2, p1

    check-cast v2, Lng/e;

    check-cast p2, Ljava/lang/Long;

    invoke-virtual {p2}, Ljava/lang/Long;->longValue()J

    move-result-wide p1

    const-wide v3, 0x469200000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v1, p1, v5

    if-lez v1, :cond_26

    :goto_24
    move-wide v5, p1

    goto :goto_2c

    :cond_26
    const/4 p1, 0x1

    invoke-static {p1, v3, v4}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide p1

    goto :goto_24

    :goto_2c
    invoke-virtual {v2}, Lng/e;->p()J

    move-result-wide p1

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v3

    sub-long v3, v5, v3

    invoke-static {p1, p2, v3, v4}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v3

    const/4 p1, 0x0

    cmp-long p2, v3, v5

    if-ltz p2, :cond_45

    return-object p1

    :cond_45
    :try_start_45
    sget-object p2, Lwg/a;->d:Lcc/n;

    iget-object p2, v0, Lvg/m0;->f:Lcc/n;

    invoke-virtual {p2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p2

    move-object v1, p2

    check-cast v1, Lvg/g0;

    invoke-static/range {v1 .. v6}, Lwg/a$c;->b(Lvg/g0;Lng/e;JJ)Ljava/util/ArrayList;

    move-result-object p2

    invoke-virtual {p2}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0
    :try_end_58
    .catch Ljava/lang/Exception; {:try_start_45 .. :try_end_58} :catch_5c

    if-nez v0, :cond_61

    move-object p1, p2

    goto :goto_61

    :catch_5c
    move-exception v0

    move-object p2, v0

    invoke-static {p2, p1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_61
    :goto_61
    return-object p1
.end method

###### Class vg.l0 (vg.l0)
.class public final synthetic Lvg/l0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lvg/m0;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:Lvg/q0;


# direct methods
.method public synthetic constructor <init>(Lvg/m0;Ljh/j;Ljava/util/ArrayList;Lvg/q0;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/l0;->a:Lvg/m0;

    iput-object p2, p0, Lvg/l0;->b:Ljh/j;

    iput-object p3, p0, Lvg/l0;->c:Ljava/util/ArrayList;

    iput-object p4, p0, Lvg/l0;->d:Lvg/q0;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    move-object v1, p1

    check-cast v1, Lorg/json/JSONArray;

    const-wide v2, 0x470f00000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v5, 0x0

    iget-object v0, p0, Lvg/l0;->a:Lvg/m0;

    iget-object v2, p0, Lvg/l0;->b:Ljh/j;

    iget-object v3, p0, Lvg/l0;->c:Ljava/util/ArrayList;

    iget-object v4, p0, Lvg/l0;->d:Lvg/q0;

    const/4 v6, 0x0

    invoke-virtual/range {v0 .. v6}, Lvg/m0;->Q(Lorg/json/JSONArray;Ljh/j;Ljava/util/ArrayList;Lvg/q0;ZLjava/lang/String;)V

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1
.end method
