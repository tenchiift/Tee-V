###### Class og.j (og.j)
.class public final Log/j;
.super Ljava/lang/Object;


# static fields
.field public static a:Z

.field public static b:Li5/h;

.field public static c:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lnh/u;",
            ">;"
        }
    .end annotation
.end field

.field public static d:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Lstudio/scillarium/ottnavigator/f$a;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public static a(Landroid/content/Context;)V
    .registers 6

    sget-object v0, Lkg/g3;->D1:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_43

    sget-boolean v0, Log/j;->a:Z

    if-nez v0, :cond_43

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    if-eqz v0, :cond_16

    goto :goto_43

    :cond_16
    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Log/j$a;

    invoke-direct {v2, p0}, Log/j$a;-><init>(Landroid/content/Context;)V

    const-wide/16 v3, 0x0

    cmp-long p0, v0, v3

    if-gtz p0, :cond_38

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_38
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_43
    :goto_43
    return-void
.end method

.method public static b(Landroid/app/Activity;Lstudio/scillarium/ottnavigator/ui/CastProxy;)V
    .registers 10

    const/4 v0, 0x0

    if-eqz p1, :cond_8

    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/CastProxy;->getButton()Landroidx/mediarouter/app/MediaRouteButton;

    move-result-object v1

    goto :goto_9

    :cond_8
    move-object v1, v0

    :goto_9
    const/16 v2, 0x8

    if-eqz v1, :cond_66

    sget-boolean v1, Log/j;->a:Z

    if-eqz v1, :cond_66

    sget-object v1, Lkg/g3;->D1:Lkg/g3;

    const/4 v3, 0x1

    invoke-virtual {v1, v3}, Lkg/g3;->l(Z)Z

    move-result v1

    if-eqz v1, :cond_66

    :try_start_1a
    invoke-static {p0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v1

    new-instance v4, Lc5/o;

    invoke-direct {v4, p1}, Lc5/o;-><init>(Ljava/lang/Object;)V

    invoke-virtual {v1, v4}, Lj7/b;->a(Lc5/o;)V

    const-string v4, "Must be called from the main thread."

    invoke-static {v4}, Lt7/g;->b(Ljava/lang/String;)V

    iget-object v1, v1, Lj7/b;->c:Lj7/g;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;
    :try_end_30
    .catch Ljava/lang/Exception; {:try_start_1a .. :try_end_30} :catch_55

    const/4 v4, 0x0

    :try_start_31
    iget-object v1, v1, Lj7/g;->a:Lj7/u;

    invoke-interface {v1}, Lj7/u;->h()I

    move-result v1
    :try_end_37
    .catch Landroid/os/RemoteException; {:try_start_31 .. :try_end_37} :catch_38
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_37} :catch_55

    goto :goto_4f

    :catch_38
    :try_start_38
    sget-object v1, Lj7/g;->c:Lo7/b;

    const-class v5, Lj7/u;

    invoke-virtual {v5}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v5

    const/4 v6, 0x2

    new-array v6, v6, [Ljava/lang/Object;

    const-string v7, "addCastStateListener"

    aput-object v7, v6, v4

    aput-object v5, v6, v3

    const-string v5, "Unable to call %s on %s."

    invoke-virtual {v1, v5, v6}, Lo7/b;->b(Ljava/lang/String;[Ljava/lang/Object;)V

    const/4 v1, 0x1

    :goto_4f
    if-ne v1, v3, :cond_57

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    goto :goto_5a

    :catch_55
    move-exception p0

    goto :goto_62

    :cond_57
    invoke-virtual {p1, v4}, Landroid/view/View;->setVisibility(I)V

    :goto_5a
    invoke-virtual {p1}, Lstudio/scillarium/ottnavigator/ui/CastProxy;->getButton()Landroidx/mediarouter/app/MediaRouteButton;

    move-result-object p1

    invoke-static {p0, p1}, Lj7/a;->a(Landroid/app/Activity;Landroidx/mediarouter/app/MediaRouteButton;)V
    :try_end_61
    .catch Ljava/lang/Exception; {:try_start_38 .. :try_end_61} :catch_55

    goto :goto_6b

    :goto_62
    invoke-static {p0, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    goto :goto_6b

    :cond_66
    if-eqz p1, :cond_6b

    invoke-virtual {p1, v2}, Landroid/view/View;->setVisibility(I)V

    :cond_6b
    :goto_6b
    return-void
.end method

.method public static c(Ljh/j;Ljava/lang/String;Z)Z
    .registers 7

    sget-boolean v0, Log/j;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    sget-object v0, Lkg/g3;->D1:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_3b

    sget-object v0, Log/j;->b:Li5/h;

    if-nez v0, :cond_13

    goto :goto_2e

    :cond_13
    iget-object v3, v0, Li5/h;->n:Lk7/d;

    if-eqz v3, :cond_3b

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-nez v3, :cond_2f

    if-nez p2, :cond_2e

    sget-boolean p0, Lvh/m1;->a:Z

    const p0, 0x7f1301de

    const/4 p1, 0x0

    invoke-static {p0, p1, p1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    :cond_2e
    :goto_2e
    return v1

    :cond_2f
    sget-object p2, Lah/e2;->a:Lah/e2;

    new-instance v1, Lcg/d;

    const/4 v3, 0x4

    invoke-direct {v1, p1, p0, v0, v3}, Lcg/d;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {p2, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return v2

    :cond_3b
    return v1
.end method

.method public static d(Lnh/u;Z)Z
    .registers 6

    sget-boolean v0, Log/j;->a:Z

    const/4 v1, 0x0

    if-eqz v0, :cond_3b

    sget-object v0, Lkg/g3;->D1:Lkg/g3;

    const/4 v2, 0x1

    invoke-virtual {v0, v2}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_3b

    sget-object v0, Log/j;->b:Li5/h;

    if-nez v0, :cond_13

    goto :goto_2e

    :cond_13
    iget-object v3, v0, Li5/h;->n:Lk7/d;

    if-eqz v3, :cond_3b

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    invoke-virtual {v3}, Lstudio/scillarium/ottnavigator/b;->l()Z

    move-result v3

    if-nez v3, :cond_2f

    if-nez p1, :cond_2e

    sget-boolean p0, Lvh/m1;->a:Z

    const p0, 0x7f1301de

    const/4 p1, 0x0

    invoke-static {p0, p1, p1}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    :cond_2e
    :goto_2e
    return v1

    :cond_2f
    sget-object p1, Lah/e2;->a:Lah/e2;

    new-instance v1, Lah/b5;

    const/4 v3, 0x6

    invoke-direct {v1, v3, p0, v0}, Lah/b5;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {p1, v1}, Lah/e2;->f(Lah/e2;Lpc/a;)V

    return v2

    :cond_3b
    return v1
.end method

###### Class og.j.a (og.j$a)
.class public final Log/j$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/content/Context;


# direct methods
.method public constructor <init>(Landroid/content/Context;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/j$a;->a:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Log/j$a;->a:Landroid/content/Context;

    invoke-static {v0}, Lj7/b;->c(Landroid/content/Context;)Lj7/b;

    move-result-object v0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_1d

    const/4 v1, 0x1

    :try_start_7
    sput-boolean v1, Log/j;->a:Z

    new-instance v1, Li5/h;

    invoke-direct {v1, v0}, Li5/h;-><init>(Lj7/b;)V

    new-instance v0, Log/j$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, v1, Li5/h;->j:Log/j$b;

    sput-object v1, Log/j;->b:Li5/h;
    :try_end_17
    .catch Ljava/lang/Exception; {:try_start_7 .. :try_end_17} :catch_18

    goto :goto_1d

    :catch_18
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_1d
    :goto_1d
    return-void
.end method

###### Class og.j.b (og.j$b)
.class public final Log/j$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

###### Class og.j.c (og.j$c)
.class public final Log/j$c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Li5/h;

.field public final synthetic c:Lnh/u;

.field public final synthetic d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Li5/h;Lnh/u;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/j$c;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Log/j$c;->b:Li5/h;

    iput-object p3, p0, Log/j$c;->c:Lnh/u;

    iput-object p4, p0, Log/j$c;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 24

    move-object/from16 v1, p0

    :try_start_2
    iget-object v0, v1, Log/j$c;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_19

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/Activity;

    if-eqz v0, :cond_18

    invoke-virtual {v0}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_18

    goto :goto_19

    :catch_15
    move-exception v0

    goto/16 :goto_88

    :cond_18
    return-void

    :cond_19
    :goto_19
    const-string v0, "chromecast"

    const/4 v2, 0x2

    new-array v2, v2, [Ljava/lang/Object;

    const-string v3, "play"

    const/4 v4, 0x0

    aput-object v3, v2, v4

    const-string v3, "channel"

    const/4 v4, 0x1

    aput-object v3, v2, v4

    invoke-static {v0, v2}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, v1, Log/j$c;->b:Li5/h;

    sget-object v7, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v2, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    new-instance v2, Lc5/u0$a;

    invoke-direct {v2}, Ljava/lang/Object;-><init>()V

    iget-object v3, v1, Log/j$c;->c:Lnh/u;

    iget-object v3, v3, Lnh/u;->b:Lng/e;

    invoke-virtual {v3}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object v3

    iput-object v3, v2, Lc5/u0$a;->a:Ljava/lang/CharSequence;

    new-instance v13, Lc5/u0;

    invoke-direct {v13, v2}, Lc5/u0;-><init>(Lc5/u0$a;)V

    const-string v4, "video/x-unknown"

    iget-object v2, v1, Log/j$c;->d:Ljava/lang/String;

    invoke-static {v2}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    const/4 v5, 0x0

    if-eqz v3, :cond_5a

    new-instance v2, Lc5/t0$f;

    const/4 v9, 0x0

    move-object v6, v5

    move-object v8, v7

    invoke-direct/range {v2 .. v9}, Lc5/t0$f;-><init>(Landroid/net/Uri;Ljava/lang/String;Lc5/t0$d;Lc5/t0$a;Ljava/util/List;Ljava/util/List;Ljava/lang/Object;)V

    move-object v11, v2

    goto :goto_5b

    :cond_5a
    move-object v11, v5

    :goto_5b
    new-instance v8, Lc5/t0;

    const-string v9, ""

    new-instance v10, Lc5/t0$c;

    const-wide/high16 v2, -0x8000000000000000L

    invoke-direct {v10, v2, v3}, Lc5/t0$c;-><init>(J)V

    new-instance v12, Lc5/t0$e;

    const-wide v15, -0x7fffffffffffffffL    # -4.9E-324

    const v21, -0x800001

    move-wide/from16 v17, v15

    move-wide/from16 v19, v15

    move/from16 v22, v21

    move-object v14, v12

    invoke-direct/range {v14 .. v22}, Lc5/t0$e;-><init>(JJJFF)V

    invoke-direct/range {v8 .. v13}, Lc5/t0;-><init>(Ljava/lang/String;Lc5/t0$c;Lc5/t0$f;Lc5/t0$e;Lc5/u0;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v8}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v2

    invoke-virtual {v0, v2}, Li5/h;->V(Ljava/util/List;)V
    :try_end_87
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_87} :catch_15

    return-void

    :goto_88
    const/4 v2, 0x0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method

###### Class og.j.d (og.j$d)
.class public final Log/j$d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Li5/h;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Ljava/lang/String;


# direct methods
.method public constructor <init>(Li5/h;Ljh/j;Ljava/lang/String;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/j$d;->a:Li5/h;

    iput-object p2, p0, Log/j$d;->b:Ljh/j;

    iput-object p3, p0, Log/j$d;->c:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 25

    move-object/from16 v1, p0

    const/4 v2, 0x0

    :try_start_3
    const-string v0, "chromecast"

    const/4 v3, 0x2

    new-array v3, v3, [Ljava/lang/Object;

    const-string v4, "play"

    const/4 v5, 0x0

    aput-object v4, v3, v5

    const-string v4, "vod"

    const/4 v5, 0x1

    aput-object v4, v3, v5

    invoke-static {v0, v3}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    iget-object v0, v1, Log/j$d;->a:Li5/h;

    sget-object v8, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    sget-object v3, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    new-instance v3, Lc5/u0$a;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    iget-object v4, v1, Log/j$d;->b:Ljh/j;

    iget-object v4, v4, Ljh/j;->c:Lfg/c;

    invoke-virtual {v4}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lc5/u0$a;->a:Ljava/lang/CharSequence;

    new-instance v14, Lc5/u0;

    invoke-direct {v14, v3}, Lc5/u0;-><init>(Lc5/u0$a;)V

    const-string v5, "video/x-unknown"

    iget-object v3, v1, Log/j$d;->c:Ljava/lang/String;

    if-nez v3, :cond_37

    move-object v4, v2

    goto :goto_3c

    :cond_37
    invoke-static {v3}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v3

    move-object v4, v3

    :goto_3c
    const/4 v6, 0x0

    if-eqz v4, :cond_49

    new-instance v3, Lc5/t0$f;

    const/4 v10, 0x0

    move-object v7, v6

    move-object v9, v8

    invoke-direct/range {v3 .. v10}, Lc5/t0$f;-><init>(Landroid/net/Uri;Ljava/lang/String;Lc5/t0$d;Lc5/t0$a;Ljava/util/List;Ljava/util/List;Ljava/lang/Object;)V

    move-object v12, v3

    goto :goto_4a

    :cond_49
    move-object v12, v6

    :goto_4a
    new-instance v9, Lc5/t0;

    const-string v10, ""

    new-instance v11, Lc5/t0$c;

    const-wide/high16 v3, -0x8000000000000000L

    invoke-direct {v11, v3, v4}, Lc5/t0$c;-><init>(J)V

    new-instance v15, Lc5/t0$e;

    const-wide v16, -0x7fffffffffffffffL    # -4.9E-324

    const v22, -0x800001

    move-wide/from16 v18, v16

    move-wide/from16 v20, v16

    move/from16 v23, v22

    invoke-direct/range {v15 .. v23}, Lc5/t0$e;-><init>(JJJFF)V

    move-object v13, v15

    invoke-direct/range {v9 .. v14}, Lc5/t0;-><init>(Ljava/lang/String;Lc5/t0$c;Lc5/t0$f;Lc5/t0$e;Lc5/u0;)V

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v9}, Ljava/util/Collections;->singletonList(Ljava/lang/Object;)Ljava/util/List;

    move-result-object v3

    invoke-virtual {v0, v3}, Li5/h;->V(Ljava/util/List;)V
    :try_end_76
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_76} :catch_77

    return-void

    :catch_77
    move-exception v0

    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
