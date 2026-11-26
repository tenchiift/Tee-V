###### Class fh.w (fh.w)
.class public final synthetic Lfh/w;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/w;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lfh/w;->a:I

    packed-switch v0, :pswitch_data_60

    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v0, 0x677300000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x677700000000L

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p2, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lah/b3;->h(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_24
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    iget p2, p1, Lfh/i0$b;->c:I

    iget p1, p1, Lfh/i0$b;->b:I

    sub-int/2addr p2, p1

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_32
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_42

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_43

    :cond_42
    const/4 p2, 0x0

    :goto_43
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd"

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

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_32
        :pswitch_24
    .end packed-switch
.end method
