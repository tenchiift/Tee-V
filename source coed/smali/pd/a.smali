###### Class pd.a (pd.a)
.class public final enum Lpd/a;
.super Ljava/lang/Enum;


# static fields
.field public static final enum e:Lpd/a;

.field public static final enum f:Lpd/a;

.field public static final synthetic g:[Lpd/a;


# instance fields
.field public final a:Ljava/net/InetAddress;

.field public final b:Ljava/net/InetSocketAddress;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/net/InetAddress;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lpd/a;

    const-string v1, "239.255.255.250"

    const-string v2, "239.255.255.246"

    const-string v3, "IP_V4"

    const/4 v4, 0x0

    invoke-direct {v0, v3, v4, v1, v2}, Lpd/a;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lpd/a;->e:Lpd/a;

    new-instance v1, Lpd/a;

    const-string v2, "FF02::C"

    const-string v3, "FF02::130"

    const-string v5, "IP_V6"

    const/4 v6, 0x1

    invoke-direct {v1, v5, v6, v2, v3}, Lpd/a;-><init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    sput-object v1, Lpd/a;->f:Lpd/a;

    const/4 v2, 0x2

    new-array v2, v2, [Lpd/a;

    aput-object v0, v2, v4

    aput-object v1, v2, v6

    sput-object v2, Lpd/a;->g:[Lpd/a;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ")V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    invoke-static {p3}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    iput-object p1, p0, Lpd/a;->a:Ljava/net/InetAddress;

    new-instance p2, Ljava/net/InetSocketAddress;

    const/16 p3, 0x76c

    invoke-direct {p2, p1, p3}, Ljava/net/InetSocketAddress;-><init>(Ljava/net/InetAddress;I)V

    iput-object p2, p0, Lpd/a;->b:Ljava/net/InetSocketAddress;

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getAddress()Ljava/net/InetAddress;

    move-result-object p1

    invoke-virtual {p2}, Ljava/net/InetSocketAddress;->getPort()I

    move-result p2

    invoke-static {p1, p2}, Lsd/b;->d(Ljava/net/InetAddress;I)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lpd/a;->c:Ljava/lang/String;

    invoke-static {p4}, Ljava/net/InetAddress;->getByName(Ljava/lang/String;)Ljava/net/InetAddress;

    move-result-object p1

    iput-object p1, p0, Lpd/a;->d:Ljava/net/InetAddress;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lpd/a;
    .registers 2

    const-class v0, Lpd/a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lpd/a;

    return-object p0
.end method

.method public static values()[Lpd/a;
    .registers 1

    sget-object v0, Lpd/a;->g:[Lpd/a;

    invoke-virtual {v0}, [Lpd/a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lpd/a;

    return-object v0
.end method
