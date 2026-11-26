###### Class com.applovin.shadow.okhttp3.CookieJar (com.applovin.shadow.okhttp3.CookieJar)
.class public interface abstract Lcom/applovin/shadow/okhttp3/CookieJar;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/CookieJar$Companion;

.field public static final NO_COOKIES:Lcom/applovin/shadow/okhttp3/CookieJar;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/CookieJar$Companion;->$$INSTANCE:Lcom/applovin/shadow/okhttp3/CookieJar$Companion;

    sput-object v0, Lcom/applovin/shadow/okhttp3/CookieJar;->Companion:Lcom/applovin/shadow/okhttp3/CookieJar$Companion;

    new-instance v0, Lcom/applovin/shadow/okhttp3/CookieJar$Companion$NoCookies;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/CookieJar$Companion$NoCookies;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okhttp3/CookieJar;->NO_COOKIES:Lcom/applovin/shadow/okhttp3/CookieJar;

    return-void
.end method


# virtual methods
.method public abstract loadForRequest(Lcom/applovin/shadow/okhttp3/HttpUrl;)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/HttpUrl;",
            ")",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Cookie;",
            ">;"
        }
    .end annotation
.end method

.method public abstract saveFromResponse(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/HttpUrl;",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Cookie;",
            ">;)V"
        }
    .end annotation
.end method

###### Class com.applovin.shadow.okhttp3.CookieJar.Companion (com.applovin.shadow.okhttp3.CookieJar$Companion)
.class public final Lcom/applovin/shadow/okhttp3/CookieJar$Companion;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "Companion"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lcom/applovin/shadow/okhttp3/CookieJar$Companion$NoCookies;
    }
.end annotation


# static fields
.field static final synthetic $$INSTANCE:Lcom/applovin/shadow/okhttp3/CookieJar$Companion;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/applovin/shadow/okhttp3/CookieJar$Companion;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/CookieJar$Companion;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okhttp3/CookieJar$Companion;->$$INSTANCE:Lcom/applovin/shadow/okhttp3/CookieJar$Companion;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class com.applovin.shadow.okhttp3.CookieJar.Companion.NoCookies (com.applovin.shadow.okhttp3.CookieJar$Companion$NoCookies)
.class final Lcom/applovin/shadow/okhttp3/CookieJar$Companion$NoCookies;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/shadow/okhttp3/CookieJar;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "NoCookies"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public loadForRequest(Lcom/applovin/shadow/okhttp3/HttpUrl;)Ljava/util/List;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/HttpUrl;",
            ")",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Cookie;",
            ">;"
        }
    .end annotation

    sget-object p1, Ldc/u;->a:Ldc/u;

    return-object p1
.end method

.method public saveFromResponse(Lcom/applovin/shadow/okhttp3/HttpUrl;Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lcom/applovin/shadow/okhttp3/HttpUrl;",
            "Ljava/util/List<",
            "Lcom/applovin/shadow/okhttp3/Cookie;",
            ">;)V"
        }
    .end annotation

    return-void
.end method
