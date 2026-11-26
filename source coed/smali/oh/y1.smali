###### Class oh.y1 (oh.y1)
.class public final Loh/y1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Loh/p1;


# direct methods
.method public constructor <init>(Lsh/x;Ljh/j;Loh/p1;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/y1;->a:Lsh/x;

    iput-object p2, p0, Loh/y1;->b:Ljh/j;

    iput-object p3, p0, Loh/y1;->c:Loh/p1;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Loh/y1;->a:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V

    new-instance v0, Lsh/i4;

    iget-object v1, p0, Loh/y1;->b:Ljh/j;

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lsh/i4;-><init>(Ljh/j;Z)V

    iget-object v1, p0, Loh/y1;->c:Loh/p1;

    invoke-virtual {v1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-virtual {v0, v1}, Lsh/i4;->m(Landroid/app/Activity;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
