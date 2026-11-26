###### Class sh.c (sh.c)
.class public final Lsh/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/g4;

.field public final synthetic b:Landroid/view/View;

.field public final synthetic c:Landroid/app/Activity;

.field public final synthetic d:Ljg/q0;


# direct methods
.method public constructor <init>(Lsh/g4;Landroid/view/View;Landroid/app/Activity;Ljg/q0;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lsh/c;->a:Lsh/g4;

    iput-object p2, p0, Lsh/c;->b:Landroid/view/View;

    iput-object p3, p0, Lsh/c;->c:Landroid/app/Activity;

    iput-object p4, p0, Lsh/c;->d:Ljg/q0;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget-object v0, p0, Lsh/c;->a:Lsh/g4;

    const/4 v1, 0x0

    :try_start_3
    iget-object v2, v0, Lsh/d;->b:Lsh/w4;

    if-eqz v2, :cond_8

    goto :goto_9

    :cond_8
    move-object v2, v1

    :goto_9
    iget-object v3, p0, Lsh/c;->b:Landroid/view/View;

    invoke-virtual {v2, v3}, Landroid/app/Dialog;->setContentView(Landroid/view/View;)V

    iget-object v2, p0, Lsh/c;->c:Landroid/app/Activity;

    invoke-virtual {v0, v2}, Lsh/d;->a(Landroid/app/Activity;)V

    iget-object v0, p0, Lsh/c;->d:Ljg/q0;

    invoke-virtual {v0}, Ljg/q0;->invoke()Ljava/lang/Object;
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_18} :catch_19

    return-void

    :catch_19
    move-exception v0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
