###### Class jg.a1 (jg.a1)
.class public final Ljg/a1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lstudio/scillarium/ottnavigator/StudioActivity;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lstudio/scillarium/ottnavigator/StudioActivity;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljg/a1;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Ljg/a1;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    iget-object v0, p0, Ljg/a1;->b:Lstudio/scillarium/ottnavigator/StudioActivity;

    :try_start_2
    iget-object v1, p0, Ljg/a1;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/view/View;

    if-nez v1, :cond_d

    goto :goto_13

    :cond_d
    invoke-virtual {v1}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v1

    if-nez v1, :cond_14

    :goto_13
    return-void

    :cond_14
    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->t()V

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/StudioActivity;->w()V
    :try_end_1a
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_1a} :catch_1b

    return-void

    :catch_1b
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
