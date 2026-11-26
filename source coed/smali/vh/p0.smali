###### Class vh.p0 (vh.p0)
.class public final synthetic Lvh/p0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lvh/r0;


# direct methods
.method public synthetic constructor <init>(ILvh/r0;)V
    .registers 3

    iput p1, p0, Lvh/p0;->a:I

    iput-object p2, p0, Lvh/p0;->b:Lvh/r0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lvh/p0;->a:I

    packed-switch v0, :pswitch_data_52

    iget-object v0, p0, Lvh/p0;->b:Lvh/r0;

    new-instance v1, Lsh/x;

    iget-object v2, v0, Lvh/r0;->a:Landroid/app/Activity;

    invoke-direct {v1, v2}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v2, Lah/z3;

    const/16 v3, 0xd

    invoke-direct {v2, v3, v0, v1}, Lah/z3;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v2}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1b
    iget-object v0, p0, Lvh/p0;->b:Lvh/r0;

    iget-object v0, v0, Lvh/r0;->b:Log/a0$a;

    iget-object v0, v0, Log/a0$a;->m:Lag/z;

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    const-wide v2, 0x98b00000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x99000000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v2, v1}, Lag/z;->i(Ljava/lang/Object;Ljava/lang/Object;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    sget-object v0, Log/a0;->a:Log/a0;

    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lkg/g3$a;->f()Landroid/content/SharedPreferences;

    move-result-object v0

    sget-object v1, Log/a0;->b:Ljava/lang/Object;

    invoke-static {v1}, Log/a0;->q(Ljava/util/List;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Log/a0;->k(Landroid/content/SharedPreferences;Ljava/lang/String;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_52
    .packed-switch 0x0
        :pswitch_1b
    .end packed-switch
.end method
