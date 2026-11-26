###### Class og.q (og.q)
.class public final synthetic Log/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Log/q;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Log/q;->a:I

    packed-switch v0, :pswitch_data_74

    return-object p1

    :pswitch_6
    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_d
    check-cast p1, Landroid/view/View;

    new-instance v0, Lsh/p3$k;

    invoke-direct {v0, p1}, Lsh/p3$k;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_15
    check-cast p1, Lnh/u;

    new-instance p1, Lcc/o;

    const/16 v0, 0x13f

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_24
    check-cast p1, Lnh/u;

    new-instance v0, Lsh/q1;

    invoke-direct {v0, p1}, Lsh/q1;-><init>(Lnh/u;)V

    const/4 p1, 0x1

    invoke-virtual {v0, p1}, Lsh/q1;->w(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_32
    check-cast p1, Log/a0$a;

    new-instance p1, Lvg/t;

    invoke-direct {p1}, Lvg/t;-><init>()V

    return-object p1

    :pswitch_3a
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5ab000000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/c0;

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p1, v0, v0, v0, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    sget-object v0, Lfh/a;->e:Lfh/a$f;

    iput-object v0, p1, Lvg/x;->i:Lfh/a;

    return-object p1

    :pswitch_53
    check-cast p1, Log/a0$a;

    const-wide v0, 0x5a5900000000L

    sget-object p1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance p1, Lvg/o;

    const/4 v0, 0x0

    const/16 v1, 0xf

    invoke-direct {p1, v0, v0, v0, v1}, Lvg/x;-><init>(Ljava/lang/Integer;Ljava/lang/Integer;Lpc/a;I)V

    const/4 v0, 0x1

    iput-boolean v0, p1, Lvg/x;->f:Z

    const-wide/high16 v0, 0x4065000000000000L    # 168.0

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v0

    iput-object v0, p1, Lvg/x;->g:Ljava/lang/Double;

    return-object p1

    nop

    :pswitch_data_74
    .packed-switch 0x0
        :pswitch_53
        :pswitch_3a
        :pswitch_32
        :pswitch_24
        :pswitch_15
        :pswitch_d
        :pswitch_6
    .end packed-switch
.end method
