###### Class ah.s (ah.s)
.class public final synthetic Lah/s;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lah/s;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lah/s;->a:I

    const-string v1, "epg"

    const/4 v2, 0x2

    const/4 v3, 0x3

    const/16 v4, 0x18

    const/4 v5, 0x0

    const/4 v6, 0x1

    packed-switch v0, :pswitch_data_458

    const-wide v0, 0xf6200000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_19
    const-wide v0, 0xfef00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_25
    new-instance v0, Lcg/y;

    const/16 v1, 0xd

    invoke-direct {v0, v1}, Lcg/y;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v2, "android.hardware.touchscreen"

    invoke-virtual {v0, v2}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v2

    const-string v7, "android.hardware.telephony"

    invoke-virtual {v2, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v2

    sget v7, Landroid/os/Build$VERSION;->SDK_INT:I

    if-lt v7, v4, :cond_56

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v4

    const-string v7, "android.hardware.ethernet"

    invoke-virtual {v4, v7}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v4

    goto :goto_57

    :cond_56
    const/4 v4, 0x0

    :goto_57
    invoke-static {}, Lvh/p;->b()Lstudio/scillarium/ottnavigator/b;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v7

    invoke-virtual {v7}, Landroid/content/res/Resources;->getConfiguration()Landroid/content/res/Configuration;

    move-result-object v7

    iget v7, v7, Landroid/content/res/Configuration;->screenLayout:I

    and-int/lit8 v7, v7, 0xf

    if-lt v7, v3, :cond_6b

    const/4 v3, 0x1

    goto :goto_6c

    :cond_6b
    const/4 v3, 0x0

    :goto_6c
    sget-object v7, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v7

    sget-object v9, Landroid/os/Build;->MODEL:Ljava/lang/String;

    invoke-virtual {v9, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    sget-object v10, Landroid/os/Build;->PRODUCT:Ljava/lang/String;

    invoke-virtual {v10, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    if-eqz v0, :cond_86

    if-eqz v2, :cond_86

    goto/16 :goto_179

    :cond_86
    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v10

    const-string v11, "android.hardware.hdmi.cec"

    invoke-virtual {v10, v11}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v10

    if-eqz v10, :cond_94

    goto/16 :goto_178

    :cond_94
    if-eqz v4, :cond_9a

    if-nez v0, :cond_9a

    goto/16 :goto_178

    :cond_9a
    const-string v0, "tablet"

    invoke-static {v9, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v4

    if-nez v4, :cond_179

    invoke-static {v8, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_aa

    goto/16 :goto_179

    :cond_aa
    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v4, "android.hardware.camera"

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c4

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v4, "android.hardware.camera.front"

    invoke-virtual {v0, v4}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_c4

    goto/16 :goto_179

    :cond_c4
    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/hardware/input/InputManager;

    invoke-virtual {v0}, Landroid/hardware/input/InputManager;->getInputDeviceIds()[I

    move-result-object v0

    invoke-static {v0}, Ldc/k;->B([I)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_dd
    :goto_dd
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_fd

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/lang/Number;

    invoke-virtual {v10}, Ljava/lang/Number;->intValue()I

    move-result v10

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Landroid/hardware/input/InputManager;

    invoke-virtual {v11, v10}, Landroid/hardware/input/InputManager;->getInputDevice(I)Landroid/view/InputDevice;

    move-result-object v10

    if-eqz v10, :cond_dd

    invoke-virtual {v4, v10}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_dd

    :cond_fd
    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_104

    goto :goto_121

    :cond_104
    invoke-virtual {v4}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :cond_109
    if-ge v1, v0, :cond_121

    invoke-virtual {v4, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v10

    add-int/lit8 v1, v1, 0x1

    check-cast v10, Landroid/view/InputDevice;

    invoke-virtual {v10}, Landroid/view/InputDevice;->getSources()I

    move-result v10

    const/16 v11, 0x201

    and-int/2addr v10, v11

    if-ne v10, v11, :cond_109

    if-eqz v3, :cond_121

    if-nez v2, :cond_121

    goto :goto_178

    :cond_121
    :goto_121
    const-string v0, "amlogic"

    invoke-static {v7, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_12a

    goto :goto_178

    :cond_12a
    const-string v0, "rockchip"

    invoke-static {v7, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_133

    goto :goto_178

    :cond_133
    const-string v0, "allwinner"

    invoke-static {v7, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_13c

    goto :goto_178

    :cond_13c
    const-string v0, "tv box"

    invoke-static {v9, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-nez v0, :cond_178

    const-string v0, "tvbox"

    invoke-static {v9, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-eqz v1, :cond_14d

    goto :goto_178

    :cond_14d
    const-string v1, "tv_box"

    invoke-static {v8, v1, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v1

    if-nez v1, :cond_178

    invoke-static {v8, v0, v5}, Lxc/n;->y(Ljava/lang/CharSequence;Ljava/lang/CharSequence;Z)Z

    move-result v0

    if-eqz v0, :cond_15c

    goto :goto_178

    :cond_15c
    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.camera.any"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_179

    invoke-static {}, Lvh/p;->d()Landroid/content/pm/PackageManager;

    move-result-object v0

    const-string v1, "android.hardware.location.gps"

    invoke-virtual {v0, v1}, Landroid/content/pm/PackageManager;->hasSystemFeature(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_179

    if-nez v2, :cond_179

    if-eqz v3, :cond_179

    :cond_178
    :goto_178
    const/4 v5, 0x1

    :cond_179
    :goto_179
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_17e
    const-wide v0, 0x296800000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_18a
    sget-object v0, Lkg/g3;->r4:Lkg/g3;

    invoke-virtual {v0, v6}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_19b

    sget-object v0, Lkg/g3;->t0:Lkg/g3;

    invoke-virtual {v0, v6}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_19b

    const/4 v5, 0x1

    :cond_19b
    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v0

    return-object v0

    :pswitch_1a0
    sget-boolean v0, Lvh/m1;->a:Z

    invoke-static {v4}, Lvh/m1;->m(I)I

    move-result v0

    mul-int/lit8 v0, v0, 0x2

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    return-object v0

    :pswitch_1ad
    sget-object v0, Log/v;->p:Log/v$a;

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0

    :pswitch_1b2
    invoke-static {}, Lng/d;->values()[Lng/d;

    move-result-object v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    array-length v2, v0

    :goto_1bc
    if-ge v5, v2, :cond_1ca

    aget-object v3, v0, v5

    iget-boolean v4, v3, Lng/d;->e:Z

    if-nez v4, :cond_1c7

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_1c7
    add-int/lit8 v5, v5, 0x1

    goto :goto_1bc

    :cond_1ca
    return-object v1

    :pswitch_1cb
    sget-object v0, Lstudio/scillarium/ottnavigator/c$b;->j:Lstudio/scillarium/ottnavigator/c$b;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/c$b;->a:Lpc/a;

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v0

    return-object v0

    :pswitch_1d4
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f1304de

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const-wide v1, 0x667b00000000L

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    return-object v0

    :pswitch_1ec
    const-wide v0, 0x915900000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_1f8
    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    sget-boolean v1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v1, :cond_208

    const-wide v1, 0x8fec00000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_211

    :cond_208
    const-wide v1, 0x8ff100000000L

    invoke-static {v1, v2, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    :goto_211
    return-object v0

    :pswitch_212
    const-wide v0, 0x8b2c00000000L

    sget-object v2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v0, v1, v2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_21e
    sget-object v0, Lkg/e3;->f:Lkg/e3$a;

    sget-object v0, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object v0

    :pswitch_223
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v1, 0x7f130325

    invoke-virtual {v0, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    return-object v0

    :pswitch_231
    new-instance v0, Lgg/a;

    const/16 v1, 0x5d

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    return-object v0

    :pswitch_239
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    sget-object v0, Log/e;->a:Lid/i;

    sget-object v0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance v0, Log/c;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-static {v0}, Lah/d1;->a(Lah/d1$a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_24a
    sget v0, Lstudio/scillarium/ottnavigator/AppStd;->j:I

    sget-object v0, Log/h;->l:Lcg/z;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lxa/a;->a:[Ljava/lang/String;

    const-wide v3, 0x6304fea1409a10bcL    # 9.90412659165709E168

    invoke-static {v3, v4, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v0, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_26c

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v0

    goto :goto_29a

    :cond_26c
    const-wide v2, 0x6304fe9c409a10bcL    # 9.904090600346733E168

    invoke-static {v2, v3, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_284

    invoke-static {v6}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v0

    goto :goto_29a

    :cond_284
    new-instance v0, Luc/f;

    const/4 v1, 0x7

    const/16 v2, 0x15

    invoke-direct {v0, v1, v2, v6}, Luc/d;-><init>(III)V

    sget-object v1, Lsc/d;->a:Lsc/d$a;

    invoke-static {v1, v0}, Luc/j;->t(Lsc/d;Luc/f;)I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->r(Ljava/lang/Number;)J

    move-result-wide v0

    :goto_29a
    new-instance v2, Lag/a0;

    invoke-direct {v2, v0, v1}, Lag/a0;-><init>(J)V

    return-object v2

    :pswitch_2a0
    new-instance v0, Ljava/io/File;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v2

    invoke-direct {v0, v2, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v1

    if-nez v1, :cond_2b8

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    :cond_2b8
    return-object v0

    :pswitch_2b9
    new-instance v0, Lah/l2;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v0}, Lah/l2;->run()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2c4
    sget-object v0, Lcg/l;->e:Lcg/l;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const/4 v2, 0x0

    invoke-static {v0, v2}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v0

    if-eqz v0, :cond_2d4

    iget-object v0, v0, Lcg/w;->c:Ljava/util/Map;

    if-nez v0, :cond_2d6

    :cond_2d4
    sget-object v0, Ldc/v;->a:Ldc/v;

    :cond_2d6
    sget-object v4, Lah/e2;->a:Lah/e2;

    invoke-virtual {v4}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v4, Lah/e2;->e:Lah/i0;

    const/16 v7, 0x32

    invoke-static {v4, v2, v5, v7}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v4

    check-cast v4, Ljava/lang/Iterable;

    invoke-interface {v4}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_2e9
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v8

    if-eqz v8, :cond_356

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lng/e;

    iget-object v9, v8, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_2fe

    goto :goto_306

    :cond_2fe
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    :goto_306
    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_350

    iget-object v9, v8, Lng/e;->d:Ljava/lang/String;

    if-eqz v9, :cond_322

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_319

    goto :goto_323

    :cond_319
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_323

    :cond_322
    move-object v9, v2

    :goto_323
    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-nez v9, :cond_350

    invoke-virtual {v8}, Lng/e;->q()Lah/m1;

    move-result-object v9

    iget-object v9, v9, Lah/m1;->u:Ljava/lang/Object;

    invoke-interface {v9, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    if-eqz v9, :cond_349

    invoke-virtual {v9}, Ljava/lang/String;->length()I

    move-result v10

    if-nez v10, :cond_340

    goto :goto_34a

    :cond_340
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    goto :goto_34a

    :cond_349
    move-object v9, v2

    :goto_34a
    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    :cond_350
    const-string v10, "ie"

    invoke-virtual {v8, v10, v9}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_2e9

    :cond_356
    sget-object v0, Lkg/g3;->g1:Lkg/g3;

    invoke-virtual {v0, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_371

    invoke-static {v0}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_365

    goto :goto_371

    :cond_365
    sget-boolean v1, Lvh/a0;->a:Z

    if-nez v1, :cond_371

    new-instance v1, Lah/t;

    invoke-direct {v1, v5}, Lah/t;-><init>(I)V

    invoke-static {v0, v1}, Lvh/a0;->b(Ljava/lang/String;Lpc/l;)V

    :cond_371
    :goto_371
    sget-boolean v0, Lkg/a;->a:Z

    if-eqz v0, :cond_37c

    sget-object v1, Lkg/g3;->e1:Lkg/g3;

    invoke-virtual {v1, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    goto :goto_37d

    :cond_37c
    move-object v1, v2

    :goto_37d
    if-nez v1, :cond_3ae

    if-nez v0, :cond_3ae

    new-instance v0, Ljava/io/File;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v4

    const-string v8, "logopack"

    invoke-direct {v0, v4, v8}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_454

    invoke-virtual {v0}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_454

    array-length v4, v0

    const/4 v8, 0x0

    :goto_3a0
    if-ge v8, v4, :cond_454

    aget-object v9, v0, v8

    invoke-virtual {v9}, Ljava/io/File;->isFile()Z

    move-result v9

    if-eqz v9, :cond_3ab

    goto :goto_3ae

    :cond_3ab
    add-int/lit8 v8, v8, 0x1

    goto :goto_3a0

    :cond_3ae
    :goto_3ae
    :try_start_3ae
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-static {v1, v0}, Lvh/y;->b(Ljava/lang/String;Lstudio/scillarium/ottnavigator/b;)Ljava/util/LinkedHashMap;

    move-result-object v0

    invoke-static {}, Lvh/a0;->e()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_3c3

    goto :goto_3c7

    :cond_3c3
    invoke-static {v1, v0}, Ldc/b0;->i(Ljava/util/Map;Ljava/util/Map;)Ljava/util/LinkedHashMap;

    move-result-object v0

    :goto_3c7
    sget-object v1, Lkg/g3;->f1:Lkg/g3;

    invoke-virtual {v1, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_3d5

    const-string v1, ""

    goto :goto_3d5

    :catch_3d2
    move-exception v0

    goto/16 :goto_451

    :cond_3d5
    :goto_3d5
    new-array v3, v3, [C

    fill-array-data v3, :array_484

    const/4 v4, 0x6

    invoke-static {v1, v3, v4}, Lxc/n;->W(Ljava/lang/CharSequence;[CI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_3ea
    :goto_3ea
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_40f

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->length()I

    move-result v6

    if-nez v6, :cond_3fd

    goto :goto_405

    :cond_3fd
    invoke-static {}, Ljava/util/Locale;->getDefault()Ljava/util/Locale;

    move-result-object v6

    invoke-virtual {v4, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v4

    :goto_405
    invoke-static {v4}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    if-eqz v4, :cond_3ea

    invoke-virtual {v3, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_3ea

    :cond_40f
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    invoke-static {v1, v2, v5, v7}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v1

    check-cast v1, Ljava/lang/Iterable;

    invoke-interface {v1}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_420
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_454

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lng/e;

    invoke-static {v4, v0, v3}, Lah/u;->a(Lng/e;Ljava/util/LinkedHashMap;Ljava/util/ArrayList;)Lvh/y$a;

    move-result-object v5

    const-string v6, "if"

    if-eqz v5, :cond_437

    iget-object v7, v5, Lvh/y$a;->c:Ljava/lang/String;

    goto :goto_438

    :cond_437
    move-object v7, v2

    :goto_438
    if-eqz v7, :cond_43d

    iget-object v5, v5, Lvh/y$a;->c:Ljava/lang/String;

    goto :goto_44d

    :cond_43d
    if-eqz v5, :cond_442

    iget-object v7, v5, Lvh/y$a;->d:Landroid/net/Uri;

    goto :goto_443

    :cond_442
    move-object v7, v2

    :goto_443
    if-eqz v7, :cond_44c

    iget-object v5, v5, Lvh/y$a;->d:Landroid/net/Uri;

    invoke-virtual {v5}, Landroid/net/Uri;->toString()Ljava/lang/String;

    move-result-object v5

    goto :goto_44d

    :cond_44c
    move-object v5, v2

    :goto_44d
    invoke-virtual {v4, v6, v5}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V
    :try_end_450
    .catch Ljava/lang/Exception; {:try_start_3ae .. :try_end_450} :catch_3d2

    goto :goto_420

    :goto_451
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_454
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_458
    .packed-switch 0x0
        :pswitch_2c4
        :pswitch_2b9
        :pswitch_2a0
        :pswitch_24a
        :pswitch_239
        :pswitch_231
        :pswitch_223
        :pswitch_21e
        :pswitch_212
        :pswitch_1f8
        :pswitch_1ec
        :pswitch_1d4
        :pswitch_1cb
        :pswitch_1b2
        :pswitch_1ad
        :pswitch_1a0
        :pswitch_18a
        :pswitch_17e
        :pswitch_25
        :pswitch_19
    .end packed-switch

    :array_484
    .array-data 2
        0x20s
        0x2cs
        0x3bs
    .end array-data
.end method
