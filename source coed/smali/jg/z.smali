###### Class jg.z (jg.z)
.class public final Ljg/z;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/z;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ljg/z;->b:Lstudio/scillarium/ottnavigator/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Ljg/z;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_e

    goto :goto_37

    :cond_e
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1
    :try_end_12
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_12} :catch_15

    if-nez v1, :cond_17

    goto :goto_37

    :catch_15
    move-exception v1

    goto :goto_34

    :cond_17
    :try_start_17
    sget-object v1, Lvf/a;->a:Lag/w;

    iget-object v1, p0, Ljg/z;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v2, v1, Lstudio/scillarium/ottnavigator/c;->f0:Lstudio/scillarium/ottnavigator/c$d;

    if-nez v2, :cond_20

    move-object v2, v0

    :cond_20
    iget-object v2, v2, Lstudio/scillarium/ottnavigator/c$d;->n:Landroid/view/View;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    sget-object v3, Lvf/a;->d:Lvf/a$a;

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v3, Lvf/a;->a:Lag/w;

    const/4 v4, 0x1

    invoke-virtual {v3, v2, v1, v4}, Lag/w;->k(Landroid/view/View;Landroidx/fragment/app/FragmentActivity;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;
    :try_end_33
    .catch Ljava/lang/IllegalStateException; {:try_start_17 .. :try_end_33} :catch_37
    .catch Ljava/lang/Exception; {:try_start_17 .. :try_end_33} :catch_15

    goto :goto_37

    :goto_34
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :catch_37
    :goto_37
    return-void
.end method
