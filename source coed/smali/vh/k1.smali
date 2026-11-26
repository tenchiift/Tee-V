###### Class vh.k1 (vh.k1)
.class public final synthetic Lvh/k1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/l;


# direct methods
.method public synthetic constructor <init>(Lpc/l;)V
    .registers 3

    const/4 v0, 0x0

    iput v0, p0, Lvh/k1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/k1;->b:Lpc/l;

    return-void
.end method

.method public synthetic constructor <init>(Lpc/l;Lzf/a;)V
    .registers 3

    const/4 p2, 0x1

    iput p2, p0, Lvh/k1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/k1;->b:Lpc/l;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lvh/k1;->a:I

    iget-object v1, p0, Lvh/k1;->b:Lpc/l;

    check-cast p1, Ljava/lang/String;

    packed-switch v0, :pswitch_data_32

    const-wide v2, 0x23e00000000L

    sget-object v0, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lwh/a;->b:Ljava/util/concurrent/Semaphore;

    invoke-virtual {v0}, Ljava/util/concurrent/Semaphore;->release()V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const-wide v2, 0x24300000000L

    invoke-static {v2, v3}, Lxa/j;->a(J)V

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-interface {v1, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2c
    invoke-interface {v1, p1}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_32
    .packed-switch 0x0
        :pswitch_2c
    .end packed-switch
.end method
