###### Class q9.q0 (q9.q0)
.class public final Lq9/q0;
.super Lq9/b;


# instance fields
.field public final c:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lq9/r0;


# direct methods
.method public constructor <init>(Lq9/r0;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq9/q0;->d:Lq9/r0;

    sget-object v0, Lq9/b$a;->b:Lq9/b$a;

    iput-object v0, p0, Lq9/b;->a:Lq9/b$a;

    iget-object p1, p1, Lq9/r0;->a:Ljava/util/Set;

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    iput-object p1, p0, Lq9/q0;->c:Ljava/util/Iterator;

    return-void
.end method
