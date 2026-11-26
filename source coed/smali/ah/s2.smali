###### Class ah.s2 (ah.s2)
.class public final synthetic Lah/s2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lah/s2;->a:I

    iput-object p1, p0, Lah/s2;->b:Ljava/lang/Object;

    iput-object p2, p0, Lah/s2;->c:Ljava/lang/Object;

    iput-object p3, p0, Lah/s2;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lah/s2;->a:I

    iget-object v1, p0, Lah/s2;->d:Ljava/lang/Object;

    iget-object v2, p0, Lah/s2;->c:Ljava/lang/Object;

    iget-object v3, p0, Lah/s2;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_88

    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Lvg/f;

    check-cast v1, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v4, 0x4da500000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x4da900000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_38

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance p1, Lcg/b;

    const/4 v0, 0x3

    invoke-direct {p1, v2, v3, v1, v0}, Lcg/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3, p1}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    goto :goto_3b

    :cond_38
    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :goto_3b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3e
    check-cast v3, Ldg/a;

    check-cast v2, Landroid/app/Activity;

    check-cast v1, Lpc/a;

    check-cast p1, Ljava/lang/String;

    iget-object v0, v3, Ldg/a;->e:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_7c

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/16 v0, 0x32

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v0, Lah/b3$k;

    invoke-direct {v0, v2, v3, v1}, Lah/b3$k;-><init>(Landroid/app/Activity;Ldg/a;Lpc/a;)V

    const-wide/16 v1, 0x0

    cmp-long v6, v4, v1

    if-gtz v6, :cond_71

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_7c

    :cond_71
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v0, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_7c
    :goto_7c
    iget-object v0, v3, Ldg/a;->e:Ljava/lang/String;

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_88
    .packed-switch 0x0
        :pswitch_3e
    .end packed-switch
.end method
