###### Class jh.i (jh.i)
.class public final synthetic Ljh/i;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Comparable;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;

.field public final synthetic f:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Comparable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 7

    iput p6, p0, Ljh/i;->a:I

    iput-object p1, p0, Ljh/i;->b:Ljava/lang/Comparable;

    iput-object p2, p0, Ljh/i;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/i;->d:Ljava/lang/Object;

    iput-object p4, p0, Ljh/i;->e:Ljava/lang/Object;

    iput-object p5, p0, Ljh/i;->f:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Ljh/i;->a:I

    iget-object v1, p0, Ljh/i;->f:Ljava/lang/Object;

    iget-object v2, p0, Ljh/i;->e:Ljava/lang/Object;

    iget-object v3, p0, Ljh/i;->d:Ljava/lang/Object;

    iget-object v4, p0, Ljh/i;->c:Ljava/lang/Object;

    iget-object v5, p0, Ljh/i;->b:Ljava/lang/Comparable;

    packed-switch v0, :pswitch_data_272

    check-cast v5, Lng/c;

    check-cast v4, Llh/f;

    check-cast v3, Landroid/app/Activity;

    check-cast v2, Lcc/n;

    check-cast v1, Lpc/a;

    check-cast p1, Ljava/lang/String;

    const-wide v6, 0x72d600000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    iget-object v5, v5, Lng/c;->b:Ljava/lang/String;

    invoke-static {v6, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_37

    invoke-virtual {v4}, Llh/f;->invoke()Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_6e

    :cond_37
    new-instance v5, Llh/t;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    const v7, 0x7f130146

    invoke-virtual {v6, v7}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    const-wide v6, 0x72dc00000000L

    invoke-static {v6, v7, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Object;->toString()Ljava/lang/String;

    new-instance v0, Log/z;

    const/4 v6, 0x1

    invoke-direct {v0, v6}, Log/z;-><init>(I)V

    invoke-direct {v5, v3, v2, v4, v0}, Llh/t;-><init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V

    new-instance v0, Loh/s;

    invoke-direct {v0, p1, v1}, Loh/s;-><init>(Ljava/lang/String;Lpc/a;)V

    const/4 p1, 0x0

    invoke-virtual {v5, p1, v0}, Llh/t;->b(Ljava/util/Collection;Lpc/p;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_6e
    return-object p1

    :pswitch_6f
    check-cast v5, Ljh/j;

    check-cast v4, Landroid/util/JsonReader;

    check-cast v3, Ljava/util/ArrayList;

    check-cast v2, Lcom/google/android/gms/internal/cast/h;

    check-cast v1, Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v6, 0x6

    const/4 v7, 0x0

    const-string v8, "\r"

    const-string v9, "\n"

    const-string v10, ","

    sparse-switch v0, :sswitch_data_278

    goto/16 :goto_25c

    :sswitch_8c
    const-string v0, "country"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_96

    goto/16 :goto_25c

    :cond_96
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_26e

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    filled-new-array {v10, v9, v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v7, v6}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_b5
    :goto_b5
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_cb

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_b5

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_b5

    :cond_cb
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/h;->a(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->n:Ljava/util/List;

    goto/16 :goto_26e

    :sswitch_d3
    const-string v0, "director"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_dd

    goto/16 :goto_25c

    :cond_dd
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_26e

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    filled-new-array {v10, v9, v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v7, v6}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_fc
    :goto_fc
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_112

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_fc

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_fc

    :cond_112
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/h;->a(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->e:Ljava/util/List;

    goto/16 :goto_26e

    :sswitch_11a
    const-string v0, "cover"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_124

    goto/16 :goto_25c

    :cond_124
    iget-object p1, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    goto/16 :goto_26e

    :sswitch_132
    const-string v0, "category"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_13c

    goto/16 :goto_25c

    :cond_13c
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_26e

    iput-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto/16 :goto_26e

    :sswitch_14a
    const-string v0, "year"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_154

    goto/16 :goto_25c

    :cond_154
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_26e

    const/16 v0, 0xa

    invoke-static {v0, p1}, Lxc/k;->n(ILjava/lang/String;)Ljava/lang/Integer;

    move-result-object p1

    if-eqz p1, :cond_26e

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    iput p1, v0, Lfg/c;->f:I

    goto/16 :goto_26e

    :sswitch_170
    const-string v0, "name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17a

    goto/16 :goto_25c

    :cond_17a
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v5, p1}, Ljh/j;->k(Ljava/lang/String;)V

    goto/16 :goto_26e

    :sswitch_183
    const-string v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_18d

    goto/16 :goto_25c

    :cond_18d
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, v5, Ljh/j;->j:Ljava/lang/String;

    goto/16 :goto_26e

    :sswitch_199
    const-string v0, "id"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d3

    goto/16 :goto_25c

    :sswitch_1a3
    const-string v0, "comments"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d3

    goto/16 :goto_25c

    :sswitch_1ad
    const-string v0, "censored"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b7

    goto/16 :goto_25c

    :cond_1b7
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-string v0, "1"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    iput-object p1, v5, Ljh/j;->o:Ljava/lang/Boolean;

    goto/16 :goto_26e

    :sswitch_1c9
    const-string v0, "o_name"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d3

    goto/16 :goto_25c

    :cond_1d3
    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_26e

    :sswitch_1d8
    const-string v0, "genres"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1e2

    goto/16 :goto_25c

    :cond_1e2
    invoke-virtual {v3}, Ljava/util/ArrayList;->clear()V

    sget-object v0, Lag/k;->a:Lcc/n;

    :try_start_1e7
    invoke-virtual {v4}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_1ea
    .catch Ljava/io/EOFException; {:try_start_1e7 .. :try_end_1ea} :catch_204

    invoke-virtual {v4}, Landroid/util/JsonReader;->beginArray()V

    :goto_1ed
    invoke-virtual {v4}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_200

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lhh/p;

    invoke-direct {v0, v4, p1, v3}, Lhh/p;-><init>(Landroid/util/JsonReader;Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-static {v4, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1ed

    :cond_200
    invoke-virtual {v4}, Landroid/util/JsonReader;->endArray()V

    goto :goto_206

    :catch_204
    sget-object p1, Lag/g0;->c:Lcc/n;

    :goto_206
    iget-object p1, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2, v3}, Lcom/google/android/gms/internal/cast/h;->a(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->c:Ljava/util/List;

    goto :goto_26e

    :sswitch_20f
    const-string v0, "actors"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_218

    goto :goto_25c

    :cond_218
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_26e

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    filled-new-array {v10, v9, v8}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1, v7, v6}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_237
    :goto_237
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_24d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    invoke-static {v3}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-eqz v3, :cond_237

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_237

    :cond_24d
    invoke-virtual {v2, v1}, Lcom/google/android/gms/internal/cast/h;->a(Ljava/util/ArrayList;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v0, Lfg/c;->d:Ljava/util/List;

    goto :goto_26e

    :sswitch_254
    const-string v0, "description"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_262

    :goto_25c
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_26e

    :cond_262
    iget-object p1, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->b:Ljava/lang/String;

    :cond_26e
    :goto_26e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_272
    .packed-switch 0x0
        :pswitch_6f
    .end packed-switch

    :sswitch_data_278
    .sparse-switch
        -0x66ca7c04 -> :sswitch_254
        -0x54d06ae2 -> :sswitch_20f
        -0x4a79d8b0 -> :sswitch_1d8
        -0x3d27dfa5 -> :sswitch_1c9
        -0x32d87417 -> :sswitch_1ad
        -0x23e8220c -> :sswitch_1a3
        0xd1b -> :sswitch_199
        0x1c56f -> :sswitch_183
        0x337a8b -> :sswitch_170
        0x38883d -> :sswitch_14a
        0x302bcfe -> :sswitch_132
        0x5a753b7 -> :sswitch_11a
        0xeaa538c -> :sswitch_d3
        0x39175796 -> :sswitch_8c
    .end sparse-switch
.end method

###### Class oh.s (oh.s)
.class public final synthetic Loh/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lpc/a;

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Lpc/a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Loh/s;->a:Lpc/a;

    iput-object p1, p0, Loh/s;->b:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v0, 0x72c100000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x72c900000000L

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    check-cast p1, Ljava/lang/Iterable;

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_1c
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p2

    if-eqz p2, :cond_3d

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lng/e;

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    iget-object v1, p0, Loh/s;->b:Ljava/lang/String;

    invoke-static {v1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1, p2}, Lah/i0;->n(Ljava/lang/String;Lng/e;)V

    goto :goto_1c

    :cond_3d
    iget-object p1, p0, Loh/s;->a:Lpc/a;

    if-eqz p1, :cond_44

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_44
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
