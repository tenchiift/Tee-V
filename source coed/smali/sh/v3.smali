###### Class sh.v3 (sh.v3)
.class public final Lsh/v3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/lang/ref/WeakReference;

.field public final synthetic b:Lsh/p3$j;

.field public final synthetic c:Lng/e;

.field public final synthetic d:Lsh/p3$d;

.field public final synthetic e:Lkotlin/jvm/internal/a0;

.field public final synthetic f:Lng/c;


# direct methods
.method public constructor <init>(Ljava/lang/ref/WeakReference;Lsh/p3$j;Lng/e;Lsh/p3$d;Lkotlin/jvm/internal/a0;Lng/c;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/v3;->a:Ljava/lang/ref/WeakReference;

    iput-object p2, p0, Lsh/v3;->b:Lsh/p3$j;

    iput-object p3, p0, Lsh/v3;->c:Lng/e;

    iput-object p4, p0, Lsh/v3;->d:Lsh/p3$d;

    iput-object p5, p0, Lsh/v3;->e:Lkotlin/jvm/internal/a0;

    iput-object p6, p0, Lsh/v3;->f:Lng/c;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget-object v0, p0, Lsh/v3;->c:Lng/e;

    iget-object v1, p0, Lsh/v3;->b:Lsh/p3$j;

    :try_start_4
    iget-object v2, p0, Lsh/v3;->a:Ljava/lang/ref/WeakReference;

    if-eqz v2, :cond_1a

    invoke-virtual {v2}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/view/View;

    if-nez v2, :cond_11

    goto :goto_42

    :cond_11
    invoke-virtual {v2}, Landroid/view/View;->isAttachedToWindow()Z

    move-result v2

    if-nez v2, :cond_1a

    goto :goto_42

    :catch_18
    move-exception v0

    goto :goto_43

    :cond_1a
    iget-object v2, v1, Lsh/p3$j;->k:Ljava/lang/String;

    iget-object v3, v0, Lng/e;->c:Ljava/lang/String;

    iget v4, v0, Lng/e;->m:I

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_42

    iget-object v2, p0, Lsh/v3;->d:Lsh/p3$d;

    iget-object v3, p0, Lsh/v3;->e:Lkotlin/jvm/internal/a0;

    iget-object v3, v3, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    check-cast v3, Lng/h;

    iget-object v4, p0, Lsh/v3;->f:Lng/c;

    invoke-virtual {v2, v1, v0, v3, v4}, Lsh/p3$d;->g(Lsh/p3$j;Lng/e;Lng/h;Lng/c;)V
    :try_end_42
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_42} :catch_18

    :cond_42
    :goto_42
    return-void

    :goto_43
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
