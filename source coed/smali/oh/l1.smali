###### Class oh.l1 (oh.l1)
.class public final Loh/l1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Llh/e;

.field public final b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Llh/e;Lstudio/scillarium/ottnavigator/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/l1;->a:Llh/e;

    iput-object p2, p0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method

.method public static a(Ljava/lang/String;)V
    .registers 2

    sget-object v0, Lxh/b;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v0, "action"

    invoke-static {v0, p0}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object p0

    const-string v0, "auto_act"

    invoke-static {v0, p0}, Lxh/b;->a(Ljava/lang/String;Ljava/util/Map;)V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 21

    move-object/from16 v0, p0

    iget-object v1, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    if-eqz v1, :cond_4ad

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    const/4 v3, 0x0

    if-nez v2, :cond_13

    move-object v4, v1

    goto :goto_14

    :cond_13
    move-object v4, v3

    :goto_14
    if-nez v4, :cond_18

    goto/16 :goto_4ad

    :cond_18
    sget-object v1, Lah/x3;->a:Lcc/n;

    invoke-static {}, Lah/x3;->a()Z

    move-result v1

    const/4 v2, 0x2

    const/4 v5, 0x0

    if-nez v1, :cond_37

    const-string v1, "req_unlock"

    invoke-static {v1}, Loh/l1;->a(Ljava/lang/String;)V

    new-instance v1, Lah/l5;

    const/16 v3, 0xc

    invoke-direct {v1, v0, v3}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    new-instance v3, Lah/f0;

    invoke-direct {v3, v1, v2}, Lah/f0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v4, v2, v5, v3}, Lah/x3;->d(Landroid/app/Activity;IZLpc/a;)V

    return-void

    :cond_37
    sget-object v1, Log/a0;->a:Log/a0;

    invoke-static {}, Log/a0;->e()Z

    move-result v1

    if-nez v1, :cond_48

    const-string v1, "no_prov"

    invoke-static {v1}, Loh/l1;->a(Ljava/lang/String;)V

    invoke-static {v4}, Lkg/v0;->h(Landroidx/fragment/app/FragmentActivity;)V

    return-void

    :cond_48
    sget v1, Ljg/a;->b:I

    const/16 v6, 0x8

    and-int/2addr v1, v6

    const-wide/16 v7, 0x32

    if-ne v1, v6, :cond_4a8

    sget-object v1, Lkg/f3;->R:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    if-eqz v1, :cond_6a

    sget-object v1, Lah/b3;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-static {}, Lah/b3;->a()Z

    move-result v1

    if-eqz v1, :cond_6a

    const-string v1, "sel_profile"

    invoke-static {v1}, Loh/l1;->a(Ljava/lang/String;)V

    invoke-static {v4}, Lah/b3;->g(Landroidx/fragment/app/FragmentActivity;)V

    return-void

    :cond_6a
    sget v1, Ljg/a;->b:I

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_4a2

    sget-object v1, Lkg/f3;->m0:Lcg/z;

    invoke-virtual {v1}, Lcg/z;->a()Z

    move-result v1

    const/4 v6, 0x1

    if-eqz v1, :cond_143

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v7, 0x18

    if-lt v1, v7, :cond_143

    invoke-static {}, Lvh/q1;->a()Z

    move-result v1

    if-nez v1, :cond_143

    invoke-static {}, Lvh/q1;->a()Z

    move-result v1

    if-eqz v1, :cond_8c

    goto/16 :goto_4ad

    :cond_8c
    const-string v16, "com.ipvanish.vpnclient"

    const-string v17, "com.windscribe.vpn"

    const-string v8, "de.blinkt.openvpn"

    const-string v9, "com.wireguard.android"

    const-string v10, "net.openvpn.openvpn"

    const-string v11, "com.nordvpn.android"

    const-string v12, "com.expressvpn.vpn"

    const-string v13, "com.surfshark.vpnclient.android"

    const-string v14, "com.cyberghostvpn"

    const-string v15, "com.privatevpn.android"

    filled-new-array/range {v8 .. v17}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_ac
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_ea

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    :try_start_b8
    new-instance v5, Landroid/content/Intent;

    invoke-direct {v5}, Landroid/content/Intent;-><init>()V

    invoke-virtual {v5, v2}, Landroid/content/Intent;->setPackage(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.action.MAIN"

    invoke-virtual {v5, v2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-string v2, "android.intent.category.LAUNCHER"

    invoke-virtual {v5, v2}, Landroid/content/Intent;->addCategory(Ljava/lang/String;)Landroid/content/Intent;

    const/high16 v2, 0x10000000

    invoke-virtual {v5, v2}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    invoke-virtual {v4, v5}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v5, 0x7f130189

    invoke-virtual {v2, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v4, v2, v6}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v2

    invoke-virtual {v2}, Landroid/widget/Toast;->show()V
    :try_end_e6
    .catch Landroid/content/ActivityNotFoundException; {:try_start_b8 .. :try_end_e6} :catch_e8

    goto/16 :goto_4ad

    :catch_e8
    nop

    goto :goto_ac

    :cond_ea
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const-string v2, "VPN: "

    const v5, 0x7f130195

    if-lt v1, v7, :cond_121

    :try_start_f3
    new-instance v1, Landroid/content/Intent;

    const-string v6, "android.settings.VPN_SETTINGS"

    invoke-direct {v1, v6}, Landroid/content/Intent;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V
    :try_end_fd
    .catch Landroid/content/ActivityNotFoundException; {:try_start_f3 .. :try_end_fd} :catch_ff

    goto/16 :goto_4ad

    :catch_ff
    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (1)"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto/16 :goto_4ad

    :cond_121
    sget-boolean v1, Lvh/m1;->a:Z

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    invoke-virtual {v1, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " (2)"

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v4, v1, v3}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    goto/16 :goto_4ad

    :cond_143
    iget-object v1, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v1, v1, Lstudio/scillarium/ottnavigator/c;->V:Ljava/lang/String;

    const/4 v7, 0x3

    const-wide/16 v8, 0xc8

    if-eqz v1, :cond_23b

    sget v1, Ljg/a;->b:I

    and-int/2addr v1, v2

    if-ne v1, v2, :cond_22d

    const-string v1, "intent_ch"

    invoke-static {v1}, Loh/l1;->a(Ljava/lang/String;)V

    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->e:Lah/i0;

    iget-object v2, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v2, v2, Lstudio/scillarium/ottnavigator/c;->V:Ljava/lang/String;

    invoke-static {v1, v2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    iget-object v2, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v10, v2, Lstudio/scillarium/ottnavigator/c;->W:Lcc/j;

    iput-object v3, v2, Lstudio/scillarium/ottnavigator/c;->V:Ljava/lang/String;

    iput-object v3, v2, Lstudio/scillarium/ottnavigator/c;->W:Lcc/j;

    if-nez v1, :cond_174

    move-wide v11, v8

    const/4 v1, 0x0

    const/4 v2, 0x3

    goto/16 :goto_237

    :cond_174
    if-eqz v10, :cond_1ae

    sget-object v2, Lah/e2;->f:Lah/v0;

    iget-object v11, v10, Lcc/j;->a:Ljava/lang/Object;

    check-cast v11, Ljava/lang/Number;

    invoke-virtual {v11}, Ljava/lang/Number;->longValue()J

    move-result-wide v11

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v11, v12, v1}, Lah/v0;->f(JLng/e;)Lfg/c;

    move-result-object v2

    if-nez v2, :cond_1af

    new-instance v11, Lfg/c;

    iget-object v2, v10, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v12

    iget-object v2, v10, Lcc/j;->a:Ljava/lang/Object;

    check-cast v2, Ljava/lang/Number;

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v14

    invoke-static {v7}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->s(Ljava/lang/Number;)J

    move-result-wide v16

    add-long v14, v16, v14

    iget-object v2, v1, Lng/e;->a:Ljava/lang/String;

    move-object/from16 v16, v2

    invoke-direct/range {v11 .. v16}, Lfg/c;-><init>(JJLjava/lang/String;)V

    move-object v2, v11

    goto :goto_1af

    :cond_1ae
    move-object v2, v3

    :cond_1af
    :goto_1af
    sget-object v10, Lkg/g3;->L1:Lkg/g3;

    invoke-virtual {v10, v6}, Lkg/g3;->l(Z)Z

    move-result v10

    if-nez v10, :cond_1d9

    sget-object v10, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v10, :cond_1c0

    invoke-virtual {v10}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v10

    goto :goto_1cc

    :cond_1c0
    sget-object v10, Lkg/g3;->e0:Lkg/g3;

    invoke-virtual {v10, v6}, Lkg/g3;->l(Z)Z

    move-result v10

    invoke-static {v10}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v11

    sput-object v11, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_1cc
    if-eqz v10, :cond_1cf

    goto :goto_1d9

    :cond_1cf
    sget-object v10, Lng/b;->a:Lcc/n;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/c;

    :goto_1d7
    move-wide v11, v8

    goto :goto_1e2

    :cond_1d9
    :goto_1d9
    sget-object v10, Lng/b;->b:Lcc/n;

    invoke-virtual {v10}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lng/c;

    goto :goto_1d7

    :goto_1e2
    new-instance v8, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v10, :cond_1e9

    iget-object v9, v10, Lng/c;->c:Ljava/lang/String;

    goto :goto_1f1

    :cond_1e9
    iget-object v9, v1, Lng/e;->f:Lng/c;

    if-eqz v9, :cond_1f0

    iget-object v9, v9, Lng/c;->c:Ljava/lang/String;

    goto :goto_1f1

    :cond_1f0
    move-object v9, v3

    :goto_1f1
    iget-object v10, v1, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v9, v10}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    if-nez v2, :cond_211

    const/4 v14, 0x0

    const/16 v15, 0x3e0

    const/4 v2, 0x0

    const/4 v5, 0x0

    const/4 v9, 0x3

    const/4 v7, 0x0

    const/4 v13, 0x3

    const-wide/16 v9, 0x0

    move-wide/from16 v16, v11

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/16 v18, 0x3

    const/4 v13, 0x0

    move-object v6, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    invoke-static/range {v4 .. v15}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    const/4 v2, 0x3

    goto :goto_229

    :cond_211
    move-object v6, v1

    const/4 v1, 0x0

    const/4 v5, 0x1

    const/16 v18, 0x3

    new-instance v7, Lng/h;

    invoke-direct {v7, v2}, Lng/h;-><init>(Lfg/c;)V

    const/4 v14, 0x0

    const/16 v15, 0x3e0

    const/4 v2, 0x1

    const/4 v5, 0x1

    const-wide/16 v9, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v2, 0x3

    invoke-static/range {v4 .. v15}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    :goto_229
    const/4 v5, 0x1

    const-wide/16 v11, 0xc8

    goto :goto_237

    :cond_22d
    const/4 v1, 0x0

    const/4 v2, 0x3

    iget-object v5, v0, Loh/l1;->a:Llh/e;

    const-wide/16 v11, 0xc8

    invoke-virtual {v5, v0, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 v5, 0x1

    :goto_237
    if-eqz v5, :cond_23e

    goto/16 :goto_4ad

    :cond_23b
    move-wide v11, v8

    const/4 v1, 0x0

    const/4 v2, 0x3

    :cond_23e
    iget-object v5, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v5, v5, Lstudio/scillarium/ottnavigator/c;->X:Ljava/lang/String;

    if-eqz v5, :cond_2cb

    sget v5, Ljg/a;->b:I

    const/16 v6, 0x80

    and-int/2addr v5, v6

    if-ne v5, v6, :cond_24d

    const/4 v5, 0x1

    goto :goto_24e

    :cond_24d
    const/4 v5, 0x0

    :goto_24e
    if-nez v5, :cond_257

    iget-object v5, v0, Loh/l1;->a:Llh/e;

    invoke-virtual {v5, v0, v11, v12}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_255
    const/4 v5, 0x1

    goto :goto_2c7

    :cond_257
    const-string v5, "intent_vod"

    invoke-static {v5}, Loh/l1;->a(Ljava/lang/String;)V

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->h:Lah/d5;

    invoke-static {v5, v3, v2}, Lah/d5;->r(Lah/d5;Lpc/l;I)Ljava/util/HashSet;

    move-result-object v5

    invoke-virtual {v5}, Ljava/util/HashSet;->iterator()Ljava/util/Iterator;

    move-result-object v5

    :cond_26b
    invoke-interface {v5}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_289

    invoke-interface {v5}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    move-object v7, v6

    check-cast v7, Ljh/j;

    iget-object v7, v7, Ljh/j;->c:Lfg/c;

    invoke-virtual {v7}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v7

    iget-object v8, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v8, v8, Lstudio/scillarium/ottnavigator/c;->X:Ljava/lang/String;

    invoke-static {v7, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_26b

    goto :goto_28a

    :cond_289
    move-object v6, v3

    :goto_28a
    check-cast v6, Ljh/j;

    if-eqz v6, :cond_2c6

    sget-object v5, Lah/e2;->a:Lah/e2;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v5, Lah/e2;->h:Lah/d5;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {}, Lah/d5;->g()Ljh/j;

    move-result-object v7

    iput-object v7, v6, Ljh/j;->a:Ljh/j;

    iget-object v7, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    iput-object v3, v7, Lstudio/scillarium/ottnavigator/c;->X:Ljava/lang/String;

    iget-object v7, v6, Ljh/j;->d:Lag/y;

    invoke-virtual {v7}, Lag/y;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2c0

    iget-object v5, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    new-instance v7, Loh/d4;

    invoke-direct {v7}, Loh/d4;-><init>()V

    iput-object v6, v7, Loh/d4;->q0:Ljh/j;

    sget-object v6, Lcc/r;->a:Lcc/r;

    new-instance v6, Ljd/a;

    invoke-direct {v6}, Ljava/lang/Object;-><init>()V

    const-string v8, "vod"

    invoke-virtual {v5, v8, v7, v1, v6}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    goto :goto_255

    :cond_2c0
    const/16 v7, 0x1c

    invoke-static {v5, v4, v6, v7}, Lah/d5;->A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V

    goto :goto_255

    :cond_2c6
    const/4 v5, 0x0

    :goto_2c7
    if-eqz v5, :cond_2cb

    goto/16 :goto_4ad

    :cond_2cb
    iget-object v5, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v6

    if-nez v6, :cond_2dd

    :cond_2d9
    :goto_2d9
    const/4 v2, 0x1

    :cond_2da
    :goto_2da
    const/4 v5, 0x0

    goto/16 :goto_46e

    :cond_2dd
    new-instance v6, Lcg/p;

    invoke-direct {v6, v2}, Lcg/p;-><init>(I)V

    sget-object v2, Lah/e2;->a:Lah/e2;

    invoke-virtual {v2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v2, Lah/e2;->e:Lah/i0;

    sget-object v7, Lkg/f3;->o:Lcg/z;

    invoke-virtual {v7}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v7

    invoke-static {v2, v7}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v7

    const-string v8, "live"

    if-eqz v7, :cond_35c

    const-string v1, "fixed_ch"

    invoke-static {v1}, Loh/l1;->a(Ljava/lang/String;)V

    invoke-virtual {v6, v7, v3}, Lcg/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/c;

    sget-object v2, Lkg/g3;->h4:Lkg/g3;

    const/4 v9, 0x1

    invoke-virtual {v2, v9}, Lkg/g3;->l(Z)Z

    move-result v2

    if-eqz v2, :cond_30f

    invoke-virtual {v5, v1, v7}, Lstudio/scillarium/ottnavigator/c;->f0(Lng/c;Lng/e;)V

    goto :goto_327

    :cond_30f
    new-instance v2, Ljg/j1;

    invoke-direct {v2}, Ljg/j1;-><init>()V

    new-instance v3, Lah/r2;

    const/16 v6, 0x9

    invoke-direct {v3, v1, v6}, Lah/r2;-><init>(Ljava/lang/Object;I)V

    iput-object v3, v2, Ljg/j1;->X:Lpc/a;

    sget-object v3, Lcc/r;->a:Lcc/r;

    new-instance v3, Landroidx/lifecycle/s;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    invoke-virtual {v5, v8, v2, v9, v3}, Lstudio/scillarium/ottnavigator/c;->l0(Ljava/lang/String;Llh/b;ZLjg/n0;)V

    :goto_327
    invoke-static {}, Log/b0;->e()V

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/16 v2, 0xc8

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v2

    new-instance v5, Loh/k1;

    invoke-direct {v5, v4, v7, v1}, Loh/k1;-><init>(Landroidx/fragment/app/FragmentActivity;Lng/e;Lng/c;)V

    const-wide/16 v6, 0x0

    cmp-long v1, v2, v6

    if-gtz v1, :cond_34d

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v5}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_358

    :cond_34d
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v5, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_358
    const/4 v2, 0x1

    :goto_359
    const/4 v5, 0x1

    goto/16 :goto_46e

    :cond_35c
    const/4 v9, 0x1

    sget-object v7, Lkg/g3;->L:Lkg/g3;

    invoke-virtual {v7, v9}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v7

    const-string v10, "no"

    invoke-static {v7, v10}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_36c

    goto :goto_36d

    :cond_36c
    move-object v7, v3

    :goto_36d
    if-eqz v7, :cond_2d9

    sget-object v10, Lcg/l;->f:Lcg/l;

    invoke-virtual {v10}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v10, v3}, Lcg/k;->b(Lcg/l;Ljava/lang/String;)Lcg/w;

    move-result-object v10

    if-nez v10, :cond_37c

    goto/16 :goto_2d9

    :cond_37c
    iget-object v11, v10, Lcg/w;->c:Ljava/util/Map;

    const-string v12, "channel"

    invoke-interface {v11, v12}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v2, v12}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v12

    if-nez v12, :cond_38e

    goto/16 :goto_2d9

    :cond_38e
    const-string v13, "category"

    invoke-interface {v11, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v13

    invoke-virtual {v6, v12, v13}, Lcg/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lng/c;

    sget-object v13, Lah/e2;->d:Lah/p2;

    invoke-virtual {v13}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v13, "136"

    invoke-static {v13}, Lah/p2;->i(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    invoke-static {v13}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_3ba

    invoke-static {v2, v13}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v2

    if-eqz v2, :cond_3ba

    const-string v13, "channel2"

    iget-object v2, v2, Lng/e;->a:Ljava/lang/String;

    invoke-static {v13, v2}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v2

    goto :goto_3bb

    :cond_3ba
    move-object v2, v3

    :goto_3bb
    const-string v13, "last_ch"

    invoke-static {v13}, Loh/l1;->a(Ljava/lang/String;)V

    const-string v13, "type"

    invoke-interface {v11, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v14

    invoke-static {v14, v8}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v14

    if-eqz v14, :cond_3f7

    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/c;->g0()V

    invoke-static {}, Log/b0;->e()V

    new-instance v8, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v6, :cond_3d9

    iget-object v3, v6, Lng/c;->c:Ljava/lang/String;

    goto :goto_3df

    :cond_3d9
    iget-object v1, v12, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_3df

    iget-object v3, v1, Lng/c;->c:Ljava/lang/String;

    :cond_3df
    :goto_3df
    iget-object v1, v12, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v3, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v14, 0x0

    const/16 v15, 0x3a8

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/16 v19, 0x1

    const-wide/16 v9, 0x0

    move-object v6, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    move-object v11, v2

    const/4 v2, 0x1

    invoke-static/range {v4 .. v15}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    goto/16 :goto_359

    :cond_3f7
    move-object v9, v12

    move-object v12, v2

    const/4 v2, 0x1

    invoke-interface {v11, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    const-string v13, "archive"

    invoke-static {v11, v13}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_2da

    iget-object v10, v10, Lcg/w;->b:Lfg/c;

    if-nez v10, :cond_40c

    goto/16 :goto_2da

    :cond_40c
    invoke-virtual {v5}, Lstudio/scillarium/ottnavigator/c;->g0()V

    invoke-virtual {v7, v8}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_41f

    iget-wide v7, v10, Lfg/c;->g:J

    invoke-virtual {v9}, Lng/e;->p()J

    move-result-wide v13

    cmp-long v1, v7, v13

    if-gez v1, :cond_421

    :cond_41f
    move-object v11, v12

    goto :goto_44a

    :cond_421
    invoke-static {}, Log/b0;->e()V

    new-instance v8, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v6, :cond_42b

    iget-object v3, v6, Lng/c;->c:Ljava/lang/String;

    goto :goto_431

    :cond_42b
    iget-object v1, v9, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_431

    iget-object v3, v1, Lng/c;->c:Ljava/lang/String;

    :cond_431
    :goto_431
    iget-object v1, v9, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v3, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v7, Lng/h;

    invoke-direct {v7, v10}, Lng/h;-><init>(Lfg/c;)V

    const/4 v14, 0x0

    const/16 v15, 0x3a0

    const/4 v5, 0x1

    move-object v6, v9

    const-wide/16 v9, 0x0

    move-object v11, v12

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v4 .. v15}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    goto/16 :goto_359

    :goto_44a
    invoke-static {}, Log/b0;->e()V

    new-instance v8, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v6, :cond_454

    iget-object v3, v6, Lng/c;->c:Ljava/lang/String;

    goto :goto_45a

    :cond_454
    iget-object v1, v9, Lng/e;->f:Lng/c;

    if-eqz v1, :cond_45a

    iget-object v3, v1, Lng/c;->c:Ljava/lang/String;

    :cond_45a
    :goto_45a
    iget-object v1, v9, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v8, v3, v1}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v14, 0x0

    const/16 v15, 0x3a8

    const/4 v5, 0x0

    const/4 v7, 0x0

    move-object v6, v9

    const-wide/16 v9, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    invoke-static/range {v4 .. v15}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    goto/16 :goto_359

    :goto_46e
    if-eqz v5, :cond_471

    goto :goto_4ad

    :cond_471
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->d:Lah/p2;

    const-string v3, "126"

    invoke-static {v1, v3}, Lah/p2;->j(Lah/p2;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_48f

    const-string v1, "fixed_cat"

    invoke-static {v1}, Loh/l1;->a(Ljava/lang/String;)V

    iget-object v1, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/c;->g0()V

    return-void

    :cond_48f
    sget-object v1, Lkg/g3;->L1:Lkg/g3;

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_4ad

    const-string v1, "ch_browser"

    invoke-static {v1}, Loh/l1;->a(Ljava/lang/String;)V

    iget-object v1, v0, Loh/l1;->b:Lstudio/scillarium/ottnavigator/c;

    invoke-virtual {v1}, Lstudio/scillarium/ottnavigator/c;->g0()V

    return-void

    :cond_4a2
    iget-object v1, v0, Loh/l1;->a:Llh/e;

    invoke-virtual {v1, v0, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void

    :cond_4a8
    iget-object v1, v0, Loh/l1;->a:Llh/e;

    invoke-virtual {v1, v0, v7, v8}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4ad
    :goto_4ad
    return-void
.end method
