###### Class oh.r1 (oh.r1)
.class public final synthetic Loh/r1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Loh/r1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Loh/r1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 5

    iget v0, p0, Loh/r1;->a:I

    packed-switch v0, :pswitch_data_5c

    check-cast p1, Ljava/lang/Runnable;

    const-wide v0, 0x467d00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_17
    check-cast p1, Landroid/view/View;

    new-instance v0, Lth/c$a;

    invoke-direct {v0, p1}, Lth/c$a;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_1f
    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_22
    check-cast p1, Landroid/view/View;

    new-instance v0, Lsh/r2$b;

    invoke-direct {v0, p1}, Lsh/r2$b;-><init>(Landroid/view/View;)V

    return-object v0

    :pswitch_2a
    check-cast p1, Lnh/u;

    sget-boolean v0, Lkg/v0$a;->q:Z

    if-eqz v0, :cond_44

    sget-object v0, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->f()Z

    move-result v0

    if-eqz v0, :cond_44

    iget-object p1, p1, Lnh/u;->t:Ljava/util/List;

    check-cast p1, Ljava/util/Collection;

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_44

    const/4 p1, 0x1

    goto :goto_45

    :cond_44
    const/4 p1, 0x0

    :goto_45
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_4a
    check-cast p1, Lah/d1$a;

    invoke-interface {p1}, Lah/d1$a;->i()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_52
    check-cast p1, Lkg/k;

    new-instance p1, Lgg/a;

    const/16 v0, 0x66

    invoke-direct {p1, v0}, Lgg/a;-><init>(I)V

    return-object p1

    :pswitch_data_5c
    .packed-switch 0x0
        :pswitch_52
        :pswitch_4a
        :pswitch_2a
        :pswitch_22
        :pswitch_1f
        :pswitch_17
    .end packed-switch
.end method
