###### Class vg.s0 (vg.s0)
.class public final synthetic Lvg/s0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkotlin/jvm/internal/a0;

.field public final synthetic c:Landroid/util/JsonReader;


# direct methods
.method public synthetic constructor <init>(Lkotlin/jvm/internal/a0;Landroid/util/JsonReader;Ljava/lang/String;I)V
    .registers 5

    iput p4, p0, Lvg/s0;->a:I

    iput-object p1, p0, Lvg/s0;->b:Lkotlin/jvm/internal/a0;

    iput-object p2, p0, Lvg/s0;->c:Landroid/util/JsonReader;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lvg/s0;->a:I

    iget-object v1, p0, Lvg/s0;->c:Landroid/util/JsonReader;

    iget-object v2, p0, Lvg/s0;->b:Lkotlin/jvm/internal/a0;

    check-cast p1, Ljava/lang/String;

    packed-switch v0, :pswitch_data_ba

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    sparse-switch v0, :sswitch_data_c0

    goto/16 :goto_83

    :sswitch_14
    const-string v0, "https_port"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_1d

    goto :goto_83

    :cond_1d
    iget-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->j:Ljava/lang/String;

    goto/16 :goto_91

    :sswitch_29
    const-string v0, "port"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_32

    goto :goto_83

    :cond_32
    iget-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->i:Ljava/lang/String;

    goto :goto_91

    :sswitch_3d
    const-string v0, "xui"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_46

    goto :goto_83

    :cond_46
    iget-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {v1}, Lag/k;->h(Landroid/util/JsonReader;)Z

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    goto :goto_91

    :sswitch_53
    const-string v0, "url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_5c

    goto :goto_83

    :cond_5c
    iget-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->h:Ljava/lang/String;

    goto :goto_91

    :sswitch_67
    const-string v0, "server_protocol"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_70

    goto :goto_83

    :cond_70
    iget-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->k:Ljava/lang/String;

    goto :goto_91

    :sswitch_7b
    const-string v0, "timezone"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_87

    :goto_83
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_91

    :cond_87
    iget-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast p1, Lvg/a1$a;

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lvg/a1$a;->l:Ljava/lang/String;

    :goto_91
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_94
    const-wide v3, 0x491000000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v3, 0x491500000000L

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b4

    invoke-virtual {v1}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_b7

    :cond_b4
    invoke-virtual {v1}, Landroid/util/JsonReader;->skipValue()V

    :goto_b7
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_ba
    .packed-switch 0x0
        :pswitch_94
    .end packed-switch

    :sswitch_data_c0
    .sparse-switch
        -0x7bc0b807 -> :sswitch_7b
        -0x7254f3ec -> :sswitch_67
        0x1c56f -> :sswitch_53
        0x1d10c -> :sswitch_3d
        0x349881 -> :sswitch_29
        0x6d472355 -> :sswitch_14
    .end sparse-switch
.end method
