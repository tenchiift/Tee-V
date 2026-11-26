###### Class cg.q (cg.q)
.class public final synthetic Lcg/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lcg/q;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lcg/q;->a:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_cc

    check-cast p1, Lag/n;

    check-cast p2, Lng/e;

    invoke-static {p1, p2}, Lmg/v;->a(Lag/n;Lng/e;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_10
    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v0, 0x67d600000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x67da00000000L

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v0

    if-eqz v0, :cond_3d

    new-instance p2, Landroid/content/Intent;

    const-class v0, Lstudio/scillarium/ottnavigator/StudioActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p1, p2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_56

    :cond_3d
    sget-boolean v0, Lvh/m1;->a:Z

    const v0, 0x7f1301de

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x67e800000000L

    invoke-static {v1, v2, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 p2, 0x0

    invoke-static {p1, v0, p2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    :goto_56
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_59
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_68

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result v1

    :cond_68
    sget-object p2, Lvh/n;->a:Lag/x;

    iget p1, p1, Lfh/i0$b;->b:I

    add-int/2addr p1, v1

    int-to-long p1, p1

    const-wide/16 v0, 0x3e8

    mul-long p1, p1, v0

    sget-object v0, Lvh/n;->b:Lag/x;

    iget-object v0, v0, Lag/x;->b:Lag/x$a;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/text/SimpleDateFormat;

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_85
    check-cast p1, Loe/m;

    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Byte;->byteValue()B

    move-result p2

    const/4 v0, 0x3

    if-ge p2, v0, :cond_b1

    invoke-virtual {p1}, Loe/m;->F()S

    move-result p2

    if-gtz p2, :cond_9e

    new-instance p1, Lcg/s;

    new-array p2, v1, [B

    invoke-direct {p1, p2}, Lcg/s;-><init>([B)V

    goto :goto_ca

    :cond_9e
    new-array v0, p2, [B

    :goto_a0
    if-ge v1, p2, :cond_ab

    invoke-virtual {p1}, Loe/m;->v()B

    move-result v2

    aput-byte v2, v0, v1

    add-int/lit8 v1, v1, 0x1

    goto :goto_a0

    :cond_ab
    new-instance p1, Lcg/s;

    invoke-direct {p1, v0}, Lcg/s;-><init>([B)V

    goto :goto_ca

    :cond_b1
    invoke-virtual {p1}, Loe/m;->s()I

    move-result p2

    if-nez p2, :cond_bf

    new-instance p1, Lcg/s;

    new-array p2, v1, [B

    invoke-direct {p1, p2}, Lcg/s;-><init>([B)V

    goto :goto_ca

    :cond_bf
    new-instance v0, Lcg/s;

    new-array p2, p2, [B

    invoke-virtual {p1, p2}, Loe/m;->p([B)V

    invoke-direct {v0, p2}, Lcg/s;-><init>([B)V

    move-object p1, v0

    :goto_ca
    return-object p1

    nop

    :pswitch_data_cc
    .packed-switch 0x0
        :pswitch_85
        :pswitch_59
        :pswitch_10
    .end packed-switch
.end method
