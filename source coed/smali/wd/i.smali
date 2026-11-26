###### Class wd.i (wd.i)
.class public final Lwd/i;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic b:Lvd/c0;

.field public final synthetic c:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Long;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lkotlin/jvm/internal/a0;Lvd/c0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;)V
    .registers 5

    iput-object p1, p0, Lwd/i;->a:Lkotlin/jvm/internal/a0;

    iput-object p2, p0, Lwd/i;->b:Lvd/c0;

    iput-object p3, p0, Lwd/i;->c:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, Lwd/i;->d:Lkotlin/jvm/internal/a0;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const/4 p2, 0x1

    if-ne p1, p2, :cond_50

    iget-object p1, p0, Lwd/i;->a:Lkotlin/jvm/internal/a0;

    iget-object p2, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez p2, :cond_48

    const-wide/16 v2, 0x18

    cmp-long p2, v0, v2

    if-nez p2, :cond_40

    iget-object p2, p0, Lwd/i;->b:Lvd/c0;

    invoke-virtual {p2}, Lvd/c0;->readLongLe()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    iput-object v0, p1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-virtual {p2}, Lvd/c0;->readLongLe()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object v0, p0, Lwd/i;->c:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-virtual {p2}, Lvd/c0;->readLongLe()J

    move-result-wide p1

    invoke-static {p1, p2}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object p1

    iget-object p2, p0, Lwd/i;->d:Lkotlin/jvm/internal/a0;

    iput-object p1, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_50

    :cond_40
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad zip: NTFS extra attribute tag 0x0001 size != 24"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_48
    new-instance p1, Ljava/io/IOException;

    const-string p2, "bad zip: NTFS extra attribute tag 0x0001 repeated"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_50
    :goto_50
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
