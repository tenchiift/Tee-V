###### Class fh.x (fh.x)
.class public final synthetic Lfh/x;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/x;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lfh/x;->a:I

    packed-switch v0, :pswitch_data_70

    check-cast p1, Lnh/u;

    check-cast p2, Lsh/q1;

    iget-object p1, p2, Lsh/q1;->e:Lnh/u;

    iget-object p1, p1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    sget-object p2, Lah/p0;->a:Ljava/lang/Boolean;

    const/4 v0, 0x1

    if-eqz p2, :cond_17

    invoke-virtual {p2}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p2

    goto :goto_23

    :cond_17
    sget-object p2, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {p2, v0}, Lkg/g3;->l(Z)Z

    move-result p2

    invoke-static {p2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_23
    if-eqz p2, :cond_26

    goto :goto_30

    :cond_26
    sget-object p2, Lah/x3;->a:Lcc/n;

    new-instance p2, Lkg/n;

    invoke-direct {p2, p1, v0}, Lkg/n;-><init>(Landroid/app/Activity;I)V

    invoke-static {p1, p2}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    :goto_30
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_33
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    iget p2, p1, Lfh/i0$b;->c:I

    iget p1, p1, Lfh/i0$b;->b:I

    sub-int/2addr p2, p1

    div-int/lit8 p2, p2, 0x3c

    invoke-static {p2}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_43
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_53

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_54

    :cond_53
    const/4 p2, 0x0

    :goto_54
    new-instance v0, Ljava/text/SimpleDateFormat;

    const-string v1, "dd"

    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v2

    invoke-direct {v0, v1, v2}, Ljava/text/SimpleDateFormat;-><init>(Ljava/lang/String;Ljava/util/Locale;)V

    iget p1, p1, Lfh/i0$b;->c:I

    add-int/2addr p1, p2

    int-to-long p1, p1

    const-wide/16 v1, 0x3e8

    mul-long p1, p1, v1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/text/Format;->format(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_43
        :pswitch_33
    .end packed-switch
.end method
