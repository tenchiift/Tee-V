###### Class bootr.BootUtils (bootr.BootUtils)
.class public final Lbootr/BootUtils;
.super Landroid/content/BroadcastReceiver;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 5

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p2

    if-eqz p2, :cond_69

    invoke-virtual {p2}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, -0x6a8ae6a1

    if-eq v0, v1, :cond_1e

    const v1, 0x2f94f923

    if-eq v0, v1, :cond_15

    goto :goto_69

    :cond_15
    const-string v0, "android.intent.action.BOOT_COMPLETED"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-nez p2, :cond_26

    goto :goto_69

    :cond_1e
    const-string v0, "android.intent.action.QUICKBOOT_POWERON"

    invoke-virtual {p2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_69

    :cond_26
    sget-object p2, Lkg/g3;->k3:Lkg/g3;

    const/4 v0, 0x0

    invoke-virtual {p2, v0}, Lkg/g3;->l(Z)Z

    move-result p2

    if-eqz p2, :cond_69

    sget-object p2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p2

    invoke-virtual {p2}, Lstudio/scillarium/ottnavigator/b;->i()Lag/c;

    move-result-object p2

    iget p2, p2, Lag/c;->a:I

    if-lez p2, :cond_3e

    return-void

    :cond_3e
    sget-boolean p2, Lkg/a;->h:Z

    if-nez p2, :cond_43

    goto :goto_69

    :cond_43
    sget-object p2, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->i()Z

    move-result p2

    if-eqz p2, :cond_54

    sget-object p2, Lkg/g3;->n1:Lkg/g3;

    invoke-virtual {p2, v0}, Lkg/g3;->l(Z)Z

    move-result p2

    if-nez p2, :cond_54

    goto :goto_69

    :cond_54
    :try_start_54
    new-instance p2, Landroid/content/Intent;

    const-class v0, Lstudio/scillarium/ottnavigator/MainActivity;

    invoke-direct {p2, p1, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v0, 0x10000000

    invoke-virtual {p2, v0}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_64
    .catch Ljava/lang/Exception; {:try_start_54 .. :try_end_64} :catch_65

    return-void

    :catch_65
    move-exception p1

    invoke-static {p1}, Log/b0;->b(Ljava/lang/Exception;)V

    :cond_69
    :goto_69
    return-void
.end method
