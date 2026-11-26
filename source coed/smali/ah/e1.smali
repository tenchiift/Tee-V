###### Class ah.e1 (ah.e1)
.class public final synthetic Lah/e1;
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

    iput p4, p0, Lah/e1;->a:I

    iput-object p1, p0, Lah/e1;->c:Ljava/lang/Object;

    iput-object p2, p0, Lah/e1;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/e1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lah/e1;->a:I

    const-string v1, "name"

    iget-object v2, p0, Lah/e1;->d:Ljava/lang/Object;

    iget-object v3, p0, Lah/e1;->b:Ljava/lang/Object;

    iget-object v4, p0, Lah/e1;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_2ae

    check-cast v4, Lwh/e;

    check-cast v3, Ljava/lang/String;

    check-cast v2, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x89300000000L

    sget-object v5, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v4, p1, v3, v2}, Lwh/e;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_29
    check-cast v4, Ljava/util/LinkedHashMap;

    check-cast v3, Ljava/lang/String;

    check-cast v2, Lvh/r0;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0xa3600000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_45

    invoke-interface {v4, v3}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_48

    :cond_45
    invoke-interface {v4, v3, p1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :goto_48
    new-instance p1, Lig/a;

    const/16 v0, 0x8

    invoke-direct {p1, v0, v2, v4}, Lig/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1}, Lvh/r0;->d(Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_55
    check-cast v4, Ljh/g$e;

    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Ljh/g;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v5, -0x3da724b7

    if-eq v0, v5, :cond_c2

    const v5, -0x35fe0189

    if-eq v0, v5, :cond_87

    const v2, 0x337a8b

    if-eq v0, v2, :cond_71

    goto :goto_ca

    :cond_71
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_78

    goto :goto_ca

    :cond_78
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$e;->b:Ljava/lang/String;

    goto :goto_d4

    :cond_87
    const-string v0, "series"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_90

    goto :goto_ca

    :cond_90
    sget-object p1, Lag/k;->a:Lcc/n;

    :try_start_92
    invoke-virtual {v3}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_95
    .catch Ljava/io/EOFException; {:try_start_92 .. :try_end_95} :catch_bb

    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Landroid/util/JsonReader;->beginArray()V

    :goto_9d
    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_b7

    new-instance v0, Ljh/g$a;

    invoke-direct {v0}, Ljh/g$a;-><init>()V

    sget-object v1, Lag/k;->a:Lcc/n;

    new-instance v1, Lhh/i;

    const/4 v5, 0x1

    invoke-direct {v1, v0, v3, v2, v5}, Lhh/i;-><init>(Ljava/lang/Object;Landroid/util/JsonReader;Ljava/lang/Object;I)V

    invoke-static {v3, v1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {p1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9d

    :cond_b7
    invoke-virtual {v3}, Landroid/util/JsonReader;->endArray()V

    goto :goto_bf

    :catch_bb
    sget-object p1, Lag/g0;->c:Lcc/n;

    sget-object p1, Ldc/u;->a:Ldc/u;

    :goto_bf
    iput-object p1, v4, Ljh/g$e;->c:Ljava/lang/Object;

    goto :goto_d4

    :cond_c2
    const-string v0, "number"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ce

    :goto_ca
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_d4

    :cond_ce
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v4, Ljh/g$e;->a:I

    :goto_d4
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_d7
    check-cast v4, Lah/m1;

    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Ljava/util/HashMap;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_2b8

    goto/16 :goto_285

    :sswitch_e8
    const-string v0, "logoFile"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_f2

    goto/16 :goto_285

    :cond_f2
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->l:Ljava/lang/String;

    goto/16 :goto_2ab

    :sswitch_fa
    const-string v0, "audioTrack"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_104

    goto/16 :goto_285

    :cond_104
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->d:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_110
    const-string v0, "audioDelay"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_11a

    goto/16 :goto_285

    :cond_11a
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->c:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_126
    const-string v0, "order"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_130

    goto/16 :goto_285

    :cond_130
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->h:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_13c
    const-string v0, "codec"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_146

    goto/16 :goto_285

    :cond_146
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->q:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_152
    const-string v0, "child"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_15c

    goto/16 :goto_285

    :cond_15c
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->g:Ljava/lang/Boolean;

    goto/16 :goto_2ab

    :sswitch_16a
    const-string v0, "category"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_174

    goto/16 :goto_285

    :cond_174
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->e:Ljava/lang/String;

    goto/16 :goto_2ab

    :sswitch_17c
    const-string v0, "zoom"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_186

    goto/16 :goto_285

    :cond_186
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->o:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_192
    invoke-virtual {p1, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_19a

    goto/16 :goto_285

    :cond_19a
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->b:Ljava/lang/String;

    goto/16 :goto_2ab

    :sswitch_1a2
    const-string v0, "hide"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1ac

    goto/16 :goto_285

    :cond_1ac
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->s:Ljava/lang/Boolean;

    goto/16 :goto_2ab

    :sswitch_1ba
    const-string v0, "dup1"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1c4

    goto/16 :goto_285

    :cond_1c4
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->p:Ljava/lang/Boolean;

    goto/16 :goto_2ab

    :sswitch_1d2
    const-string v0, "num"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1dc

    goto/16 :goto_285

    :cond_1dc
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->i:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_1e8
    const-string v0, "fav"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1f2

    goto/16 :goto_285

    :cond_1f2
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->r:Ljava/lang/Boolean;

    goto/16 :goto_2ab

    :sswitch_200
    const-string v0, "cnt"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_20a

    goto/16 :goto_285

    :cond_20a
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->t:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_216
    const-string v0, "tz"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21f

    goto :goto_285

    :cond_21f
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->m:Ljava/lang/Integer;

    goto/16 :goto_2ab

    :sswitch_22b
    const-string v0, "id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_234

    goto :goto_285

    :cond_234
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->a:Ljava/lang/String;

    goto/16 :goto_2ab

    :sswitch_23c
    const-string v0, "resize"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_245

    goto :goto_285

    :cond_245
    const/4 p1, 0x0

    invoke-static {v3, p1, p1}, Lag/k;->b(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/Set;)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->n:Ljava/lang/String;

    goto :goto_2ab

    :sswitch_251
    const-string v0, "restricted"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_25a

    goto :goto_285

    :cond_25a
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->j:Ljava/lang/Boolean;

    goto :goto_2ab

    :sswitch_267
    const-string v0, "soundSoft"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_270

    goto :goto_285

    :cond_270
    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->k:Ljava/lang/Boolean;

    goto :goto_2ab

    :sswitch_27d
    const-string v0, "subTrack"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2a1

    :goto_285
    sget-object v0, Lah/m1;->v:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lah/i1;

    if-eqz p1, :cond_29b

    iget-object p1, p1, Lah/i1;->c:Lpc/p;

    invoke-interface {p1, v2, v3}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2ab

    :cond_29b
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_2ab

    :cond_2a1
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Lah/m1;->f:Ljava/lang/Integer;

    :goto_2ab
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_2ae
    .packed-switch 0x0
        :pswitch_d7
        :pswitch_55
        :pswitch_29
    .end packed-switch

    :sswitch_data_2b8
    .sparse-switch
        -0x7c8fd515 -> :sswitch_27d
        -0x6c08ee27 -> :sswitch_267
        -0x4d52f7a5 -> :sswitch_251
        -0x37b2634c -> :sswitch_23c
        0xd1b -> :sswitch_22b
        0xe86 -> :sswitch_216
        0x18169 -> :sswitch_200
        0x18b1b -> :sswitch_1e8
        0x1ab86 -> :sswitch_1d2
        0x2f3a12 -> :sswitch_1ba
        0x30dd42 -> :sswitch_1a2
        0x337a8b -> :sswitch_192
        0x3923d3 -> :sswitch_17c
        0x302bcfe -> :sswitch_16a
        0x5a3f51c -> :sswitch_152
        0x5a71016 -> :sswitch_13c
        0x651874e -> :sswitch_126
        0x5ad6234d -> :sswitch_110
        0x5bbd5b15 -> :sswitch_fa
        0x78d361c7 -> :sswitch_e8
    .end sparse-switch
.end method
