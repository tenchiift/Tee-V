###### Class ah.j1 (ah.j1)
.class public final synthetic Lah/j1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lah/j1;->a:I

    iput-object p1, p0, Lah/j1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lpc/l;Lzf/a;)V
    .registers 3

    const/4 p2, 0x2

    iput p2, p0, Lah/j1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/j1;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lah/j1;->a:I

    iget-object v1, p0, Lah/j1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_5a

    check-cast v1, Lpc/l;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    const-wide v2, 0x23100000000L

    sget-object p1, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v2, v3, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lwh/a;->b:Ljava/util/concurrent/Semaphore;

    invoke-virtual {p1}, Ljava/util/concurrent/Semaphore;->release()V

    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x23600000000L

    invoke-static {v2, v3}, Lxa/j;->a(J)V

    invoke-static {p2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_33
    check-cast v1, Landroid/app/Activity;

    check-cast p1, Lng/e;

    check-cast p2, Lng/h;

    invoke-static {v1, p1, p2}, Lvh/h0;->h(Landroid/app/Activity;Lng/e;Lng/h;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3f
    check-cast v1, Ljava/lang/String;

    check-cast p1, Lah/m1;

    check-cast p2, Landroid/util/JsonWriter;

    iget-object p1, p1, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {p1, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    if-eqz p1, :cond_56

    invoke-virtual {p2, v1}, Landroid/util/JsonWriter;->name(Ljava/lang/String;)Landroid/util/JsonWriter;

    move-result-object p2

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p2, p1}, Landroid/util/JsonWriter;->value(Ljava/lang/String;)Landroid/util/JsonWriter;

    :cond_56
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_3f
        :pswitch_33
    .end packed-switch
.end method
