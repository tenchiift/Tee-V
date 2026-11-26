###### Class kg.x2 (kg.x2)
.class public final Lkg/x2;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/concurrent/CopyOnWriteArrayList;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/concurrent/CopyOnWriteArrayList<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/concurrent/CopyOnWriteArrayList;

    invoke-direct {v0}, Ljava/util/concurrent/CopyOnWriteArrayList;-><init>()V

    sput-object v0, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    return-void
.end method

.method public static a(Landroid/app/Activity;Ljava/lang/String;Lcg/z;Lpc/a;)V
    .registers 24

    move-object/from16 v0, p3

    new-instance v1, Lsh/h;

    const/4 v2, 0x4

    move-object/from16 v3, p1

    invoke-direct {v1, v3, v0, v2}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    sget-object v2, Lkg/d3;->g:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_1a
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_6a

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lkg/d3$a$a;

    invoke-virtual/range {p2 .. p2}, Lcg/z;->c()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v13

    iget-object v4, v3, Lkg/d3$a$a;->a:Ljava/lang/String;

    iget v3, v3, Lkg/d3$a$a;->d:I

    int-to-long v5, v3

    const-wide v7, 0xff000000L

    or-long/2addr v5, v7

    long-to-int v3, v5

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-static {v13}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v3, Lkg/b0;

    const/4 v5, 0x1

    move-object/from16 v6, p2

    invoke-direct {v3, v6, v2, v0, v5}, Lkg/b0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    const v18, 0xf1fe

    move-object/from16 v17, v3

    const/4 v3, 0x0

    move-object v2, v4

    const/4 v4, 0x0

    const/4 v5, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    goto :goto_1a

    :cond_6a
    move-object/from16 v2, p0

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public static b(Landroid/app/Activity;)V
    .registers 8

    const-string v0, "package:"

    sget-boolean v1, Lkg/a;->h:Z

    if-nez v1, :cond_7

    goto :goto_6e

    :cond_7
    sget-object v1, Lkg/g3;->k3:Lkg/g3;

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Lkg/g3;->l(Z)Z

    move-result v1

    if-nez v1, :cond_11

    goto :goto_6e

    :cond_11
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x17

    if-lt v1, v2, :cond_6e

    sget-object v2, Lkg/x2;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    const-string v3, "android.permission.RECEIVE_BOOT_COMPLETED"

    invoke-virtual {v2, v3}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    move-result v4

    const/16 v5, 0x3e7

    if-eqz v4, :cond_32

    invoke-static {p0, v3}, Lj0/a;->a(Landroid/content/Context;Ljava/lang/String;)I

    move-result v4

    const/4 v6, -0x1

    if-ne v4, v6, :cond_32

    filled-new-array {v3}, [Ljava/lang/String;

    move-result-object v0

    invoke-static {p0, v0, v5}, Lh0/a;->f(Landroid/app/Activity;[Ljava/lang/String;I)V

    return-void

    :cond_32
    const/16 v3, 0x1d

    if-lt v1, v3, :cond_6e

    const-string v1, "android.permission.SYSTEM_ALERT_WINDOW"

    invoke-virtual {v2, v1}, Ljava/util/concurrent/CopyOnWriteArrayList;->addIfAbsent(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6e

    invoke-static {p0}, Landroid/provider/Settings;->canDrawOverlays(Landroid/content/Context;)Z

    move-result v1

    if-nez v1, :cond_6e

    :try_start_44
    new-instance v1, Landroid/content/Intent;

    const-string v2, "android.settings.action.MANAGE_OVERLAY_PERMISSION"

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    invoke-direct {v1, v2, v0}, Landroid/content/Intent;-><init>(Ljava/lang/String;Landroid/net/Uri;)V

    invoke-virtual {p0, v1, v5}, Landroid/app/Activity;->startActivityForResult(Landroid/content/Intent;I)V
    :try_end_68
    .catch Landroid/content/ActivityNotFoundException; {:try_start_44 .. :try_end_68} :catch_6e
    .catch Ljava/lang/Exception; {:try_start_44 .. :try_end_68} :catch_69

    return-void

    :catch_69
    move-exception p0

    const/4 v0, 0x0

    invoke-static {p0, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_6e
    :cond_6e
    :goto_6e
    return-void
.end method

.method public static c(II)I
    .registers 6

    int-to-double v0, p1

    const-wide v2, 0x4004666666666666L    # 2.55

    mul-double v0, v0, v2

    double-to-int p1, v0

    shl-int/lit8 p1, p1, 0x18

    int-to-long v0, p1

    const-wide v2, 0xff000000L

    and-long/2addr v0, v2

    int-to-long p0, p0

    or-long/2addr p0, v0

    long-to-int p1, p0

    return p1
.end method
