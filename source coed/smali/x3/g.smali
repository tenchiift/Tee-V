###### Class x3.g (x3.g)
.class public final synthetic Lx3/g;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final a:Lx3/j;

.field public final b:Ls3/c;

.field public final c:I

.field public final d:Ljava/lang/Runnable;


# direct methods
.method public constructor <init>(Lx3/j;Ls3/c;ILjava/lang/Runnable;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx3/g;->a:Lx3/j;

    iput-object p2, p0, Lx3/g;->b:Ls3/c;

    iput p3, p0, Lx3/g;->c:I

    iput-object p4, p0, Lx3/g;->d:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 8

    iget-object v0, p0, Lx3/g;->a:Lx3/j;

    iget-object v1, v0, Lx3/j;->f:Lz3/b;

    iget-object v2, p0, Lx3/g;->b:Ls3/c;

    iget v3, p0, Lx3/g;->c:I

    iget-object v4, p0, Lx3/g;->d:Ljava/lang/Runnable;

    :try_start_a
    iget-object v5, v0, Lx3/j;->c:Ly3/c;

    invoke-virtual {v5}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance v6, Landroidx/appcompat/app/m;

    invoke-direct {v6, v5}, Landroidx/appcompat/app/m;-><init>(Ljava/lang/Object;)V

    invoke-interface {v1, v6}, Lz3/b;->a(Lz3/b$a;)Ljava/lang/Object;

    iget-object v5, v0, Lx3/j;->a:Landroid/content/Context;

    const-string v6, "connectivity"

    invoke-virtual {v5, v6}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Landroid/net/ConnectivityManager;

    invoke-virtual {v5}, Landroid/net/ConnectivityManager;->getActiveNetworkInfo()Landroid/net/NetworkInfo;

    move-result-object v5

    if-eqz v5, :cond_33

    invoke-virtual {v5}, Landroid/net/NetworkInfo;->isConnected()Z

    move-result v5

    if-eqz v5, :cond_33

    invoke-virtual {v0, v2, v3}, Lx3/j;->a(Ls3/c;I)V

    goto :goto_3b

    :catchall_31
    move-exception v0

    goto :goto_4a

    :cond_33
    new-instance v5, Lx3/i;

    invoke-direct {v5, v0, v2, v3}, Lx3/i;-><init>(Lx3/j;Ls3/c;I)V

    invoke-interface {v1, v5}, Lz3/b;->a(Lz3/b$a;)Ljava/lang/Object;
    :try_end_3b
    .catch Lz3/a; {:try_start_a .. :try_end_3b} :catch_3f
    .catchall {:try_start_a .. :try_end_3b} :catchall_31

    :goto_3b
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    return-void

    :catch_3f
    :try_start_3f
    iget-object v0, v0, Lx3/j;->d:Lx3/m;

    add-int/lit8 v3, v3, 0x1

    invoke-interface {v0, v2, v3}, Lx3/m;->a(Ls3/i;I)V
    :try_end_46
    .catchall {:try_start_3f .. :try_end_46} :catchall_31

    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    return-void

    :goto_4a
    invoke-interface {v4}, Ljava/lang/Runnable;->run()V

    throw v0
.end method

###### Class x3.i (x3.i)
.class public final synthetic Lx3/i;
.super Ljava/lang/Object;

# interfaces
.implements Lz3/b$a;


# instance fields
.field public final a:Lx3/j;

.field public final b:Ls3/c;

.field public final c:I


# direct methods
.method public constructor <init>(Lx3/j;Ls3/c;I)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lx3/i;->a:Lx3/j;

    iput-object p2, p0, Lx3/i;->b:Ls3/c;

    iput p3, p0, Lx3/i;->c:I

    return-void
.end method


# virtual methods
.method public final execute()Ljava/lang/Object;
    .registers 4

    iget-object v0, p0, Lx3/i;->a:Lx3/j;

    iget-object v0, v0, Lx3/j;->d:Lx3/m;

    iget v1, p0, Lx3/i;->c:I

    add-int/lit8 v1, v1, 0x1

    iget-object v2, p0, Lx3/i;->b:Ls3/c;

    invoke-interface {v0, v2, v1}, Lx3/m;->a(Ls3/i;I)V

    const/4 v0, 0x0

    return-object v0
.end method
