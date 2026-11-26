###### Class jg.t (jg.t)
.class public final synthetic Ljg/t;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;I)V
    .registers 3

    iput p2, p0, Ljg/t;->a:I

    iput-object p1, p0, Ljg/t;->b:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    iget v0, p0, Ljg/t;->a:I

    iget-object v1, p0, Ljg/t;->b:Landroid/app/Activity;

    packed-switch v0, :pswitch_data_5a

    check-cast p1, Lng/h;

    new-instance v0, Lsh/r;

    invoke-direct {v0, p1, v1}, Lsh/r;-><init>(Lng/h;Landroid/app/Activity;)V

    invoke-virtual {v0}, Lsh/r;->a()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_14
    check-cast p1, Ljava/lang/String;

    sget-object v0, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    sget-object v0, Lah/x3;->a:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    const/4 v2, 0x1

    if-nez v0, :cond_2c

    goto :goto_38

    :cond_2c
    sget-object v0, Lkg/g3;->W:Lkg/g3;

    invoke-virtual {v0}, Lkg/g3;->v()Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_47

    :goto_38
    sget-object v0, Lkg/g3;->d0:Lkg/g3;

    invoke-virtual {v0, v2}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_45

    goto :goto_52

    :cond_45
    const/4 v2, 0x0

    goto :goto_55

    :cond_47
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    sget-wide v5, Lag/g0;->a:J

    add-long/2addr v3, v5

    sput-wide v3, Lah/x3;->e:J

    :goto_52
    invoke-static {v1}, Lah/p0;->a(Landroid/app/Activity;)V

    :goto_55
    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_data_5a
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
