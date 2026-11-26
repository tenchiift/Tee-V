###### Class wd.j (wd.j)
.class public final Lwd/j;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/w;

.field public final synthetic b:J

.field public final synthetic c:Lkotlin/jvm/internal/z;

.field public final synthetic d:Lvd/c0;

.field public final synthetic e:Lkotlin/jvm/internal/z;

.field public final synthetic f:Lkotlin/jvm/internal/z;

.field public final synthetic g:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic h:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic i:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/w;JLkotlin/jvm/internal/z;Lvd/c0;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/z;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;)V
    .registers 11

    iput-object p1, p0, Lwd/j;->a:Lkotlin/jvm/internal/w;

    iput-wide p2, p0, Lwd/j;->b:J

    iput-object p4, p0, Lwd/j;->c:Lkotlin/jvm/internal/z;

    iput-object p5, p0, Lwd/j;->d:Lvd/c0;

    iput-object p6, p0, Lwd/j;->e:Lkotlin/jvm/internal/z;

    iput-object p7, p0, Lwd/j;->f:Lkotlin/jvm/internal/z;

    iput-object p8, p0, Lwd/j;->g:Lkotlin/jvm/internal/a0;

    iput-object p9, p0, Lwd/j;->h:Lkotlin/jvm/internal/a0;

    iput-object p10, p0, Lwd/j;->i:Lkotlin/jvm/internal/a0;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    iget-object p2, p0, Lwd/j;->d:Lvd/c0;

    const/4 v2, 0x1

    if-eq p1, v2, :cond_38

    const/16 v2, 0xa

    if-eq p1, v2, :cond_16

    goto :goto_79

    :cond_16
    const-wide/16 v2, 0x4

    cmp-long p1, v0, v2

    if-ltz p1, :cond_30

    invoke-virtual {p2, v2, v3}, Lvd/c0;->skip(J)V

    sub-long/2addr v0, v2

    long-to-int p1, v0

    new-instance v0, Lwd/i;

    iget-object v1, p0, Lwd/j;->h:Lkotlin/jvm/internal/a0;

    iget-object v2, p0, Lwd/j;->i:Lkotlin/jvm/internal/a0;

    iget-object v3, p0, Lwd/j;->g:Lkotlin/jvm/internal/a0;

    invoke-direct {v0, v3, p2, v1, v2}, Lwd/i;-><init>(Lkotlin/jvm/internal/a0;Lvd/c0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;)V

    invoke-static {p2, p1, v0}, Lwd/l;->d(Lvd/g;ILpc/p;)V

    goto :goto_79

    :cond_30
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad zip: NTFS extra too short"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_38
    iget-object p1, p0, Lwd/j;->a:Lkotlin/jvm/internal/w;

    iget-boolean v3, p1, Lkotlin/jvm/internal/w;->a:Z

    if-nez v3, :cond_84

    iput-boolean v2, p1, Lkotlin/jvm/internal/w;->a:Z

    iget-wide v2, p0, Lwd/j;->b:J

    cmp-long p1, v0, v2

    if-ltz p1, :cond_7c

    iget-object p1, p0, Lwd/j;->c:Lkotlin/jvm/internal/z;

    iget-wide v0, p1, Lkotlin/jvm/internal/z;->a:J

    const-wide v2, 0xffffffffL

    cmp-long v4, v0, v2

    if-nez v4, :cond_57

    invoke-virtual {p2}, Lvd/c0;->readLongLe()J

    move-result-wide v0

    :cond_57
    iput-wide v0, p1, Lkotlin/jvm/internal/z;->a:J

    iget-object p1, p0, Lwd/j;->e:Lkotlin/jvm/internal/z;

    iget-wide v0, p1, Lkotlin/jvm/internal/z;->a:J

    const-wide/16 v4, 0x0

    cmp-long v6, v0, v2

    if-nez v6, :cond_68

    invoke-virtual {p2}, Lvd/c0;->readLongLe()J

    move-result-wide v0

    goto :goto_69

    :cond_68
    move-wide v0, v4

    :goto_69
    iput-wide v0, p1, Lkotlin/jvm/internal/z;->a:J

    iget-object p1, p0, Lwd/j;->f:Lkotlin/jvm/internal/z;

    iget-wide v0, p1, Lkotlin/jvm/internal/z;->a:J

    cmp-long v6, v0, v2

    if-nez v6, :cond_77

    invoke-virtual {p2}, Lvd/c0;->readLongLe()J

    move-result-wide v4

    :cond_77
    iput-wide v4, p1, Lkotlin/jvm/internal/z;->a:J

    :goto_79
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :cond_7c
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad zip: zip64 extra too short"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_84
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad zip: zip64 extra repeated"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method
