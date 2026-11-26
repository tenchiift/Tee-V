###### Class vh.j (vh.j)
.class public final Lvh/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Log/v;

.field public final synthetic c:Lpc/a;

.field public final synthetic d:Landroid/app/Activity;


# direct methods
.method public constructor <init>(Log/a0$a;Log/v;Lpc/a;Landroid/app/Activity;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/j;->a:Log/a0$a;

    iput-object p2, p0, Lvh/j;->b:Log/v;

    iput-object p3, p0, Lvh/j;->c:Lpc/a;

    iput-object p4, p0, Lvh/j;->d:Landroid/app/Activity;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 6

    :try_start_0
    new-instance v0, Lsh/a;

    iget-object v1, p0, Lvh/j;->a:Log/a0$a;

    iget-object v2, p0, Lvh/j;->b:Log/v;

    iget-object v3, p0, Lvh/j;->c:Lpc/a;

    const/4 v4, 0x2

    invoke-direct {v0, v1, v2, v3, v4}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object v1, p0, Lvh/j;->d:Landroid/app/Activity;

    invoke-virtual {v0, v1}, Lsh/a;->m(Landroid/app/Activity;)V
    :try_end_11
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_11} :catch_12

    return-void

    :catch_12
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
