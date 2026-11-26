###### Class fh.z (fh.z)
.class public final synthetic Lfh/z;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/z;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lfh/z;->a:I

    const-wide/16 v1, 0x3e8

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    const/4 v4, 0x0

    packed-switch v0, :pswitch_data_d2

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const/4 p1, 0x1

    const/4 v0, 0x5

    invoke-static {p2, v4, p1, v0}, Lstudio/scillarium/ottnavigator/c;->k0(Lstudio/scillarium/ottnavigator/c;ZZI)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_16
    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v0, 0x68aa00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x68ae00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-boolean p2, Lkg/v0$a;->l:Z

    if-eqz p2, :cond_63

    sget-object p2, Lfh/n;->b:Lcg/z;

    invoke-virtual {p2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p2

    if-nez p2, :cond_38

    const/4 p2, 0x0

    goto :goto_40

    :cond_38
    invoke-static {p2}, Lag/k;->j(Ljava/lang/String;)Ljava/util/Map;

    move-result-object p2

    invoke-static {p2}, Lfh/n;->a(Ljava/util/Map;)Lfh/n$a;

    move-result-object p2

    :goto_40
    if-eqz p2, :cond_63

    iget-object v0, p2, Lfh/n$a;->e:Ljava/lang/String;

    if-eqz v0, :cond_50

    new-instance v1, Lkg/m2;

    const/16 v2, 0x15

    invoke-direct {v1, v2}, Lkg/m2;-><init>(I)V

    invoke-static {v0, v1}, Lbg/f;->d(Ljava/lang/String;Lpc/l;)V

    :cond_50
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object p2, p2, Lfh/n$a;->d:Ljava/lang/String;

    invoke-static {p2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object p2

    const-wide v0, 0x68bb00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p2, p1}, Lvh/m1;->u(Landroid/net/Uri;Landroid/app/Activity;)V

    :cond_63
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_66
    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v0, 0x675b00000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x676800000000L

    invoke-static {v0, v1, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/c;->a0()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_80
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_8f

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result v4

    :cond_8f
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "yyyy"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {p2, v0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget p1, p1, Lfh/i0$b;->c:I

    add-int/2addr p1, v4

    int-to-long v3, p1

    mul-long v3, v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_a9
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_b8

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result v4

    :cond_b8
    new-instance p2, Ljava/text/SimpleDateFormat;

    const-string v0, "HH"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v3

    invoke-direct {p2, v0, v3}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget p1, p1, Lfh/i0$b;->c:I

    add-int/2addr p1, v4

    int-to-long v3, p1

    mul-long v3, v3, v1

    invoke-static {v3, v4}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {p2, p1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_d2
    .packed-switch 0x0
        :pswitch_a9
        :pswitch_80
        :pswitch_66
        :pswitch_16
    .end packed-switch
.end method
