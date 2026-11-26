###### Class k7.n (k7.n)
.class public final Lk7/n;
.super Lk7/d0;


# instance fields
.field public final synthetic n:I

.field public final synthetic o:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;I)V
    .registers 3

    iput-object p1, p0, Lk7/n;->o:Lk7/d;

    iput p2, p0, Lk7/n;->n:I

    const/4 p2, 0x0

    invoke-direct {p0, p1, p2}, Lk7/d0;-><init>(Lk7/d;Z)V

    return-void
.end method


# virtual methods
.method public final k()V
    .registers 9
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lo7/l;
        }
    .end annotation

    iget-object v0, p0, Lk7/n;->o:Lk7/d;

    iget-object v1, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v2

    iget v0, p0, Lk7/n;->n:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v7

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    const/4 v6, 0x0

    invoke-virtual/range {v1 .. v7}, Lo7/n;->d(Lo7/o;IJILjava/lang/Integer;)V

    return-void
.end method
