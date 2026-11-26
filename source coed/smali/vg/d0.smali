###### Class vg.d0 (vg.d0)
.class public final synthetic Lvg/d0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/util/JsonReader;

.field public final synthetic c:Lvg/h0;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Lvg/h0;I)V
    .registers 4

    iput p3, p0, Lvg/d0;->a:I

    iput-object p1, p0, Lvg/d0;->b:Landroid/util/JsonReader;

    iput-object p2, p0, Lvg/d0;->c:Lvg/h0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lvg/d0;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    iget-object v2, p0, Lvg/d0;->c:Lvg/h0;

    iget-object v3, p0, Lvg/d0;->b:Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    packed-switch v0, :pswitch_data_60

    const-wide v4, 0x3d8700000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x3d8c00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_30

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lvg/d0;

    const/4 v0, 0x0

    invoke-direct {p1, v3, v2, v0}, Lvg/d0;-><init>(Landroid/util/JsonReader;Lvg/h0;I)V

    invoke-static {v3, p1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_33

    :cond_30
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_33
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_36
    const-wide v4, 0x3d7d00000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x3d8200000000L

    invoke-static {v4, v5, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5a

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lah/z3;

    const/16 v0, 0xc

    invoke-direct {p1, v0, v3, v2}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v3, p1}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    goto :goto_5d

    :cond_5a
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_5d
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_36
    .end packed-switch
.end method
