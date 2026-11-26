###### Class q0.f (q0.f)
.class public final Lq0/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/concurrent/Callable;


# instance fields
.field public final synthetic a:Ljava/lang/String;

.field public final synthetic b:Landroid/content/Context;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:I


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Ljava/util/ArrayList;I)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq0/f;->a:Ljava/lang/String;

    iput-object p2, p0, Lq0/f;->b:Landroid/content/Context;

    iput-object p3, p0, Lq0/f;->c:Ljava/util/ArrayList;

    iput p4, p0, Lq0/f;->d:I

    return-void
.end method


# virtual methods
.method public final call()Ljava/lang/Object;
    .registers 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/lang/Exception;
        }
    .end annotation

    :try_start_0
    iget-object v0, p0, Lq0/f;->a:Ljava/lang/String;

    iget-object v1, p0, Lq0/f;->b:Landroid/content/Context;

    iget-object v2, p0, Lq0/f;->c:Ljava/util/ArrayList;

    iget v3, p0, Lq0/f;->d:I

    invoke-static {v1, v3, v2, v0}, Lq0/h;->b(Landroid/content/Context;ILjava/util/List;Ljava/lang/String;)Lq0/h$a;

    move-result-object v0
    :try_end_c
    .catchall {:try_start_0 .. :try_end_c} :catchall_d

    return-object v0

    :catchall_d
    new-instance v0, Lq0/h$a;

    const/4 v1, -0x3

    invoke-direct {v0, v1}, Lq0/h$a;-><init>(I)V

    return-object v0
.end method
