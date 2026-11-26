###### Class b0.g (b0.g)
.class public Lb0/g;
.super Lb0/f;


# instance fields
.field public m:I


# direct methods
.method public constructor <init>(Lb0/p;)V
    .registers 2

    invoke-direct {p0, p1}, Lb0/f;-><init>(Lb0/p;)V

    instance-of p1, p1, Lb0/l;

    if-eqz p1, :cond_c

    sget-object p1, Lb0/f$a;->b:Lb0/f$a;

    iput-object p1, p0, Lb0/f;->e:Lb0/f$a;

    return-void

    :cond_c
    sget-object p1, Lb0/f$a;->c:Lb0/f$a;

    iput-object p1, p0, Lb0/f;->e:Lb0/f$a;

    return-void
.end method


# virtual methods
.method public final d(I)V
    .registers 5

    iget-boolean v0, p0, Lb0/f;->j:Z

    if-eqz v0, :cond_5

    goto :goto_1f

    :cond_5
    const/4 v0, 0x1

    iput-boolean v0, p0, Lb0/f;->j:Z

    iput p1, p0, Lb0/f;->g:I

    iget-object p1, p0, Lb0/f;->k:Ljava/util/ArrayList;

    invoke-virtual {p1}, Ljava/util/ArrayList;->size()I

    move-result v0

    const/4 v1, 0x0

    :goto_11
    if-ge v1, v0, :cond_1f

    invoke-virtual {p1, v1}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v2

    add-int/lit8 v1, v1, 0x1

    check-cast v2, Lb0/d;

    invoke-interface {v2, v2}, Lb0/d;->a(Lb0/d;)V

    goto :goto_11

    :cond_1f
    :goto_1f
    return-void
.end method
