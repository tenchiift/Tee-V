###### Class og.r (og.r)
.class public final synthetic Log/r;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Log/a0$a;


# direct methods
.method public synthetic constructor <init>(Log/a0$a;I)V
    .registers 3

    iput p2, p0, Log/r;->a:I

    iput-object p1, p0, Log/r;->b:Log/a0$a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Log/r;->a:I

    iget-object v1, p0, Log/r;->b:Log/a0$a;

    packed-switch v0, :pswitch_data_70

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    invoke-virtual {v2, v1}, Lah/i0;->o(Log/a0$a;)V

    sget-object v2, Lah/e2;->h:Lah/d5;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v3, Lah/w4;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v2, v1}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v3}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Log/y;

    invoke-direct {v0, v1}, Log/y;-><init>(Log/a0$a;)V

    invoke-static {v0}, Lah/d1;->b(Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2c
    iget-object v0, v1, Log/a0$a;->h:Ljava/lang/String;

    const/4 v1, 0x0

    if-nez v0, :cond_32

    goto :goto_6f

    :cond_32
    const-wide v2, 0x5b9800000000L

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x4

    invoke-static {v3, v2, v1}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v1

    const-wide v2, 0x5ba000000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v2, 0x5ba300000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v1, v2}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v2, 0x5ba600000000L

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v1, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v1

    :goto_6f
    return-object v1

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_2c
    .end packed-switch
.end method
