###### Class e7.p (e7.p)
.class public final Le7/p;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/os/Handler;

.field public final b:Lc5/n1$b;


# direct methods
.method public constructor <init>(Landroid/os/Handler;Lc5/n1$b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Le7/p;->a:Landroid/os/Handler;

    iput-object p2, p0, Le7/p;->b:Lc5/n1$b;

    return-void
.end method


# virtual methods
.method public final a(Lf5/e;)V
    .registers 5

    monitor-enter p1

    monitor-exit p1

    iget-object v0, p0, Le7/p;->a:Landroid/os/Handler;

    if-eqz v0, :cond_f

    new-instance v1, Lcb/e;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p0, p1}, Lcb/e;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    :cond_f
    return-void
.end method
