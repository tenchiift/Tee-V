###### Class mg.c (mg.c)
.class public final synthetic Lmg/c;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lmg/c;->a:I

    iput-object p1, p0, Lmg/c;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lmg/c;->a:I

    const/4 v1, -0x1

    iget-object v2, p0, Lmg/c;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_9c

    check-cast v2, Lwh/e;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v3, Lwh/n;

    invoke-direct {v3, p1, v2}, Lwh/n;-><init>(ZLwh/e;)V

    const-wide/16 v4, 0x0

    cmp-long p1, v0, v4

    if-gtz p1, :cond_31

    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_3c

    :cond_31
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {p1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/os/Handler;

    invoke-virtual {p1, v3, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_3c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3f
    check-cast v2, Lkotlin/jvm/internal/y;

    check-cast p1, Ljava/lang/String;

    const-wide v3, 0x3da800000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v3, v4, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget v3, v2, Lkotlin/jvm/internal/y;->a:I

    const/4 v4, 0x0

    if-lez v3, :cond_67

    const-wide v5, 0x3daa00000000L

    invoke-static {v5, v6, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0, v4}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result p1

    if-nez p1, :cond_67

    iget p1, v2, Lkotlin/jvm/internal/y;->a:I

    add-int/2addr p1, v1

    iput p1, v2, Lkotlin/jvm/internal/y;->a:I

    const/4 v4, 0x1

    :cond_67
    invoke-static {v4}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_6c
    check-cast v2, Loh/p1;

    check-cast p1, Lkg/k;

    new-instance p1, Lsh/x;

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-direct {p1, v0}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v0, Log/h0;

    const/4 v1, 0x2

    invoke-direct {v0, v1, v2, p1}, Log/h0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v0}, Lag/g0;->d(Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_85
    check-cast v2, Ljava/util/ArrayList;

    check-cast p1, Ljava/lang/String;

    invoke-virtual {v2, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_8f
    check-cast v2, Lkotlin/jvm/internal/w;

    check-cast p1, Lsh/h$c;

    iget-boolean v0, v2, Lkotlin/jvm/internal/w;->a:Z

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_9c
    .packed-switch 0x0
        :pswitch_8f
        :pswitch_85
        :pswitch_6c
        :pswitch_3f
    .end packed-switch
.end method
