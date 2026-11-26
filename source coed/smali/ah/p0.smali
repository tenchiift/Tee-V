###### Class ah.p0 (ah.p0)
.class public final Lah/p0;
.super Ljava/lang/Object;


# static fields
.field public static a:Ljava/lang/Boolean;


# direct methods
.method public static a(Landroid/app/Activity;)V
    .registers 6

    sget-object v0, Lah/p0;->a:Ljava/lang/Boolean;

    if-eqz v0, :cond_9

    invoke-virtual {v0}, Ljava/lang/Boolean;->booleanValue()Z

    move-result v0

    goto :goto_16

    :cond_9
    sget-object v0, Lkg/g3;->e0:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    sput-object v1, Lah/p0;->a:Ljava/lang/Boolean;

    :goto_16
    if-nez v0, :cond_19

    return-void

    :cond_19
    sget-object v0, Lkg/g3;->i:Lkg/g3$a;

    sget-object v1, Lkg/g3;->e0:Lkg/g3;

    sget-object v2, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    invoke-static {v0, v1, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    sput-object v2, Lah/p0;->a:Ljava/lang/Boolean;

    sget-object v0, Lag/g0;->c:Lcc/n;

    const/4 v0, -0x1

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    new-instance v2, Lah/p0$a;

    invoke-direct {v2, p0}, Lah/p0$a;-><init>(Landroid/app/Activity;)V

    const-wide/16 v3, 0x0

    cmp-long p0, v0, v3

    if-gtz p0, :cond_46

    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    :cond_46
    sget-object p0, Lag/g0;->c:Lcc/n;

    invoke-virtual {p0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Landroid/os/Handler;

    invoke-virtual {p0, v2, v0, v1}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

###### Class ah.p0.a (ah.p0$a)
.class public final Lah/p0$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Landroid/app/Activity;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/p0$a;->a:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Lah/p0$a;->a:Landroid/app/Activity;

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
