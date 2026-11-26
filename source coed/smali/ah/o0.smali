###### Class ah.o0 (ah.o0)
.class public final Lah/o0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/o0;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lah/o0;->a:Landroid/app/Activity;

    instance-of v1, v0, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz v1, :cond_15

    check-cast v0, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/MainActivity;->p()Lstudio/scillarium/ottnavigator/c;

    move-result-object v0

    if-eqz v0, :cond_14

    invoke-virtual {v0}, Lstudio/scillarium/ottnavigator/c;->h0()V

    return-void

    :catch_12
    move-exception v0

    goto :goto_19

    :cond_14
    return-void

    :cond_15
    invoke-virtual {v0}, Landroid/app/Activity;->finish()V
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_18} :catch_12

    return-void

    :goto_19
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
