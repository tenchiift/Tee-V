###### Class fh.c0 (fh.c0)
.class public final synthetic Lfh/c0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/c0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lfh/c0;->a:I

    packed-switch v0, :pswitch_data_90

    check-cast p1, Lqg/d;

    check-cast p2, Lqg/d;

    iget-object v0, p1, Lqg/d;->f:Lcc/j;

    iget-object v1, p2, Lqg/d;->f:Lcc/j;

    if-eqz v0, :cond_29

    if-eqz v1, :cond_29

    iget-object v0, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Number;

    invoke-virtual {v0}, Ljava/lang/Number;->intValue()I

    move-result v0

    iget-object v1, v1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Ljava/lang/Number;

    invoke-virtual {v1}, Ljava/lang/Number;->intValue()I

    move-result v1

    if-ge v0, v1, :cond_25

    const/4 p1, -0x1

    goto :goto_31

    :cond_25
    if-le v0, v1, :cond_29

    const/4 p1, 0x1

    goto :goto_31

    :cond_29
    iget p1, p1, Lqg/d;->a:I

    iget p2, p2, Lqg/d;->a:I

    invoke-static {p1, p2}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p1

    :goto_31
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_36
    check-cast p1, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide v0, 0x668d00000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v0, 0x669100000000L

    invoke-static {v0, v1, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p2, Lsh/w;

    new-instance v0, Lth/h;

    invoke-direct {v0, p1}, Lth/h;-><init>(Landroid/app/Activity;)V

    new-instance v1, Lch/m;

    const/4 v2, 0x2

    invoke-direct {v1, p1, v2}, Lch/m;-><init>(Ljava/lang/Object;I)V

    const/4 v3, 0x0

    invoke-direct {p2, v0, v3, v1, v2}, Lsh/w;-><init>(Lth/o;Lpc/p;Lpc/l;I)V

    invoke-virtual {p2, p1}, Lsh/w;->m(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_63
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_73

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_74

    :cond_73
    const/4 p2, 0x0

    :goto_74
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "ss"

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

    :pswitch_data_90
    .packed-switch 0x0
        :pswitch_63
        :pswitch_36
    .end packed-switch
.end method
