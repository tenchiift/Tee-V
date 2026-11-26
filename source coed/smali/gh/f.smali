###### Class gh.f (gh.f)
.class public final Lgh/f;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/util/Map<",
            "Lfh/g$c;",
            "Ljava/lang/String;",
            ">;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final b:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lgh/e;",
            ">;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final c:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Ljava/util/Map<",
            "Lfh/g$b;",
            "Ljava/lang/String;",
            ">;",
            "Ljava/lang/String;",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lc4/a0;


# direct methods
.method public synthetic constructor <init>(Lch/m;Lpc/p;I)V
    .registers 5

    and-int/lit8 p3, p3, 0x1

    const/4 v0, 0x0

    if-eqz p3, :cond_6

    move-object p1, v0

    :cond_6
    invoke-direct {p0, p1, v0, p2, v0}, Lgh/f;-><init>(Lpc/l;Ljg/w;Lpc/p;Lc4/a0;)V

    return-void
.end method

.method public constructor <init>(Lpc/l;Ljg/w;Lpc/p;Lc4/a0;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lgh/f;->a:Lpc/l;

    iput-object p2, p0, Lgh/f;->b:Lpc/l;

    iput-object p3, p0, Lgh/f;->c:Lpc/p;

    iput-object p4, p0, Lgh/f;->d:Lc4/a0;

    return-void
.end method
