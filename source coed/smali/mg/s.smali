###### Class mg.s (mg.s)
.class public final synthetic Lmg/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lmg/s;->a:I

    iput-object p2, p0, Lmg/s;->b:Ljava/lang/Object;

    iput-object p3, p0, Lmg/s;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Ljava/util/ArrayList;Landroid/util/JsonReader;)V
    .registers 4

    const/4 v0, 0x6

    iput v0, p0, Lmg/s;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/s;->c:Ljava/lang/Object;

    iput-object p2, p0, Lmg/s;->b:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 16

    iget v0, p0, Lmg/s;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lmg/s;->b:Ljava/lang/Object;

    iget-object v3, p0, Lmg/s;->c:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_1a4

    check-cast v3, Ljava/util/ArrayList;

    check-cast v2, Landroid/util/JsonReader;

    check-cast p1, Ljava/lang/String;

    const-string v0, "kid"

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_20

    invoke-virtual {v2}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_23

    :cond_20
    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    :goto_23
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_26
    check-cast v2, Lsh/p3;

    check-cast p1, Lng/e;

    sget-object p1, Lag/g0;->c:Lcc/n;

    iget-object p1, v2, Lsh/p3;->b:Lstudio/scillarium/ottnavigator/ui/views/ListWDesc;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    if-eqz p1, :cond_3e

    new-instance v1, Ljava/lang/ref/WeakReference;

    invoke-direct {v1, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    :cond_3e
    new-instance p1, Lsh/p3$q;

    invoke-direct {p1, v1, v2, v3}, Lsh/p3$q;-><init>(Ljava/lang/ref/WeakReference;Lsh/p3;Ljava/lang/Object;)V

    const-wide/16 v0, 0x0

    cmp-long v2, v4, v0

    if-gtz v2, :cond_55

    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_60

    :cond_55
    sget-object v0, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/Handler;

    invoke-virtual {v0, p1, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_60
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_63
    check-cast v2, Ljava/util/HashSet;

    check-cast v3, Log/a0$a;

    check-cast p1, Lsh/h$c;

    iget v0, v3, Log/a0$a;->a:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v0

    invoke-virtual {p1, v0}, Lsh/h$c;->a(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_79
    check-cast v2, Llh/f;

    check-cast v3, Loh/p;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_89

    invoke-virtual {v3, p1}, Loh/p;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_8c

    :cond_89
    invoke-virtual {v2}, Llh/f;->invoke()Ljava/lang/Object;

    :goto_8c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_8f
    check-cast v2, Loh/h3;

    move-object v4, v3

    check-cast v4, Landroid/app/Activity;

    check-cast p1, Log/v;

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    if-nez p1, :cond_b6

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    const v2, 0x7f130195

    invoke-virtual {p1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const-wide v2, 0x75fb00000000L

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {v4, p1, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto/16 :goto_131

    :cond_b6
    iget v3, p1, Log/v;->f:I

    const/16 v5, 0x10

    and-int/2addr v3, v5

    const/4 v6, 0x1

    if-ne v3, v5, :cond_e3

    new-instance v0, Log/a0$a;

    iget-object v3, p1, Log/v;->a:Ljava/lang/String;

    invoke-virtual {p1}, Log/v;->b()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v3, v5, p1}, Log/a0$a;-><init>(Ljava/lang/String;Ljava/lang/String;Log/v;)V

    const/16 v3, 0xe

    invoke-static {v0, v1, v1, v3}, Lvh/y0;->d(Log/a0$a;Ljava/lang/String;Ljava/lang/String;I)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Log/a0$a;->d:Ljava/lang/String;

    iput-boolean v6, v0, Log/a0$a;->k:Z

    new-instance v1, Lsh/a;

    new-instance v3, Ldh/i;

    const/4 v5, 0x4

    invoke-direct {v3, v2, v5}, Ldh/i;-><init>(Ljava/lang/Object;I)V

    const/4 v2, 0x2

    invoke-direct {v1, v0, p1, v3, v2}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v1, v4}, Lsh/a;->m(Landroid/app/Activity;)V

    goto :goto_131

    :cond_e3
    iget v3, p1, Log/v;->d:I

    const/16 v5, 0x80

    and-int/2addr v3, v5

    if-ne v3, v5, :cond_12c

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v3, 0x7f130506

    invoke-virtual {v1, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v5

    const-wide v7, 0x760b00000000L

    invoke-static {v7, v8, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 v0, 0x1

    invoke-virtual {p1}, Log/v;->b()Ljava/lang/String;

    move-result-object v6

    const/16 v1, 0xa

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/Number;->doubleValue()D

    move-result-wide v7

    const-wide/16 v9, 0x3e8

    long-to-double v9, v9

    mul-double v7, v7, v9

    double-to-long v7, v7

    move-wide v9, v7

    new-instance v8, Lag/a0;

    invoke-direct {v8, v9, v10}, Lag/a0;-><init>(J)V

    new-instance v9, Loh/d1;

    invoke-direct {v9, v4, p1, v2, v0}, Loh/d1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    new-instance v10, Lag/i;

    const/4 v0, 0x5

    invoke-direct {v10, v4, p1, v2, v0}, Lag/i;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const/16 v11, 0x8

    const/4 v7, 0x0

    invoke-static/range {v4 .. v11}, Lsh/h$a;->a(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/String;Lag/a0;Lag/a0;Lpc/a;Lpc/a;I)V

    goto :goto_131

    :cond_12c
    sget-object v0, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    invoke-static {v4, p1, v1, v2}, Lstudio/scillarium/ottnavigator/EditProviderActivity$a;->a(Landroid/app/Activity;Log/v;Log/a0$a;Loh/h3;)V

    :goto_131
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_134
    check-cast v2, Lnh/o;

    check-cast v3, Lng/c;

    move-object v7, p1

    check-cast v7, Lng/e;

    iget-object v4, v2, Lnh/o;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    new-instance v8, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v3, :cond_144

    iget-object v1, v3, Lng/c;->c:Ljava/lang/String;

    goto :goto_14a

    :cond_144
    iget-object p1, v7, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_14a

    iget-object v1, p1, Lng/c;->c:Ljava/lang/String;

    :cond_14a
    :goto_14a
    iget-object p1, v7, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v1, p1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x0

    const/16 v13, 0x70

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v9, 0x0

    const-wide/16 v10, 0x0

    invoke-static/range {v4 .. v13}, Lstudio/scillarium/ottnavigator/PlayerActivity;->B(Lstudio/scillarium/ottnavigator/PlayerActivity;ILng/h;Lng/e;Lstudio/scillarium/ottnavigator/ui/Bread;IJZI)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_15d
    check-cast v2, Lmg/t$a;

    check-cast v3, Ljava/util/ArrayList;

    check-cast p1, Lag/m;

    iget-object v0, p1, Lag/m;->a:Loe/m;

    invoke-virtual {v0}, Loe/m;->v()B

    move-result v0

    iget-object v4, p1, Lag/m;->a:Loe/m;

    invoke-virtual {v4}, Loe/m;->d()Loe/b;

    move-result-object v5

    sget-object v6, Loe/b;->f:Loe/b;

    const/4 v7, 0x0

    if-ne v5, v6, :cond_179

    invoke-virtual {v4}, Loe/m;->D()V

    const/4 v4, 0x0

    goto :goto_17d

    :cond_179
    invoke-virtual {v4}, Loe/m;->r()I

    move-result v4

    :goto_17d
    invoke-static {v4}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-lez v4, :cond_184

    goto :goto_185

    :cond_184
    move-object v5, v1

    :goto_185
    if-eqz v5, :cond_1a1

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v4

    :goto_18b
    if-ge v7, v4, :cond_1a1

    iget-object v5, v2, Lmg/t$a;->c:Lpc/p;

    if-eqz v5, :cond_192

    goto :goto_193

    :cond_192
    move-object v5, v1

    :goto_193
    invoke-static {v0}, Ljava/lang/Byte;->valueOf(B)Ljava/lang/Byte;

    move-result-object v6

    invoke-interface {v5, p1, v6}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    invoke-virtual {v3, v5}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_18b

    :cond_1a1
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_1a4
    .packed-switch 0x0
        :pswitch_15d
        :pswitch_134
        :pswitch_8f
        :pswitch_79
        :pswitch_63
        :pswitch_26
    .end packed-switch
.end method
