###### Class fh.f0 (fh.f0)
.class public final synthetic Lfh/f0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/f0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lfh/f0;->a:I

    packed-switch v0, :pswitch_data_3e

    check-cast p1, Lnh/u;

    check-cast p2, Lsh/q1;

    sget-object v0, Lkg/g3;->y0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->t(Z)J

    move-result-wide v0

    long-to-int v1, v0

    if-ltz v1, :cond_21

    sget-object v0, Lah/x3;->a:Lcc/n;

    iget-object v0, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v1, Lag/a;

    const/16 v2, 0x8

    invoke-direct {v1, v2, p2, p1}, Lag/a;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0, v1}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    :cond_21
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_24
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_34

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_35

    :cond_34
    const/4 p2, 0x0

    :goto_35
    iget p1, p1, Lfh/i0$b;->c:I

    add-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_24
    .end packed-switch
.end method
