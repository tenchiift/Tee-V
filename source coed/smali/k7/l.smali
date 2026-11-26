###### Class k7.l (k7.l)
.class public final Lk7/l;
.super Lk7/d0;


# instance fields
.field public final synthetic n:Lk7/d;


# direct methods
.method public constructor <init>(Lk7/d;)V
    .registers 3

    iput-object p1, p0, Lk7/l;->n:Lk7/d;

    const/4 v0, 0x0

    invoke-direct {p0, p1, v0}, Lk7/d0;-><init>(Lk7/d;Z)V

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

    iget-object v0, p0, Lk7/l;->n:Lk7/d;

    iget-object v1, v0, Lk7/d;->c:Lo7/n;

    invoke-virtual {p0}, Lk7/d0;->l()Lo7/o;

    move-result-object v2

    const/4 v6, -0x1

    const/4 v7, 0x0

    const/4 v3, 0x0

    const-wide/16 v4, -0x1

    invoke-virtual/range {v1 .. v7}, Lo7/n;->d(Lo7/o;IJILjava/lang/Integer;)V

    return-void
.end method
