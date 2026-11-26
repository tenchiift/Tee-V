###### Class com.applovin.shadow.okhttp3.Dns (com.applovin.shadow.okhttp3.Dns)
.class public interface abstract Lcom/applovin/shadow/okhttp3/Dns;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/Dns$Companion;

.field public static final SYSTEM:Lcom/applovin/shadow/okhttp3/Dns;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/Dns$Companion;->$$INSTANCE:Lcom/applovin/shadow/okhttp3/Dns$Companion;

    sput-object v0, Lcom/applovin/shadow/okhttp3/Dns;->Companion:Lcom/applovin/shadow/okhttp3/Dns$Companion;

    new-instance v0, Lcom/applovin/shadow/okhttp3/Dns$Companion$DnsSystem;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/Dns$Companion$DnsSystem;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okhttp3/Dns;->SYSTEM:Lcom/applovin/shadow/okhttp3/Dns;

    return-void
.end method


# virtual methods
.method public abstract lookup(Ljava/lang/String;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/net/UnknownHostException;
        }
    .end annotation
.end method

###### Class com.applovin.shadow.okhttp3.Dns.Companion (com.applovin.shadow.okhttp3.Dns$Companion)
.class public final Lcom/applovin/shadow/okhttp3/Dns$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/applovin/shadow/okhttp3/Dns$Companion$DnsSystem;
    }
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/applovin/shadow/okhttp3/Dns$Companion;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/applovin/shadow/okhttp3/Dns$Companion;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/Dns$Companion;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okhttp3/Dns$Companion;->$$INSTANCE:Lcom/applovin/shadow/okhttp3/Dns$Companion;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.applovin.shadow.okhttp3.Dns.Companion.DnsSystem (com.applovin.shadow.okhttp3.Dns$Companion$DnsSystem)
.class final Lcom/applovin/shadow/okhttp3/Dns$Companion$DnsSystem;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/shadow/okhttp3/Dns;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DnsSystem"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public lookup(Ljava/lang/String;)Ljava/util/List;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            ")",
            "Ljava/util/List<",
            "Ljava/net/InetAddress;",
            ">;"
        }
    .end annotation

    :try_start_0
    invoke-static {p1}, Ljava/net/InetAddress;->getAllByName(Ljava/lang/String;)[Ljava/net/InetAddress;

    move-result-object v0

    invoke-static {v0}, Ldc/k;->C([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1
    :try_end_8
    .catch Ljava/lang/NullPointerException; {:try_start_0 .. :try_end_8} :catch_9

    return-object p1

    :catch_9
    move-exception v0

    new-instance v1, Ljava/net/UnknownHostException;

    const-string v2, "Broken system behaviour for dns lookup of "

    invoke-static {v2, p1}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-direct {v1, p1}, Ljava/net/UnknownHostException;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->initCause(Ljava/lang/Throwable;)Ljava/lang/Throwable;

    throw v1
.end method
