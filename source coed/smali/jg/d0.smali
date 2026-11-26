###### Class jg.d0 (jg.d0)
.class public final Ljg/d0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/c;

.field public final synthetic c:Ljava/util/List;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/c;Ljava/util/List;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/d0;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ljg/d0;->b:Lstudio/scillarium/ottnavigator/c;

    iput-object p3, p0, Ljg/d0;->c:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Ljg/d0;->a:Ljava/lang/ref/WeakReference;

    if-eqz v0, :cond_25

    invoke-virtual {v0}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroidx/lifecycle/r;

    if-eqz v0, :cond_24

    invoke-interface {v0}, Landroidx/lifecycle/r;->getLifecycle()Landroidx/lifecycle/k;

    move-result-object v0

    if-eqz v0, :cond_24

    invoke-virtual {v0}, Landroidx/lifecycle/k;->b()Landroidx/lifecycle/k$b;

    move-result-object v0

    if-eqz v0, :cond_24

    sget-object v1, Landroidx/lifecycle/k$b;->e:Landroidx/lifecycle/k$b;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/k$b;->a(Landroidx/lifecycle/k$b;)Z

    move-result v0

    const/4 v1, 0x1

    if-ne v0, v1, :cond_24

    goto :goto_25

    :catch_22
    move-exception v0

    goto :goto_2d

    :cond_24
    return-void

    :cond_25
    :goto_25
    iget-object v0, p0, Ljg/d0;->b:Lstudio/scillarium/ottnavigator/c;

    iget-object v1, p0, Ljg/d0;->c:Ljava/util/List;

    invoke-static {v0, v1}, Lstudio/scillarium/ottnavigator/c;->T(Lstudio/scillarium/ottnavigator/c;Ljava/util/List;)V
    :try_end_2c
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_2c} :catch_22

    return-void

    :goto_2d
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
