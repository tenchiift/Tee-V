###### Class oh.l3 (oh.l3)
.class public final Loh/l3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Log/a0$a;

.field public final synthetic c:Loh/h3;

.field public final synthetic d:Landroid/app/Activity;

.field public final synthetic e:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Log/a0$a;Loh/h3;Landroid/app/Activity;Ljava/lang/String;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/l3;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Loh/l3;->b:Log/a0$a;

    iput-object p3, p0, Loh/l3;->c:Loh/h3;

    iput-object p4, p0, Loh/l3;->d:Landroid/app/Activity;

    iput-object p5, p0, Loh/l3;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    iget-object v1, p0, Loh/l3;->a:Ljava/lang/ref/WeakReference;

    if-eqz v1, :cond_17

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/app/Activity;

    if-eqz v1, :cond_16

    invoke-virtual {v1}, Landroid/app/Activity;->isFinishing()Z

    move-result v1
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_11} :catch_14

    if-nez v1, :cond_16

    goto :goto_17

    :catch_14
    move-exception v1

    goto :goto_37

    :cond_16
    return-void

    :cond_17
    :goto_17
    iget-object v1, p0, Loh/l3;->b:Log/a0$a;

    iget-object v2, p0, Loh/l3;->d:Landroid/app/Activity;

    iget-object v3, p0, Loh/l3;->c:Loh/h3;

    if-nez v1, :cond_25

    :try_start_1f
    iget-object v1, p0, Loh/l3;->e:Ljava/lang/String;

    invoke-virtual {v3, v2, v1}, Loh/h3;->s(Landroid/app/Activity;Ljava/lang/String;)V

    return-void

    :cond_25
    invoke-virtual {v3}, Lsh/d;->d()V

    new-instance v4, Lsh/a;

    new-instance v5, Loh/k3;

    invoke-direct {v5, v3}, Loh/k3;-><init>(Loh/h3;)V

    const/4 v3, 0x6

    invoke-direct {v4, v1, v0, v5, v3}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    invoke-virtual {v4, v2}, Lsh/a;->m(Landroid/app/Activity;)V
    :try_end_36
    .catch Ljava/lang/Exception; {:try_start_1f .. :try_end_36} :catch_14

    return-void

    :goto_37
    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
