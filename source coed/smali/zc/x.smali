###### Class zc.x (zc.x)
.class public final Lzc/x;
.super Lkotlin/jvm/internal/m;

# interfaces
.implements Lpc/p;


# static fields
.field public static final a:Lzc/x;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lzc/x;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lkotlin/jvm/internal/m;-><init>(I)V

    sput-object v0, Lzc/x;->a:Lzc/x;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Boolean;->booleanValue()Z

    move-result p1

    check-cast p2, Lgc/f$b;

    if-nez p1, :cond_11

    instance-of p1, p2, Lzc/v;

    if-eqz p1, :cond_f

    goto :goto_11

    :cond_f
    const/4 p1, 0x0

    goto :goto_12

    :cond_11
    :goto_11
    const/4 p1, 0x1

    :goto_12
    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1
.end method
