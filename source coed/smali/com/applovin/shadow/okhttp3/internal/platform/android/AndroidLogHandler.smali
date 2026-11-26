###### Class com.applovin.shadow.okhttp3.internal.platform.android.AndroidLogHandler (com.applovin.shadow.okhttp3.internal.platform.android.AndroidLogHandler)
.class public final Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLogHandler;
.super Ljava/util/logging/Handler;


# static fields
.field public static final INSTANCE:Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLogHandler;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLogHandler;

    invoke-direct {v0}, Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLogHandler;-><init>()V

    sput-object v0, Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLogHandler;->INSTANCE:Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLogHandler;

    return-void
.end method

.method private constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/util/logging/Handler;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .registers 1

    return-void
.end method

.method public flush()V
    .registers 1

    return-void
.end method

.method public publish(Ljava/util/logging/LogRecord;)V
    .registers 6

    sget-object v0, Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLog;->INSTANCE:Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLog;

    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getLoggerName()Ljava/lang/String;

    move-result-object v1

    invoke-static {p1}, Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLogKt;->access$getAndroidLevel(Ljava/util/logging/LogRecord;)I

    move-result v2

    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getMessage()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {p1}, Ljava/util/logging/LogRecord;->getThrown()Ljava/lang/Throwable;

    move-result-object p1

    invoke-virtual {v0, v1, v2, v3, p1}, Lcom/applovin/shadow/okhttp3/internal/platform/android/AndroidLog;->androidLog$okhttp(Ljava/lang/String;ILjava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method
