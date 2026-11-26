###### Class cg.j (cg.j)
.class public final synthetic Lcg/j;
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

    iput p4, p0, Lcg/j;->a:I

    iput-object p1, p0, Lcg/j;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcg/j;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcg/j;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Lkotlin/jvm/internal/a0;Ljava/lang/String;)V
    .registers 5

    const/4 p4, 0x2

    iput p4, p0, Lcg/j;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcg/j;->b:Ljava/lang/Object;

    iput-object p2, p0, Lcg/j;->c:Ljava/lang/Object;

    iput-object p3, p0, Lcg/j;->d:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lcg/j;->a:I

    iget-object v1, p0, Lcg/j;->d:Ljava/lang/Object;

    iget-object v2, p0, Lcg/j;->c:Ljava/lang/Object;

    iget-object v3, p0, Lcg/j;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_106

    check-cast v3, Lkotlin/jvm/internal/a0;

    check-cast v2, Landroid/util/JsonReader;

    check-cast v1, Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/lang/String;

    const-wide v4, 0xc800000000L

    sget-object v0, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0xd000000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-static {p1, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_3b

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v1, 0xd500000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_66

    :cond_3b
    const-wide v3, 0xe500000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_59

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0xea00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iput-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_66

    :cond_59
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0xfa00000000L

    invoke-static {v0, v1}, Lxa/j;->a(J)V

    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    :goto_66
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_69
    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/String;

    const-wide v4, 0x496600000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v4, Lvg/u0$b;

    invoke-direct {v4}, Lvg/u0$b;-><init>()V

    invoke-virtual {v1, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const-wide v5, 0x496b00000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_9d

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Lah/m3;

    invoke-direct {v0, v4, v3, v2, p1}, Lah/m3;-><init>(Lvg/u0$b;Landroid/util/JsonReader;Ljava/lang/String;Ljava/lang/String;)V

    invoke-static {v3, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_a0

    :cond_9d
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_a0
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a3
    check-cast v3, Lorg/json/JSONObject;

    check-cast v2, Lcg/l;

    check-cast v1, Lmg/q;

    check-cast p1, Ljava/lang/String;

    const-string v0, "PS"

    const/4 v4, 0x0

    :try_start_ae
    const-string v5, "<none>"

    invoke-static {p1, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_bb

    iget-object v0, v2, Lcg/l;->a:Ljava/lang/String;

    goto :goto_d1

    :catch_b9
    move-exception p1

    goto :goto_100

    :cond_bb
    iget-object v5, v2, Lcg/l;->a:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "/"

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    :goto_d1
    invoke-virtual {v3, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_de

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_105

    :cond_de
    invoke-virtual {v1, v2, v0}, Lmg/q;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    if-eqz v1, :cond_ee

    new-instance v0, Lcg/w;

    const/16 v3, 0xb

    invoke-direct {v0, v4, v1, v4, v3}, Lcg/w;-><init>(Lfg/c;Ljava/util/Map;Lcg/r;I)V

    goto :goto_f7

    :cond_ee
    const/4 v1, 0x0

    invoke-static {v0, v1}, Landroid/util/Base64;->decode(Ljava/lang/String;I)[B

    move-result-object v0

    invoke-static {v0}, Lcg/w$a;->a([B)Lcg/w;

    move-result-object v0

    :goto_f7
    if-nez v0, :cond_fc

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_105

    :cond_fc
    invoke-static {v2, v0, p1}, Lcg/k;->i(Lcg/l;Lcg/w;Ljava/lang/String;)V
    :try_end_ff
    .catch Ljava/lang/Exception; {:try_start_ae .. :try_end_ff} :catch_b9

    goto :goto_103

    :goto_100
    invoke-static {p1, v4}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_103
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_105
    return-object p1

    :pswitch_data_106
    .packed-switch 0x0
        :pswitch_a3
        :pswitch_69
    .end packed-switch
.end method
