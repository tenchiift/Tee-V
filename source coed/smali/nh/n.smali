###### Class nh.n (nh.n)
.class public final synthetic Lnh/n;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(IILjava/lang/Object;)V
    .registers 4

    iput p2, p0, Lnh/n;->a:I

    iput-object p3, p0, Lnh/n;->c:Ljava/lang/Object;

    iput p1, p0, Lnh/n;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lnh/n;->a:I

    const/4 v1, 0x0

    iget v2, p0, Lnh/n;->b:I

    iget-object v3, p0, Lnh/n;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_60

    check-cast v3, Loh/p3;

    invoke-virtual {v3, v2, v1}, Loh/p3;->a(IZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_12
    check-cast v3, Lnh/o;

    iget-object v0, v3, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v3, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->o:Lnh/u;

    if-eqz v3, :cond_1b

    goto :goto_1c

    :cond_1b
    const/4 v3, 0x0

    :goto_1c
    invoke-virtual {v3}, Lnh/u;->g()Z

    move-result v3

    if-eqz v3, :cond_25

    const-string v3, "live"

    goto :goto_27

    :cond_25
    const-string v3, "archive"

    :goto_27
    const-wide v4, 0xbce600000000L

    sget-object v6, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v7, 0xbcfd00000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0xbd0200000000L

    invoke-static {v7, v8, v6}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    const/4 v7, 0x4

    new-array v7, v7, [Ljava/lang/Object;

    aput-object v5, v7, v1

    const/4 v1, 0x1

    aput-object v3, v7, v1

    const/4 v1, 0x2

    aput-object v6, v7, v1

    const/4 v1, 0x3

    aput-object v2, v7, v1

    invoke-static {v4, v7}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    invoke-virtual {v0}, Landroid/app/Activity;->finish()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_60
    .packed-switch 0x0
        :pswitch_12
    .end packed-switch
.end method
