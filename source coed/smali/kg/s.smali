###### Class kg.s (kg.s)
.class public final synthetic Lkg/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;


# direct methods
.method public synthetic constructor <init>(Lkg/k;I)V
    .registers 3

    iput p2, p0, Lkg/s;->a:I

    iput-object p1, p0, Lkg/s;->b:Lkg/k;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lkg/s;->a:I

    iget-object v1, p0, Lkg/s;->b:Lkg/k;

    packed-switch v0, :pswitch_data_60

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v2, Lkg/g3;->e1:Lkg/g3;

    const-string v3, "app-scoped"

    invoke-static {v0, v2, v3}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    const/16 v0, 0x1f4

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    sget-object v2, Lah/e2;->a:Lah/e2;

    new-instance v3, Lah/s;

    const/4 v4, 0x0

    invoke-direct {v3, v4}, Lah/s;-><init>(I)V

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v0, v3}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v0, Lvh/t$d;

    invoke-direct {v0, v1}, Lvh/t$d;-><init>(Lkg/k;)V

    const-wide/16 v4, 0x0

    cmp-long v1, v2, v4

    if-gtz v1, :cond_46

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_51

    :cond_46
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_51
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_54
    invoke-static {v1}, Lkg/n1;->a(Lkg/k;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5a
    invoke-static {v1}, Lkg/d0;->b(Lkg/k;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_5a
        :pswitch_54
    .end packed-switch
.end method
