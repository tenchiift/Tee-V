###### Class vg.d1 (vg.d1)
.class public final synthetic Lvg/d1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lvh/r0;


# direct methods
.method public synthetic constructor <init>(ILvh/r0;)V
    .registers 3

    iput p1, p0, Lvg/d1;->a:I

    iput-object p2, p0, Lvg/d1;->b:Lvh/r0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lvg/d1;->a:I

    iget-object v1, p0, Lvg/d1;->b:Lvh/r0;

    packed-switch v0, :pswitch_data_44

    invoke-virtual {v1}, Lvh/r0;->c()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_d
    move-object v0, v1

    iget-object v1, v0, Lvh/r0;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130020

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    const-wide v3, 0x99300000000L

    sget-object v5, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v5}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    new-instance v6, Lvh/o0;

    const/4 v3, 0x0

    invoke-direct {v6, v3, v0}, Lvh/o0;-><init>(ILvh/r0;)V

    new-instance v7, Lvh/p0;

    invoke-direct {v7, v3, v0}, Lvh/p0;-><init>(ILvh/r0;)V

    const/16 v8, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    const/4 v5, 0x0

    invoke-static/range {v1 .. v8}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3d
    move-object v0, v1

    invoke-virtual {v0}, Lvh/r0;->e()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_44
    .packed-switch 0x0
        :pswitch_3d
        :pswitch_d
    .end packed-switch
.end method
