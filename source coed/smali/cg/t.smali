###### Class cg.t (cg.t)
.class public final Lcg/t;
.super Lcg/r;


# instance fields
.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lfg/c;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "+",
            "Lfg/c;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcg/r$a;->d:Lcg/r$a;

    invoke-direct {p0, v0}, Lcg/r;-><init>(Lcg/r$a;)V

    iput-object p1, p0, Lcg/t;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Loe/a;)V
    .registers 5

    const/4 v0, 0x6

    invoke-virtual {p1, v0}, Loe/i;->k(B)V

    iget-object v0, p0, Lcg/t;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Loe/i;->h(I)V

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_16
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_26

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lfg/c;

    invoke-static {p1, v2, v1}, Lfg/d;->b(Loe/i;Lfg/c;Ljava/lang/StringBuilder;)V

    goto :goto_16

    :cond_26
    return-void
.end method
