###### Class k7.o (k7.o)
.class public final Lk7/o;
.super Lk7/d0;


# instance fields
.field public final synthetic n:I

.field public final synthetic o:J

.field public final synthetic p:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;IJ)V
    .registers 5

    iput-object p1, p0, Lk7/o;->p:Lk7/d;

    iput p2, p0, Lk7/o;->n:I

    iput-wide p3, p0, Lk7/o;->o:J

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

    iget-object v0, p0, Lk7/o;->p:Lk7/d;

    iget-object v1, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v2

    const/4 v6, 0x0

    const/4 v7, 0x0

    iget v3, p0, Lk7/o;->n:I

    iget-wide v4, p0, Lk7/o;->o:J

    invoke-virtual/range {v1 .. v7}, Lo7/n;->d(Lo7/o;IJILjava/lang/Integer;)V

    return-void
.end method
