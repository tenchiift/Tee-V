###### Class cg.u (cg.u)
.class public final Lcg/u;
.super Lcg/r;


# instance fields
.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ldg/a;",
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
            "Ldg/a;",
            ">;)V"
        }
    .end annotation

    sget-object v0, Lcg/r$a;->f:Lcg/r$a;

    invoke-direct {p0, v0}, Lcg/r;-><init>(Lcg/r$a;)V

    iput-object p1, p0, Lcg/u;->b:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final a(Loe/a;)V
    .registers 6

    iget-object v0, p0, Lcg/u;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v1

    invoke-virtual {p1, v1}, Loe/i;->h(I)V

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_d
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_54

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ldg/a;

    iget v2, v1, Ldg/a;->a:I

    invoke-virtual {p1, v2}, Loe/i;->m(I)V

    iget-object v2, v1, Ldg/a;->b:Ljava/lang/String;

    invoke-virtual {p1, v2}, Loe/i;->u(Ljava/lang/String;)V

    iget-boolean v2, v1, Ldg/a;->c:Z

    if-eqz v2, :cond_2a

    const/16 v2, -0x3d

    goto :goto_2c

    :cond_2a
    const/16 v2, -0x3e

    :goto_2c
    invoke-virtual {p1, v2}, Loe/i;->v(B)V

    iget-object v2, v1, Ldg/a;->d:Ljava/lang/String;

    if-eqz v2, :cond_3e

    invoke-virtual {v2}, Ljava/lang/String;->length()I

    move-result v3

    if-nez v3, :cond_3a

    goto :goto_3e

    :cond_3a
    invoke-virtual {p1, v2}, Loe/i;->u(Ljava/lang/String;)V

    goto :goto_41

    :cond_3e
    :goto_3e
    invoke-virtual {p1}, Loe/i;->q()V

    :goto_41
    iget-object v1, v1, Ldg/a;->e:Ljava/lang/String;

    if-eqz v1, :cond_50

    invoke-virtual {v1}, Ljava/lang/String;->length()I

    move-result v2

    if-nez v2, :cond_4c

    goto :goto_50

    :cond_4c
    invoke-virtual {p1, v1}, Loe/i;->u(Ljava/lang/String;)V

    goto :goto_d

    :cond_50
    :goto_50
    invoke-virtual {p1}, Loe/i;->q()V

    goto :goto_d

    :cond_54
    return-void
.end method
