###### Class jg.n (jg.n)
.class public final synthetic Ljg/n;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Ljg/n;->a:I

    iput-object p1, p0, Ljg/n;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljg/n;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljg/n;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 5

    iget p1, p0, Ljg/n;->a:I

    iget-object v0, p0, Ljg/n;->d:Ljava/lang/Object;

    iget-object v1, p0, Ljg/n;->c:Ljava/lang/Object;

    iget-object v2, p0, Ljg/n;->b:Ljava/lang/Object;

    packed-switch p1, :pswitch_data_4e

    check-cast v2, Lsh/i4;

    check-cast v1, Landroidx/fragment/app/FragmentActivity;

    check-cast v0, Lkotlin/jvm/internal/a0;

    invoke-virtual {v2}, Lsh/d;->d()V

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->h:Lah/d5;

    iget-object v0, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v0, Ljh/j;

    if-nez v0, :cond_23

    iget-object v0, v2, Lsh/i4;->e:Ljh/j;

    :cond_23
    const/16 v2, 0x1c

    invoke-static {p1, v1, v0, v2}, Lah/d5;->A(Lah/d5;Landroid/app/Activity;Ljh/j;I)V

    return-void

    :pswitch_29
    check-cast v2, Landroid/content/pm/PackageManager;

    check-cast v1, Ljava/lang/String;

    check-cast v0, Lstudio/scillarium/ottnavigator/c;

    sget-object p1, Lstudio/scillarium/ottnavigator/c;->o0:Lcc/j;

    :try_start_31
    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManager;->getLeanbackLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    if-nez p1, :cond_3e

    invoke-virtual {v2, v1}, Landroid/content/pm/PackageManager;->getLaunchIntentForPackage(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    goto :goto_3e

    :catch_3c
    move-exception p1

    goto :goto_48

    :cond_3e
    :goto_3e
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v0}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v0

    invoke-virtual {v0, p1}, Landroid/content/Context;->startActivity(Landroid/content/Intent;)V
    :try_end_47
    .catch Ljava/lang/Exception; {:try_start_31 .. :try_end_47} :catch_3c

    goto :goto_4c

    :goto_48
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_4c
    return-void

    nop

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_29
    .end packed-switch
.end method
