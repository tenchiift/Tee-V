###### Class fh.a0 (fh.a0)
.class public final synthetic Lfh/a0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/a0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lfh/a0;->a:I

    packed-switch v0, :pswitch_data_7c

    check-cast p1, Lwh/t0$b;

    check-cast p2, Lwh/t0$b;

    iget-object p1, p1, Lwh/t0$b;->a:Ljava/lang/String;

    iget-object p2, p2, Lwh/t0$b;->a:Ljava/lang/String;

    invoke-static {p1, p2}, Lah/i5;->b(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_16
    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const/4 p1, 0x3

    invoke-static {p2, p1}, Lstudio/scillarium/ottnavigator/c;->b0(Lstudio/scillarium/ottnavigator/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_21
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_31

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_32

    :cond_31
    const/4 p2, 0x0

    :goto_32
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "MM"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget p1, p1, Lfh/i0$b;->b:I

    add-int/2addr p1, p2

    int-to-long p1, p1

    const-wide/16 v1, 0x3e8

    mul-long p1, p1, v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_4e
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_5e

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_5f

    :cond_5e
    const/4 p2, 0x0

    :goto_5f
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "mm"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget p1, p1, Lfh/i0$b;->b:I

    add-int/2addr p1, p2

    int-to-long p1, p1

    const-wide/16 v1, 0x3e8

    mul-long p1, p1, v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_7c
    .packed-switch 0x0
        :pswitch_4e
        :pswitch_21
        :pswitch_16
    .end packed-switch
.end method
