###### Class uh.f (uh.f)
.class public final Luh/f;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Lsh/x;

.field public final synthetic b:Luh/g;

.field public final synthetic c:Ljava/util/List;

.field public final synthetic d:Lng/e;


# direct methods
.method public constructor <init>(Lsh/x;Luh/g;Ljava/util/List;Lng/e;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Luh/f;->a:Lsh/x;

    iput-object p2, p0, Luh/f;->b:Luh/g;

    iput-object p3, p0, Luh/f;->c:Ljava/util/List;

    iput-object p4, p0, Luh/f;->d:Lng/e;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Luh/f;->a:Lsh/x;

    invoke-virtual {v0}, Lsh/x;->b()V

    iget-object v0, p0, Luh/f;->b:Luh/g;

    iget-object v1, p0, Luh/f;->c:Ljava/util/List;

    iget-object v2, p0, Luh/f;->d:Lng/e;

    invoke-virtual {v0, v1, v2}, Luh/g;->g(Ljava/util/List;Lng/e;)V
    :try_end_e
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_e} :catch_f

    return-void

    :catch_f
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
