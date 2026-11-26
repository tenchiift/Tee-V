###### Class bd.e (bd.e)
.class public final synthetic Lbd/e;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/p;


# static fields
.field public static final a:Lbd/e;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lbd/e;

    const-string v4, "createSegment(JLkotlinx/coroutines/channels/ChannelSegment;)Lkotlinx/coroutines/channels/ChannelSegment;"

    const/4 v5, 0x1

    const/4 v1, 0x2

    const-class v2, Lbd/f;

    const-string v3, "createSegment"

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lbd/e;->a:Lbd/e;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 9

    check-cast p1, Ljava/lang/Number;

    invoke-virtual {p1}, Ljava/lang/Number;->longValue()J

    move-result-wide v1

    move-object v3, p2

    check-cast v3, Lbd/l;

    sget-object p1, Lbd/f;->a:Lbd/l;

    new-instance v0, Lbd/l;

    iget-object v4, v3, Lbd/l;->e:Lbd/b;

    const/4 v5, 0x0

    invoke-direct/range {v0 .. v5}, Lbd/l;-><init>(JLbd/l;Lbd/b;I)V

    return-object v0
.end method
