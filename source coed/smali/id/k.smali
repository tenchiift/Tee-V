###### Class id.k (id.k)
.class public final synthetic Lid/k;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/p;


# static fields
.field public static final a:Lid/k;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lid/k;

    const-string v4, "createSegment(JLkotlinx/coroutines/sync/SemaphoreSegment;)Lkotlinx/coroutines/sync/SemaphoreSegment;"

    const/4 v5, 0x1

    const/4 v1, 0x2

    const-class v2, Lid/l;

    const-string v3, "createSegment"

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lid/k;->a:Lid/k;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v0

    check-cast p2, Lid/m;

    sget p1, Lid/l;->a:I

    new-instance p1, Lid/m;

    const/4 v2, 0x0

    invoke-direct {p1, v0, v1, p2, v2}, Lid/m;-><init>(JLid/m;I)V

    return-object p1
.end method
