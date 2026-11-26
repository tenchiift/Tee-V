###### Class vh.v (vh.v)
.class public final Lvh/v;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lkotlin/jvm/internal/y;

.field public final synthetic c:Lkg/k;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lkotlin/jvm/internal/y;Lkg/k;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/v;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lvh/v;->b:Lkotlin/jvm/internal/y;

    iput-object p3, p0, Lvh/v;->c:Lkg/k;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lvh/v;->c:Lkg/k;

    iget-object v1, p0, Lvh/v;->b:Lkotlin/jvm/internal/y;

    const/4 v2, 0x0

    :try_start_5
    iget-object v3, p0, Lvh/v;->a:Ljava/lang/ref/WeakReference;

    if-eqz v3, :cond_1a

    invoke-virtual {v3}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/app/Activity;

    if-eqz v3, :cond_83

    invoke-virtual {v3}, Landroid/app/Activity;->isFinishing()Z

    move-result v3

    if-nez v3, :cond_83

    goto :goto_1a

    :catch_18
    move-exception v0

    goto :goto_84

    :cond_1a
    :goto_1a
    iget v3, v1, Lkotlin/jvm/internal/y;->a:I

    if-nez v3, :cond_2c

    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f130195

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    goto :goto_54

    :cond_2c
    sget-object v3, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v3

    const v4, 0x7f1301e3

    invoke-virtual {v3, v4}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    iget v4, v1, Lkotlin/jvm/internal/y;->a:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, ")"

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    :goto_54
    sget-boolean v4, Lvh/m1;->a:Z

    iget-object v4, v0, Lkg/k;->a:Landroid/app/Activity;

    invoke-static {v4, v3, v2}, Lvh/m1;->B(Landroid/app/Activity;Ljava/lang/String;Ljava/lang/Number;)V

    iget v1, v1, Lkotlin/jvm/internal/y;->a:I

    if-lez v1, :cond_7c

    sget-object v1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v3, Lkg/g3;->e1:Lkg/g3;

    const-string v4, "app-scoped"

    invoke-static {v1, v3, v4}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    const/16 v1, 0x1f4

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    sget-object v3, Lah/e2;->a:Lah/e2;

    new-instance v4, Lah/s;

    const/4 v5, 0x0

    invoke-direct {v4, v5}, Lah/s;-><init>(I)V

    invoke-virtual {v3}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v1, v4}, Lah/e2;->e(Ljava/lang/Number;Lpc/a;)V

    :cond_7c
    iget-object v0, v0, Lkg/k;->j:Lpc/a;

    if-eqz v0, :cond_83

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;
    :try_end_83
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_83} :catch_18

    :cond_83
    return-void

    :goto_84
    invoke-static {v0, v2}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
