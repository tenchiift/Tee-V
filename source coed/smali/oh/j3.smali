###### Class oh.j3 (oh.j3)
.class public final Loh/j3;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Log/a0$a;

.field public final synthetic b:Landroid/app/Activity;

.field public final synthetic c:Loh/h3;


# direct methods
.method public constructor <init>(Log/a0$a;Landroid/app/Activity;Loh/h3;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Loh/j3;->a:Log/a0$a;

    iput-object p2, p0, Loh/j3;->b:Landroid/app/Activity;

    iput-object p3, p0, Loh/j3;->c:Loh/h3;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    const/4 v0, 0x0

    :try_start_1
    new-instance v1, Lsh/a;

    iget-object v2, p0, Loh/j3;->a:Log/a0$a;

    new-instance v3, Lah/j3;

    iget-object v4, p0, Loh/j3;->c:Loh/h3;

    const/4 v5, 0x2

    invoke-direct {v3, v4, v5}, Lah/j3;-><init>(Ljava/lang/Object;I)V

    const/4 v4, 0x6

    invoke-direct {v1, v2, v0, v3, v4}, Lsh/a;-><init>(Log/a0$a;Log/v;Lpc/a;I)V

    iget-object v2, p0, Loh/j3;->b:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/a;->m(Landroid/app/Activity;)V
    :try_end_16
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception v1

    invoke-static {v1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
