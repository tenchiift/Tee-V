###### Class yh.a (yh.a)
.class public final Lyh/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lze/l;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lze/a$a;

    invoke-direct {v0}, Lze/a$a;-><init>()V

    sget-object v1, Lcc/r;->a:Lcc/r;

    new-instance v1, Lze/a;

    invoke-direct {v1, v0}, Lze/a;-><init>(Lze/a$a;)V

    new-instance v0, Lmf/f$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v2, Lmf/f;

    invoke-direct {v2, v0}, Lmf/f;-><init>(Lmf/f$a;)V

    new-instance v0, Lmf/d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    new-instance v3, Lnf/b;

    invoke-direct {v3}, Ljava/lang/Object;-><init>()V

    const/4 v4, 0x4

    new-array v4, v4, [Lze/l;

    const/4 v5, 0x0

    aput-object v1, v4, v5

    const/4 v1, 0x1

    aput-object v2, v4, v1

    const/4 v1, 0x2

    aput-object v0, v4, v1

    const/4 v0, 0x3

    aput-object v3, v4, v0

    invoke-static {v4}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v0

    sput-object v0, Lyh/a;->a:Ljava/util/List;

    return-void
.end method
