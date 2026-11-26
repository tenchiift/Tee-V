###### Class fh.f (fh.f)
.class public final synthetic Lfh/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Landroid/util/JsonReader;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lfh/f;->a:I

    iput-object p1, p0, Lfh/f;->d:Ljava/lang/Object;

    iput-object p2, p0, Lfh/f;->b:Ljava/lang/Object;

    iput-object p3, p0, Lfh/f;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lfh/f;->a:I

    iput-object p1, p0, Lfh/f;->b:Ljava/lang/Object;

    iput-object p2, p0, Lfh/f;->d:Ljava/lang/Object;

    iput-object p3, p0, Lfh/f;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lfh/f;->a:I

    const/4 v1, 0x6

    const/16 v2, 0x2c

    const-string v3, "base64"

    const/4 v4, 0x0

    const/4 v5, 0x1

    iget-object v6, p0, Lfh/f;->c:Ljava/lang/Object;

    iget-object v7, p0, Lfh/f;->d:Ljava/lang/Object;

    iget-object v8, p0, Lfh/f;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_36e

    check-cast v8, Lwh/k0;

    check-cast v7, Ljava/lang/String;

    check-cast v6, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x5b000000000L

    sget-object v2, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v8, v7, v6, p1, v5}, Lwh/k0;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2a
    check-cast v8, Lvg/m0;

    check-cast v7, Ljava/util/List;

    check-cast v6, Ljava/util/ArrayList;

    check-cast p1, Lorg/json/JSONArray;

    const-wide v0, 0x463300000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v0

    const/4 v1, 0x0

    :goto_41
    if-ge v1, v0, :cond_72

    invoke-virtual {p1, v1}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    new-instance v5, Ljava/util/HashMap;

    invoke-direct {v5}, Ljava/util/HashMap;-><init>()V

    invoke-virtual {v3}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object v9

    const-wide v10, 0x463700000000L

    invoke-static {v10, v11, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :goto_58
    invoke-interface {v9}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_6c

    invoke-interface {v9}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/String;

    invoke-virtual {v3, v10}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v5, v10, v11}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    :cond_6c
    invoke-virtual {v8, v5, v7, v6, v4}, Lvg/m0;->N(Ljava/util/Map;Ljava/util/List;Ljava/util/ArrayList;Z)V

    add-int/lit8 v1, v1, 0x1

    goto :goto_41

    :cond_72
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_75
    check-cast v8, Lmg/h;

    check-cast v7, Landroid/app/Activity;

    check-cast v6, Lmg/n;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_87

    invoke-virtual {v8, v7, v6}, Lmg/h;->b(Landroid/app/Activity;Lmg/n;)V

    goto :goto_a2

    :cond_87
    iput-object p1, v6, Lmg/n;->e:Ljava/lang/String;

    new-instance p1, Lsh/x;

    const/16 v0, 0xa

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    invoke-direct {p1, v7, v0, v1}, Lsh/x;-><init>(Landroid/app/Activity;J)V

    sget-object v0, Lah/e2;->a:Lah/e2;

    new-instance v1, Lmg/d;

    invoke-direct {v1, v6, p1, v7, v8}, Lmg/d;-><init>(Lmg/n;Lsh/x;Landroid/app/Activity;Lmg/h;)V

    invoke-static {v0, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    :goto_a2
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a5
    check-cast v8, Lmg/h;

    check-cast v7, Landroid/app/Activity;

    check-cast v6, Lsh/x;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v8, v7, p1, v6}, Lmg/h;->d(Landroid/app/Activity;Ljava/lang/String;Lsh/x;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_b3
    check-cast v7, Ljh/a0;

    check-cast v8, Landroid/util/JsonReader;

    check-cast v6, Ljh/a0$c;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v8}, Ljh/a0;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_c5

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_236

    :cond_c5
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_37e

    goto/16 :goto_21a

    :sswitch_ce
    const-string v0, "seasons"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d8

    goto/16 :goto_21a

    :cond_d8
    new-instance p1, Lkotlin/jvm/internal/y;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Ljh/z;

    invoke-direct {v0, v8, p1, v7, v4}, Ljh/z;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v8, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->i:Ljava/lang/Object;

    goto/16 :goto_234

    :sswitch_ec
    const-string v0, "drmdata"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f6

    goto/16 :goto_21a

    :cond_f6
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->m:Ljava/lang/String;

    goto/16 :goto_234

    :sswitch_106
    const-string v0, "headers"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_110

    goto/16 :goto_21a

    :cond_110
    sget-object v0, Lfh/g;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lfh/g$a;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/util/HashMap;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->n:Ljava/util/HashMap;

    goto/16 :goto_234

    :sswitch_11c
    const-string v0, "video"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_126

    goto/16 :goto_21a

    :cond_126
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->f:Ljava/lang/String;

    goto/16 :goto_234

    :sswitch_13a
    const-string v0, "category"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_144

    goto/16 :goto_21a

    :cond_144
    invoke-virtual {v8}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object p1

    if-nez p1, :cond_14c

    const/4 p1, -0x1

    goto :goto_154

    :cond_14c
    sget-object v0, Ljh/a0$e;->a:[I

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v0, p1

    :goto_154
    if-ne p1, v5, :cond_162

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lch/n;

    invoke-direct {p1, v7, v8, v6, v5}, Lch/n;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v8, p1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto/16 :goto_234

    :cond_162
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->b:Ljava/lang/String;

    goto/16 :goto_234

    :sswitch_172
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17c

    goto/16 :goto_21a

    :cond_17c
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->a:Ljava/lang/String;

    goto/16 :goto_234

    :sswitch_188
    const-string v0, "info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_192

    goto/16 :goto_21a

    :cond_192
    new-instance p1, Ljh/a0$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lah/u4;

    const/4 v1, 0x2

    invoke-direct {v0, v7, v8, p1, v1}, Lah/u4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v8, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iput-object p1, v6, Ljh/a0$c;->e:Ljh/a0$b;

    goto/16 :goto_234

    :sswitch_1a4
    const-string v0, "drm"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ae

    goto/16 :goto_21a

    :cond_1ae
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->k:Ljava/lang/String;

    goto/16 :goto_234

    :sswitch_1be
    const-string v0, "source_format"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c7

    goto :goto_21a

    :cond_1c7
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lqg/c$a;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->h:Ljava/lang/String;

    goto :goto_234

    :sswitch_1d6
    const-string v0, "tv_show"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1df

    goto :goto_21a

    :cond_1df
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v8}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    iput-boolean p1, v6, Ljh/a0$c;->j:Z

    goto :goto_234

    :sswitch_1e8
    const-string v0, "runtime_attr_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f1

    goto :goto_21a

    :cond_1f1
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->g:Ljava/lang/String;

    goto :goto_234

    :sswitch_1fc
    const-string v0, "drmkey"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_205

    goto :goto_21a

    :cond_205
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v7, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v8, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$c;->l:Ljava/lang/String;

    goto :goto_234

    :sswitch_214
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_220

    :goto_21a
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_234

    :cond_220
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    new-array v0, v5, [C

    aput-char v2, v0, v4

    invoke-static {p1, v0, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, v7, Ljh/a0;->k:Ljava/util/Set;

    :goto_234
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_236
    return-object p1

    :pswitch_237
    check-cast v7, Lgh/d;

    check-cast v8, Landroid/util/JsonReader;

    check-cast v6, Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v8}, Lgh/d;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_249

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_353

    :cond_249
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_3b4

    goto/16 :goto_33e

    :sswitch_252
    const-string v0, "billed_till"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_25c

    goto/16 :goto_33e

    :cond_25c
    sget-object p1, Lfh/g$c;->o:Lfh/g$c;

    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_351

    :sswitch_26b
    const-string v0, "refresh_minutes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_275

    goto/16 :goto_33e

    :cond_275
    sget-object p1, Lfh/g$c;->l:Lfh/g$c;

    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    mul-int/lit8 v0, v0, 0x3c

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_351

    :sswitch_286
    const-string v0, "vod_library"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_290

    goto/16 :goto_33e

    :cond_290
    sget-object v0, Lfh/g$c;->q:Lfh/g$c;

    sget-object v1, Lag/k;->a:Lcc/n;

    const-string v1, ","

    iget-object v2, v7, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v8, v1, p1, v2}, Lag/k;->c(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_351

    :sswitch_2a1
    const-string v0, "epg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2ab

    goto/16 :goto_33e

    :cond_2ab
    sget-object v0, Lfh/g$c;->e:Lfh/g$c;

    sget-object v1, Lag/k;->a:Lcc/n;

    const-string v1, ";"

    iget-object v2, v7, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v8, v1, p1, v2}, Lag/k;->c(Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_351

    :sswitch_2bc
    const-string v0, "refresh_at"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2c6

    goto/16 :goto_33e

    :cond_2c6
    sget-object v0, Lfh/g$c;->m:Lfh/g$c;

    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v7, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v8, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_351

    :sswitch_2d5
    const-string v0, "max_connections"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2de

    goto :goto_33e

    :cond_2de
    sget-object p1, Lfh/g$c;->n:Lfh/g$c;

    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_351

    :sswitch_2ec
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2f3

    goto :goto_33e

    :cond_2f3
    invoke-virtual {v8}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    new-array v0, v5, [C

    aput-char v2, v0, v4

    invoke-static {p1, v0, v1}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Ldc/s;->A0(Ljava/lang/Iterable;)Ljava/util/Set;

    move-result-object p1

    iput-object p1, v7, Lgh/d;->b:Ljava/util/Set;

    goto :goto_351

    :sswitch_308
    const-string v0, "archive_type"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_311

    goto :goto_33e

    :cond_311
    sget-object v0, Lfh/g$c;->h:Lfh/g$c;

    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v7, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v8, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_351

    :sswitch_31f
    const-string v0, "archive_days"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_328

    goto :goto_33e

    :cond_328
    sget-object p1, Lfh/g$c;->j:Lfh/g$c;

    invoke-virtual {v8}, Landroid/util/JsonReader;->nextInt()I

    move-result v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_351

    :sswitch_336
    const-string v0, "user_message"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_344

    :goto_33e
    invoke-virtual {v8}, Landroid/util/JsonReader;->skipValue()V

    sget-object p1, Lag/g0;->c:Lcc/n;

    goto :goto_351

    :cond_344
    sget-object v0, Lfh/g$c;->p:Lfh/g$c;

    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v7, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v8, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v6, v0, p1}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_351
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_353
    return-object p1

    :pswitch_354
    check-cast v8, Landroid/util/JsonReader;

    check-cast v7, Ljava/util/Set;

    check-cast v6, Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {v8, p1, v7}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_36b

    invoke-virtual {v6, p1, v0}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_36b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_36e
    .packed-switch 0x0
        :pswitch_354
        :pswitch_237
        :pswitch_b3
        :pswitch_a5
        :pswitch_75
        :pswitch_2a
    .end packed-switch

    :sswitch_data_37e
    .sparse-switch
        -0x533862b1 -> :sswitch_214
        -0x4ee1bfa0 -> :sswitch_1fc
        -0x4671dd58 -> :sswitch_1e8
        -0x38e0b966 -> :sswitch_1d6
        -0x7c5b765 -> :sswitch_1be
        0x1859f -> :sswitch_1a4
        0x3164ae -> :sswitch_188
        0x337a8b -> :sswitch_172
        0x302bcfe -> :sswitch_13a
        0x6b0147b -> :sswitch_11c
        0x2f676f86 -> :sswitch_106
        0x72a68dc9 -> :sswitch_ec
        0x7552f1f0 -> :sswitch_ce
    .end sparse-switch

    :sswitch_data_3b4
    .sparse-switch
        -0x6c25686d -> :sswitch_336
        -0x64670e4c -> :sswitch_31f
        -0x645f6f69 -> :sswitch_308
        -0x533862b1 -> :sswitch_2ec
        -0x19679506 -> :sswitch_2d5
        -0x132ed3e9 -> :sswitch_2bc
        0x1891c -> :sswitch_2a1
        0xe759947 -> :sswitch_286
        0x18944b7b -> :sswitch_26b
        0x2074a06e -> :sswitch_252
    .end sparse-switch
.end method
