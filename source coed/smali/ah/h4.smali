###### Class ah.h4 (ah.h4)
.class public final synthetic Lah/h4;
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

    iput p1, p0, Lah/h4;->a:I

    iput-object p2, p0, Lah/h4;->b:Ljava/lang/Object;

    iput-object p3, p0, Lah/h4;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lvg/u0$d;Landroid/util/JsonReader;Ljava/lang/String;)V
    .registers 4

    const/4 p3, 0x3

    iput p3, p0, Lah/h4;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/h4;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/h4;->c:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 11

    iget v0, p0, Lah/h4;->a:I

    iget-object v1, p0, Lah/h4;->c:Ljava/lang/Object;

    iget-object v2, p0, Lah/h4;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_24a

    check-cast v2, Lvg/u0$d;

    check-cast v1, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    const-wide v3, 0x48b900000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/16 v4, 0xd1b

    if-eq v3, v4, :cond_80

    const v4, 0x66a2e6dd

    if-eq v3, v4, :cond_56

    const v4, 0x66a2e877

    if-eq v3, v4, :cond_2c

    goto :goto_8f

    :cond_2c
    const-wide v3, 0x48be00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3c

    goto :goto_8f

    :cond_3c
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x48e100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x280e00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v2, Lvg/u0$d;->c:Ljava/lang/String;

    goto :goto_ac

    :cond_56
    const-wide v3, 0x48c900000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_66

    goto :goto_8f

    :cond_66
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x48f100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x280600000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v2, Lvg/u0$d;->b:Ljava/lang/String;

    goto :goto_ac

    :cond_80
    const-wide v3, 0x48c600000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_93

    :goto_8f
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_ac

    :cond_93
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v3, 0x48d100000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-wide v3, 0x27fe00000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v2, Lvg/u0$d;->a:Ljava/lang/String;

    :goto_ac
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_af
    check-cast v2, Ljh/j;

    check-cast v1, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const-string v3, "submenu"

    sparse-switch v0, :sswitch_data_254

    goto/16 :goto_1a5

    :sswitch_c0
    const-string v0, "search_on"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_ca

    goto/16 :goto_1a5

    :cond_ca
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    sget-object p1, Lng/j;->o:Lng/j;

    iput-object p1, v2, Ljh/j;->b:Lng/j;

    goto/16 :goto_1d6

    :sswitch_d3
    const-string v0, "details"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_dd

    goto/16 :goto_1a5

    :cond_dd
    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;

    move-result-object v0

    sget-object v3, Landroid/util/JsonToken;->BEGIN_OBJECT:Landroid/util/JsonToken;

    if-ne v0, v3, :cond_f1

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Ljh/r;

    invoke-direct {v0, v1, p1, v2}, Ljh/r;-><init>(Landroid/util/JsonReader;Ljava/lang/String;Ljh/j;)V

    invoke-static {v1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto/16 :goto_1d6

    :cond_f1
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    goto/16 :goto_1d6

    :sswitch_f6
    const-string v0, "playlist_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_100

    goto/16 :goto_1a5

    :cond_100
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_110

    sget-object p1, Lng/j;->f:Lng/j;

    iput-object p1, v2, Ljh/j;->b:Lng/j;

    goto/16 :goto_1d6

    :cond_110
    iput-object p1, v2, Ljh/j;->l:Ljava/lang/String;

    goto/16 :goto_1d6

    :sswitch_114
    const-string v0, "title"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_11e

    goto/16 :goto_1a5

    :cond_11e
    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\n"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    const/4 v3, 0x6

    invoke-static {p1, v0, v1, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_13d
    :goto_13d
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_153

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_13d

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_13d

    :cond_153
    const/4 v7, 0x0

    const/16 v8, 0x3e

    const-string v4, " "

    const/4 v5, 0x0

    const/4 v6, 0x0

    invoke-static/range {v3 .. v8}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljh/j;->k(Ljava/lang/String;)V

    goto/16 :goto_1d6

    :sswitch_163
    const-string v0, "logo_30x30"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_16c

    goto :goto_1a5

    :cond_16c
    iget-object p1, v2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    goto :goto_1d6

    :sswitch_175
    const-string v0, "stream_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_17e

    goto :goto_1a5

    :cond_17e
    sget-object p1, Lng/j;->g:Lng/j;

    iput-object p1, v2, Ljh/j;->b:Lng/j;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Ljh/j;->j:Ljava/lang/String;

    goto :goto_1d6

    :sswitch_189
    const-string v0, "description"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_192

    goto :goto_1a5

    :cond_192
    iget-object p1, v2, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->b:Ljava/lang/String;

    goto :goto_1d6

    :sswitch_19f
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1a9

    :goto_1a5
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_1d6

    :cond_1a9
    sget-object v0, Lag/k;->a:Lcc/n;

    :try_start_1ab
    invoke-virtual {v1}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_1ae
    .catch Ljava/io/EOFException; {:try_start_1ab .. :try_end_1ae} :catch_1d4

    invoke-virtual {v1}, Landroid/util/JsonReader;->beginArray()V

    :goto_1b1
    invoke-virtual {v1}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_1d0

    new-instance v0, Ljh/j;

    sget-object v3, Lng/j;->d:Lng/j;

    invoke-direct {v0, v2, v3}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Ljh/s;

    invoke-direct {v3, v1, p1, v0}, Ljh/s;-><init>(Landroid/util/JsonReader;Ljava/lang/String;Ljh/j;)V

    invoke-static {v1, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object v3, v2, Ljh/j;->d:Lag/y;

    invoke-virtual {v3, v0}, Lag/y;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_1b1

    :cond_1d0
    invoke-virtual {v1}, Landroid/util/JsonReader;->endArray()V

    goto :goto_1d6

    :catch_1d4
    sget-object p1, Lag/g0;->c:Lcc/n;

    :goto_1d6
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1d9
    check-cast v2, Ljh/g$b;

    check-cast v1, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    const-string v0, "url"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_1f6

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Ljh/g$b;->a:Ljava/lang/String;

    goto :goto_1fb

    :cond_1f6
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    :goto_1fb
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_1fe
    check-cast v2, Ljh/j;

    check-cast v1, Ljava/util/ArrayList;

    check-cast p1, Ljh/j;

    iget-boolean v0, p1, Ljh/j;->n:Z

    if-eqz v0, :cond_20b

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_248

    :cond_20b
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget-object v0, v0, Lfg/c;->a:Ljava/lang/String;

    iget-object v3, v2, Ljh/j;->c:Lfg/c;

    iget-object v3, v3, Lfg/c;->a:Ljava/lang/String;

    invoke-static {v0, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_21c

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_248

    :cond_21c
    iget-object v0, p1, Ljh/j;->c:Lfg/c;

    iget v3, v0, Lfg/c;->j:I

    iget-object v2, v2, Ljh/j;->c:Lfg/c;

    iget v4, v2, Lfg/c;->j:I

    if-ge v3, v4, :cond_229

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_248

    :cond_229
    if-ne v3, v4, :cond_234

    iget v3, v0, Lfg/c;->k:I

    iget v4, v2, Lfg/c;->k:I

    if-ge v3, v4, :cond_234

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_248

    :cond_234
    iget v3, v0, Lfg/c;->k:I

    iget v4, v2, Lfg/c;->k:I

    if-ne v3, v4, :cond_243

    iget v0, v0, Lfg/c;->m:I

    iget v2, v2, Lfg/c;->m:I

    if-gt v0, v2, :cond_243

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_248

    :cond_243
    invoke-virtual {v1, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_248
    return-object p1

    nop

    :pswitch_data_24a
    .packed-switch 0x0
        :pswitch_1fe
        :pswitch_1d9
        :pswitch_af
    .end packed-switch

    :sswitch_data_254
    .sparse-switch
        -0x6f544c61 -> :sswitch_19f
        -0x66ca7c04 -> :sswitch_189
        -0x47317bd0 -> :sswitch_175
        -0x46e8ba3c -> :sswitch_163
        0x6942258 -> :sswitch_114
        0x229a3d82 -> :sswitch_f6
        0x5cd8f242 -> :sswitch_d3
        0x69fd4bd6 -> :sswitch_c0
    .end sparse-switch
.end method

###### Class jh.s (jh.s)
.class public final synthetic Ljh/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljh/j;

.field public final synthetic b:Landroid/util/JsonReader;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/lang/String;Ljh/j;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p3, p0, Ljh/s;->a:Ljh/j;

    iput-object p1, p0, Ljh/s;->b:Landroid/util/JsonReader;

    iput-object p2, p0, Ljh/s;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    iget-object v1, p0, Ljh/s;->a:Ljh/j;

    iget-object v2, p0, Ljh/s;->b:Landroid/util/JsonReader;

    const-string v3, "submenu"

    sparse-switch v0, :sswitch_data_f0

    goto/16 :goto_b7

    :sswitch_11
    const-string v0, "playlist_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1b

    goto/16 :goto_b7

    :cond_1b
    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2b

    sget-object p1, Lng/j;->f:Lng/j;

    iput-object p1, v1, Ljh/j;->b:Lng/j;

    goto/16 :goto_ec

    :cond_2b
    iput-object p1, v1, Ljh/j;->l:Ljava/lang/String;

    goto/16 :goto_ec

    :sswitch_2f
    const-string v0, "title"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_39

    goto/16 :goto_b7

    :cond_39
    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lvh/k;->b(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v0, "\n"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    const/4 v3, 0x6

    invoke-static {p1, v0, v2, v3}, Lxc/n;->X(Ljava/lang/CharSequence;[Ljava/lang/String;II)Ljava/util/List;

    move-result-object p1

    check-cast p1, Ljava/lang/Iterable;

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_58
    :goto_58
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_6e

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_58

    invoke-virtual {v2, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_58

    :cond_6e
    const/4 v6, 0x0

    const/16 v7, 0x3e

    const-string v3, " "

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v2 .. v7}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljh/j;->k(Ljava/lang/String;)V

    goto/16 :goto_ec

    :sswitch_7e
    const-string v0, "ident"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_87

    goto :goto_b7

    :cond_87
    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_ec

    :sswitch_8b
    const-string v0, "logo_30x30"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_94

    goto :goto_b7

    :cond_94
    iget-object p1, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lfg/c;->p:Ljava/lang/String;

    goto :goto_ec

    :sswitch_9d
    const-string v0, "stream_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_a6

    goto :goto_b7

    :cond_a6
    sget-object p1, Lng/j;->g:Lng/j;

    iput-object p1, v1, Ljh/j;->b:Lng/j;

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v1, Ljh/j;->j:Ljava/lang/String;

    goto :goto_ec

    :sswitch_b1
    invoke-virtual {p1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_bd

    :goto_b7
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_ec

    :cond_bd
    sget-object v0, Lag/k;->a:Lcc/n;

    :try_start_bf
    invoke-virtual {v2}, Landroid/util/JsonReader;->peek()Landroid/util/JsonToken;
    :try_end_c2
    .catch Ljava/io/EOFException; {:try_start_bf .. :try_end_c2} :catch_ea

    invoke-virtual {v2}, Landroid/util/JsonReader;->beginArray()V

    :goto_c5
    invoke-virtual {v2}, Landroid/util/JsonReader;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_e6

    new-instance v0, Ljh/j;

    sget-object v3, Lng/j;->d:Lng/j;

    invoke-direct {v0, v1, v3}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v3, Lag/k;->a:Lcc/n;

    new-instance v3, Lhh/d;

    iget-object v4, p0, Ljh/s;->c:Ljava/lang/String;

    invoke-direct {v3, v0, v2, v4, p1}, Lhh/d;-><init>(Ljh/j;Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v2, v3}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object v3, v1, Ljh/j;->d:Lag/y;

    invoke-virtual {v3, v0}, Lag/y;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_c5

    :cond_e6
    invoke-virtual {v2}, Landroid/util/JsonReader;->endArray()V

    goto :goto_ec

    :catch_ea
    sget-object p1, Lag/g0;->c:Lcc/n;

    :goto_ec
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :sswitch_data_f0
    .sparse-switch
        -0x6f544c61 -> :sswitch_b1
        -0x47317bd0 -> :sswitch_9d
        -0x46e8ba3c -> :sswitch_8b
        0x5f6a1f0 -> :sswitch_7e
        0x6942258 -> :sswitch_2f
        0x229a3d82 -> :sswitch_11
    .end sparse-switch
.end method
