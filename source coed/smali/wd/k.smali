###### Class wd.k (wd.k)
.class public final Lwd/k;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:Lvd/g;

.field public final synthetic b:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic c:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lvd/g;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;Lkotlin/jvm/internal/a0;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lvd/g;",
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Integer;",
            ">;",
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Integer;",
            ">;)V"
        }
    .end annotation

    iput-object p1, p0, Lwd/k;->a:Lvd/g;

    iput-object p2, p0, Lwd/k;->b:Lkotlin/jvm/internal/a0;

    iput-object p3, p0, Lwd/k;->c:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, Lwd/k;->d:Lkotlin/jvm/internal/a0;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lkotlin/jvm/internal/m;-><init>(I)V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->intValue()I

    move-result p1

    check-cast p2, Ljava/lang/Number;

    invoke-virtual {p2}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    const/16 p2, 0x5455

    if-ne p1, p2, :cond_7b

    const-string p1, "bad zip: extended timestamp extra too short"

    const-wide/16 v2, 0x1

    cmp-long p2, v0, v2

    if-ltz p2, :cond_75

    iget-object p2, p0, Lwd/k;->a:Lvd/g;

    invoke-interface {p2}, Lvd/g;->readByte()B

    move-result v4

    and-int/lit8 v5, v4, 0x1

    const/4 v6, 0x0

    const/4 v7, 0x1

    if-ne v5, v7, :cond_26

    const/4 v5, 0x1

    goto :goto_27

    :cond_26
    const/4 v5, 0x0

    :goto_27
    and-int/lit8 v8, v4, 0x2

    const/4 v9, 0x2

    if-ne v8, v9, :cond_2e

    const/4 v8, 0x1

    goto :goto_2f

    :cond_2e
    const/4 v8, 0x0

    :goto_2f
    const/4 v9, 0x4

    and-int/2addr v4, v9

    if-ne v4, v9, :cond_34

    const/4 v6, 0x1

    :cond_34
    if-eqz v5, :cond_38

    const-wide/16 v2, 0x5

    :cond_38
    const-wide/16 v9, 0x4

    if-eqz v8, :cond_3d

    add-long/2addr v2, v9

    :cond_3d
    if-eqz v6, :cond_40

    add-long/2addr v2, v9

    :cond_40
    cmp-long v4, v0, v2

    if-ltz v4, :cond_6f

    if-eqz v5, :cond_52

    invoke-interface {p2}, Lvd/g;->readIntLe()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lwd/k;->b:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_52
    if-eqz v8, :cond_60

    invoke-interface {p2}, Lvd/g;->readIntLe()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object v0, p0, Lwd/k;->c:Lkotlin/jvm/internal/a0;

    iput-object p1, v0, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_60
    if-eqz v6, :cond_7b

    invoke-interface {p2}, Lvd/g;->readIntLe()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    iget-object p2, p0, Lwd/k;->d:Lkotlin/jvm/internal/a0;

    iput-object p1, p2, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_7b

    :cond_6f
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_75
    new-instance p2, Ljava/io/IOException;

    invoke-direct {p2, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p2

    :cond_7b
    :goto_7b
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
