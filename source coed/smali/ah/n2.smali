###### Class ah.n2 (ah.n2)
.class public final synthetic Lah/n2;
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

    iput p1, p0, Lah/n2;->a:I

    iput-object p2, p0, Lah/n2;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/n2;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lvg/a1$e;Landroid/util/JsonReader;Lvg/a1;Ljava/lang/String;)V
    .registers 5

    const/4 p3, 0x3

    iput p3, p0, Lah/n2;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/n2;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/n2;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lah/n2;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x0

    const/4 v3, 0x1

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    iget-object v5, p0, Lah/n2;->c:Ljava/lang/Object;

    iget-object v6, p0, Lah/n2;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_324

    check-cast v6, Lvh/r0;

    check-cast v5, Ljava/lang/String;

    check-cast p1, Lsh/h$c;

    const-wide v0, 0xa4c00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, v6, Lvh/r0;->b:Log/a0$a;

    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    invoke-virtual {v0, v5}, Lag/z;->d(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-wide v1, 0xa5100000000L

    invoke-static {v1, v2, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    xor-int/2addr v0, v3

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_38
    check-cast v6, Lvg/a1$e;

    check-cast v5, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/16 v3, 0xa

    sparse-switch v0, :sswitch_data_330

    goto/16 :goto_158

    :sswitch_49
    const-string v0, "imdb_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_53

    goto/16 :goto_158

    :cond_53
    invoke-static {v5, v1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->l:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_5f
    const-string v0, "youtube_trailer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_114

    goto/16 :goto_158

    :sswitch_69
    const-string v0, "director"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_73

    goto/16 :goto_158

    :cond_73
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->d:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_7b
    const-string v0, "releasedate"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_85

    goto/16 :goto_158

    :cond_85
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->e:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_8d
    const-string v0, "duration_secs"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_97

    goto/16 :goto_158

    :cond_97
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1b5

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result v0

    if-lez v0, :cond_a8

    move-object v1, p1

    :cond_a8
    if-eqz v1, :cond_1b5

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->i:Ljava/lang/Integer;

    goto/16 :goto_1b5

    :sswitch_b6
    const-string v0, "genre"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_c0

    goto/16 :goto_158

    :cond_c0
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->a:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_c8
    const-string v0, "plot"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_d2

    goto/16 :goto_158

    :cond_d2
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->b:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_da
    const-string v0, "cast"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_140

    goto/16 :goto_158

    :sswitch_e4
    const-string v0, "movie_image"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ee

    goto/16 :goto_158

    :cond_ee
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->f:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_fa
    const-string v0, "backdrop_path"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_103

    goto :goto_158

    :cond_103
    invoke-static {v5}, Lvg/a1;->b(Landroid/util/JsonReader;)Ljava/util/ArrayList;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->g:Ljava/util/ArrayList;

    goto/16 :goto_1b5

    :sswitch_10b
    const-string v0, "trailer"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_114

    goto :goto_158

    :cond_114
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1b5

    iput-object p1, v6, Lvg/a1$e;->h:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_122
    const-string v0, "tmdb_id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_12b

    goto :goto_158

    :cond_12b
    invoke-static {v5, v1, v1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->k:Ljava/lang/String;

    goto/16 :goto_1b5

    :sswitch_137
    const-string v0, "actors"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_140

    goto :goto_158

    :cond_140
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_14b

    move-object v1, p1

    :cond_14b
    if-eqz v1, :cond_1b5

    iput-object v1, v6, Lvg/a1$e;->c:Ljava/lang/String;

    goto :goto_1b5

    :sswitch_150
    const-string v0, "duration"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15c

    :goto_158
    invoke-virtual {v5}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1b5

    :cond_15c
    invoke-virtual {v5}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x3a

    invoke-static {p1, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v4

    if-eqz v4, :cond_169

    move-object v1, p1

    :cond_169
    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_1b5

    invoke-static {v0, p1, p1}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v3, v1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v1

    if-eqz v1, :cond_17e

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_17f

    :cond_17e
    const/4 v1, 0x0

    :goto_17f
    invoke-static {v0, p1, p1}, Lxc/n;->j0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1, p1}, Lxc/n;->e0(CLjava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {v3, v4}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object v4

    if-eqz v4, :cond_192

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    goto :goto_193

    :cond_192
    const/4 v4, 0x0

    :goto_193
    invoke-static {p1, v0}, Lxc/n;->z(Ljava/lang/CharSequence;C)Z

    move-result v5

    if-eqz v5, :cond_1a7

    invoke-static {p1, v0}, Lxc/n;->h0(Ljava/lang/String;C)Ljava/lang/String;

    move-result-object p1

    invoke-static {v3, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_1a7

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    :cond_1a7
    mul-int/lit16 v2, v2, 0xe10

    mul-int/lit8 v4, v4, 0x3c

    add-int/2addr v4, v2

    add-int/2addr v4, v1

    if-lez v4, :cond_1b5

    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v6, Lvg/a1$e;->i:Ljava/lang/Integer;

    :cond_1b5
    :goto_1b5
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1b8
    check-cast v6, Landroid/util/JsonReader;

    check-cast v5, Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x49ed00000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x49f200000000L

    invoke-static {v0, v1, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1e0

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lsh/o3;

    invoke-direct {v0, v6, p1, v5}, Lsh/o3;-><init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-static {v6, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_1e3

    :cond_1e0
    invoke-virtual {v6}, Landroid/util/JsonReader;->skipValue()V

    :goto_1e3
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1e6
    check-cast v6, Lng/c;

    check-cast v5, Lpc/a;

    check-cast p1, Ljava/lang/String;

    const-wide v7, 0x71fc00000000L

    invoke-static {v7, v8, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v6}, Lng/c;->p()Lah/r;

    move-result-object v0

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v4

    if-eqz v4, :cond_212

    goto/16 :goto_306

    :cond_212
    iget-object v4, v6, Lng/c;->b:Ljava/lang/String;

    iget-object v7, v2, Lah/i0;->b:Lah/i0$a;

    iget-object v7, v7, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_220

    move-object v8, v4

    goto :goto_228

    :cond_220
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    :goto_228
    invoke-virtual {v7, v8}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/util/Set;

    if-nez v7, :cond_232

    goto/16 :goto_306

    :cond_232
    invoke-static {v2, v1, p1, v3}, Lah/i0;->g(Lah/i0;Ljava/lang/String;Ljava/lang/String;I)Lng/c;

    move-result-object v3

    if-nez v3, :cond_239

    move-object v3, v6

    :cond_239
    iput-object p1, v3, Lng/c;->b:Ljava/lang/String;

    iget-object v8, v2, Lah/i0;->b:Lah/i0$a;

    iget-object v8, v8, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_247

    move-object v9, v4

    goto :goto_24f

    :cond_247
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {v4, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_24f
    invoke-virtual {v8, v9}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v2, Lah/i0;->b:Lah/i0$a;

    iget-object v8, v8, Lah/i0$a;->b:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_25e

    move-object v9, p1

    goto :goto_266

    :cond_25e
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_266
    invoke-virtual {v8, v9, v3}, Lj$/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v8, v2, Lah/i0;->b:Lah/i0$a;

    iget-object v8, v8, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_275

    move-object v9, p1

    goto :goto_27d

    :cond_275
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_27d
    invoke-virtual {v8, v9}, Lj$/util/concurrent/ConcurrentHashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    if-nez v10, :cond_290

    new-instance v10, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {v10}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>()V

    invoke-virtual {v8, v9, v10}, Lj$/util/concurrent/ConcurrentHashMap;->putIfAbsent(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_28f

    goto :goto_290

    :cond_28f
    move-object v10, v8

    :cond_290
    :goto_290
    check-cast v10, Ljava/util/Set;

    invoke-interface {v10, v7}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    iget-object v8, v2, Lah/i0;->b:Lah/i0$a;

    iget-object v8, v8, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v9

    if-nez v9, :cond_2a1

    move-object v9, p1

    goto :goto_2a9

    :cond_2a1
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v9

    invoke-virtual {p1, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_2a9
    invoke-virtual {v8, v9, v10}, Lj$/util/concurrent/ConcurrentHashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    iget-object v2, v2, Lah/i0;->b:Lah/i0$a;

    iget-object v2, v2, Lah/i0$a;->c:Lj$/util/concurrent/ConcurrentHashMap;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v8

    if-nez v8, :cond_2b7

    goto :goto_2bf

    :cond_2b7
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v8

    invoke-virtual {v4, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    :goto_2bf
    invoke-virtual {v2, v4}, Lj$/util/concurrent/ConcurrentHashMap;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    invoke-interface {v7}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_2c6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2f1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    iput-object v3, v4, Lng/e;->f:Lng/c;

    invoke-virtual {v4}, Lng/e;->q()Lah/m1;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    iput-object p1, v4, Lah/m1;->e:Ljava/lang/String;

    sget-object v4, Lcc/r;->a:Lcc/r;

    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->i:Lah/v1;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v7, Lag/g0;->c:Lcc/n;

    iget-object v4, v4, Lah/v1;->f:Lah/v1$a;

    invoke-virtual {v4}, Lah/v1$a;->a()V

    goto :goto_2c6

    :cond_2f1
    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->i:Lah/v1;

    iget-object v2, p1, Lah/v1;->c:Lag/z;

    iget-object v3, v0, Lah/r;->a:Ljava/lang/String;

    invoke-virtual {v2, v3, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    iget-object v1, v6, Lng/c;->b:Ljava/lang/String;

    iput-object v1, v0, Lah/r;->a:Ljava/lang/String;

    invoke-virtual {p1}, Lah/v1;->m()V

    :goto_306
    if-eqz v5, :cond_30b

    invoke-interface {v5}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_30b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_30e
    check-cast v6, Ljava/net/Proxy;

    check-cast v5, Lcc/j;

    check-cast p1, Lokhttp3/OkHttpClient$Builder;

    invoke-virtual {p1, v6}, Lokhttp3/OkHttpClient$Builder;->proxy(Ljava/net/Proxy;)Lokhttp3/OkHttpClient$Builder;

    if-eqz v5, :cond_321

    new-instance v0, Lah/o2;

    invoke-direct {v0, v5, v2}, Lah/o2;-><init>(Ljava/lang/Object;I)V

    invoke-virtual {p1, v0}, Lokhttp3/OkHttpClient$Builder;->proxyAuthenticator(Lokhttp3/Authenticator;)Lokhttp3/OkHttpClient$Builder;

    :cond_321
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_324
    .packed-switch 0x0
        :pswitch_30e
        :pswitch_1e6
        :pswitch_1b8
        :pswitch_38
    .end packed-switch

    :sswitch_data_330
    .sparse-switch
        -0x76bbb26c -> :sswitch_150
        -0x54d06ae2 -> :sswitch_137
        -0x47fdbe5d -> :sswitch_122
        -0x3f9c6acd -> :sswitch_10b
        -0x37018592 -> :sswitch_fa
        -0x34f4d874 -> :sswitch_e4
        0x2e7b3f -> :sswitch_da
        0x348ce1 -> :sswitch_c8
        0x5db0983 -> :sswitch_b6
        0x861960d -> :sswitch_8d
        0xcbebc35 -> :sswitch_7b
        0xeaa538c -> :sswitch_69
        0x42d69417 -> :sswitch_5f
        0x721db5d8 -> :sswitch_49
    .end sparse-switch
.end method
