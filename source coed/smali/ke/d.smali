###### Class ke.d (ke.d)
.class public final Lke/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lke/b;

.field public final b:Ljava/util/HashMap;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/HashMap<",
            "Ljava/net/InetAddress;",
            "Ljava/util/Set<",
            "Lce/b;",
            ">;>;"
        }
    .end annotation
.end field

.field public c:I


# direct methods
.method public constructor <init>(Lke/b;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lke/d;->b:Ljava/util/HashMap;

    iput-object p1, p0, Lke/d;->a:Lke/b;

    return-void
.end method
