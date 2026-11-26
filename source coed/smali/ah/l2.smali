###### Class ah.l2 (ah.l2)
.class public final Lah/l2;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# direct methods
.method public static a(Ljava/util/List;)V
    .registers 11

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_fe

    sget v0, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v1, 0x19

    if-lt v0, v1, :cond_fe

    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v1

    if-nez v1, :cond_1a

    goto/16 :goto_fe

    :cond_1a
    const-class v1, Landroid/content/pm/ShortcutManager;

    invoke-virtual {v0, v1}, Landroid/app/Application;->getSystemService(Ljava/lang/Class;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/content/pm/ShortcutManager;

    if-nez v1, :cond_26

    goto/16 :goto_fe

    :cond_26
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :cond_2f
    :goto_2f
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_f1

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lng/e;

    const/4 v4, 0x6

    const/4 v5, 0x0

    :try_start_3d
    invoke-static {v4, v3}, Lah/u;->c(ILng/e;)Lah/u$a;

    move-result-object v4

    iget-object v6, v4, Lah/u$a;->b:Ljava/io/File;

    if-eqz v6, :cond_46

    goto :goto_4a

    :cond_46
    iget-object v6, v4, Lah/u$a;->a:Landroid/net/Uri;
    :try_end_48
    .catch Ljava/lang/Exception; {:try_start_3d .. :try_end_48} :catch_e7

    if-eqz v6, :cond_2f

    :goto_4a
    :try_start_4a
    new-instance v4, Lh3/g$a;

    invoke-direct {v4, v0}, Lh3/g$a;-><init>(Landroid/content/Context;)V

    iput-object v6, v4, Lh3/g$a;->c:Ljava/lang/Object;

    const/16 v6, 0x80

    invoke-virtual {v4, v6, v6}, Lh3/g$a;->c(II)V

    sget-object v6, Li3/f;->b:Li3/f;

    iput-object v6, v4, Lh3/g$a;->r:Li3/f;

    sget-object v6, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    iput-object v6, v4, Lh3/g$a;->k:Ljava/lang/Boolean;

    invoke-virtual {v4}, Lh3/g$a;->a()Lh3/g;

    move-result-object v4

    new-instance v6, Lah/k2;

    invoke-direct {v6, v0, v4, v5}, Lah/k2;-><init>(Lstudio/scillarium/ottnavigator/b;Lh3/g;Lgc/d;)V

    sget-object v4, Lgc/g;->a:Lgc/g;

    invoke-static {v4, v6}, Lzc/f;->c(Lgc/f;Lpc/p;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lh3/h;

    invoke-virtual {v4}, Lh3/h;->a()Landroid/graphics/drawable/Drawable;

    move-result-object v4

    if-eqz v4, :cond_81

    invoke-static {v4}, Lm0/b;->a(Landroid/graphics/drawable/Drawable;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_81

    invoke-static {v4}, Landroid/graphics/drawable/Icon;->createWithBitmap(Landroid/graphics/Bitmap;)Landroid/graphics/drawable/Icon;

    move-result-object v4
    :try_end_7f
    .catch Ljava/lang/Exception; {:try_start_4a .. :try_end_7f} :catch_80

    goto :goto_82

    :catch_80
    nop

    :cond_81
    move-object v4, v5

    :goto_82
    if-eqz v4, :cond_2f

    :try_start_84
    new-instance v6, Landroid/content/Intent;

    const-class v7, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-direct {v6, v0, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    sget-object v7, Lxa/k;->a:[Ljava/lang/String;

    const-wide v8, 0x165c00000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v6, v8}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    const-wide v8, 0x167700000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    iget-object v9, v3, Lng/e;->a:Ljava/lang/String;

    invoke-virtual {v6, v8, v9}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    sget-object v8, Lag/g0;->c:Lcc/n;

    const-wide v8, 0x168800000000L

    invoke-static {v8, v9}, Lxa/k;->a(J)Ljava/lang/String;

    new-instance v8, Landroid/content/pm/ShortcutInfo$Builder;

    iget-object v8, v3, Lng/e;->a:Ljava/lang/String;

    new-instance v9, Landroid/content/pm/ShortcutInfo$Builder;

    invoke-direct {v9, v0, v8}, Landroid/content/pm/ShortcutInfo$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    iget-object v3, v3, Lng/e;->c:Ljava/lang/String;

    invoke-virtual {v9, v3}, Landroid/content/pm/ShortcutInfo$Builder;->setShortLabel(Ljava/lang/CharSequence;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v3

    invoke-virtual {v3, v4}, Landroid/content/pm/ShortcutInfo$Builder;->setIcon(Landroid/graphics/drawable/Icon;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v3

    invoke-virtual {v3, v6}, Landroid/content/pm/ShortcutInfo$Builder;->setIntent(Landroid/content/Intent;)Landroid/content/pm/ShortcutInfo$Builder;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/pm/ShortcutInfo$Builder;->build()Landroid/content/pm/ShortcutInfo;

    move-result-object v3

    const-wide v8, 0x169400000000L

    invoke-static {v8, v9, v7}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v2}, Ljava/util/ArrayList;->size()I

    move-result v3

    invoke-virtual {v1}, Landroid/content/pm/ShortcutManager;->getMaxShortcutCountPerActivity()I

    move-result v4

    const/4 v6, 0x3

    invoke-static {v4, v6}, Ljava/lang/Math;->min(II)I

    move-result v4
    :try_end_e4
    .catch Ljava/lang/Exception; {:try_start_84 .. :try_end_e4} :catch_e7

    if-le v3, v4, :cond_2f

    goto :goto_f1

    :catch_e7
    move-exception v3

    instance-of v4, v3, Ljava/util/concurrent/ExecutionException;

    if-nez v4, :cond_2f

    invoke-static {v3, v5}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto/16 :goto_2f

    :cond_f1
    :goto_f1
    sget-object p0, Lag/g0;->c:Lcc/n;

    const-wide v3, 0x169f00000000L

    invoke-static {v3, v4}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v1, v2}, Landroid/content/pm/ShortcutManager;->setDynamicShortcuts(Ljava/util/List;)Z

    :cond_fe
    :goto_fe
    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    const/16 v1, 0x32

    const/4 v2, 0x0

    const/4 v3, 0x0

    invoke-static {v0, v2, v3, v1}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_15
    :goto_15
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    const-string v4, "ext"

    if-eqz v1, :cond_39

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/e;

    iget-object v5, v1, Lng/e;->c:Ljava/lang/String;

    invoke-static {v5}, Lxc/n;->J(Ljava/lang/CharSequence;)Z

    move-result v5

    if-nez v5, :cond_15

    sget-object v5, Lfh/b;->a:Ljava/util/List;

    iget-object v5, v1, Lng/e;->g:Ljava/lang/String;

    invoke-static {v5}, Lfh/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-eqz v5, :cond_15

    invoke-virtual {v1, v4, v5}, Lng/e;->b(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_15

    :cond_39
    :try_start_39
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->e:Lah/i0;

    sget-object v1, Lng/b;->a:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lng/c;

    const/16 v5, 0x3e

    invoke-static {v0, v1, v3, v5}, Lah/i0;->l(Lah/i0;Lng/c;ZI)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/lang/Iterable;

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {v0}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_59
    :goto_59
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_72

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    move-object v5, v3

    check-cast v5, Lng/e;

    invoke-virtual {v5, v4}, Lng/e;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_59

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_59

    :catch_70
    move-exception v0

    goto :goto_7c

    :cond_72
    const/16 v0, 0xa

    invoke-static {v1, v0}, Ldc/s;->s0(Ljava/lang/Iterable;I)Ljava/util/List;

    move-result-object v0

    invoke-static {v0}, Lah/l2;->a(Ljava/util/List;)V
    :try_end_7b
    .catch Ljava/lang/Exception; {:try_start_39 .. :try_end_7b} :catch_70

    return-void

    :goto_7c
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
