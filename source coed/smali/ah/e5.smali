###### Class ah.e5 (ah.e5)
.class public final Lah/e5;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Z

.field public final synthetic c:Lah/d5;

.field public final synthetic d:Ljh/j;

.field public final synthetic e:Landroid/app/Activity;

.field public final synthetic f:Z


# direct methods
.method public constructor <init>(Ljava/lang/String;ZLah/d5;Ljh/j;Landroid/app/Activity;Z)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lah/e5;->a:Ljava/lang/String;

    iput-boolean p2, p0, Lah/e5;->b:Z

    iput-object p3, p0, Lah/e5;->c:Lah/d5;

    iput-object p4, p0, Lah/e5;->d:Ljh/j;

    iput-object p5, p0, Lah/e5;->e:Landroid/app/Activity;

    iput-boolean p6, p0, Lah/e5;->f:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 10

    iget-object v0, p0, Lah/e5;->a:Ljava/lang/String;

    const/4 v1, 0x0

    :try_start_3
    invoke-static {v0}, Lfh/b;->a(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_7} :catch_16

    iget-object v3, p0, Lah/e5;->c:Lah/d5;

    iget-object v4, p0, Lah/e5;->e:Landroid/app/Activity;

    iget-object v5, p0, Lah/e5;->d:Ljh/j;

    if-eqz v2, :cond_19

    :try_start_f
    invoke-virtual {v3, v5}, Lah/d5;->J(Ljh/j;)V

    invoke-static {v0, v2, v4}, Lfh/b;->b(Ljava/lang/String;Ljava/lang/String;Landroid/app/Activity;)V

    return-void

    :catch_16
    move-exception v0

    goto/16 :goto_fd

    :cond_19
    sget-object v2, Lkg/g3;->x4:Lkg/g3;

    const/4 v6, 0x1

    invoke-virtual {v2, v6}, Lkg/g3;->y(Z)Ljava/lang/String;

    move-result-object v2

    iget-boolean v7, p0, Lah/e5;->b:Z

    if-nez v7, :cond_9d

    const-string v7, "internal"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_9d

    new-instance v2, Ljava/lang/ref/WeakReference;

    invoke-direct {v2, v5}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v2, v3, Lah/d5;->h:Ljava/lang/ref/WeakReference;

    new-instance v2, Landroid/content/Intent;

    const-class v7, Lstudio/scillarium/ottnavigator/VodPlayActivity;

    invoke-direct {v2, v4, v7}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v7, "vod_title"

    iget-object v8, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v8}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v2, v7, v8}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v7, "vod_url"

    invoke-virtual {v2, v7, v0}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "vod_ua"

    invoke-static {v5}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v7

    if-eqz v7, :cond_57

    invoke-virtual {v7, v1}, Log/m;->p(Lng/e;)Ljava/lang/String;

    move-result-object v7

    goto :goto_58

    :cond_57
    move-object v7, v1

    :goto_58
    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "vod_ref"

    invoke-static {v5}, Log/a0;->b(Ljh/j;)Log/m;

    move-result-object v7

    if-eqz v7, :cond_68

    invoke-virtual {v7, v1}, Log/m;->j(Lng/e;)Ljava/lang/String;

    move-result-object v7

    goto :goto_69

    :cond_68
    move-object v7, v1

    :goto_69
    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "vod_name"

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    iget-object v7, v7, Lfg/c;->a:Ljava/lang/String;

    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    const-string v0, "vod_season"

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    iget v7, v7, Lfg/c;->j:I

    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "vod_ep"

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    iget v7, v7, Lfg/c;->k:I

    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "vod_part"

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    iget v7, v7, Lfg/c;->m:I

    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;I)Landroid/content/Intent;

    const-string v0, "vod_ep_name"

    iget-object v7, v5, Ljh/j;->c:Lfg/c;

    iget-object v7, v7, Lfg/c;->l:Ljava/lang/String;

    invoke-virtual {v2, v0, v7}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    invoke-virtual {v4, v2}, Landroid/app/Activity;->startActivity(Landroid/content/Intent;)V

    goto :goto_f7

    :cond_9d
    const-string v7, "chooser"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v7

    const/4 v8, 0x2

    if-eqz v7, :cond_bd

    sget-object v2, Log/l;->a:Lcc/n;

    new-instance v2, Log/l$i;

    invoke-direct {v2, v4, v6}, Log/l$i;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v2, v0}, Log/l$i;->a(Ljava/lang/String;)V

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v0}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Log/l$i;->d:Ljava/lang/String;

    invoke-static {v2, v8}, Log/l;->a(Log/l$i;I)Z

    move-result v6

    goto :goto_f7

    :cond_bd
    const-string v7, "external"

    invoke-static {v2, v7}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2
    :try_end_c3
    .catch Ljava/lang/Exception; {:try_start_f .. :try_end_c3} :catch_16

    iget-boolean v7, p0, Lah/e5;->f:Z

    if-nez v2, :cond_e1

    if-nez v7, :cond_ca

    goto :goto_e1

    :cond_ca
    :try_start_ca
    sget-object v2, Log/l;->a:Lcc/n;

    new-instance v2, Log/l$i;

    invoke-direct {v2, v4, v6}, Log/l$i;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v2, v0}, Log/l$i;->a(Ljava/lang/String;)V

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v0}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Log/l$i;->d:Ljava/lang/String;

    invoke-static {v2, v8}, Log/l;->a(Log/l$i;I)Z

    move-result v6

    goto :goto_f7

    :cond_e1
    :goto_e1
    sget-object v2, Log/l;->a:Lcc/n;

    new-instance v2, Log/l$i;

    invoke-direct {v2, v4, v7}, Log/l$i;-><init>(Landroid/app/Activity;Z)V

    invoke-virtual {v2, v0}, Log/l$i;->a(Ljava/lang/String;)V

    iget-object v0, v5, Ljh/j;->c:Lfg/c;

    invoke-virtual {v0}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v0

    iput-object v0, v2, Log/l$i;->d:Ljava/lang/String;

    invoke-static {v2, v8}, Log/l;->a(Log/l$i;I)Z

    move-result v6

    :goto_f7
    if-eqz v6, :cond_fc

    invoke-virtual {v3, v5}, Lah/d5;->J(Ljh/j;)V
    :try_end_fc
    .catch Ljava/lang/Exception; {:try_start_ca .. :try_end_fc} :catch_16

    :cond_fc
    return-void

    :goto_fd
    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
