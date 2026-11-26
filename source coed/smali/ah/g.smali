###### Class ah.g (ah.g)
.class public final synthetic Lah/g;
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

    iput p1, p0, Lah/g;->a:I

    iput-object p2, p0, Lah/g;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/g;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lvg/a1$d;Landroid/util/JsonReader;Lvg/a1;)V
    .registers 4

    const/4 p3, 0x7

    iput p3, p0, Lah/g;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/g;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/g;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lah/g;->a:I

    const/16 v1, 0x3a

    const-string v2, "title"

    const/4 v3, 0x1

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x0

    iget-object v7, p0, Lah/g;->c:Ljava/lang/Object;

    iget-object v8, p0, Lah/g;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_31e

    check-cast v8, Lvg/a1$d;

    check-cast v7, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v3, 0xa

    sparse-switch v0, :sswitch_data_330

    goto/16 :goto_188

    :sswitch_23
    const-string v0, "category_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    goto/16 :goto_188

    :cond_2d
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->k:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_35
    const-string v0, "youtube_trailer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3f

    goto/16 :goto_188

    :cond_3f
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->n:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_4b
    const-string v0, "director"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_55

    goto/16 :goto_188

    :cond_55
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->f:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_5d
    const-string v0, "releaseDate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_67

    goto/16 :goto_188

    :cond_67
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->h:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_6f
    invoke-virtual {p1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_77

    goto/16 :goto_188

    :cond_77
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_83

    iget-object p1, v8, Lvg/a1$d;->a:Ljava/lang/String;

    :cond_83
    iput-object p1, v8, Lvg/a1$d;->a:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_87
    const-string v0, "genre"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_91

    goto/16 :goto_188

    :cond_91
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->g:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_99
    const-string v0, "cover"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a3

    goto/16 :goto_188

    :cond_a3
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->c:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_ab
    const-string v0, "year"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b5

    goto/16 :goto_188

    :cond_b5
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_192

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    if-lez p1, :cond_192

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->i:Ljava/lang/Integer;

    goto/16 :goto_192

    :sswitch_cd
    const-string v0, "tmdb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d7

    goto/16 :goto_188

    :cond_d7
    invoke-static {v7, v6, v6}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->o:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_e3
    const-string v0, "plot"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ed

    goto/16 :goto_188

    :cond_ed
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->d:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_f5
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ff

    goto/16 :goto_188

    :cond_ff
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->a:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_107
    const-string v0, "cast"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_111

    goto/16 :goto_188

    :cond_111
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->e:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_119
    const-string v0, "last_modified"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_123

    goto/16 :goto_188

    :cond_123
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->j:Ljava/lang/String;

    goto/16 :goto_192

    :sswitch_12b
    const-string v0, "series_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_134

    goto :goto_188

    :cond_134
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v8, Lvg/a1$d;->b:I

    goto :goto_192

    :sswitch_13b
    const-string v0, "backdrop_path"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_144

    goto :goto_188

    :cond_144
    invoke-static {v7}, Lvg/a1;->b(Landroid/util/JsonReader;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->m:Ljava/util/ArrayList;

    goto :goto_192

    :sswitch_14b
    const-string v0, "rating"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_154

    goto :goto_188

    :cond_154
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_192

    invoke-virtual {p1, v5}, Ljava/lang/String;->charAt(I)C

    move-result v0

    const/16 v2, 0x30

    if-gt v2, v0, :cond_16f

    if-ge v0, v1, :cond_16f

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    if-ge v0, v3, :cond_16f

    move-object v6, p1

    :cond_16f
    if-eqz v6, :cond_192

    const/16 p1, 0x2c

    const/16 v0, 0x2e

    invoke-virtual {v6, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/k;->l(Ljava/lang/String;)Ljava/lang/Double;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->l:Ljava/lang/Double;

    goto :goto_192

    :sswitch_180
    const-string v0, "release_date"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18c

    :goto_188
    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_192

    :cond_18c
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Lvg/a1$d;->h:Ljava/lang/String;

    :cond_192
    :goto_192
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_195
    check-cast v8, Landroid/util/JsonReader;

    check-cast v7, Lwg/d;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x3dcf00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x3dd400000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1be

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lah/u2;

    const/4 v0, 0x2

    invoke-direct {p1, v0, v8, v7}, Lah/u2;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v8, p1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_1c1

    :cond_1be
    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    :goto_1c1
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1c4
    check-cast v8, Lvg/g0;

    check-cast v7, Ljava/lang/String;

    check-cast p1, Ljh/j;

    const-wide v9, 0x3dff00000000L

    invoke-static {v9, v10, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v0, p1, Ljh/j;->q:I

    if-eqz v0, :cond_1de

    sget-object v0, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_213

    :cond_1de
    iget-object v0, p1, Ljh/j;->l:Ljava/lang/String;

    if-nez v0, :cond_1ea

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_213

    :cond_1ea
    new-array v2, v3, [C

    aput-char v1, v2, v5

    const/4 v1, 0x6

    invoke-static {v0, v2, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    const-wide v1, 0x3e0300000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v8, v0, v1, v7}, Lvg/g0;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-nez v0, :cond_209

    goto :goto_20a

    :cond_209
    const/4 v3, 0x0

    :goto_20a
    invoke-static {v3}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    new-instance v1, Lcc/j;

    invoke-direct {v1, p1, v0}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_213
    return-object v1

    :pswitch_214
    check-cast v8, Ljava/lang/String;

    check-cast v7, Ljava/lang/String;

    check-cast p1, Lah/d1$a;

    const-wide v0, 0x78be00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1, v8, v7}, Lah/d1$a;->l(Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_228
    check-cast v8, Ljh/g$c;

    check-cast v7, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_243

    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Ljh/g$c;->a:Ljava/lang/String;

    goto :goto_246

    :cond_243
    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    :goto_246
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_249
    check-cast v8, Lcg/z;

    check-cast v7, Landroid/util/JsonWriter;

    check-cast p1, Ljava/lang/String;

    const-string v0, "PS"

    :try_start_251
    invoke-static {v8, p1}, Lcg/k;->d(Lcg/z;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1
    :try_end_255
    .catch Ljava/lang/Exception; {:try_start_251 .. :try_end_255} :catch_25c

    iget-object v2, v8, Lcg/z;->a:Ljava/lang/String;

    if-nez v1, :cond_25e

    :try_start_259
    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_287

    :catch_25c
    move-exception p1

    goto :goto_282

    :cond_25e
    const-string v3, "<none>"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_267

    goto :goto_27b

    :cond_267
    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "/"

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_27b
    invoke-virtual {v7, v2}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    invoke-virtual {v7, v1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;
    :try_end_281
    .catch Ljava/lang/Exception; {:try_start_259 .. :try_end_281} :catch_25c

    goto :goto_285

    :goto_282
    invoke-static {p1, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_285
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_287
    return-object p1

    :pswitch_288
    check-cast v8, Lpc/l;

    check-cast v7, Lag/y;

    :try_start_28c
    invoke-interface {v8, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_29a

    invoke-virtual {v7, p1}, Lag/y;->add(Ljava/lang/Object;)Z
    :try_end_295
    .catch Ljava/lang/InterruptedException; {:try_start_28c .. :try_end_295} :catch_29a
    .catch Ljava/lang/Exception; {:try_start_28c .. :try_end_295} :catch_296

    goto :goto_29a

    :catch_296
    move-exception p1

    invoke-static {p1, v6}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_29a
    :cond_29a
    :goto_29a
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_29d
    check-cast v8, Ljava/util/HashMap;

    check-cast v7, Ljava/util/TreeSet;

    check-cast p1, Lfg/c;

    iget v0, p1, Lfg/c;->k:I

    if-lez v0, :cond_319

    iget-object v0, p1, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_2b0

    goto :goto_2b8

    :cond_2b0
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    :goto_2b8
    invoke-virtual {v8, v0}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Set;

    if-eqz v0, :cond_319

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2cb

    goto :goto_302

    :cond_2cb
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-nez v1, :cond_2d6

    goto :goto_302

    :cond_2d6
    move-object v1, v6

    check-cast v1, Lcg/v$a;

    iget-object v1, v1, Lcg/v$a;->f:Lfg/c;

    iget v2, v1, Lfg/c;->j:I

    iget v4, p1, Lfg/c;->j:I

    if-ne v2, v4, :cond_2e4

    iget v1, v1, Lfg/c;->k:I

    goto :goto_2e5

    :cond_2e4
    const/4 v1, 0x0

    :cond_2e5
    :goto_2e5
    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v4, v2

    check-cast v4, Lcg/v$a;

    iget-object v4, v4, Lcg/v$a;->f:Lfg/c;

    iget v8, v4, Lfg/c;->j:I

    iget v9, p1, Lfg/c;->j:I

    if-ne v8, v9, :cond_2f7

    iget v4, v4, Lfg/c;->k:I

    goto :goto_2f8

    :cond_2f7
    const/4 v4, 0x0

    :goto_2f8
    if-ge v1, v4, :cond_2fc

    move-object v6, v2

    move v1, v4

    :cond_2fc
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-nez v2, :cond_2e5

    :goto_302
    check-cast v6, Lcg/v$a;

    if-eqz v6, :cond_30c

    iget-object v0, v6, Lcg/v$a;->f:Lfg/c;

    if-eqz v0, :cond_30c

    iget v5, v0, Lfg/c;->k:I

    :cond_30c
    iget v0, p1, Lfg/c;->k:I

    add-int/2addr v5, v3

    if-ne v0, v5, :cond_319

    new-instance v0, Lng/h;

    invoke-direct {v0, p1}, Lng/h;-><init>(Lfg/c;)V

    invoke-virtual {v7, v0}, Ljava/util/TreeSet;->add(Ljava/lang/Object;)Z

    :cond_319
    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_data_31e
    .packed-switch 0x0
        :pswitch_29d
        :pswitch_288
        :pswitch_249
        :pswitch_228
        :pswitch_214
        :pswitch_1c4
        :pswitch_195
    .end packed-switch

    :sswitch_data_330
    .sparse-switch
        -0x752c931a -> :sswitch_180
        -0x37ea4e63 -> :sswitch_14b
        -0x37018592 -> :sswitch_13b
        -0x21f3341d -> :sswitch_12b
        -0x1b0d5ae -> :sswitch_119
        0x2e7b3f -> :sswitch_107
        0x337a8b -> :sswitch_f5
        0x348ce1 -> :sswitch_e3
        0x3660b7 -> :sswitch_cd
        0x38883d -> :sswitch_ab
        0x5a753b7 -> :sswitch_99
        0x5db0983 -> :sswitch_87
        0x6942258 -> :sswitch_6f
        0xcb03055 -> :sswitch_5d
        0xeaa538c -> :sswitch_4b
        0x42d69417 -> :sswitch_35
        0x5ba8abfc -> :sswitch_23
    .end sparse-switch
.end method
