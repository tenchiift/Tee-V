###### Class yg.a (yg.a)
.class public final Lyg/a;
.super Lyg/b;


# instance fields
.field public final c:Lag/c;


# direct methods
.method public constructor <init>(Lag/c;)V
    .registers 3

    const-string v0, "android.intent.action.SCREEN_ON"

    filled-new-array {v0}, [Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lyg/b;-><init>([Ljava/lang/String;)V

    iput-object p1, p0, Lyg/a;->c:Lag/c;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 3

    sget-boolean v0, Lkg/a;->h:Z

    if-nez v0, :cond_5

    goto :goto_f

    :cond_5
    sget-object v0, Lkg/g3;->k3:Lkg/g3;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Lkg/g3;->l(Z)Z

    move-result v0

    if-eqz v0, :cond_f

    return v1

    :cond_f
    :goto_f
    const/4 v0, 0x0

    return v0
.end method

.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_4b

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x56ac2893

    if-eq v0, v1, :cond_10

    goto :goto_4b

    :cond_10
    const-string v0, "android.intent.action.SCREEN_ON"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_4b

    sget-object p2, Lkg/g3;->k3:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p2, v0}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_4b

    iget-object p2, p0, Lyg/a;->c:Lag/c;

    iget p2, p2, Lag/c;->a:I

    if-lez p2, :cond_28

    return-void

    :cond_28
    sget-boolean p2, Lkg/a;->h:Z

    if-nez p2, :cond_2d

    goto :goto_4b

    :cond_2d
    :try_start_2d
    const-string p2, "run_screen_on"

    const/4 v0, 0x0

    new-array v0, v0, [Ljava/lang/Object;

    invoke-static {p2, v0}, Log/b0;->a(Ljava/lang/String;[Ljava/lang/Object;)V

    new-instance p2, Landroid/content/Intent;

    const-class v0, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x10000000

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_45
    .catch Ljava/lang/Exception; {:try_start_2d .. :try_end_45} :catch_46

    return-void

    :catch_46
    move-exception p1

    const/4 p2, 0x0

    invoke-static {p1, p2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :cond_4b
    :goto_4b
    return-void
.end method
