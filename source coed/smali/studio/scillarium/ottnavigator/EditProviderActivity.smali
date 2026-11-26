###### Class studio.scillarium.ottnavigator.EditProviderActivity (studio.scillarium.ottnavigator.EditProviderActivity)
.class public final Lstudio/scillarium/ottnavigator/EditProviderActivity;
.super Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;


# static fields
.field public static m:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Loh/h3;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;-><init>()V

    return-void
.end method


# virtual methods
.method public final attachBaseContext(Landroid/content/Context;)V
    .registers 4

    invoke-static {p1}, Lvh/z;->b(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lvh/z;->a(Landroid/content/Context;Ljava/lang/String;Z)Landroid/content/Context;

    move-result-object p1

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->attachBaseContext(Landroid/content/Context;)V

    return-void
.end method

.method public final k()Ljava/lang/String;
    .registers 2

    sget-object v0, Lvh/f1;->x:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    return-object v0
.end method

.method public final onCreate(Landroid/os/Bundle;)V
    .registers 8

    invoke-super {p0, p1}, Lstudio/scillarium/ottnavigator/ui/BaseTopLevelActivity;->onCreate(Landroid/os/Bundle;)V

    sget-boolean p1, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz p1, :cond_8

    return-void

    :cond_8
    invoke-virtual {p0}, Landroid/app/Activity;->getIntent()Landroid/content/Intent;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/Intent;->getExtras()Landroid/os/Bundle;

    move-result-object p1

    new-instance v0, Loh/s2;

    invoke-direct {v0}, Loh/s2;-><init>()V

    const/4 v1, 0x0

    if-eqz p1, :cond_1f

    const-string v2, "prov_tpl"

    invoke-virtual {p1, v2}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    goto :goto_20

    :cond_1f
    move-object v2, v1

    :goto_20
    if-eqz p1, :cond_28

    const-string v1, "prov_id"

    invoke-virtual {p1, v1}, Landroid/os/BaseBundle;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    :cond_28
    new-instance p1, Landroid/os/Bundle;

    invoke-direct {p1}, Landroid/os/Bundle;-><init>()V

    sget-object v3, Lxa/k;->a:[Ljava/lang/String;

    if-eqz v2, :cond_3d

    const-wide v4, 0x6cf200000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1, v4, v2}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_3d
    if-eqz v1, :cond_4b

    const-wide v4, 0x6cfb00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {p1, v2, v1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_4b
    invoke-virtual {v0, p1}, Landroidx/fragment/app/c;->O(Landroid/os/Bundle;)V

    invoke-virtual {p0}, Landroidx/fragment/app/FragmentActivity;->g()Lj1/p;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v1, Landroidx/fragment/app/a;

    invoke-direct {v1, p1}, Landroidx/fragment/app/a;-><init>(Landroidx/fragment/app/FragmentManager;)V

    const p1, 0x1020002

    invoke-virtual {v1, p1, v0}, Landroidx/fragment/app/g;->d(ILandroidx/fragment/app/c;)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Landroidx/fragment/app/a;->f(Z)I

    return-void
.end method

###### Class studio.scillarium.ottnavigator.EditProviderActivity.a (studio.scillarium.ottnavigator.EditProviderActivity$a)
.class public final Lstudio/scillarium/ottnavigator/EditProviderActivity$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Landroid/app/Activity;Log/v;Log/a0$a;Loh/h3;)V
    .registers 6

    sget-boolean v0, Lstudio/scillarium/ottnavigator/a;->f:Z

    if-eqz v0, :cond_5

    goto :goto_7

    :cond_5
    if-nez p1, :cond_8

    :goto_7
    return-void

    :cond_8
    const/4 v0, 0x0

    if-eqz p2, :cond_1c

    invoke-virtual {p2}, Log/a0$a;->a()Z

    move-result v1

    if-nez v1, :cond_1c

    sget-boolean p1, Lvh/m1;->a:Z

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    const p1, 0x7f13007c

    invoke-static {p1, p0, v0}, La3/c;->e(ILandroid/app/Activity;Ljava/lang/Number;)V

    return-void

    :cond_1c
    sput-object v0, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    if-eqz p3, :cond_27

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p3}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    sput-object v0, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    :cond_27
    new-instance p3, Landroid/content/Intent;

    const-class v0, Lstudio/scillarium/ottnavigator/EditProviderActivity;

    invoke-direct {p3, p0, v0}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    new-instance v0, Landroid/os/Bundle;

    invoke-direct {v0}, Landroid/os/Bundle;-><init>()V

    const-string v1, "prov_tpl"

    iget-object p1, p1, Log/v;->a:Ljava/lang/String;

    invoke-virtual {v0, v1, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_47

    iget p1, p2, Log/a0$a;->a:I

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    const-string p2, "prov_id"

    invoke-virtual {v0, p2, p1}, Landroid/os/BaseBundle;->putString(Ljava/lang/String;Ljava/lang/String;)V

    :cond_47
    invoke-virtual {p3, v0}, Landroid/content/Intent;->putExtras(Landroid/os/Bundle;)Landroid/content/Intent;

    invoke-virtual {p0, p3}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method
