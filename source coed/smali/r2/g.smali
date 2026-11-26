###### Class r2.g (r2.g)
.class public final Lr2/g;
.super Ljava/lang/Object;


# static fields
.field public static e:Lr2/g;


# instance fields
.field public a:Lr2/a;

.field public b:Lr2/b;

.field public c:Lr2/e;

.field public d:Lr2/f;


# direct methods
.method public static declared-synchronized a(Landroid/content/Context;Lw2/a;)Lr2/g;
    .registers 5

    const-class v0, Lr2/g;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lr2/g;->e:Lr2/g;

    if-nez v1, :cond_31

    new-instance v1, Lr2/g;

    invoke-direct {v1}, Ljava/lang/Object;-><init>()V

    invoke-virtual {p0}, Landroid/content/Context;->getApplicationContext()Landroid/content/Context;

    move-result-object p0

    new-instance v2, Lr2/a;

    invoke-direct {v2, p0, p1}, Lr2/c;-><init>(Landroid/content/Context;Lw2/a;)V

    iput-object v2, v1, Lr2/g;->a:Lr2/a;

    new-instance v2, Lr2/b;

    invoke-direct {v2, p0, p1}, Lr2/c;-><init>(Landroid/content/Context;Lw2/a;)V

    iput-object v2, v1, Lr2/g;->b:Lr2/b;

    new-instance v2, Lr2/e;

    invoke-direct {v2, p0, p1}, Lr2/e;-><init>(Landroid/content/Context;Lw2/a;)V

    iput-object v2, v1, Lr2/g;->c:Lr2/e;

    new-instance v2, Lr2/f;

    invoke-direct {v2, p0, p1}, Lr2/c;-><init>(Landroid/content/Context;Lw2/a;)V

    iput-object v2, v1, Lr2/g;->d:Lr2/f;

    sput-object v1, Lr2/g;->e:Lr2/g;

    goto :goto_31

    :catchall_2f
    move-exception p0

    goto :goto_35

    :cond_31
    :goto_31
    sget-object p0, Lr2/g;->e:Lr2/g;
    :try_end_33
    .catchall {:try_start_3 .. :try_end_33} :catchall_2f

    monitor-exit v0

    return-object p0

    :goto_35
    :try_start_35
    monitor-exit v0
    :try_end_36
    .catchall {:try_start_35 .. :try_end_36} :catchall_2f

    throw p0
.end method
