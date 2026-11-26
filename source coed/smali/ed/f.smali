###### Class ed.f (ed.f)
.class public final Led/f;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/Collection;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Collection<",
            "Lzc/z;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 3

    :try_start_0
    new-instance v0, Lad/b;

    invoke-direct {v0}, Lad/b;-><init>()V

    const/4 v1, 0x1

    new-array v1, v1, [Lzc/z;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0
    :try_end_13
    .catchall {:try_start_0 .. :try_end_13} :catchall_26

    new-instance v1, Lwc/l;

    invoke-direct {v1, v0}, Lwc/l;-><init>(Ljava/util/Iterator;)V

    new-instance v0, Lwc/a;

    invoke-direct {v0, v1}, Lwc/a;-><init>(Lwc/h;)V

    invoke-static {v0}, Lwc/q;->F(Lwc/h;)Ljava/util/List;

    move-result-object v0

    check-cast v0, Ljava/util/Collection;

    sput-object v0, Led/f;->a:Ljava/util/Collection;

    return-void

    :catchall_26
    move-exception v0

    new-instance v1, Ljava/util/ServiceConfigurationError;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v2, v0}, Ljava/util/ServiceConfigurationError;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v1
.end method
