###### Class fh.t (fh.t)
.class public final synthetic Lfh/t;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/t;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lfh/t;->a:I

    packed-switch v0, :pswitch_data_42

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const/4 p1, 0x1

    invoke-static {p2, p1}, Lstudio/scillarium/ottnavigator/c;->b0(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_10
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_20

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_21

    :cond_20
    const/4 p2, 0x0

    :goto_21
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 v2, 0x3e8

    int-to-long v2, v2

    div-long/2addr v0, v2

    long-to-int v1, v0

    iget p1, p1, Lfh/i0$b;->b:I

    sub-int/2addr v1, p1

    add-int/2addr v1, p2

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_38
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    iget-object p1, p1, Lfh/i0$b;->a:Log/a0$a;

    iget-object p1, p1, Log/a0$a;->h:Ljava/lang/String;

    return-object p1

    nop

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_38
        :pswitch_10
    .end packed-switch
.end method
