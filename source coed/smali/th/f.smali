###### Class th.f (th.f)
.class public final Lth/f;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# static fields
.field public static final a:Lth/f;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lth/f;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lth/f;->a:Lth/f;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lth/c$c;

    iget-object v0, p1, Lth/c$c;->a:Lng/c;

    if-eqz v0, :cond_b

    iget-object v0, v0, Lng/c;->b:Ljava/lang/String;

    if-eqz v0, :cond_b

    return-object v0

    :cond_b
    iget-object p1, p1, Lth/c$c;->b:Lng/e;

    if-eqz p1, :cond_14

    invoke-virtual {p1}, Lng/e;->displayName()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_14
    const-string p1, ""

    return-object p1
.end method
