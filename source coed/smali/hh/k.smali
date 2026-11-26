###### Class hh.k (hh.k)
.class public final synthetic Lhh/k;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Lhh/k;->a:I

    iput-object p1, p0, Lhh/k;->b:Ljava/lang/Object;

    iput-object p2, p0, Lhh/k;->c:Ljava/lang/Object;

    iput-object p3, p0, Lhh/k;->d:Ljava/lang/Object;

    iput-object p4, p0, Lhh/k;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lhh/k;->a:I

    iget-object v1, p0, Lhh/k;->e:Ljava/lang/Object;

    iget-object v2, p0, Lhh/k;->d:Ljava/lang/Object;

    iget-object v3, p0, Lhh/k;->c:Ljava/lang/Object;

    iget-object v4, p0, Lhh/k;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_82

    move-object v6, v4

    check-cast v6, Lpc/a;

    move-object v7, v3

    check-cast v7, Lpc/a;

    move-object v8, v2

    check-cast v8, Lvh/h0$a;

    move-object v9, v1

    check-cast v9, Landroid/app/Activity;

    new-instance v5, Lnh/x;

    const/4 v10, 0x3

    invoke-direct/range {v5 .. v10}, Lnh/x;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v5}, Lag/g0;->d(Lpc/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_25
    check-cast v4, Landroid/app/Activity;

    check-cast v3, Lhh/k;

    check-cast v2, Lng/c;

    check-cast v1, Lpc/a;

    new-instance v0, Lsh/a3;

    sget-object v5, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v5

    const v6, 0x7f130147

    invoke-virtual {v5, v6}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x723b00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v6, 0x0

    const/16 v7, 0xe

    const/4 v8, 0x0

    invoke-direct {v0, v5, v8, v6, v7}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    new-instance v5, Lah/p1;

    const/4 v6, 0x7

    invoke-direct {v5, v3, v6}, Lah/p1;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lhh/p;

    const/4 v6, 0x5

    invoke-direct {v3, v6, v2, v1}, Lhh/p;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v4, v5, v3}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_5f
    check-cast v4, Lng/c;

    check-cast v3, Landroid/app/Activity;

    check-cast v2, Lpc/a;

    check-cast v1, Lpc/l;

    invoke-static {v4, v3, v2, v1}, Loh/u;->d(Lng/c;Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_6d
    check-cast v4, Lhh/o;

    check-cast v3, Lhh/o$a;

    check-cast v2, Lhh/n;

    move-object v5, v1

    check-cast v5, Lhh/z;

    new-instance v1, Lhh/g0;

    const/4 v6, 0x0

    const/4 v7, 0x0

    move-object v11, v4

    move-object v4, v2

    move-object v2, v11

    invoke-direct/range {v1 .. v7}, Lhh/g0;-><init>(Lhh/o;Lhh/o$a;Lhh/m$a;Lhh/z;Lhh/q;Lhh/r;)V

    return-object v1

    nop

    :pswitch_data_82
    .packed-switch 0x0
        :pswitch_6d
        :pswitch_5f
        :pswitch_25
    .end packed-switch
.end method
