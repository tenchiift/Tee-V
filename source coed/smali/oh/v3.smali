###### Class oh.v3 (oh.v3)
.class public final synthetic Loh/v3;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Loh/v3;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Loh/v3;->a:I

    packed-switch v0, :pswitch_data_6e

    check-cast p1, Lkg/k;

    new-instance v0, Lwh/e;

    iget-object v1, p1, Lkg/k;->a:Landroid/app/Activity;

    iget-object p1, p1, Lkg/k;->j:Lpc/a;

    invoke-direct {v0, v1, p1}, Lwh/e;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_13
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x10

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_1d
    check-cast p1, Ljava/io/InputStream;

    if-eqz p1, :cond_24

    invoke-static {p1}, Lvh/a0;->c(Ljava/io/InputStream;)V

    :cond_24
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_27
    check-cast p1, Lng/h;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2c
    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_33
    move-object v1, p1

    check-cast v1, Lnh/u;

    new-instance v0, Lsh/o0;

    iget-object v4, v1, Lnh/u;->b:Lng/e;

    const/16 v5, 0xc

    const/4 v2, 0x5

    const/4 v3, 0x0

    invoke-direct/range {v0 .. v5}, Lsh/o0;-><init>(Lnh/u;ILng/c;Lng/e;I)V

    iget-object p1, v1, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    invoke-virtual {v0, p1}, Lsh/o0;->a(Landroid/app/Activity;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_49
    check-cast p1, Lnh/u;

    invoke-virtual {p1}, Lnh/u;->g()Z

    move-result v0

    if-eqz v0, :cond_61

    iget-object p1, p1, Lnh/u;->b:Lng/e;

    iget-boolean p1, p1, Lng/e;->k:Z

    if-eqz p1, :cond_61

    sget-object p1, Lkg/g3;->B1:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_61

    goto :goto_62

    :cond_61
    const/4 v0, 0x0

    :goto_62
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_67
    check-cast p1, Ljh/j;

    iget-object p1, p1, Ljh/j;->c:Lfg/c;

    iget-object p1, p1, Lfg/c;->a:Ljava/lang/String;

    return-object p1

    :pswitch_data_6e
    .packed-switch 0x0
        :pswitch_67
        :pswitch_49
        :pswitch_33
        :pswitch_2c
        :pswitch_27
        :pswitch_1d
        :pswitch_13
    .end packed-switch
.end method
