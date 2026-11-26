###### Class ah.u2 (ah.u2)
.class public final synthetic Lah/u2;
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

    iput p1, p0, Lah/u2;->a:I

    iput-object p2, p0, Lah/u2;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/u2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lah/u2;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const/4 v2, 0x0

    const/4 v3, 0x0

    const/4 v4, 0x2

    iget-object v5, p0, Lah/u2;->c:Ljava/lang/Object;

    iget-object v6, p0, Lah/u2;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2a2

    check-cast v6, Lvg/a1$f;

    check-cast v5, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v1, 0xa

    sparse-switch v0, :sswitch_data_2ac

    goto/16 :goto_1ba

    :sswitch_1f
    const-string v0, "stream_icon"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29

    goto/16 :goto_1ba

    :cond_29
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->c:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_31
    const-string v0, "category_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3b

    goto/16 :goto_1ba

    :cond_3b
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->e:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_43
    const-string v0, "youtube_trailer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_195

    goto/16 :goto_1ba

    :sswitch_4d
    const-string v0, "director"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_57

    goto/16 :goto_1ba

    :cond_57
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->k:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_5f
    const-string v0, "title"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_69

    goto/16 :goto_1ba

    :cond_69
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_75

    iget-object p1, v6, Lvg/a1$f;->a:Ljava/lang/String;

    :cond_75
    iput-object p1, v6, Lvg/a1$f;->a:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_79
    const-string v0, "is_adult"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_83

    goto/16 :goto_1ba

    :cond_83
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    iput-boolean p1, v6, Lvg/a1$f;->g:Z

    goto/16 :goto_1c4

    :sswitch_91
    const-string v0, "genre"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_9b

    goto/16 :goto_1ba

    :cond_9b
    invoke-static {v5, v3, v3}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1c4

    iput-object p1, v6, Lvg/a1$f;->l:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_a9
    const-string v0, "added"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b3

    goto/16 :goto_1ba

    :cond_b3
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v6, Lvg/a1$f;->d:I

    goto/16 :goto_1c4

    :sswitch_bb
    const-string v0, "year"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c5

    goto/16 :goto_1ba

    :cond_c5
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v1, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1c4

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-lez p1, :cond_1c4

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->n:Ljava/lang/Integer;

    goto/16 :goto_1c4

    :sswitch_dd
    const-string v0, "tmdb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e7

    goto/16 :goto_1ba

    :cond_e7
    invoke-static {v5, v3, v3}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->q:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_f3
    const-string v0, "plot"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_fd

    goto/16 :goto_1ba

    :cond_fd
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->i:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_109
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_113

    goto/16 :goto_1ba

    :cond_113
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->a:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_11b
    const-string v0, "cast"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_125

    goto/16 :goto_1ba

    :cond_125
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->j:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_12d
    const-string v0, "stream_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_137

    goto/16 :goto_1ba

    :cond_137
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v6, Lvg/a1$f;->b:I

    goto/16 :goto_1c4

    :sswitch_13f
    const-string v0, "direct_source"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_149

    goto/16 :goto_1ba

    :cond_149
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->p:Ljava/lang/String;

    goto/16 :goto_1c4

    :sswitch_155
    const-string v0, "rating"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15e

    goto :goto_1ba

    :cond_15e
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1c4

    invoke-virtual {p1, v2}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x30

    if-gt v2, v0, :cond_17b

    const/16 v2, 0x3a

    if-ge v0, v2, :cond_17b

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v1, :cond_17b

    move-object v3, p1

    :cond_17b
    if-eqz v3, :cond_1c4

    const/16 p1, 0x2c

    const/16 v0, 0x2e

    invoke-virtual {v3, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/k;->l(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->h:Ljava/lang/Double;

    goto :goto_1c4

    :sswitch_18c
    const-string v0, "trailer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_195

    goto :goto_1ba

    :cond_195
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1c4

    iput-object p1, v6, Lvg/a1$f;->o:Ljava/lang/String;

    goto :goto_1c4

    :sswitch_1a2
    const-string v0, "container_extension"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1ab

    goto :goto_1ba

    :cond_1ab
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->f:Ljava/lang/String;

    goto :goto_1c4

    :sswitch_1b2
    const-string v0, "release_date"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1be

    :goto_1ba
    invoke-virtual {v5}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1c4

    :cond_1be
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$f;->m:Ljava/lang/String;

    :cond_1c4
    :goto_1c4
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1c7
    check-cast v6, Landroid/util/JsonReader;

    check-cast v5, Lwg/d;

    check-cast p1, Ljava/lang/String;

    const-wide v2, 0x3dc500000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v2, 0x3dca00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1ee

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lch/e;

    invoke-direct {p1, v4, v6, v5}, Lch/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v6, p1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    :cond_1ee
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1f1
    check-cast v6, Loh/s2;

    check-cast v5, Loh/s2$a;

    check-cast p1, Landroid/view/View;

    const-wide v7, 0x7b3c00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lsh/a3;

    iget-object v0, v6, Loh/s2;->W:Log/v;

    if-nez v0, :cond_20e

    const-wide v7, 0x7b3f00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-object v0, v3

    :cond_20e
    iget-object v0, v0, Log/v;->i:Ljava/util/Map;

    const-wide v7, 0x7b4300000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    invoke-interface {v0, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_236

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v7, 0x7f130445

    invoke-virtual {v0, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v7, 0x7b4a00000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :cond_236
    const/4 v7, 0x6

    invoke-direct {p1, v0, v2, v3, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v0, v5, Loh/s2$a;->d:Landroid/widget/TextView;

    invoke-virtual {v0}, Landroid/widget/TextView;->getText()Ljava/lang/CharSequence;

    move-result-object v0

    invoke-static {p1, v0, v4}, Lsh/a3;->p(Lsh/a3;Ljava/lang/CharSequence;I)V

    invoke-virtual {v6}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    const-wide v7, 0x7b5900000000L

    invoke-static {v7, v8, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lcg/a;

    invoke-direct {v1, v4, v5, v6}, Lcg/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {p1, v0, v3, v1}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_25a
    check-cast v6, Ldg/a;

    check-cast v5, Landroidx/fragment/app/FragmentActivity;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v6, Ldg/a;->e:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_296

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lah/l3;

    invoke-direct {v2, v6, v5}, Lah/l3;-><init>(Ldg/a;Landroidx/fragment/app/FragmentActivity;)V

    const-wide/16 v3, 0x0

    cmp-long v5, v0, v3

    if-gtz v5, :cond_28b

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_296

    :cond_28b
    sget-object v3, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/os/Handler;

    invoke-virtual {v3, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_296
    :goto_296
    iget-object v0, v6, Ldg/a;->e:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_2a2
    .packed-switch 0x0
        :pswitch_25a
        :pswitch_1f1
        :pswitch_1c7
    .end packed-switch

    :sswitch_data_2ac
    .sparse-switch
        -0x752c931a -> :sswitch_1b2
        -0x56b189ff -> :sswitch_1a2
        -0x3f9c6acd -> :sswitch_18c
        -0x37ea4e63 -> :sswitch_155
        -0x29a3becf -> :sswitch_13f
        -0x12d00dc6 -> :sswitch_12d
        0x2e7b3f -> :sswitch_11b
        0x337a8b -> :sswitch_109
        0x348ce1 -> :sswitch_f3
        0x3660b7 -> :sswitch_dd
        0x38883d -> :sswitch_bb
        0x585e100 -> :sswitch_a9
        0x5db0983 -> :sswitch_91
        0x66a8a65 -> :sswitch_79
        0x6942258 -> :sswitch_5f
        0xeaa538c -> :sswitch_4d
        0x42d69417 -> :sswitch_43
        0x5ba8abfc -> :sswitch_31
        0x60fc55d8 -> :sswitch_1f
    .end sparse-switch
.end method
