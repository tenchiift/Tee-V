###### Class vg.l (vg.l)
.class public final synthetic Lvg/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/util/JsonReader;

.field public final synthetic c:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljava/util/ArrayList;)V
    .registers 4

    const/4 v0, 0x1

    iput v0, p0, Lvg/l;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/l;->b:Landroid/util/JsonReader;

    iput-object p2, p0, Lvg/l;->c:Ljava/util/ArrayList;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/ArrayList;Landroid/util/JsonReader;)V
    .registers 4

    const/4 v0, 0x0

    iput v0, p0, Lvg/l;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvg/l;->c:Ljava/util/ArrayList;

    iput-object p2, p0, Lvg/l;->b:Landroid/util/JsonReader;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lvg/l;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, p0, Lvg/l;->c:Ljava/util/ArrayList;

    iget-object v3, p0, Lvg/l;->b:Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    packed-switch v0, :pswitch_data_5c

    const-wide v4, 0x497000000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x497500000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_30

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Llh/u;

    const/4 v1, 0x6

    invoke-direct {v0, v3, p1, v2, v1}, Llh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    goto :goto_33

    :cond_30
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_33
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_36
    const-wide v4, 0x53cc00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x53d000000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_55

    invoke-virtual {v3}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_58

    :cond_55
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_58
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_36
    .end packed-switch
.end method
