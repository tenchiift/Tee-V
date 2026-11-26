###### Class ah.f1 (ah.f1)
.class public final synthetic Lah/f1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/f1;->a:I

    iput-object p1, p0, Lah/f1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lah/f1;->a:I

    iget-object v1, p0, Lah/f1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_a4

    check-cast v1, Lvh/r0;

    iget-object v0, v1, Lvh/r0;->b:Log/a0$a;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v2

    check-cast p2, Ljava/lang/Integer;

    invoke-virtual {p2}, Ljava/lang/Integer;->intValue()I

    move-result v3

    const/4 v4, 0x0

    const-wide/16 v5, 0x3e8

    if-nez v2, :cond_20

    if-nez v3, :cond_20

    move-object p1, v4

    goto :goto_41

    :cond_20
    if-gez v2, :cond_32

    invoke-static {p1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v2

    invoke-static {p2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide p1

    sub-long/2addr v2, p1

    div-long/2addr v2, v5

    long-to-int p1, v2

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    goto :goto_41

    :cond_32
    invoke-static {p1}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v2

    invoke-static {p2}, Lag/h0;->t(Ljava/lang/Integer;)J

    move-result-wide p1

    add-long/2addr p1, v2

    div-long/2addr p1, v5

    long-to-int p2, p1

    invoke-static {p2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    :goto_41
    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    if-nez p1, :cond_54

    iget-object p1, v0, Log/a0$a;->m:Lag/z;

    const-wide v2, 0xa2600000000L

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2, v4}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    goto :goto_72

    :cond_54
    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    const-wide v2, 0xa2a00000000L

    invoke-static {v2, v3, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v2

    long-to-double v5, v5

    mul-double v2, v2, v5

    double-to-long v2, v2

    const-string p1, "Timeout(ms="

    const-string v5, ")"

    invoke-static {p1, v2, v3, v5}, Landroidx/appcompat/app/s;->e(Ljava/lang/String;JLjava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p2, p1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    :goto_72
    invoke-static {v4}, Lvh/r0;->d(Lpc/a;)V

    invoke-virtual {v1}, Lvh/r0;->e()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_7b
    check-cast v1, Landroid/app/Activity;

    check-cast p1, Lng/c;

    check-cast p2, Lng/e;

    sget-object v0, Lvh/h0;->a:Ljava/util/concurrent/Semaphore;

    invoke-static {v1, p2, p1}, Lvh/h0;->i(Landroid/app/Activity;Lng/e;Lng/c;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_89
    check-cast v1, Ljava/lang/String;

    check-cast p1, Lah/m1;

    check-cast p2, Landroid/util/JsonWriter;

    iget-object p1, p1, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_a0

    invoke-virtual {p2, v1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object p2

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/Number;)Landroid/util/JsonWriter;

    :cond_a0
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_a4
    .packed-switch 0x0
        :pswitch_89
        :pswitch_7b
    .end packed-switch
.end method
