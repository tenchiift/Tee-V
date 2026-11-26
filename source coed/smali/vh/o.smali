###### Class vh.o (vh.o)
.class public final synthetic Lvh/o;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lvh/o;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Lvh/o;->a:I

    packed-switch v0, :pswitch_data_60

    sget-object v0, Lwh/p0$a;->a:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lwh/p0$a;->b:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    if-eqz v0, :cond_46

    if-eqz v1, :cond_46

    sget-object v2, Lwh/a;->a:Lwh/t0;

    sget-object v2, Lwh/a;->a:Lwh/t0;

    if-nez v2, :cond_2c

    new-instance v2, Lah/q0;

    const/16 v3, 0x19

    invoke-direct {v2, v3}, Lah/q0;-><init>(I)V

    new-instance v3, Lwh/m0;

    const/4 v4, 0x0

    invoke-direct {v3, v0, v1, v2, v4}, Lwh/m0;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;Lpc/a;)V

    invoke-static {v0, v1, v3}, Lwh/a;->b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V

    goto :goto_46

    :cond_2c
    new-instance v0, Lah/a3;

    const/16 v1, 0x16

    invoke-direct {v0, v1}, Lah/a3;-><init>(I)V

    const-wide v1, 0x1f400000000L

    sget-object v3, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v1, Lsh/e2;

    const/4 v2, 0x1

    invoke-direct {v1, v0, v2}, Lsh/e2;-><init>(Lpc/a;I)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    :cond_46
    :goto_46
    return-void

    :pswitch_47
    sget-object v0, Lsc/d;->a:Lsc/d$a;

    new-instance v1, Luc/i;

    const-wide/16 v2, 0x7d0

    const-wide/16 v4, 0x4e20

    invoke-direct {v1, v2, v3, v4, v5}, Luc/i;-><init>(JJ)V

    invoke-static {v0, v1}, Lh3/k;->d(Lsc/d;Luc/i;)J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V

    new-instance v0, Lvh/p$b;

    invoke-direct {v0}, Ljava/lang/NullPointerException;-><init>()V

    throw v0

    nop

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_47
    .end packed-switch
.end method
