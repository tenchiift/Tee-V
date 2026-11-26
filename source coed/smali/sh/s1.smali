###### Class sh.s1 (sh.s1)
.class public final synthetic Lsh/s1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/s1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lsh/s1;->a:I

    const/4 v1, 0x0

    const/4 v2, 0x1

    packed-switch v0, :pswitch_data_42

    check-cast p1, Lah/d1$a;

    invoke-interface {p1}, Lah/d1$a;->p()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f
    if-nez p1, :cond_12

    const/4 v1, 0x1

    :cond_12
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_17
    check-cast p1, Landroid/view/View;

    new-instance v0, Lth/h$a;

    invoke-direct {v0, p1}, Lth/h$a;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_1f
    check-cast p1, Lng/h;

    invoke-virtual {p1}, Lng/h;->k()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_26
    check-cast p1, Landroid/view/View;

    new-instance v0, Lsh/p3$k;

    invoke-direct {v0, p1}, Lsh/p3$k;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_2e
    check-cast p1, Lnh/u;

    sget-boolean p1, Lkg/v0$a;->q:Z

    if-eqz p1, :cond_3d

    sget-object p1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result p1

    if-eqz p1, :cond_3d

    const/4 v1, 0x1

    :cond_3d
    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_42
    .packed-switch 0x0
        :pswitch_2e
        :pswitch_26
        :pswitch_1f
        :pswitch_17
        :pswitch_f
    .end packed-switch
.end method
