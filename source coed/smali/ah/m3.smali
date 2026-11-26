###### Class ah.m3 (ah.m3)
.class public final synthetic Lah/m3;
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

    iput p1, p0, Lah/m3;->a:I

    iput-object p2, p0, Lah/m3;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/m3;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/util/JsonReader;Lkotlin/jvm/internal/y;Ljava/lang/String;)V
    .registers 4

    const/16 p3, 0xd

    iput p3, p0, Lah/m3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/m3;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/m3;->c:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lvg/u0$b;Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    const/16 p3, 0x8

    iput p3, p0, Lah/m3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/m3;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/m3;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 30

    move-object/from16 v0, p0

    iget v1, v0, Lah/m3;->a:I

    const/4 v2, 0x6

    const v3, 0x337a8b

    const/4 v4, 0x0

    const/4 v5, 0x1

    const/4 v6, 0x0

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    iget-object v8, v0, Lah/m3;->c:Ljava/lang/Object;

    iget-object v9, v0, Lah/m3;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_508

    check-cast v9, Landroid/util/JsonReader;

    check-cast v8, Lkotlin/jvm/internal/y;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-wide v4, 0xa700000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v4

    if-eq v4, v3, :cond_61

    const v3, 0x625ef69

    if-eq v4, v3, :cond_51

    const v3, 0x6875635

    if-eq v4, v3, :cond_37

    goto :goto_70

    :cond_37
    const-wide v3, 0xaf00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_47

    goto :goto_70

    :cond_47
    iget v1, v8, Lkotlin/jvm/internal/y;->a:I

    invoke-virtual {v9}, Landroid/util/JsonReader;->nextInt()I

    move-result v2

    add-int/2addr v2, v1

    iput v2, v8, Lkotlin/jvm/internal/y;->a:I

    goto :goto_81

    :cond_51
    const-wide v3, 0xba00000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_70

    goto :goto_7e

    :cond_61
    const-wide v3, 0xb500000000L

    invoke-static {v3, v4, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7e

    :cond_70
    :goto_70
    sget-object v1, Lag/g0;->c:Lcc/n;

    const-wide v1, 0xc000000000L

    invoke-static {v1, v2}, Lxa/j;->a(J)V

    invoke-virtual {v9}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_81

    :cond_7e
    :goto_7e
    invoke-virtual {v9}, Landroid/util/JsonReader;->skipValue()V

    :goto_81
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_84
    check-cast v9, Lng/e;

    check-cast v8, Ljava/util/ArrayList;

    move-object/from16 v1, p1

    check-cast v1, Lorg/json/JSONArray;

    const-wide v2, 0x2afb00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v1}, Lorg/json/JSONArray;->length()I

    move-result v3

    :goto_9d
    if-ge v6, v3, :cond_d5

    invoke-virtual {v1, v6}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v4}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v10

    const-wide v11, 0x2aff00000000L

    invoke-static {v11, v12, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_b4
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v11

    if-eqz v11, :cond_cf

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    invoke-virtual {v4, v11}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-static {v12}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-nez v12, :cond_cb

    goto :goto_b4

    :cond_cb
    invoke-virtual {v5, v11, v12}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_b4

    :cond_cf
    invoke-virtual {v2, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_9d

    :cond_d5
    sget-object v1, Lwg/a;->d:Lcc/n;

    invoke-static {v2, v9, v8}, Lwg/a$c;->a(Ljava/util/List;Lng/e;Ljava/util/ArrayList;)V

    sget-object v1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v1

    :pswitch_dd
    check-cast v9, Ljavax/net/ssl/SSLContext;

    check-cast v8, Lvh/u0;

    move-object/from16 v1, p1

    check-cast v1, Lokhttp3/OkHttpClient$Builder;

    const-wide v2, 0xbc500000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v9}, Ljavax/net/ssl/SSLContext;->getSocketFactory()Ljavax/net/ssl/SSLSocketFactory;

    move-result-object v2

    const-wide v3, 0xbc700000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1, v2, v8}, Lokhttp3/OkHttpClient$Builder;->sslSocketFactory(Ljavax/net/ssl/SSLSocketFactory;Ljavax/net/ssl/X509TrustManager;)Lokhttp3/OkHttpClient$Builder;

    new-instance v2, Lvh/s0;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v1, v2}, Lokhttp3/OkHttpClient$Builder;->hostnameVerifier(Ljavax/net/ssl/HostnameVerifier;)Lokhttp3/OkHttpClient$Builder;

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_107
    check-cast v9, Lvh/r0;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-wide v2, 0xaa300000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_121

    invoke-virtual {v9}, Lvh/r0;->c()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_151

    :cond_121
    sget-object v2, Lag/g0;->c:Lcc/n;

    const/16 v2, 0x1f4

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v4, Lvh/r0$c;

    invoke-direct {v4, v1, v8, v9}, Lvh/r0$c;-><init>(Ljava/lang/String;Ljava/util/Map;Lvh/r0;)V

    const-wide/16 v5, 0x0

    cmp-long v1, v2, v5

    if-gtz v1, :cond_144

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_14f

    :cond_144
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v4, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_14f
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_151
    return-object v1

    :pswitch_152
    check-cast v9, Lvh/r0;

    check-cast v8, Ljava/lang/String;

    move-object/from16 v1, p1

    check-cast v1, Lsh/h$c;

    const-wide v2, 0xa4100000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v9, Lvh/r0;->b:Log/a0$a;

    iget-object v2, v2, Log/a0$a;->m:Lag/z;

    invoke-virtual {v2, v8}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    const-wide v3, 0xa4600000000L

    invoke-static {v3, v4, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    invoke-virtual {v1, v2}, Lsh/h$c;->a(Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_17d
    check-cast v9, Lvg/u0$b;

    check-cast v8, Landroid/util/JsonReader;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    const-wide v4, 0x492a00000000L

    invoke-static {v4, v5, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->hashCode()I

    move-result v2

    const v4, -0x49c2262c

    if-eq v2, v4, :cond_20d

    const/16 v4, 0xd1b

    if-eq v2, v4, :cond_1e4

    if-eq v2, v3, :cond_1ba

    const v3, 0x40871e42

    if-eq v2, v3, :cond_1a3

    goto/16 :goto_21c

    :cond_1a3
    const-wide v2, 0x492f00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1b3

    goto :goto_21c

    :cond_1b3
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v1

    iput v1, v9, Lvg/u0$b;->d:I

    goto :goto_226

    :cond_1ba
    const-wide v2, 0x493700000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1ca

    goto :goto_21c

    :cond_1ca
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x495600000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x4fe300000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v1, v9, Lvg/u0$b;->b:Ljava/lang/String;

    goto :goto_226

    :cond_1e4
    const-wide v2, 0x494300000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_21c

    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    const-wide v2, 0x494600000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v2, 0x4fdb00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object v1, v9, Lvg/u0$b;->a:Ljava/lang/String;

    goto :goto_226

    :cond_20d
    const-wide v2, 0x493c00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_220

    :cond_21c
    :goto_21c
    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_226

    :cond_220
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v1

    iput v1, v9, Lvg/u0$b;->c:I

    :goto_226
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_229
    check-cast v9, [C

    check-cast v8, Ljava/lang/StringBuilder;

    move-object/from16 v1, p1

    check-cast v1, Ljava/io/Reader;

    const-wide v2, 0x3c9700000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_239
    invoke-virtual {v1, v9}, Ljava/io/Reader;->read([C)I

    move-result v2

    if-ltz v2, :cond_24b

    invoke-virtual {v8, v9, v6, v2}, Ljava/lang/StringBuilder;->append([CII)Ljava/lang/StringBuilder;

    const-wide v2, 0x3c9a00000000L

    invoke-static {v2, v3, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_239

    :cond_24b
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_24e
    check-cast v9, Lsh/r2;

    check-cast v8, Lsh/r2$c;

    move-object/from16 v1, p1

    check-cast v1, Ljava/util/List;

    iget-object v2, v9, Lsh/r2;->h:Lsh/r2$c;

    move-object v10, v1

    check-cast v10, Ljava/lang/Iterable;

    const/4 v14, 0x0

    const/16 v15, 0x3e

    const-string v11, "; "

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lsh/r2$c;->d:Ljava/lang/String;

    iget-object v2, v2, Lsh/r2$c;->e:Landroid/widget/TextView;

    iget-object v3, v8, Lsh/r2$c;->d:Ljava/lang/String;

    invoke-virtual {v2, v3}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v9, v1, v6}, Lsh/r2;->d(Ljava/util/List;Z)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_275
    check-cast v9, Loh/s2;

    check-cast v8, Loh/s2$a;

    move-object/from16 v1, p1

    check-cast v1, Landroid/view/View;

    const-wide v10, 0x7ba500000000L

    invoke-static {v10, v11, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lsh/a3;

    invoke-virtual {v9}, Loh/s2;->W()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v1, v3, v6, v4, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v8, Loh/s2$a;->h:Landroid/widget/TextView;

    invoke-virtual {v2}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v2

    const/4 v3, 0x2

    invoke-static {v1, v2, v3}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    invoke-virtual {v9}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    const-wide v5, 0x7ba800000000L

    invoke-static {v5, v6, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v5, Lhh/u;

    invoke-direct {v5, v3, v8, v9}, Lhh/u;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v1, v2, v4, v5}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2af
    check-cast v9, Lmg/t$a;

    check-cast v8, Ljava/util/List;

    move-object/from16 v1, p1

    check-cast v1, Lag/n;

    iget-byte v2, v9, Lmg/t$a;->b:B

    invoke-virtual {v1, v2}, Lag/n;->c(B)V

    iget-object v2, v1, Lag/n;->a:Loe/i;

    move-object v3, v8

    check-cast v3, Ljava/util/Collection;

    invoke-interface {v3}, Ljava/util/Collection;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_2cb

    invoke-virtual {v2}, Loe/i;->q()V

    goto :goto_2ee

    :cond_2cb
    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v3

    invoke-virtual {v2, v3}, Loe/i;->h(I)V

    check-cast v8, Ljava/lang/Iterable;

    invoke-interface {v8}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2d8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_2ee

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    iget-object v5, v9, Lmg/t$a;->d:Lpc/p;

    if-eqz v5, :cond_2e7

    goto :goto_2e8

    :cond_2e7
    move-object v5, v4

    :goto_2e8
    invoke-interface {v5, v1, v3}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v3, Lcc/r;->a:Lcc/r;

    goto :goto_2d8

    :cond_2ee
    :goto_2ee
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_2f1
    check-cast v9, Lkg/k;

    move-object v10, v8

    check-cast v10, Ljava/util/ArrayList;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_35f

    const-string v2, "portal::"

    invoke-static {v1, v2, v6}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    if-eqz v2, :cond_322

    sget-boolean v1, Lvh/m1;->a:Z

    iget-object v1, v9, Lkg/k;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f13032d

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2, v4}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    invoke-static {v9}, Lkg/n1;->a(Lkg/k;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_364

    :cond_322
    const/16 v2, 0x2c

    invoke-static {v2, v1, v1}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ""

    invoke-static {v2, v1, v4}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_33d

    sget-object v1, Lvh/y0;->a:Lvh/y0;

    invoke-virtual {v1, v3}, Lvh/y0;->f(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_33d

    move-object v1, v3

    :cond_33d
    new-instance v2, Lkg/c3;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iput-object v1, v2, Lkg/c3;->a:Ljava/lang/String;

    iput-object v3, v2, Lkg/c3;->b:Ljava/lang/String;

    invoke-virtual {v10, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->o4:Lkg/g3;

    const/4 v14, 0x0

    const/16 v15, 0x3e

    const-string v11, ";"

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v10 .. v15}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_35f
    invoke-static {v9}, Lkg/n1;->a(Lkg/k;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_364
    return-object v1

    :pswitch_365
    check-cast v9, Lstudio/scillarium/ottnavigator/c;

    check-cast v8, Ljava/lang/String;

    move-object/from16 v1, p1

    check-cast v1, Lpc/a;

    invoke-virtual {v9}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v3

    if-eqz v3, :cond_3e3

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v6

    if-nez v6, :cond_37a

    goto :goto_37b

    :cond_37a
    move-object v3, v4

    :goto_37b
    if-nez v3, :cond_37e

    goto :goto_3e3

    :cond_37e
    invoke-interface {v1}, Lpc/a;->invoke()Ljava/lang/Object;

    new-instance v10, Lsh/h;

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v6, 0x7f1304db

    invoke-virtual {v1, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v10, v1, v4, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    const v1, 0x7f1304d8

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v11

    new-instance v1, Lah/w0;

    invoke-direct {v1, v5, v9, v8}, Lah/w0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v27, 0xfffe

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

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v26, v1

    invoke-static/range {v10 .. v27}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v9}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v1, 0x192900000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x192b00000000L

    invoke-static {v1, v2, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v10, v3}, Lsh/h;->g(Landroid/app/Activity;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    goto :goto_3e5

    :cond_3e3
    :goto_3e3
    sget-object v1, Lcc/r;->a:Lcc/r;

    :goto_3e5
    return-object v1

    :pswitch_3e6
    check-cast v9, Lgh/d;

    iget-object v1, v9, Lgh/d;->a:Lgh/f;

    check-cast v8, Landroid/util/JsonReader;

    move-object/from16 v2, p1

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const v4, -0x3adbfa0f

    if-eq v3, v4, :cond_4a0

    const v4, 0x4d47461c    # 2.089538E8f

    if-eq v3, v4, :cond_454

    const v4, 0x556423d0

    if-eq v3, v4, :cond_405

    goto/16 :goto_4a8

    :cond_405
    const-string v3, "channels"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_40f

    goto/16 :goto_4a8

    :cond_40f
    iget-object v2, v1, Lgh/f;->c:Lpc/p;

    if-nez v2, :cond_418

    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_4c8

    :cond_418
    sget-object v2, Lag/k;->a:Lcc/n;

    :try_start_41a
    invoke-virtual {v8}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_41d
    .catch Ljava/io/EOFException; {:try_start_41a .. :try_end_41d} :catch_450

    invoke-virtual {v8}, Landroid/util/JsonReader;->beginArray()V

    :goto_420
    invoke-virtual {v8}, Landroid/util/JsonReader;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_44b

    invoke-virtual {v9, v8}, Lgh/d;->b(Landroid/util/JsonReader;)Lcc/j;

    move-result-object v2

    if-nez v2, :cond_42f

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_420

    :cond_42f
    iget-object v3, v2, Lcc/j;->a:Ljava/lang/Object;

    check-cast v3, Ljava/util/Map;

    iget-object v2, v2, Lcc/j;->b:Ljava/lang/Object;

    check-cast v2, Ljava/lang/String;

    iget-object v4, v1, Lgh/f;->c:Lpc/p;

    sget-object v5, Lfh/g$b;->L:Lfh/g$b;

    invoke-interface {v3, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_444

    goto :goto_445

    :cond_444
    move-object v2, v5

    :goto_445
    invoke-interface {v4, v3, v2}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v2, Lcc/r;->a:Lcc/r;

    goto :goto_420

    :cond_44b
    invoke-virtual {v8}, Landroid/util/JsonReader;->endArray()V

    goto/16 :goto_4c8

    :catch_450
    sget-object v1, Lag/g0;->c:Lcc/n;

    goto/16 :goto_4c8

    :cond_454
    const-string v3, "categories"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_45d

    goto :goto_4a8

    :cond_45d
    iget-object v1, v1, Lgh/f;->b:Lpc/l;

    if-nez v1, :cond_465

    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_4c8

    :cond_465
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lah/u4;

    invoke-direct {v3, v9, v8, v2, v5}, Lah/u4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v8, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-static {v2}, Ldc/m;->O(Ljava/lang/Iterable;)I

    move-result v3

    invoke-static {v3}, Ldc/a0;->c(I)I

    move-result v3

    const/16 v4, 0x10

    if-ge v3, v4, :cond_482

    const/16 v3, 0x10

    :cond_482
    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v3}, Ljava/util/LinkedHashMap;-><init>(I)V

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    :goto_48b
    if-ge v6, v3, :cond_49c

    invoke-virtual {v2, v6}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v5

    add-int/lit8 v6, v6, 0x1

    move-object v7, v5

    check-cast v7, Lgh/e;

    iget-object v7, v7, Lgh/e;->a:Ljava/lang/String;

    invoke-interface {v4, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_48b

    :cond_49c
    invoke-interface {v1, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_4c8

    :cond_4a0
    const-string v3, "provider"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4ae

    :goto_4a8
    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    sget-object v1, Lag/g0;->c:Lcc/n;

    goto :goto_4c8

    :cond_4ae
    iget-object v1, v1, Lgh/f;->a:Lpc/l;

    if-nez v1, :cond_4b6

    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_4c8

    :cond_4b6
    new-instance v2, Ljava/util/HashMap;

    invoke-direct {v2}, Ljava/util/HashMap;-><init>()V

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lfh/f;

    invoke-direct {v3, v9, v8, v2, v5}, Lfh/f;-><init>(Ljava/lang/Object;Landroid/util/JsonReader;Ljava/lang/Object;I)V

    invoke-static {v8, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-interface {v1, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    :goto_4c8
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_4cb
    check-cast v9, Lah/p3;

    move-object v6, v8

    check-cast v6, Lch/n;

    move-object/from16 v1, p1

    check-cast v1, Ljava/lang/String;

    new-instance v3, Log/a0$a;

    iget-object v2, v9, Lah/p3;->b:Log/v;

    iget-object v7, v2, Log/v;->a:Ljava/lang/String;

    invoke-virtual {v2}, Log/v;->b()Ljava/lang/String;

    move-result-object v8

    invoke-direct {v3, v7, v8, v2}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    const/16 v7, 0xe

    invoke-static {v3, v4, v4, v7}, Lvh/y0;->d(Log/a0$a;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v7

    iput-object v7, v3, Log/a0$a;->d:Ljava/lang/String;

    iget-object v2, v2, Log/v;->e:Lpc/l;

    invoke-interface {v2, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Log/m;

    iput-object v2, v3, Log/a0$a;->j:Log/m;

    if-eqz v2, :cond_4f6

    move-object v4, v2

    :cond_4f6
    iput-object v3, v4, Log/m;->a:Log/a0$a;

    iput-boolean v5, v3, Log/a0$a;->k:Z

    new-instance v2, Lah/n3;

    const/4 v7, 0x0

    move-object v4, v1

    move-object v5, v9

    invoke-direct/range {v2 .. v7}, Lah/n3;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_508
    .packed-switch 0x0
        :pswitch_4cb
        :pswitch_3e6
        :pswitch_365
        :pswitch_2f1
        :pswitch_2af
        :pswitch_275
        :pswitch_24e
        :pswitch_229
        :pswitch_17d
        :pswitch_152
        :pswitch_107
        :pswitch_dd
        :pswitch_84
    .end packed-switch
.end method
