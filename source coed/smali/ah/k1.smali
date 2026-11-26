###### Class ah.k1 (ah.k1)
.class public final synthetic Lah/k1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/k1;->a:I

    iput-object p1, p0, Lah/k1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lah/k1;->a:I

    packed-switch v0, :pswitch_data_7c

    iget-object v0, p0, Lah/k1;->b:Ljava/lang/Object;

    check-cast v0, Lvg/m;

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    const-wide v1, 0x53db00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x53df00000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x53e500000000L

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_41

    iget-object p1, v0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_34

    move-object v2, p1

    :cond_34
    const-wide v4, 0x53ee00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, p2}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_61

    :cond_41
    const-wide v4, 0x53f700000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {p1, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_67

    iget-object p1, v0, Log/m;->a:Log/a0$a;

    if-eqz p1, :cond_55

    move-object v2, p1

    :cond_55
    const-wide v4, 0x53ff00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v2, p1, p2}, Log/a0$a;->e(Ljava/lang/String;Ljava/lang/String;)V

    :goto_61
    invoke-virtual {v0}, Log/m;->A()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_69

    :cond_67
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_69
    return-object p1

    :pswitch_6a
    iget-object v0, p0, Lah/k1;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    check-cast p1, Ljava/util/HashMap;

    check-cast p2, Landroid/util/JsonReader;

    invoke-virtual {p2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v0, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_6a
    .end packed-switch
.end method
