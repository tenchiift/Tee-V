###### Class jh.f (jh.f)
.class public final synthetic Ljh/f;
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

    iput p4, p0, Ljh/f;->a:I

    iput-object p1, p0, Ljh/f;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/f;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/f;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/w;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;)V
    .registers 5

    const/4 v0, 0x3

    iput v0, p0, Ljh/f;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/f;->c:Ljava/lang/Object;

    iput-object p2, p0, Ljh/f;->b:Ljava/lang/Object;

    iput-object p3, p0, Ljh/f;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    iget v0, p0, Ljh/f;->a:I

    const/4 v1, 0x1

    iget-object v2, p0, Ljh/f;->d:Ljava/lang/Object;

    iget-object v3, p0, Ljh/f;->b:Ljava/lang/Object;

    iget-object v4, p0, Ljh/f;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_3ce

    check-cast v4, Lkotlin/jvm/internal/w;

    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/lang/String;

    const-wide v0, 0x36300000000L

    sget-object v5, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x36700000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_36

    sget-object p1, Lag/k;->a:Lcc/n;

    invoke-static {v3}, Lag/k;->h(Landroid/util/JsonReader;)Z

    move-result p1

    iput-boolean p1, v4, Lkotlin/jvm/internal/w;->a:Z

    goto :goto_4f

    :cond_36
    const-wide v0, 0x36e00000000L

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_4c

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_4f

    :cond_4c
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_4f
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_52
    check-cast v3, Lwg/a;

    check-cast v4, Lhh/n;

    check-cast v2, Lkotlin/jvm/internal/w;

    check-cast p1, Lng/e;

    const-wide v0, 0x2b1b00000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    :try_start_64
    invoke-static {v3, p1, v4}, Lwg/a;->a(Lwg/a;Lng/e;Lhh/n;)Z

    move-result v0

    iget-boolean v1, v2, Lkotlin/jvm/internal/w;->a:Z

    or-int/2addr v0, v1

    iput-boolean v0, v2, Lkotlin/jvm/internal/w;->a:Z
    :try_end_6d
    .catch Ljava/lang/Exception; {:try_start_64 .. :try_end_6d} :catch_6e

    goto :goto_8e

    :catch_6e
    move-exception v0

    sget-object v1, Lag/g0;->c:Lcc/n;

    iget-object p1, p1, Lng/e;->a:Ljava/lang/String;

    iget-object v1, v3, Lwg/a;->a:Log/a0$a;

    iget-object v1, v1, Log/a0$a;->d:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " of "

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_8e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_91
    check-cast v3, Lkg/z0;

    check-cast v4, Lkg/k;

    check-cast v2, Ljava/util/List;

    check-cast p1, Lkg/k;

    const-wide v5, 0x3fe999999999999aL    # 0.8

    invoke-static {v5, v6}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v11

    iget-object p1, v3, Lkg/z0;->d:Lpc/l;

    iget-object v0, v3, Lkg/z0;->i:Lcg/z;

    iget-object v5, v3, Lkg/z0;->j:Lpc/l;

    const/4 v6, 0x0

    if-eqz p1, :cond_b2

    invoke-interface {p1, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    goto :goto_b3

    :cond_b2
    move-object p1, v6

    :goto_b3
    const-string v7, ""

    if-eqz p1, :cond_ca

    iget-object p1, v3, Lkg/z0;->d:Lpc/l;

    invoke-interface {p1, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/CharSequence;

    if-eqz p1, :cond_c7

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_141

    :cond_c7
    :goto_c7
    move-object p1, v7

    goto/16 :goto_141

    :cond_ca
    iget-object p1, v3, Lkg/z0;->h:Lkg/g3;

    if-eqz p1, :cond_d3

    iget-boolean v3, p1, Lkg/g3;->h:Z

    if-eqz v3, :cond_d3

    goto :goto_c7

    :cond_d3
    if-eqz p1, :cond_f0

    if-eqz v5, :cond_f0

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v5, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_ee

    if-nez p1, :cond_141

    goto :goto_c7

    :cond_ee
    move-object p1, v0

    goto :goto_141

    :cond_f0
    if-eqz p1, :cond_ff

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {p1, v1}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_141

    goto :goto_c7

    :cond_ff
    if-eqz v0, :cond_106

    iget-boolean p1, v0, Lcg/z;->e:Z

    if-eqz p1, :cond_106

    goto :goto_c7

    :cond_106
    if-eqz v0, :cond_134

    iget-boolean p1, v0, Lcg/z;->h:Z

    if-nez p1, :cond_10e

    if-eqz v5, :cond_134

    :cond_10e
    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    iget-object v0, v0, Lcg/z;->g:Lpc/a;

    if-eqz v0, :cond_11e

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    if-nez v0, :cond_129

    :cond_11e
    if-eqz v5, :cond_127

    invoke-interface {v5, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    goto :goto_129

    :cond_127
    sget-object v0, Ldc/v;->a:Ldc/v;

    :cond_129
    :goto_129
    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-nez v0, :cond_ee

    if-nez p1, :cond_141

    goto :goto_c7

    :cond_134
    if-eqz v0, :cond_c7

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_141

    goto :goto_c7

    :cond_141
    :goto_141
    new-instance v0, Landroid/text/SpannableStringBuilder;

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v1

    if-nez v1, :cond_14a

    goto :goto_150

    :cond_14a
    const-string v1, "\n"

    invoke-virtual {p1, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    :goto_150
    invoke-direct {v0, v7}, Landroid/text/SpannableStringBuilder;-><init>(Ljava/lang/CharSequence;)V

    sget-boolean p1, Lvh/m1;->a:Z

    check-cast v2, Ljava/lang/Iterable;

    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v2}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_160
    :goto_160
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_17e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lkg/z0;

    iget-object v1, v1, Lkg/z0;->b:Lpc/l;

    if-eqz v1, :cond_177

    invoke-interface {v1, v4}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    goto :goto_178

    :cond_177
    move-object v1, v6

    :goto_178
    if-eqz v1, :cond_160

    invoke-virtual {v7, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_160

    :cond_17e
    sget-boolean p1, Lvh/m1;->a:Z

    iget-object p1, v4, Lkg/k;->a:Landroid/app/Activity;

    const v1, 0x7f04027c

    invoke-static {v1, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v9

    iget-object p1, v4, Lkg/k;->a:Landroid/app/Activity;

    const v1, 0x7f040086

    invoke-static {v1, p1}, Lvh/m1;->c(ILandroid/content/Context;)I

    move-result v10

    const/4 v12, 0x0

    const/16 v13, 0x90

    const-string v8, "\u00bb"

    invoke-static/range {v7 .. v13}, Lvh/m1;->r(Ljava/util/ArrayList;Ljava/lang/String;IILjava/lang/Double;Luc/f;I)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/text/SpannableStringBuilder;->append(Ljava/lang/CharSequence;)Landroid/text/SpannableStringBuilder;

    move-result-object p1

    return-object p1

    :pswitch_1a0
    check-cast v3, Landroid/util/JsonReader;

    check-cast v4, Ljh/g$d;

    check-cast v2, Ljh/g;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sget-object v5, Ldc/u;->a:Ldc/u;

    sparse-switch v0, :sswitch_data_3d8

    goto/16 :goto_3b6

    :sswitch_1b3
    const-string v0, "seasons"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1bd

    goto/16 :goto_3b6

    :cond_1bd
    sget-object p1, Lag/k;->a:Lcc/n;

    :try_start_1bf
    invoke-virtual {v3}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_1c2
    .catch Ljava/io/EOFException; {:try_start_1bf .. :try_end_1c2} :catch_1e7

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Landroid/util/JsonReader;->beginArray()V

    :goto_1ca
    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_1e3

    new-instance p1, Ljh/g$e;

    invoke-direct {p1}, Ljh/g$e;-><init>()V

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lah/e1;

    invoke-direct {v0, p1, v3, v2, v1}, Lah/e1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_1ca

    :cond_1e3
    invoke-virtual {v3}, Landroid/util/JsonReader;->endArray()V

    goto :goto_1e9

    :catch_1e7
    sget-object p1, Lag/g0;->c:Lcc/n;

    :goto_1e9
    iput-object v5, v4, Ljh/g$d;->o:Ljava/lang/Object;

    goto/16 :goto_3ca

    :sswitch_1ed
    const-string v0, "original_name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1f7

    goto/16 :goto_3b6

    :cond_1f7
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_3ca

    :sswitch_1fc
    const-string v0, "country"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_206

    goto/16 :goto_3b6

    :cond_206
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->j:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_216
    const-string v0, "director"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_220

    goto/16 :goto_3b6

    :cond_220
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->g:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_230
    const-string v0, "files"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_23a

    goto/16 :goto_3b6

    :cond_23a
    :try_start_23a
    invoke-virtual {v3}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_23d
    .catch Ljava/io/EOFException; {:try_start_23a .. :try_end_23d} :catch_262

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Landroid/util/JsonReader;->beginArray()V

    :goto_245
    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_25e

    new-instance p1, Ljh/g$b;

    invoke-direct {p1}, Ljh/g$b;-><init>()V

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lah/h4;

    invoke-direct {v0, v1, p1, v3}, Lah/h4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_245

    :cond_25e
    invoke-virtual {v3}, Landroid/util/JsonReader;->endArray()V

    goto :goto_264

    :catch_262
    sget-object p1, Lag/g0;->c:Lcc/n;

    :goto_264
    iput-object v5, v4, Ljh/g$d;->n:Ljava/lang/Object;

    goto/16 :goto_3ca

    :sswitch_268
    const-string v0, "adult"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_272

    goto/16 :goto_3b6

    :cond_272
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    if-ne p1, v1, :cond_3ca

    iput-boolean v1, v4, Ljh/g$d;->l:Z

    goto/16 :goto_3ca

    :sswitch_27c
    const-string v0, "added"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_286

    goto/16 :goto_3b6

    :cond_286
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->p:Ljava/lang/Integer;

    goto/16 :goto_3ca

    :sswitch_292
    const-string v0, "category"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_29c

    goto/16 :goto_3b6

    :cond_29c
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->k:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_2a4
    const-string v0, "year"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2ae

    goto/16 :goto_3b6

    :cond_2ae
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->e:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_2be
    const-string v0, "time"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2c8

    goto/16 :goto_3b6

    :cond_2c8
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->d:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_2d8
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2e2

    goto/16 :goto_3b6

    :cond_2e2
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->a:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_2f2
    const-string v0, "age"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_2fc

    goto/16 :goto_3b6

    :cond_2fc
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->f:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_30c
    const-string v0, "id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_316

    goto/16 :goto_3b6

    :cond_316
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_3ca

    :sswitch_31b
    const-string v0, "data_provider"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_325

    goto/16 :goto_3b6

    :cond_325
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_3ca

    :sswitch_32a
    const-string v0, "rating"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_334

    goto/16 :goto_3b6

    :cond_334
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->i:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_344
    const-string v0, "poster"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_34d

    goto :goto_3b6

    :cond_34d
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->c:Ljava/lang/String;

    goto/16 :goto_3ca

    :sswitch_35d
    const-string v0, "genres"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_366

    goto :goto_3b6

    :cond_366
    sget-object p1, Lag/k;->a:Lcc/n;

    :try_start_368
    invoke-virtual {v3}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_36b
    .catch Ljava/io/EOFException; {:try_start_368 .. :try_end_36b} :catch_391

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v3}, Landroid/util/JsonReader;->beginArray()V

    :goto_373
    invoke-virtual {v3}, Landroid/util/JsonReader;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_38d

    new-instance p1, Ljh/g$c;

    invoke-direct {p1}, Ljh/g$c;-><init>()V

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lah/g;

    const/4 v1, 0x3

    invoke-direct {v0, v1, p1, v3}, Lah/g;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    invoke-virtual {v5, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_373

    :cond_38d
    invoke-virtual {v3}, Landroid/util/JsonReader;->endArray()V

    goto :goto_393

    :catch_391
    sget-object p1, Lag/g0;->c:Lcc/n;

    :goto_393
    iput-object v5, v4, Ljh/g$d;->m:Ljava/lang/Object;

    goto :goto_3ca

    :sswitch_396
    const-string v0, "actors"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_39f

    goto :goto_3b6

    :cond_39f
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->h:Ljava/lang/String;

    goto :goto_3ca

    :sswitch_3ae
    const-string v0, "description"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3bc

    :goto_3b6
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_3ca

    :cond_3bc
    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v4, Ljh/g$d;->b:Ljava/lang/String;

    :cond_3ca
    :goto_3ca
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_3ce
    .packed-switch 0x0
        :pswitch_1a0
        :pswitch_91
        :pswitch_52
    .end packed-switch

    :sswitch_data_3d8
    .sparse-switch
        -0x66ca7c04 -> :sswitch_3ae
        -0x54d06ae2 -> :sswitch_396
        -0x4a79d8b0 -> :sswitch_35d
        -0x3a8f02b3 -> :sswitch_344
        -0x37ea4e63 -> :sswitch_32a
        -0x1883b91a -> :sswitch_31b
        0xd1b -> :sswitch_30c
        0x178ff -> :sswitch_2f2
        0x337a8b -> :sswitch_2d8
        0x3652cd -> :sswitch_2be
        0x38883d -> :sswitch_2a4
        0x302bcfe -> :sswitch_292
        0x585e100 -> :sswitch_27c
        0x58621ba -> :sswitch_268
        0x5ceba77 -> :sswitch_230
        0xeaa538c -> :sswitch_216
        0x39175796 -> :sswitch_1fc
        0x6f0e2439 -> :sswitch_1ed
        0x7552f1f0 -> :sswitch_1b3
    .end sparse-switch
.end method
