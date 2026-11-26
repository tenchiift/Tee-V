###### Class zc.q1 (zc.q1)
.class public final Lzc/q1;
.super Led/n$a;


# instance fields
.field public final synthetic d:Lzc/p1;

.field public final synthetic e:Lzc/d1;


# direct methods
.method public constructor <init>(Lzc/o1;Lzc/p1;Lzc/d1;)V
    .registers 4

    iput-object p2, p0, Lzc/q1;->d:Lzc/p1;

    iput-object p3, p0, Lzc/q1;->e:Lzc/d1;

    invoke-direct {p0, p1}, Led/n$a;-><init>(Lzc/o1;)V

    return-void
.end method


# virtual methods
.method public final c(Ljava/lang/Object;)Led/z;
    .registers 3

    check-cast p1, Led/n;

    iget-object p1, p0, Lzc/q1;->d:Lzc/p1;

    invoke-virtual {p1}, Lzc/p1;->R()Ljava/lang/Object;

    move-result-object p1

    iget-object v0, p0, Lzc/q1;->e:Lzc/d1;

    if-ne p1, v0, :cond_e

    const/4 p1, 0x0

    return-object p1

    :cond_e
    sget-object p1, Led/m;->a:Led/z;

    return-object p1
.end method
