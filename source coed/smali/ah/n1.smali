###### Class ah.n1 (ah.n1)
.class public final synthetic Lah/n1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;I)V
    .registers 3

    iput p2, p0, Lah/n1;->a:I

    iput-object p1, p0, Lah/n1;->b:Ljava/lang/String;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lah/n1;->a:I

    iget-object v1, p0, Lah/n1;->b:Ljava/lang/String;

    packed-switch v0, :pswitch_data_40

    sget v0, Lstudio/scillarium/ottnavigator/AppStd;->j:I

    const/4 v0, 0x0

    const/4 v2, 0x6

    invoke-static {v2, v1, v0}, Lag/c0$a;->a(ILjava/lang/String;Ljava/lang/String;)Lag/c0;

    move-result-object v0

    const-wide v1, 0x6304fec3409a10bcL    # 9.904371332567513E168

    sget-object v3, Lxa/a;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    const-wide v1, 0x6304febe409a10bcL    # 9.904335341257157E168

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    sget-object v1, Log/h;->l:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lag/c0;->c(Lag/c0;Ljava/lang/String;)V

    iget-object v0, v0, Lag/c0;->a:Landroid/net/Uri$Builder;

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_39
    new-instance v0, Lah/r;

    invoke-direct {v0, v1}, Lah/r;-><init>(Ljava/lang/String;)V

    return-object v0

    nop

    :pswitch_data_40
    .packed-switch 0x0
        :pswitch_39
    .end packed-switch
.end method
