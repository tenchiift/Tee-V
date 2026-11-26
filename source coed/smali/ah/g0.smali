###### Class ah.g0 (ah.g0)
.class public final synthetic Lah/g0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/g0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lah/g0;->a:I

    packed-switch v0, :pswitch_data_80

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/c;->Z()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f
    check-cast p1, Lgc/f;

    check-cast p2, Lgc/f$b;

    invoke-interface {p2}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v0

    invoke-interface {p1, v0}, Lgc/f;->minusKey(Lgc/f$c;)Lgc/f;

    move-result-object p1

    sget-object v0, Lgc/g;->a:Lgc/g;

    if-ne p1, v0, :cond_20

    goto :goto_49

    :cond_20
    sget-object v1, Lgc/e$a;->a:Lgc/e$a;

    invoke-interface {p1, v1}, Lgc/f;->get(Lgc/f$c;)Lgc/f$b;

    move-result-object v2

    check-cast v2, Lgc/e;

    if-nez v2, :cond_31

    new-instance v0, Lgc/c;

    invoke-direct {v0, p1, p2}, Lgc/c;-><init>(Lgc/f;Lgc/f$b;)V

    :goto_2f
    move-object p2, v0

    goto :goto_49

    :cond_31
    invoke-interface {p1, v1}, Lgc/f;->minusKey(Lgc/f$c;)Lgc/f;

    move-result-object p1

    if-ne p1, v0, :cond_3e

    new-instance p1, Lgc/c;

    invoke-direct {p1, p2, v2}, Lgc/c;-><init>(Lgc/f;Lgc/f$b;)V

    move-object p2, p1

    goto :goto_49

    :cond_3e
    new-instance v0, Lgc/c;

    new-instance v1, Lgc/c;

    invoke-direct {v1, p1, p2}, Lgc/c;-><init>(Lgc/f;Lgc/f$b;)V

    invoke-direct {v0, v1, v2}, Lgc/c;-><init>(Lgc/f;Lgc/f$b;)V

    goto :goto_2f

    :goto_49
    return-object p2

    :pswitch_4a
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_5a

    sget-object p1, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p1

    goto :goto_5b

    :cond_5a
    const/4 p1, 0x0

    :goto_5b
    sget-object p2, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    sget-wide v2, Lag/g0;->a:J

    add-long/2addr v0, v2

    const/16 p2, 0x3e8

    int-to-long v2, p2

    div-long/2addr v0, v2

    long-to-int p2, v0

    add-int/2addr p2, p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_6f
    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/util/Set;

    instance-of p1, p2, Ljava/util/concurrent/CopyOnWriteArraySet;

    if-eqz p1, :cond_78

    goto :goto_7e

    :cond_78
    new-instance p1, Ljava/util/concurrent/CopyOnWriteArraySet;

    invoke-direct {p1, p2}, Ljava/util/concurrent/CopyOnWriteArraySet;-><init>(Ljava/util/Collection;)V

    move-object p2, p1

    :goto_7e
    return-object p2

    nop

    :pswitch_data_80
    .packed-switch 0x0
        :pswitch_6f
        :pswitch_4a
        :pswitch_f
    .end packed-switch
.end method
