###### Class ag.e (ag.e)
.class public final synthetic Lag/e;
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

    iput p1, p0, Lag/e;->a:I

    iput-object p2, p0, Lag/e;->b:Ljava/lang/Object;

    iput-object p3, p0, Lag/e;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/util/HashMap;)V
    .registers 4

    const/4 v0, 0x5

    iput v0, p0, Lag/e;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lag/e;->c:Ljava/lang/Object;

    iput-object p2, p0, Lag/e;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lag/e;->a:I

    const/4 v1, 0x2

    const/4 v2, -0x1

    const-string v3, "1"

    const/4 v4, 0x1

    const/4 v5, 0x0

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    const/4 v7, 0x0

    iget-object v8, p0, Lag/e;->c:Ljava/lang/Object;

    iget-object v9, p0, Lag/e;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2b0

    check-cast v9, Ljava/lang/String;

    check-cast v8, Landroid/app/Activity;

    check-cast p1, Ljava/lang/String;

    new-instance v0, Landroid/content/Intent;

    const-string v1, "android.intent.action.SENDTO"

    invoke-direct {v0, v1}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    const-string v1, "mailto:"

    invoke-static {v1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/content/Intent;->setData(Landroid/net/Uri;)Landroid/content/Intent;

    sget-object v1, Lkg/a;->b:Ljava/lang/String;

    filled-new-array {v1}, [Ljava/lang/String;

    move-result-object v1

    const-string v2, "android.intent.extra.EMAIL"

    invoke-virtual {v0, v2, v1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;[Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.SUBJECT"

    invoke-virtual {v0, v1, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v1, "android.intent.extra.TEXT"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    :try_start_3d
    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v1, 0x7f13043e

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Landroid/content/Intent;->createChooser(Landroid/content/Intent;Ljava/lang/CharSequence;)Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {v8, p1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_51
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_51} :catch_51

    :catch_51
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_54
    check-cast v9, Lvg/e1$a;

    check-cast v8, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_2c2

    goto/16 :goto_10b

    :sswitch_63
    const-string v0, "tv_archive"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_6d

    goto/16 :goto_10b

    :cond_6d
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v9, Lvg/e1$a;->f:I

    goto/16 :goto_119

    :sswitch_75
    const-string v0, "stream_type"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7f

    goto/16 :goto_10b

    :cond_7f
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v9, Lvg/e1$a;->j:Ljava/lang/String;

    goto/16 :goto_119

    :sswitch_8b
    const-string v0, "stream_icon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_95

    goto/16 :goto_10b

    :cond_95
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v9, Lvg/e1$a;->c:Ljava/lang/String;

    goto/16 :goto_119

    :sswitch_9d
    const-string v0, "epg_channel_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a7

    goto/16 :goto_10b

    :cond_a7
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v9, Lvg/e1$a;->d:Ljava/lang/String;

    goto/16 :goto_119

    :sswitch_af
    const-string v0, "category_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b8

    goto :goto_10b

    :cond_b8
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v9, Lvg/e1$a;->e:Ljava/lang/String;

    goto :goto_119

    :sswitch_bf
    const-string v0, "tv_archive_duration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c8

    goto :goto_10b

    :cond_c8
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v9, Lvg/e1$a;->g:I

    goto :goto_119

    :sswitch_cf
    const-string v0, "is_adult"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d8

    goto :goto_10b

    :cond_d8
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, v9, Lvg/e1$a;->h:Z

    goto :goto_119

    :sswitch_e3
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ec

    goto :goto_10b

    :cond_ec
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v9, Lvg/e1$a;->a:Ljava/lang/String;

    goto :goto_119

    :sswitch_f3
    const-string v0, "stream_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_fc

    goto :goto_10b

    :cond_fc
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v9, Lvg/e1$a;->b:I

    goto :goto_119

    :sswitch_103
    const-string v0, "direct_source"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_10f

    :goto_10b
    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_119

    :cond_10f
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v9, Lvg/e1$a;->i:Ljava/lang/String;

    :goto_119
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_11c
    check-cast v8, Landroid/util/JsonReader;

    check-cast v9, Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    const-wide v10, 0x3dae00000000L

    invoke-static {v10, v11, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v8}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_131

    goto :goto_139

    :cond_131
    sget-object v2, Lvg/g0$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v2, v2, v0

    :goto_139
    if-eq v2, v4, :cond_14b

    if-eq v2, v1, :cond_14b

    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x3db300000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_152

    :cond_14b
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v9, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_152
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_155
    check-cast v9, Lsh/p3;

    check-cast v8, Lng/c;

    check-cast p1, Lng/e;

    sget-object v0, Lsh/p3;->v:Landroid/util/LruCache;

    invoke-static {}, Lsh/p3$a;->a()V

    iget-object v0, v9, Lsh/p3;->d:Lpc/p;

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    const/16 v2, 0x36

    invoke-static {v1, v8, v7, v2}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1, p1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_176

    move-object v5, v8

    :cond_176
    invoke-interface {v0, v5, p1}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_17c
    check-cast v9, Loh/s2;

    check-cast v8, Loh/s2$a;

    check-cast p1, Landroid/view/View;

    const-wide v2, 0x7b7100000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lsh/a3;

    iget-object v0, v9, Loh/s2;->W:Log/v;

    if-nez v0, :cond_199

    const-wide v2, 0x7b7400000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v5

    :cond_199
    iget-object v0, v0, Log/v;->i:Ljava/util/Map;

    const-wide v2, 0x7b7800000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_1c1

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130447

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v2, 0x7b7e00000000L

    invoke-static {v2, v3, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_1c1
    const/4 v2, 0x6

    invoke-direct {p1, v0, v7, v5, v2}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v0, v8, Loh/s2$a;->f:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {p1, v0, v1}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    invoke-virtual {v9}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-wide v1, 0x7b8d00000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Loh/n2;

    invoke-direct {v1, v7, v8, v9}, Loh/n2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0, v5, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1e5
    check-cast v9, Loh/s2;

    check-cast v8, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x6e8100000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xad300000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0xad700000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v7}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_20b

    goto :goto_211

    :cond_20b
    const-string v0, "http://"

    invoke-static {v0, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :goto_211
    invoke-static {p1}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p1

    iget-object v0, v9, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_222

    const-wide v0, 0x6e8300000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v5

    :cond_222
    iget-object v0, v0, Loh/s2$a;->b:Landroid/widget/TextView;

    const-wide v1, 0x6e8500000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v8, v1}, Lxc/n;->i0(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    iget-object v0, v9, Loh/s2;->V:Loh/s2$a;

    if-nez v0, :cond_249

    const-wide v0, 0x6e8f00000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    goto :goto_24a

    :cond_249
    move-object v5, v0

    :goto_24a
    iget-object v0, v5, Loh/s2$a;->h:Landroid/widget/TextView;

    const-wide v1, 0x6e9100000000L

    invoke-static {v1, v2, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1, v1}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_25f
    check-cast v9, Ljava/lang/String;

    check-cast v8, Lkg/k;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x875100000000L

    invoke-static {v0, v1, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1, v9}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_275

    const/4 v4, 0x0

    goto :goto_27f

    :cond_275
    new-instance p1, Lkg/l;

    invoke-direct {p1}, Lkg/l;-><init>()V

    iget-object v0, v8, Lkg/k;->a:Landroid/app/Activity;

    invoke-virtual {p1, v0, v5}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    :goto_27f
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_284
    check-cast v9, Ljava/util/LinkedHashMap;

    check-cast v8, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v8}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    if-nez v0, :cond_291

    goto :goto_299

    :cond_291
    sget-object v1, Lag/k$a;->a:[I

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    aget v2, v1, v0

    :goto_299
    if-ne v2, v4, :cond_2a5

    invoke-virtual {v8}, Landroid/util/JsonReader;->nextBoolean()Z

    move-result v0

    if-eqz v0, :cond_2a2

    goto :goto_2a9

    :cond_2a2
    const-string v3, "0"

    goto :goto_2a9

    :cond_2a5
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v3

    :goto_2a9
    invoke-interface {v9, p1, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_2b0
    .packed-switch 0x0
        :pswitch_284
        :pswitch_25f
        :pswitch_1e5
        :pswitch_17c
        :pswitch_155
        :pswitch_11c
        :pswitch_54
    .end packed-switch

    :sswitch_data_2c2
    .sparse-switch
        -0x29a3becf -> :sswitch_103
        -0x12d00dc6 -> :sswitch_f3
        0x337a8b -> :sswitch_e3
        0x66a8a65 -> :sswitch_cf
        0x2e60408e -> :sswitch_bf
        0x5ba8abfc -> :sswitch_af
        0x5c1574da -> :sswitch_9d
        0x60fc55d8 -> :sswitch_8b
        0x6101a899 -> :sswitch_75
        0x68caf405 -> :sswitch_63
    .end sparse-switch
.end method
