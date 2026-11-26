###### Class j2.r (j2.r)
.class public final Lj2/r;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lj2/a$b;

.field public static final b:Lj2/a$b;

.field public static final c:Lj2/a$f;

.field public static final d:Lj2/a$d;

.field public static final e:Lj2/a$d;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lj2/a$b;

    const-string v1, "VISUAL_STATE_CALLBACK"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "OFF_SCREEN_PRERASTER"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$e;

    const-string v1, "SAFE_BROWSING_ENABLE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "DISABLED_ACTION_MODE_MENU_ITEMS"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    const-string v1, "START_SAFE_BROWSING"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    const-string v1, "SAFE_BROWSING_WHITELIST"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    const-string v2, "SAFE_BROWSING_ALLOWLIST"

    invoke-direct {v0, v1, v2}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    invoke-direct {v0, v2, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    invoke-direct {v0, v2, v2}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    const-string v1, "SAFE_BROWSING_PRIVACY_POLICY_URL"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "SERVICE_WORKER_BASIC_USAGE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "SERVICE_WORKER_CACHE_MODE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "SERVICE_WORKER_CONTENT_ACCESS"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "SERVICE_WORKER_FILE_ACCESS"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "SERVICE_WORKER_BLOCK_NETWORK_LOADS"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "SERVICE_WORKER_SHOULD_INTERCEPT_REQUEST"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "RECEIVE_WEB_RESOURCE_ERROR"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "RECEIVE_HTTP_ERROR"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "SHOULD_OVERRIDE_WITH_REDIRECTS"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    const-string v1, "SAFE_BROWSING_HIT"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$c;

    const-string v1, "WEB_RESOURCE_REQUEST_IS_REDIRECT"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "WEB_RESOURCE_ERROR_GET_DESCRIPTION"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lj2/r;->a:Lj2/a$b;

    new-instance v0, Lj2/a$b;

    const-string v1, "WEB_RESOURCE_ERROR_GET_CODE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lj2/r;->b:Lj2/a$b;

    new-instance v0, Lj2/a$f;

    const-string v1, "SAFE_BROWSING_RESPONSE_BACK_TO_SAFETY"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    const-string v1, "SAFE_BROWSING_RESPONSE_PROCEED"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$f;

    const-string v1, "SAFE_BROWSING_RESPONSE_SHOW_INTERSTITIAL"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lj2/r;->c:Lj2/a$f;

    new-instance v0, Lj2/a$b;

    const-string v1, "WEB_MESSAGE_PORT_POST_MESSAGE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "WEB_MESSAGE_PORT_CLOSE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "WEB_MESSAGE_GET_MESSAGE_PAYLOAD"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lj2/r;->d:Lj2/a$d;

    new-instance v0, Lj2/a$b;

    const-string v1, "WEB_MESSAGE_PORT_SET_MESSAGE_CALLBACK"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "CREATE_WEB_MESSAGE_CHANNEL"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "POST_WEB_MESSAGE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$b;

    const-string v1, "WEB_MESSAGE_CALLBACK_ON_MESSAGE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$e;

    const-string v1, "GET_WEB_VIEW_CLIENT"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$e;

    const-string v1, "GET_WEB_CHROME_CLIENT"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$h;

    const-string v1, "GET_WEB_VIEW_RENDERER"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$h;

    const-string v1, "WEB_VIEW_RENDERER_TERMINATE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$g;

    const-string v1, "TRACING_CONTROLLER_BASIC_USAGE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/n$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lj2/n;->a:Ljava/util/HashSet;

    invoke-virtual {v1, v0}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    new-instance v0, Lj2/a$h;

    const-string v1, "WEB_VIEW_RENDERER_CLIENT_BASIC_USAGE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/r$a;

    invoke-direct {v0}, Lj2/r$a;-><init>()V

    new-instance v0, Lj2/a$d;

    const-string v1, "PROXY_OVERRIDE"

    const-string v2, "PROXY_OVERRIDE:3"

    invoke-direct {v0, v1, v2}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "SUPPRESS_ERROR_PAGE"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "MULTI_PROCESS"

    const-string v2, "MULTI_PROCESS_QUERY"

    invoke-direct {v0, v1, v2}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$h;

    const-string v1, "FORCE_DARK"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "FORCE_DARK_STRATEGY"

    const-string v2, "FORCE_DARK_BEHAVIOR"

    invoke-direct {v0, v1, v2}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "WEB_MESSAGE_LISTENER"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    sput-object v0, Lj2/r;->e:Lj2/a$d;

    new-instance v0, Lj2/a$d;

    const-string v1, "DOCUMENT_START_SCRIPT"

    const-string v2, "DOCUMENT_START_SCRIPT:1"

    invoke-direct {v0, v1, v2}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "PROXY_OVERRIDE_REVERSE_BYPASS"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "GET_VARIATIONS_HEADER"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "ENTERPRISE_AUTHENTICATION_APP_LINK_POLICY"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "GET_COOKIE_INFO"

    invoke-direct {v0, v1, v1}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v0, Lj2/a$d;

    const-string v1, "REQUESTED_WITH_HEADER_ALLOW_LIST"

    const-string v2, "REQUESTED_WITH_HEADER_ALLOW_LIST"

    invoke-direct {v0, v1, v2}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public static a()Ljava/lang/UnsupportedOperationException;
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    const-string v1, "This method is not supported by the current version of the framework and the current WebView APK"

    invoke-direct {v0, v1}, Ljava/lang/UnsupportedOperationException;-><init>(Ljava/lang/String;)V

    return-object v0
.end method

###### Class j2.r.a (j2.r$a)
.class public final Lj2/r$a;
.super Lj2/a$i;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# instance fields
.field public final d:Ljava/util/regex/Pattern;


# direct methods
.method public constructor <init>()V
    .registers 2

    const-string v0, "ALGORITHMIC_DARKENING"

    invoke-direct {p0, v0, v0}, Lj2/a;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const-string v0, "\\A\\d+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    iput-object v0, p0, Lj2/r$a;->d:Ljava/util/regex/Pattern;

    return-void
.end method


# virtual methods
.method public final c()Z
    .registers 5

    invoke-super {p0}, Lj2/a;->c()Z

    move-result v0

    if-eqz v0, :cond_48

    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    if-lt v1, v2, :cond_d

    goto :goto_48

    :cond_d
    sget v0, Li2/g;->a:I

    const/16 v0, 0x1a

    if-lt v1, v0, :cond_18

    invoke-static {}, Lj2/f;->a()Landroid/content/pm/PackageInfo;

    move-result-object v0

    goto :goto_1e

    :cond_18
    :try_start_18
    invoke-static {}, Li2/g;->b()Landroid/content/pm/PackageInfo;

    move-result-object v0
    :try_end_1c
    .catch Ljava/lang/ClassNotFoundException; {:try_start_18 .. :try_end_1c} :catch_1d
    .catch Ljava/lang/IllegalAccessException; {:try_start_18 .. :try_end_1c} :catch_1d
    .catch Ljava/lang/reflect/InvocationTargetException; {:try_start_18 .. :try_end_1c} :catch_1d
    .catch Ljava/lang/NoSuchMethodException; {:try_start_18 .. :try_end_1c} :catch_1d

    goto :goto_1e

    :catch_1d
    const/4 v0, 0x0

    :goto_1e
    const/4 v1, 0x0

    if-nez v0, :cond_22

    return v1

    :cond_22
    iget-object v2, p0, Lj2/r$a;->d:Ljava/util/regex/Pattern;

    iget-object v3, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v2

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->find()Z

    move-result v3

    if-eqz v3, :cond_47

    iget-object v0, v0, Landroid/content/pm/PackageInfo;->versionName:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->start()I

    move-result v3

    invoke-virtual {v2}, Ljava/util/regex/Matcher;->end()I

    move-result v2

    invoke-virtual {v0, v3, v2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v0

    const/16 v2, 0x69

    if-lt v0, v2, :cond_47

    const/4 v1, 0x1

    :cond_47
    return v1

    :cond_48
    :goto_48
    return v0
.end method
