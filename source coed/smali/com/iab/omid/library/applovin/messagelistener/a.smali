###### Class com.iab.omid.library.applovin.messagelistener.a (com.iab.omid.library.applovin.messagelistener.a)
.class public Lcom/iab/omid/library/applovin/messagelistener/a;
.super Ljava/lang/Object;


# static fields
.field private static final c:Lcom/iab/omid/library/applovin/utils/i;


# instance fields
.field private final a:Landroid/webkit/WebView;

.field private final b:Lcom/iab/omid/library/applovin/messagelistener/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/iab/omid/library/applovin/utils/i;

    invoke-direct {v0}, Lcom/iab/omid/library/applovin/utils/i;-><init>()V

    sput-object v0, Lcom/iab/omid/library/applovin/messagelistener/a;->c:Lcom/iab/omid/library/applovin/utils/i;

    return-void
.end method

.method public constructor <init>(Landroid/webkit/WebView;Lcom/iab/omid/library/applovin/messagelistener/b;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-string v0, "WebView is null"

    invoke-static {p1, v0}, Lcom/iab/omid/library/applovin/utils/g;->a(Ljava/lang/Object;Ljava/lang/String;)V

    iput-object p1, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->a:Landroid/webkit/WebView;

    iput-object p2, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->b:Lcom/iab/omid/library/applovin/messagelistener/b;

    return-void
.end method

.method public static synthetic a(Lcom/iab/omid/library/applovin/messagelistener/a;Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0, p1}, Lcom/iab/omid/library/applovin/messagelistener/a;->a(Ljava/lang/String;)V

    return-void
.end method

.method private a(Ljava/lang/String;)V
    .registers 4

    :try_start_0
    new-instance v0, Lorg/json/JSONObject;

    invoke-direct {v0, p1}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    const-string p1, "method"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string v1, "data"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->getJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    iget-object v1, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->b:Lcom/iab/omid/library/applovin/messagelistener/b;

    invoke-interface {v1, p1, v0}, Lcom/iab/omid/library/applovin/messagelistener/b;->onMessageReceived(Ljava/lang/String;Lorg/json/JSONObject;)V
    :try_end_16
    .catch Lorg/json/JSONException; {:try_start_0 .. :try_end_16} :catch_17

    return-void

    :catch_17
    move-exception p1

    const-string v0, "Error parsing JS message"

    invoke-static {v0, p1}, Lcom/iab/omid/library/applovin/utils/d;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    return-void
.end method


# virtual methods
.method public a()V
    .registers 7

    :try_start_0
    const-string v0, "WEB_MESSAGE_LISTENER"

    invoke-static {v0}, Lag/w;->h(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_e

    iget-object v0, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->b:Lcom/iab/omid/library/applovin/messagelistener/b;

    invoke-interface {v0}, Lcom/iab/omid/library/applovin/messagelistener/b;->onWebMessageListenerUnsupported()V
    :try_end_d
    .catch Ljava/lang/NoClassDefFoundError; {:try_start_0 .. :try_end_d} :catch_39

    return-void

    :cond_e
    :try_start_e
    invoke-virtual {p0}, Lcom/iab/omid/library/applovin/messagelistener/a;->b()V

    new-instance v0, Lcom/iab/omid/library/applovin/messagelistener/a$a;

    invoke-direct {v0, p0}, Lcom/iab/omid/library/applovin/messagelistener/a$a;-><init>(Lcom/iab/omid/library/applovin/messagelistener/a;)V

    sget-object v1, Lcom/iab/omid/library/applovin/messagelistener/a;->c:Lcom/iab/omid/library/applovin/utils/i;

    iget-object v2, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->a:Landroid/webkit/WebView;

    iget-object v3, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->b:Lcom/iab/omid/library/applovin/messagelistener/b;

    invoke-interface {v3}, Lcom/iab/omid/library/applovin/messagelistener/b;->getListenerName()Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/util/HashSet;

    const-string v5, "*"

    filled-new-array {v5}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-virtual {v1, v2, v3, v4, v0}, Lcom/iab/omid/library/applovin/utils/i;->a(Landroid/webkit/WebView;Ljava/lang/String;Ljava/util/Set;Li2/g$b;)V
    :try_end_32
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_32} :catch_33

    return-void

    :catch_33
    move-exception v0

    const-string v1, "Error adding WebView listener"

    invoke-static {v1, v0}, Lcom/iab/omid/library/applovin/utils/d;->a(Ljava/lang/String;Ljava/lang/Exception;)V

    :catch_39
    iget-object v0, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->b:Lcom/iab/omid/library/applovin/messagelistener/b;

    invoke-interface {v0}, Lcom/iab/omid/library/applovin/messagelistener/b;->onWebMessageListenerUnsupported()V

    return-void
.end method

.method public b()V
    .registers 4

    sget-object v0, Lcom/iab/omid/library/applovin/messagelistener/a;->c:Lcom/iab/omid/library/applovin/utils/i;

    iget-object v1, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->a:Landroid/webkit/WebView;

    iget-object v2, p0, Lcom/iab/omid/library/applovin/messagelistener/a;->b:Lcom/iab/omid/library/applovin/messagelistener/b;

    invoke-interface {v2}, Lcom/iab/omid/library/applovin/messagelistener/b;->getListenerName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0, v1, v2}, Lcom/iab/omid/library/applovin/utils/i;->a(Landroid/webkit/WebView;Ljava/lang/String;)V

    return-void
.end method

###### Class com.iab.omid.library.applovin.messagelistener.a.C0188a (com.iab.omid.library.applovin.messagelistener.a$a)
.class Lcom/iab/omid/library/applovin/messagelistener/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Li2/g$b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field final synthetic a:Lcom/iab/omid/library/applovin/messagelistener/a;


# direct methods
.method public constructor <init>(Lcom/iab/omid/library/applovin/messagelistener/a;)V
    .registers 2

    iput-object p1, p0, Lcom/iab/omid/library/applovin/messagelistener/a$a;->a:Lcom/iab/omid/library/applovin/messagelistener/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onPostMessage(Landroid/webkit/WebView;Li2/d;Landroid/net/Uri;ZLi2/a;)V
    .registers 6

    iget-object p1, p0, Lcom/iab/omid/library/applovin/messagelistener/a$a;->a:Lcom/iab/omid/library/applovin/messagelistener/a;

    iget-object p2, p2, Li2/d;->b:Ljava/lang/String;

    invoke-static {p1, p2}, Lcom/iab/omid/library/applovin/messagelistener/a;->a(Lcom/iab/omid/library/applovin/messagelistener/a;Ljava/lang/String;)V

    return-void
.end method
