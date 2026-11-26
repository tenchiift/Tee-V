###### Class okhttp3.internal.http2.Header (okhttp3.internal.http2.Header)
.class public final Lokhttp3/internal/http2/Header;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lokhttp3/internal/http2/Header$Companion;

.field public static final PSEUDO_PREFIX:Lvd/h;

.field public static final RESPONSE_STATUS:Lvd/h;

.field public static final RESPONSE_STATUS_UTF8:Ljava/lang/String; = ":status"

.field public static final TARGET_AUTHORITY:Lvd/h;

.field public static final TARGET_AUTHORITY_UTF8:Ljava/lang/String; = ":authority"

.field public static final TARGET_METHOD:Lvd/h;

.field public static final TARGET_METHOD_UTF8:Ljava/lang/String; = ":method"

.field public static final TARGET_PATH:Lvd/h;

.field public static final TARGET_PATH_UTF8:Ljava/lang/String; = ":path"

.field public static final TARGET_SCHEME:Lvd/h;

.field public static final TARGET_SCHEME_UTF8:Ljava/lang/String; = ":scheme"


# instance fields
.field public final hpackSize:I

.field public final name:Lvd/h;

.field public final value:Lvd/h;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lokhttp3/internal/http2/Header$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lokhttp3/internal/http2/Header$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lokhttp3/internal/http2/Header;->Companion:Lokhttp3/internal/http2/Header$Companion;

    const-string v0, ":"

    invoke-static {v0}, Lvd/h$a;->c(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lokhttp3/internal/http2/Header;->PSEUDO_PREFIX:Lvd/h;

    const-string v0, ":status"

    invoke-static {v0}, Lvd/h$a;->c(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lokhttp3/internal/http2/Header;->RESPONSE_STATUS:Lvd/h;

    const-string v0, ":method"

    invoke-static {v0}, Lvd/h$a;->c(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lokhttp3/internal/http2/Header;->TARGET_METHOD:Lvd/h;

    const-string v0, ":path"

    invoke-static {v0}, Lvd/h$a;->c(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lokhttp3/internal/http2/Header;->TARGET_PATH:Lvd/h;

    const-string v0, ":scheme"

    invoke-static {v0}, Lvd/h$a;->c(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lokhttp3/internal/http2/Header;->TARGET_SCHEME:Lvd/h;

    const-string v0, ":authority"

    invoke-static {v0}, Lvd/h$a;->c(Ljava/lang/String;)Lvd/h;

    move-result-object v0

    sput-object v0, Lokhttp3/internal/http2/Header;->TARGET_AUTHORITY:Lvd/h;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 5

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p1, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object p1, v0, Lvd/h;->c:Ljava/lang/String;

    new-instance p1, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {p1, v1}, Lvd/h;-><init>([B)V

    iput-object p2, p1, Lvd/h;->c:Ljava/lang/String;

    invoke-direct {p0, v0, p1}, Lokhttp3/internal/http2/Header;-><init>(Lvd/h;Lvd/h;)V

    return-void
.end method

.method public constructor <init>(Lvd/h;Ljava/lang/String;)V
    .registers 5

    new-instance v0, Lvd/h;

    sget-object v1, Lxc/a;->b:Ljava/nio/charset/Charset;

    invoke-virtual {p2, v1}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v1

    invoke-direct {v0, v1}, Lvd/h;-><init>([B)V

    iput-object p2, v0, Lvd/h;->c:Ljava/lang/String;

    invoke-direct {p0, p1, v0}, Lokhttp3/internal/http2/Header;-><init>(Lvd/h;Lvd/h;)V

    return-void
.end method

.method public constructor <init>(Lvd/h;Lvd/h;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lokhttp3/internal/http2/Header;->name:Lvd/h;

    iput-object p2, p0, Lokhttp3/internal/http2/Header;->value:Lvd/h;

    invoke-virtual {p1}, Lvd/h;->p()I

    move-result p1

    add-int/lit8 p1, p1, 0x20

    invoke-virtual {p2}, Lvd/h;->p()I

    move-result p2

    add-int/2addr p2, p1

    iput p2, p0, Lokhttp3/internal/http2/Header;->hpackSize:I

    return-void
.end method

.method public static synthetic copy$default(Lokhttp3/internal/http2/Header;Lvd/h;Lvd/h;ILjava/lang/Object;)Lokhttp3/internal/http2/Header;
    .registers 5

    and-int/lit8 p4, p3, 0x1

    if-eqz p4, :cond_6

    iget-object p1, p0, Lokhttp3/internal/http2/Header;->name:Lvd/h;

    :cond_6
    and-int/lit8 p3, p3, 0x2

    if-eqz p3, :cond_c

    iget-object p2, p0, Lokhttp3/internal/http2/Header;->value:Lvd/h;

    :cond_c
    invoke-virtual {p0, p1, p2}, Lokhttp3/internal/http2/Header;->copy(Lvd/h;Lvd/h;)Lokhttp3/internal/http2/Header;

    move-result-object p0

    return-object p0
.end method


# virtual methods
.method public final component1()Lvd/h;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/http2/Header;->name:Lvd/h;

    return-object v0
.end method

.method public final component2()Lvd/h;
    .registers 2

    iget-object v0, p0, Lokhttp3/internal/http2/Header;->value:Lvd/h;

    return-object v0
.end method

.method public final copy(Lvd/h;Lvd/h;)Lokhttp3/internal/http2/Header;
    .registers 4

    new-instance v0, Lokhttp3/internal/http2/Header;

    invoke-direct {v0, p1, p2}, Lokhttp3/internal/http2/Header;-><init>(Lvd/h;Lvd/h;)V

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lokhttp3/internal/http2/Header;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lokhttp3/internal/http2/Header;

    iget-object v1, p0, Lokhttp3/internal/http2/Header;->name:Lvd/h;

    iget-object v3, p1, Lokhttp3/internal/http2/Header;->name:Lvd/h;

    invoke-static {v1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_17

    return v2

    :cond_17
    iget-object v1, p0, Lokhttp3/internal/http2/Header;->value:Lvd/h;

    iget-object p1, p1, Lokhttp3/internal/http2/Header;->value:Lvd/h;

    invoke-static {v1, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_22

    return v2

    :cond_22
    return v0
.end method

.method public hashCode()I
    .registers 3

    iget-object v0, p0, Lokhttp3/internal/http2/Header;->name:Lvd/h;

    invoke-virtual {v0}, Lvd/h;->hashCode()I

    move-result v0

    mul-int/lit8 v0, v0, 0x1f

    iget-object v1, p0, Lokhttp3/internal/http2/Header;->value:Lvd/h;

    invoke-virtual {v1}, Lvd/h;->hashCode()I

    move-result v1

    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    iget-object v1, p0, Lokhttp3/internal/http2/Header;->name:Lvd/h;

    invoke-virtual {v1}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, ": "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lokhttp3/internal/http2/Header;->value:Lvd/h;

    invoke-virtual {v1}, Lvd/h;->E()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class okhttp3.internal.http2.Header.Companion (okhttp3.internal.http2.Header$Companion)
.class public final Lokhttp3/internal/http2/Header$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation


# direct methods
.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public synthetic constructor <init>(Lkotlin/jvm/internal/g;)V
    .registers 2

    invoke-direct {p0}, Lokhttp3/internal/http2/Header$Companion;-><init>()V

    return-void
.end method
