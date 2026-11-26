###### Class cg.y (cg.y)
.class public final synthetic Lcg/y;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lcg/y;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Lcg/y;->a:I

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    packed-switch v0, :pswitch_data_d8

    new-instance v0, Lokhttp3/OkHttpClient;

    invoke-direct {v0}, Lokhttp3/OkHttpClient;-><init>()V

    return-object v0

    :pswitch_d
    const-wide v2, 0x2a2400000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_17
    const-wide v2, 0x106600000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_21
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->b()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const-string v1, "input"

    invoke-virtual {v0, v1}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    return-object v0

    :pswitch_30
    invoke-static {}, La8/d;->l()Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_35
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130339

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_43
    invoke-static {}, Log/i;->values()[Log/i;

    move-result-object v0

    return-object v0

    :pswitch_48
    new-instance v0, Lng/c;

    sget-object v2, Log/i;->q:Log/i;

    const-wide v3, 0x19f800000000L

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1300bc

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x1a0600000000L

    invoke-static {v5, v6, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-direct {v0, v2, v3, v4}, Lng/c;-><init>(Log/i;Ljava/lang/String;Ljava/lang/String;)V

    return-object v0

    :pswitch_6e
    sget-object v0, Lstudio/scillarium/ottnavigator/c$b;->g:Lstudio/scillarium/ottnavigator/c$b;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_77
    sget-object v0, Lstudio/scillarium/ottnavigator/c$b;->h:Lstudio/scillarium/ottnavigator/c$b;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_80
    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result v0

    if-eqz v0, :cond_92

    const-wide v2, 0x906000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_9b

    :cond_92
    const-wide v2, 0x906400000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_9b
    return-object v0

    :pswitch_9c
    const-wide v2, 0x8a8800000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_a6
    const-wide v2, 0x8b1000000000L

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_b0
    const/16 v0, 0x438

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_b7
    sget-object v0, Lkg/f3;->O:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->a()Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_c2
    new-instance v0, Lch/o;

    invoke-direct {v0}, Lch/o;-><init>()V

    return-object v0

    :pswitch_c8
    const-string v0, "on"

    const-string v1, "true"

    const-string v2, "1"

    filled-new-array {v2, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    return-object v0

    nop

    :pswitch_data_d8
    .packed-switch 0x0
        :pswitch_c8
        :pswitch_c2
        :pswitch_b7
        :pswitch_b0
        :pswitch_a6
        :pswitch_9c
        :pswitch_80
        :pswitch_77
        :pswitch_6e
        :pswitch_48
        :pswitch_43
        :pswitch_35
        :pswitch_30
        :pswitch_21
        :pswitch_17
        :pswitch_d
    .end packed-switch
.end method
