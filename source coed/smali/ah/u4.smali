###### Class ah.u4 (ah.u4)
.class public final synthetic Lah/u4;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lah/u4;->a:I

    iput-object p1, p0, Lah/u4;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/u4;->c:Ljava/lang/Object;

    iput-object p3, p0, Lah/u4;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lah/u4;->a:I

    const-string v1, "adult"

    const/4 v2, 0x1

    const-wide/16 v3, 0x3e8

    const-string v5, "added"

    iget-object v6, p0, Lah/u4;->d:Ljava/lang/Object;

    iget-object v7, p0, Lah/u4;->c:Ljava/lang/Object;

    iget-object v8, p0, Lah/u4;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_418

    check-cast v8, Log/a0$a;

    check-cast v7, Landroid/util/JsonReader;

    check-cast v6, Lkotlin/jvm/internal/z;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_422

    goto/16 :goto_110

    :sswitch_23
    const-string v0, "token"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2d

    goto/16 :goto_110

    :cond_2d
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->h:Ljava/lang/String;

    goto/16 :goto_11e

    :sswitch_35
    const-string v0, "login"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3f

    goto/16 :goto_110

    :cond_3f
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->f:Ljava/lang/String;

    goto/16 :goto_11e

    :sswitch_47
    const-string v0, "attrs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_51

    goto/16 :goto_110

    :cond_51
    sget-object p1, Lag/k;->a:Lcc/n;

    :try_start_53
    invoke-virtual {v7}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object p1
    :try_end_57
    .catch Ljava/io/EOFException; {:try_start_53 .. :try_end_57} :catch_8c

    sget-object v0, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    if-eq p1, v0, :cond_62

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_11e

    :cond_62
    invoke-virtual {v7}, Landroid/util/JsonReader;->beginObject()V

    :goto_65
    invoke-virtual {v7}, Landroid/util/JsonReader;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_87

    invoke-virtual {v7}, Landroid/util/JsonReader;->nextName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v7}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    sget-object v1, Landroid/util/JsonToken;->NULL:Landroid/util/JsonToken;

    if-ne v0, v1, :cond_7b

    invoke-virtual {v7}, Landroid/util/JsonReader;->nextNull()V

    goto :goto_65

    :cond_7b
    iget-object v0, v8, Log/a0$a;->m:Lag/z;

    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, p1, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_65

    :cond_87
    invoke-virtual {v7}, Landroid/util/JsonReader;->endObject()V

    goto/16 :goto_11e

    :catch_8c
    sget-object p1, Lag/g0;->c:Lcc/n;

    goto/16 :goto_11e

    :sswitch_90
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_98

    goto/16 :goto_110

    :cond_98
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    const v0, 0x5d27882a

    add-int/2addr p1, v0

    int-to-long v0, p1

    mul-long v0, v0, v3

    iput-wide v0, v6, Lkotlin/jvm/internal/z;->a:J

    goto/16 :goto_11e

    :sswitch_a7
    const-string v0, "type"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b0

    goto :goto_110

    :cond_b0
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->c:Ljava/lang/String;

    goto/16 :goto_11e

    :sswitch_b8
    const-string v0, "pass"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c1

    goto :goto_110

    :cond_c1
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->g:Ljava/lang/String;

    goto :goto_11e

    :sswitch_c8
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d1

    goto :goto_110

    :cond_d1
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->d:Ljava/lang/String;

    goto :goto_11e

    :sswitch_d8
    const-string v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_e1

    goto :goto_110

    :cond_e1
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->e:Ljava/lang/String;

    goto :goto_11e

    :sswitch_e8
    const-string v0, "id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_f1

    goto :goto_110

    :cond_f1
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v8, Log/a0$a;->a:I

    goto :goto_11e

    :sswitch_f8
    const-string v0, "server"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_101

    goto :goto_110

    :cond_101
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v8, Log/a0$a;->i:Ljava/lang/String;

    goto :goto_11e

    :sswitch_108
    const-string v0, "active"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_116

    :goto_110
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_11e

    :cond_116
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v7}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    iput-boolean p1, v8, Log/a0$a;->k:Z

    :goto_11e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_121
    check-cast v8, Ljh/a0;

    check-cast v7, Landroid/util/JsonReader;

    check-cast v6, Ljh/a0$b;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v7}, Ljh/a0;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_133

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto/16 :goto_2e8

    :cond_133
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v3, 0x0

    sparse-switch v0, :sswitch_data_450

    goto/16 :goto_2d6

    :sswitch_13d
    const-string v0, "backdrop"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_147

    goto/16 :goto_2d6

    :cond_147
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->n:Ljava/lang/String;

    goto/16 :goto_2e6

    :sswitch_157
    const-string v0, "country"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_161

    goto/16 :goto_2d6

    :cond_161
    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Ljh/w;

    invoke-direct {v0, v7, p1, v8, v3}, Ljh/w;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v7, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->f:Ljava/lang/Object;

    goto/16 :goto_2e6

    :sswitch_170
    const-string v0, "director"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_17a

    goto/16 :goto_2d6

    :cond_17a
    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Ljh/v;

    invoke-direct {v0, v7, p1, v8, v3}, Ljh/v;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v7, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->e:Ljava/lang/Object;

    goto/16 :goto_2e6

    :sswitch_189
    const-string v0, "genre"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_193

    goto/16 :goto_2d6

    :cond_193
    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lah/x2;

    invoke-direct {v0, v7, p1, v8, v2}, Lah/x2;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v7, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->i:Ljava/lang/Object;

    goto/16 :goto_2e6

    :sswitch_1a2
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1aa

    goto/16 :goto_2d6

    :cond_1aa
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v7}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->l:Ljava/lang/Boolean;

    goto/16 :goto_2e6

    :sswitch_1b8
    invoke-virtual {p1, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1c0

    goto/16 :goto_2d6

    :cond_1c0
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->j:Ljava/lang/Integer;

    goto/16 :goto_2e6

    :sswitch_1cc
    const-string v0, "year"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d6

    goto/16 :goto_2d6

    :cond_1d6
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->h:Ljava/lang/Integer;

    goto/16 :goto_2e6

    :sswitch_1e2
    const-string v0, "tmdb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ec

    goto/16 :goto_2d6

    :cond_1ec
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->p:Ljava/lang/String;

    goto/16 :goto_2e6

    :sswitch_1fc
    const-string v0, "plot"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_206

    goto/16 :goto_2d6

    :cond_206
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->c:Ljava/lang/String;

    goto/16 :goto_2e6

    :sswitch_21a
    const-string v0, "imdb"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_224

    goto/16 :goto_2d6

    :cond_224
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->q:Ljava/lang/String;

    goto/16 :goto_2e6

    :sswitch_234
    const-string v0, "cast"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_23e

    goto/16 :goto_2d6

    :cond_23e
    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lcg/d;

    invoke-direct {v0, v7, p1, v8}, Lcg/d;-><init>(Landroid/util/JsonReader;Ljava/lang/String;Ljh/a0;)V

    invoke-static {v7, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->d:Ljava/lang/Object;

    goto/16 :goto_2e6

    :sswitch_24d
    const-string v0, "ttl"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_257

    goto/16 :goto_2d6

    :cond_257
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->m:Ljava/lang/Integer;

    goto/16 :goto_2e6

    :sswitch_263
    const-string v0, "bg"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_26c

    goto :goto_2d6

    :cond_26c
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->b:Ljava/lang/String;

    goto :goto_2e6

    :sswitch_27f
    const-string v0, "rating"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_288

    goto :goto_2d6

    :cond_288
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->g:Ljava/lang/String;

    goto :goto_2e6

    :sswitch_29b
    const-string v0, "poster"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2d6

    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->a:Ljava/lang/String;

    goto :goto_2e6

    :sswitch_2b6
    const-string v0, "trailer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2bf

    goto :goto_2d6

    :cond_2bf
    sget-object v0, Lag/k;->a:Lcc/n;

    iget-object v0, v8, Ljh/a0;->k:Ljava/util/Set;

    invoke-static {v7, p1, v0}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->o:Ljava/lang/String;

    goto :goto_2e6

    :sswitch_2ce
    const-string v0, "duration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2dc

    :cond_2d6
    :goto_2d6
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v7}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_2e6

    :cond_2dc
    invoke-virtual {v7}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Ljh/a0$b;->k:Ljava/lang/Integer;

    :goto_2e6
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_2e8
    return-object p1

    :pswitch_2e9
    move-object v3, v8

    check-cast v3, Lgh/d;

    move-object v4, v7

    check-cast v4, Landroid/util/JsonReader;

    move-object v0, v6

    check-cast v0, Ljava/util/ArrayList;

    move-object v6, p1

    check-cast v6, Ljava/lang/String;

    new-instance v5, Lkotlin/jvm/internal/a0;

    invoke-direct {v5}, Lkotlin/jvm/internal/a0;-><init>()V

    move-object v9, v6

    new-instance v6, Lkotlin/jvm/internal/a0;

    invoke-direct {v6}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v7, Lkotlin/jvm/internal/a0;

    invoke-direct {v7}, Lkotlin/jvm/internal/a0;-><init>()V

    new-instance v8, Lkotlin/jvm/internal/w;

    invoke-direct {v8}, Lkotlin/jvm/internal/w;-><init>()V

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v2, Lgh/c;

    invoke-direct/range {v2 .. v9}, Lgh/c;-><init>(Lgh/d;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/w;Ljava/lang/String;)V

    invoke-static {v4, v2}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object p1, v5, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    const/4 v2, 0x0

    if-nez p1, :cond_31b

    goto/16 :goto_3ce

    :cond_31b
    new-instance v5, Lgh/e;

    check-cast p1, Ljava/lang/String;

    iget-object v3, v6, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Ljava/lang/String;

    iget-boolean v4, v8, Lkotlin/jvm/internal/w;->a:Z

    sget-object v6, Lng/d;->f:Lng/d$a;

    iget-object v7, v7, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v7, Ljava/lang/String;

    invoke-virtual {v6}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    if-nez v7, :cond_337

    :goto_330
    move-object v7, p1

    move-object v10, v2

    move-object v8, v3

    move-object v6, v9

    move v9, v4

    goto/16 :goto_3ca

    :cond_337
    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_33e

    goto :goto_346

    :cond_33e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v7, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    :goto_346
    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v6

    sparse-switch v6, :sswitch_data_496

    goto/16 :goto_3c4

    :sswitch_34f
    const-string v1, "sport"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_359

    goto/16 :goto_3c4

    :cond_359
    sget-object v2, Lng/d;->l:Lng/d;

    goto :goto_330

    :sswitch_35c
    const-string v1, "radio"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_366

    goto/16 :goto_3c4

    :cond_366
    sget-object v2, Lng/d;->r:Lng/d;

    goto :goto_330

    :sswitch_369
    const-string v1, "music"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_372

    goto :goto_3c4

    :cond_372
    sget-object v2, Lng/d;->n:Lng/d;

    goto :goto_330

    :sswitch_375
    const-string v1, "movie"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_37e

    goto :goto_3c4

    :cond_37e
    sget-object v2, Lng/d;->k:Lng/d;

    goto :goto_330

    :sswitch_381
    const-string v1, "child"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_38a

    goto :goto_3c4

    :cond_38a
    sget-object v2, Lng/d;->m:Lng/d;

    goto :goto_330

    :sswitch_38d
    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_394

    goto :goto_3c4

    :cond_394
    sget-object v2, Lng/d;->p:Lng/d;

    goto :goto_330

    :sswitch_397
    const-string v1, "news"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3a0

    goto :goto_3c4

    :cond_3a0
    sget-object v2, Lng/d;->o:Lng/d;

    goto :goto_330

    :sswitch_3a3
    const-string v1, "game"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3ac

    goto :goto_3c4

    :cond_3ac
    sget-object v2, Lng/d;->q:Lng/d;

    goto :goto_330

    :sswitch_3af
    const-string v1, "edu"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3b8

    goto :goto_3c4

    :cond_3b8
    sget-object v2, Lng/d;->j:Lng/d;

    goto/16 :goto_330

    :sswitch_3bc
    const-string v1, "foreign"

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_3c6

    :goto_3c4
    goto/16 :goto_330

    :cond_3c6
    sget-object v2, Lng/d;->i:Lng/d;

    goto/16 :goto_330

    :goto_3ca
    invoke-direct/range {v5 .. v10}, Lgh/e;-><init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLng/d;)V

    move-object v2, v5

    :goto_3ce
    if-nez v2, :cond_3d3

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_3d8

    :cond_3d3
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_3d8
    return-object p1

    :pswitch_3d9
    check-cast v8, Ljh/a;

    check-cast v7, Lkotlin/jvm/internal/y;

    check-cast v6, Lah/d5;

    check-cast p1, Ljh/j;

    invoke-virtual {v8}, Ljh/a;->c()I

    move-result v0

    iput v0, p1, Ljh/j;->f:I

    invoke-virtual {v8}, Ljh/a;->a()I

    move-result v0

    iput v0, p1, Ljh/j;->e:I

    iget v0, v7, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr v0, v2

    iput v0, v7, Lkotlin/jvm/internal/y;->a:I

    iget-boolean v0, v6, Lah/d5;->f:Z

    if-nez v0, :cond_415

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget p1, p1, Lfg/c;->r:I

    if-lez p1, :cond_415

    sget-object v0, Lag/g0;->c:Lcc/n;

    int-to-long v0, p1

    mul-long v0, v0, v3

    const/16 p1, 0xe

    invoke-static {p1, v0, v1}, Landroidx/appcompat/app/q;->b(IJ)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v7, Lag/g0;->a:J

    add-long/2addr v3, v7

    cmp-long p1, v0, v3

    if-gez p1, :cond_413

    goto :goto_415

    :cond_413
    iput-boolean v2, v6, Lah/d5;->f:Z

    :cond_415
    :goto_415
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_418
    .packed-switch 0x0
        :pswitch_3d9
        :pswitch_2e9
        :pswitch_121
    .end packed-switch

    :sswitch_data_422
    .sparse-switch
        -0x54d080fa -> :sswitch_108
        -0x35fdd0bd -> :sswitch_f8
        0xd1b -> :sswitch_e8
        0x1c56f -> :sswitch_d8
        0x337a8b -> :sswitch_c8
        0x346411 -> :sswitch_b8
        0x368f3a -> :sswitch_a7
        0x585e100 -> :sswitch_90
        0x58d64a2 -> :sswitch_47
        0x625ef69 -> :sswitch_35
        0x696b9f9 -> :sswitch_23
    .end sparse-switch

    :sswitch_data_450
    .sparse-switch
        -0x76bbb26c -> :sswitch_2ce
        -0x3f9c6acd -> :sswitch_2b6
        -0x3a8f02b3 -> :sswitch_29b
        -0x37ea4e63 -> :sswitch_27f
        0xc45 -> :sswitch_263
        0x1c1ec -> :sswitch_24d
        0x2e7b3f -> :sswitch_234
        0x3160a2 -> :sswitch_21a
        0x348ce1 -> :sswitch_1fc
        0x3660b7 -> :sswitch_1e2
        0x38883d -> :sswitch_1cc
        0x585e100 -> :sswitch_1b8
        0x58621ba -> :sswitch_1a2
        0x5db0983 -> :sswitch_189
        0xeaa538c -> :sswitch_170
        0x39175796 -> :sswitch_157
        0x7e726856 -> :sswitch_13d
    .end sparse-switch

    :sswitch_data_496
    .sparse-switch
        -0x28647f2c -> :sswitch_3bc
        0x187b6 -> :sswitch_3af
        0x304bf2 -> :sswitch_3a3
        0x338ad3 -> :sswitch_397
        0x58621ba -> :sswitch_38d
        0x5a3f51c -> :sswitch_381
        0x6343f30 -> :sswitch_375
        0x636ee25 -> :sswitch_369
        0x67413fb -> :sswitch_35c
        0x6892774 -> :sswitch_34f
    .end sparse-switch
.end method

###### Class gh.c (gh.c)
.class public final synthetic Lgh/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Lgh/d;

.field public final synthetic b:Landroid/util/JsonReader;

.field public final synthetic c:Lkotlin/jvm/internal/a0;

.field public final synthetic d:Lkotlin/jvm/internal/a0;

.field public final synthetic e:Lkotlin/jvm/internal/a0;

.field public final synthetic f:Lkotlin/jvm/internal/w;


# direct methods
.method public synthetic constructor <init>(Lgh/d;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/w;Ljava/lang/String;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgh/c;->a:Lgh/d;

    iput-object p2, p0, Lgh/c;->b:Landroid/util/JsonReader;

    iput-object p3, p0, Lgh/c;->c:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, Lgh/c;->d:Lkotlin/jvm/internal/a0;

    iput-object p5, p0, Lgh/c;->e:Lkotlin/jvm/internal/a0;

    iput-object p6, p0, Lgh/c;->f:Lkotlin/jvm/internal/w;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Ljava/lang/String;

    iget-object v0, p0, Lgh/c;->b:Landroid/util/JsonReader;

    invoke-static {p1, v0}, Lgh/d;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_d

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_d
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v1

    iget-object v2, p0, Lgh/c;->a:Lgh/d;

    sparse-switch v1, :sswitch_data_74

    goto :goto_5f

    :sswitch_17
    const-string v1, "adult"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_20

    goto :goto_5f

    :cond_20
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v0}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    iget-object v0, p0, Lgh/c;->f:Lkotlin/jvm/internal/w;

    iput-boolean p1, v0, Lkotlin/jvm/internal/w;->a:Z

    goto :goto_71

    :sswitch_2b
    const-string v1, "type"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_34

    goto :goto_5f

    :cond_34
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lgh/c;->e:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_71

    :sswitch_41
    const-string v1, "name"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_4a

    goto :goto_5f

    :cond_4a
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lgh/c;->c:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_71

    :sswitch_57
    const-string v1, "icon"

    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_65

    :goto_5f
    invoke-virtual {v0}, Landroid/util/JsonReader;->skipValue()V

    sget-object p1, Lag/g0;->c:Lcc/n;

    goto :goto_71

    :cond_65
    sget-object v1, Lag/k;->a:Lcc/n;

    iget-object v1, v2, Lgh/d;->b:Ljava/util/Set;

    invoke-static {v0, p1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    iget-object v0, p0, Lgh/c;->d:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :goto_71
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :sswitch_data_74
    .sparse-switch
        0x313c79 -> :sswitch_57
        0x337a8b -> :sswitch_41
        0x368f3a -> :sswitch_2b
        0x58621ba -> :sswitch_17
    .end sparse-switch
.end method
