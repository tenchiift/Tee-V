###### Class vh.w (vh.w)
.class public final Lvh/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:Lkg/k;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Ljava/util/ArrayList;Lkg/k;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/w;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lvh/w;->b:Ljava/util/ArrayList;

    iput-object p3, p0, Lvh/w;->c:Lkg/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lvh/w;->b:Ljava/util/ArrayList;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, p0, Lvh/w;->a:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_19

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/Activity;

    if-eqz v2, :cond_18

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v2

    if-nez v2, :cond_18

    goto :goto_19

    :catch_16
    move-exception v0

    goto :goto_3a

    :cond_18
    return-void

    :cond_19
    :goto_19
    invoke-virtual {v0}, Ljava/util/ArrayList;->isEmpty()Z

    move-result v2
    :try_end_1d
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_1d} :catch_16

    iget-object v3, p0, Lvh/w;->c:Lkg/k;

    if-eqz v2, :cond_36

    :try_start_21
    sget-boolean v0, Lvh/m1;->a:Z

    iget-object v0, v3, Lkg/k;->a:Landroid/app/Activity;

    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    const v3, 0x7f130197

    invoke-virtual {v2, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v0, v2, v1}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    return-void

    :cond_36
    invoke-static {v3, v0}, Lvh/x;->b(Lkg/k;Ljava/util/ArrayList;)V
    :try_end_39
    .catch Ljava/lang/Exception; {:try_start_21 .. :try_end_39} :catch_16

    return-void

    :goto_3a
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
