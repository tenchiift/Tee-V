###### Class com.applovin.shadow.okhttp3.internal.platform.android.SocketAdapter (com.applovin.shadow.okhttp3.internal.platform.android.SocketAdapter)
.class public interface abstract Lcom/applovin/shadow/okhttp3/internal/platform/android/SocketAdapter;
.super Ljava/lang/Object;


# virtual methods
.method public abstract configureTlsExtensions(Ljavax/net/ssl/SSLSocket;Ljava/lang/String;Ljava/util/List;)V
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljavax/net/ssl/SSLSocket;",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "+",
            "Lcom/applovin/shadow/okhttp3/Protocol;",
            ">;)V"
        }
    .end annotation
.end method

.method public abstract getSelectedProtocol(Ljavax/net/ssl/SSLSocket;)Ljava/lang/String;
.end method

.method public abstract isSupported()Z
.end method

.method public abstract matchesSocket(Ljavax/net/ssl/SSLSocket;)Z
.end method

.method public abstract matchesSocketFactory(Ljavax/net/ssl/SSLSocketFactory;)Z
.end method

.method public abstract trustManager(Ljavax/net/ssl/SSLSocketFactory;)Ljavax/net/ssl/X509TrustManager;
.end method

###### Class com.applovin.shadow.okhttp3.internal.platform.android.SocketAdapter.DefaultImpls (com.applovin.shadow.okhttp3.internal.platform.android.SocketAdapter$DefaultImpls)
.class public final Lcom/applovin/shadow/okhttp3/internal/platform/android/SocketAdapter$DefaultImpls;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "DefaultImpls"
.end annotation


# direct methods
.method public static matchesSocketFactory(Lcom/applovin/shadow/okhttp3/internal/platform/android/SocketAdapter;Ljavax/net/ssl/SSLSocketFactory;)Z
    .registers 2

    const/4 p0, 0x0

    return p0
.end method

.method public static trustManager(Lcom/applovin/shadow/okhttp3/internal/platform/android/SocketAdapter;Ljavax/net/ssl/SSLSocketFactory;)Ljavax/net/ssl/X509TrustManager;
    .registers 2

    const/4 p0, 0x0

    return-object p0
.end method
