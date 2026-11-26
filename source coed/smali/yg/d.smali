###### Class yg.d (yg.d)
.class public final Lyg/d;
.super Lyg/b;


# virtual methods
.method public final a()Z
    .registers 2

    sget-object v0, Lvh/p;->a:Lcc/n;

    invoke-static {}, Lvh/p;->k()Z

    move-result v0

    return v0
.end method

.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_29

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p2

    const v0, -0x7ed8ea7f

    if-eq p2, v0, :cond_10

    goto :goto_29

    :cond_10
    const-string p2, "android.intent.action.SCREEN_OFF"

    invoke-virtual {p1, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_29

    sget-boolean p1, Lstudio/scillarium/ottnavigator/MainActivity;->p:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/MainActivity;->r:Ljava/lang/ref/WeakReference;

    if-eqz p1, :cond_29

    invoke-virtual {p1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lstudio/scillarium/ottnavigator/MainActivity;

    if-eqz p1, :cond_29

    const/4 p2, 0x1

    iput-boolean p2, p1, Lstudio/scillarium/ottnavigator/MainActivity;->o:Z

    :cond_29
    :goto_29
    return-void
.end method
