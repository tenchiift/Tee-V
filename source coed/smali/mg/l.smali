###### Class mg.l (mg.l)
.class public final Lmg/l;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Landroid/app/Activity;

.field public final synthetic b:Log/a0$a;


# direct methods
.method public constructor <init>(Landroid/app/Activity;Log/a0$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lmg/l;->a:Landroid/app/Activity;

    iput-object p2, p0, Lmg/l;->b:Log/a0$a;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    const/4 v0, 0x0

    :try_start_1
    sget-object v1, Lstudio/scillarium/ottnavigator/EditProviderActivity;->m:Ljava/lang/ref/WeakReference;

    iget-object v1, p0, Lmg/l;->a:Landroid/app/Activity;

    iget-object v2, p0, Lmg/l;->b:Log/a0$a;

    iget-object v3, v2, Log/a0$a;->l:Log/v;

    if-eqz v3, :cond_c

    goto :goto_d

    :cond_c
    move-object v3, v0

    :goto_d
    invoke-static {v1, v3, v2, v0}, Lstudio/scillarium/ottnavigator/EditProviderActivity$a;->a(Landroid/app/Activity;Log/v;Log/a0$a;Loh/h3;)V
    :try_end_10
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_10} :catch_11

    return-void

    :catch_11
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
