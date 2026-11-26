###### Class jg.a (jg.a)
.class public final Ljg/a;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljg/a;

.field public static volatile b:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljg/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ljg/a;->a:Ljg/a;

    return-void
.end method

.method public static a(IZ)V
    .registers 3

    const/4 v0, 0x1

    if-ne p1, v0, :cond_7

    sget p1, Ljg/a;->b:I

    or-int/2addr p0, p1

    goto :goto_d

    :cond_7
    if-nez p1, :cond_1f

    sget p1, Ljg/a;->b:I

    not-int p0, p0

    and-int/2addr p0, p1

    :goto_d
    sget p1, Ljg/a;->b:I

    if-eq p0, p1, :cond_1e

    sput p0, Ljg/a;->b:I

    sget-object p0, Lah/d1;->a:Ljava/util/concurrent/CopyOnWriteArrayList;

    new-instance p0, Lbg/d;

    const/4 p1, 0x2

    invoke-direct {p0, p1}, Lbg/d;-><init>(I)V

    invoke-static {p0}, Lah/d1;->b(Lpc/l;)V

    :cond_1e
    return-void

    :cond_1f
    new-instance p0, Lcc/h;

    invoke-direct {p0}, Ljava/lang/RuntimeException;-><init>()V

    throw p0
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 3

    sget v0, Ljg/a;->b:I

    const/16 v1, 0x10

    invoke-static {v1}, La4/c;->e(I)V

    invoke-static {v0, v1}, Ljava/lang/Integer;->toString(II)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
