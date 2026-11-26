###### Class vh.p1 (vh.p1)
.class public final Lvh/p1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Ljava/util/List;

.field public final synthetic c:Landroid/content/pm/PackageManager;

.field public final synthetic d:Ljava/util/ArrayList;

.field public final synthetic e:Landroid/app/Activity;

.field public final synthetic f:Lpc/a;


# direct methods
.method public constructor <init>(Lsh/x;Ljava/util/List;Landroid/content/pm/PackageManager;Ljava/util/ArrayList;Landroid/app/Activity;Lpc/a;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/p1;->a:Lsh/x;

    iput-object p2, p0, Lvh/p1;->b:Ljava/util/List;

    iput-object p3, p0, Lvh/p1;->c:Landroid/content/pm/PackageManager;

    iput-object p4, p0, Lvh/p1;->d:Ljava/util/ArrayList;

    iput-object p5, p0, Lvh/p1;->e:Landroid/app/Activity;

    iput-object p6, p0, Lvh/p1;->f:Lpc/a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 23

    move-object/from16 v1, p0

    iget-object v0, v1, Lvh/p1;->d:Ljava/util/ArrayList;

    iget-object v2, v1, Lvh/p1;->c:Landroid/content/pm/PackageManager;

    :try_start_6
    new-instance v3, Lsh/h;

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1300da

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Lvh/o1;

    iget-object v6, v1, Lvh/p1;->f:Lpc/a;

    invoke-direct {v5, v6}, Lvh/o1;-><init>(Lpc/a;)V

    const/4 v6, 0x4

    invoke-direct {v3, v4, v5, v6}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v4, v1, Lvh/p1;->a:Lsh/x;

    invoke-virtual {v4}, Lsh/x;->b()V

    iget-object v4, v1, Lvh/p1;->b:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v21

    :cond_2b
    :goto_2b
    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_91

    invoke-interface/range {v21 .. v21}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/content/pm/ApplicationInfo;

    iget-object v5, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    sget-object v6, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v6

    invoke-virtual {v6}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v6

    if-nez v6, :cond_2b

    iget-object v6, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v6}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v6

    iget-object v7, v4, Landroid/content/pm/ApplicationInfo;->packageName:Ljava/lang/String;

    invoke-virtual {v2, v7}, Landroid/content/pm/PackageManager;->getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v7

    if-nez v6, :cond_59

    if-eqz v7, :cond_2b

    :cond_59
    sget-object v6, Lag/g0;->c:Lcc/n;

    invoke-virtual {v4, v2}, Landroid/content/pm/PackageItemInfo;->loadLabel(Landroid/content/pm/PackageManager;)Ljava/lang/CharSequence;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v0, v5}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v6

    move v7, v6

    new-instance v6, Lvh/n1;

    invoke-direct {v6, v5, v0}, Lvh/n1;-><init>(Ljava/lang/String;Ljava/util/ArrayList;)V

    invoke-static {v7}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v14

    new-instance v7, Ljg/x1;

    const/4 v8, 0x1

    invoke-direct {v7, v0, v5, v8}, Ljg/x1;-><init>(Ljava/lang/Object;Ljava/lang/Comparable;I)V

    const v20, 0xfbfa

    const/4 v5, 0x0

    move-object/from16 v19, v7

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    invoke-static/range {v3 .. v20}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_2b

    :catch_8f
    move-exception v0

    goto :goto_97

    :cond_91
    iget-object v0, v1, Lvh/p1;->e:Landroid/app/Activity;

    invoke-virtual {v3, v0}, Lsh/h;->g(Landroid/app/Activity;)V
    :try_end_96
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_96} :catch_8f

    return-void

    :goto_97
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
