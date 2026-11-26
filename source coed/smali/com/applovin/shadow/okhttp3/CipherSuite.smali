###### Class com.applovin.shadow.okhttp3.CipherSuite (com.applovin.shadow.okhttp3.CipherSuite)
.class public final Lcom/applovin/shadow/okhttp3/CipherSuite;
.super Ljava/lang/Object;


# static fields
.field public static final Companion:Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;

.field private static final INSTANCES:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lcom/applovin/shadow/okhttp3/CipherSuite;",
            ">;"
        }
    .end annotation
.end field

.field private static final ORDER_BY_NAME:Ljava/util/Comparator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Comparator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public static final TLS_AES_128_CCM_8_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_AES_128_CCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_CAMELLIA_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_CAMELLIA_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_DSS_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_CAMELLIA_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_CAMELLIA_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DHE_RSA_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_EXPORT_WITH_RC4_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_DH_anon_WITH_RC4_128_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_ECDSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_PSK_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_PSK_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_PSK_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDHE_RSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_ECDSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_RSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_anon_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_anon_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_anon_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_anon_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_ECDH_anon_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_EMPTY_RENEGOTIATION_INFO_SCSV:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_FALLBACK_SCSV:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_EXPORT_WITH_DES_CBC_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_EXPORT_WITH_DES_CBC_40_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_EXPORT_WITH_RC4_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_EXPORT_WITH_RC4_40_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_WITH_3DES_EDE_CBC_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_WITH_DES_CBC_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_WITH_RC4_128_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_KRB5_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_PSK_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_PSK_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_PSK_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_PSK_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_EXPORT_WITH_RC4_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_CAMELLIA_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_CAMELLIA_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_NULL_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_NULL_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_RC4_128_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

.field public static final TLS_RSA_WITH_SEED_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;


# instance fields
.field private final javaName:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;-><init>(Lkotlin/jvm/internal/g;)V

    sput-object v0, Lcom/applovin/shadow/okhttp3/CipherSuite;->Companion:Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;

    new-instance v1, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion$ORDER_BY_NAME$1;

    invoke-direct {v1}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion$ORDER_BY_NAME$1;-><init>()V

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->ORDER_BY_NAME:Ljava/util/Comparator;

    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->INSTANCES:Ljava/util/Map;

    const-string v1, "SSL_RSA_WITH_NULL_MD5"

    const/4 v2, 0x1

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_NULL_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_RSA_WITH_NULL_SHA"

    const/4 v2, 0x2

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_RSA_EXPORT_WITH_RC4_40_MD5"

    const/4 v2, 0x3

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_EXPORT_WITH_RC4_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_RSA_WITH_RC4_128_MD5"

    const/4 v2, 0x4

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_RC4_128_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_RSA_WITH_RC4_128_SHA"

    const/4 v2, 0x5

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_RSA_EXPORT_WITH_DES40_CBC_SHA"

    const/16 v2, 0x8

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_RSA_WITH_DES_CBC_SHA"

    const/16 v2, 0x9

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_RSA_WITH_3DES_EDE_CBC_SHA"

    const/16 v2, 0xa

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DHE_DSS_EXPORT_WITH_DES40_CBC_SHA"

    const/16 v2, 0x11

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DHE_DSS_WITH_DES_CBC_SHA"

    const/16 v2, 0x12

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DHE_DSS_WITH_3DES_EDE_CBC_SHA"

    const/16 v2, 0x13

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DHE_RSA_EXPORT_WITH_DES40_CBC_SHA"

    const/16 v2, 0x14

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DHE_RSA_WITH_DES_CBC_SHA"

    const/16 v2, 0x15

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DHE_RSA_WITH_3DES_EDE_CBC_SHA"

    const/16 v2, 0x16

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DH_anon_EXPORT_WITH_RC4_40_MD5"

    const/16 v2, 0x17

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_EXPORT_WITH_RC4_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DH_anon_WITH_RC4_128_MD5"

    const/16 v2, 0x18

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_RC4_128_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DH_anon_EXPORT_WITH_DES40_CBC_SHA"

    const/16 v2, 0x19

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_EXPORT_WITH_DES40_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DH_anon_WITH_DES_CBC_SHA"

    const/16 v2, 0x1a

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "SSL_DH_anon_WITH_3DES_EDE_CBC_SHA"

    const/16 v2, 0x1b

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_WITH_DES_CBC_SHA"

    const/16 v2, 0x1e

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_WITH_DES_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_WITH_3DES_EDE_CBC_SHA"

    const/16 v2, 0x1f

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_WITH_RC4_128_SHA"

    const/16 v2, 0x20

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_WITH_DES_CBC_MD5"

    const/16 v2, 0x22

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_WITH_DES_CBC_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_WITH_3DES_EDE_CBC_MD5"

    const/16 v2, 0x23

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_WITH_3DES_EDE_CBC_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_WITH_RC4_128_MD5"

    const/16 v2, 0x24

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_WITH_RC4_128_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_EXPORT_WITH_DES_CBC_40_SHA"

    const/16 v2, 0x26

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_EXPORT_WITH_DES_CBC_40_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_EXPORT_WITH_RC4_40_SHA"

    const/16 v2, 0x28

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_EXPORT_WITH_RC4_40_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_EXPORT_WITH_DES_CBC_40_MD5"

    const/16 v2, 0x29

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_EXPORT_WITH_DES_CBC_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_KRB5_EXPORT_WITH_RC4_40_MD5"

    const/16 v2, 0x2b

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_KRB5_EXPORT_WITH_RC4_40_MD5:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_AES_128_CBC_SHA"

    const/16 v2, 0x2f

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_AES_128_CBC_SHA"

    const/16 v2, 0x32

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_AES_128_CBC_SHA"

    const/16 v2, 0x33

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DH_anon_WITH_AES_128_CBC_SHA"

    const/16 v2, 0x34

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_AES_256_CBC_SHA"

    const/16 v2, 0x35

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_AES_256_CBC_SHA"

    const/16 v2, 0x38

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_AES_256_CBC_SHA"

    const/16 v2, 0x39

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DH_anon_WITH_AES_256_CBC_SHA"

    const/16 v2, 0x3a

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_NULL_SHA256"

    const/16 v2, 0x3b

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_NULL_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_AES_128_CBC_SHA256"

    const/16 v2, 0x3c

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_AES_256_CBC_SHA256"

    const/16 v2, 0x3d

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_AES_128_CBC_SHA256"

    const/16 v2, 0x40

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_CAMELLIA_128_CBC_SHA"

    const/16 v2, 0x41

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_CAMELLIA_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_CAMELLIA_128_CBC_SHA"

    const/16 v2, 0x44

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_CAMELLIA_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_CAMELLIA_128_CBC_SHA"

    const/16 v2, 0x45

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_CAMELLIA_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_AES_128_CBC_SHA256"

    const/16 v2, 0x67

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_AES_256_CBC_SHA256"

    const/16 v2, 0x6a

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_AES_256_CBC_SHA256"

    const/16 v2, 0x6b

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DH_anon_WITH_AES_128_CBC_SHA256"

    const/16 v2, 0x6c

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DH_anon_WITH_AES_256_CBC_SHA256"

    const/16 v2, 0x6d

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_AES_256_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_CAMELLIA_256_CBC_SHA"

    const/16 v2, 0x84

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_CAMELLIA_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_CAMELLIA_256_CBC_SHA"

    const/16 v2, 0x87

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_CAMELLIA_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_CAMELLIA_256_CBC_SHA"

    const/16 v2, 0x88

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_CAMELLIA_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_PSK_WITH_RC4_128_SHA"

    const/16 v2, 0x8a

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_PSK_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_PSK_WITH_3DES_EDE_CBC_SHA"

    const/16 v2, 0x8b

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_PSK_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_PSK_WITH_AES_128_CBC_SHA"

    const/16 v2, 0x8c

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_PSK_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_PSK_WITH_AES_256_CBC_SHA"

    const/16 v2, 0x8d

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_PSK_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_SEED_CBC_SHA"

    const/16 v2, 0x96

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_SEED_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_AES_128_GCM_SHA256"

    const/16 v2, 0x9c

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_RSA_WITH_AES_256_GCM_SHA384"

    const/16 v2, 0x9d

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_AES_128_GCM_SHA256"

    const/16 v2, 0x9e

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_AES_256_GCM_SHA384"

    const/16 v2, 0x9f

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_AES_128_GCM_SHA256"

    const/16 v2, 0xa2

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_DSS_WITH_AES_256_GCM_SHA384"

    const/16 v2, 0xa3

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_DSS_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DH_anon_WITH_AES_128_GCM_SHA256"

    const/16 v2, 0xa6

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DH_anon_WITH_AES_256_GCM_SHA384"

    const/16 v2, 0xa7

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DH_anon_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_EMPTY_RENEGOTIATION_INFO_SCSV"

    const/16 v2, 0xff

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_EMPTY_RENEGOTIATION_INFO_SCSV:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_FALLBACK_SCSV"

    const/16 v2, 0x5600

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_FALLBACK_SCSV:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_NULL_SHA"

    const v2, 0xc001

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_RC4_128_SHA"

    const v2, 0xc002

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_3DES_EDE_CBC_SHA"

    const v2, 0xc003

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA"

    const v2, 0xc004

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA"

    const v2, 0xc005

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_NULL_SHA"

    const v2, 0xc006

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_RC4_128_SHA"

    const v2, 0xc007

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_3DES_EDE_CBC_SHA"

    const v2, 0xc008

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA"

    const v2, 0xc009

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA"

    const v2, 0xc00a

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_NULL_SHA"

    const v2, 0xc00b

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_RC4_128_SHA"

    const v2, 0xc00c

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_3DES_EDE_CBC_SHA"

    const v2, 0xc00d

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_AES_128_CBC_SHA"

    const v2, 0xc00e

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_AES_256_CBC_SHA"

    const v2, 0xc00f

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_NULL_SHA"

    const v2, 0xc010

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_RC4_128_SHA"

    const v2, 0xc011

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_3DES_EDE_CBC_SHA"

    const v2, 0xc012

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA"

    const v2, 0xc013

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA"

    const v2, 0xc014

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_anon_WITH_NULL_SHA"

    const v2, 0xc015

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_anon_WITH_NULL_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_anon_WITH_RC4_128_SHA"

    const v2, 0xc016

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_anon_WITH_RC4_128_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_anon_WITH_3DES_EDE_CBC_SHA"

    const v2, 0xc017

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_anon_WITH_3DES_EDE_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_anon_WITH_AES_128_CBC_SHA"

    const v2, 0xc018

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_anon_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_anon_WITH_AES_256_CBC_SHA"

    const v2, 0xc019

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_anon_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256"

    const v2, 0xc023

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384"

    const v2, 0xc024

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA256"

    const v2, 0xc025

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA384"

    const v2, 0xc026

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256"

    const v2, 0xc027

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384"

    const v2, 0xc028

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_AES_128_CBC_SHA256"

    const v2, 0xc029

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_AES_128_CBC_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_AES_256_CBC_SHA384"

    const v2, 0xc02a

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_AES_256_CBC_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256"

    const v2, 0xc02b

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384"

    const v2, 0xc02c

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_AES_128_GCM_SHA256"

    const v2, 0xc02d

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_ECDSA_WITH_AES_256_GCM_SHA384"

    const v2, 0xc02e

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_ECDSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256"

    const v2, 0xc02f

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384"

    const v2, 0xc030

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_AES_128_GCM_SHA256"

    const v2, 0xc031

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDH_RSA_WITH_AES_256_GCM_SHA384"

    const v2, 0xc032

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDH_RSA_WITH_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_PSK_WITH_AES_128_CBC_SHA"

    const v2, 0xc035

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_PSK_WITH_AES_128_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_PSK_WITH_AES_256_CBC_SHA"

    const v2, 0xc036

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_PSK_WITH_AES_256_CBC_SHA:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256"

    const v2, 0xcca8

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_RSA_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256"

    const v2, 0xcca9

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_ECDSA_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_DHE_RSA_WITH_CHACHA20_POLY1305_SHA256"

    const v2, 0xccaa

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_DHE_RSA_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_ECDHE_PSK_WITH_CHACHA20_POLY1305_SHA256"

    const v2, 0xccac

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_ECDHE_PSK_WITH_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_AES_128_GCM_SHA256"

    const/16 v2, 0x1301

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_AES_128_GCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_AES_256_GCM_SHA384"

    const/16 v2, 0x1302

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_AES_256_GCM_SHA384:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_CHACHA20_POLY1305_SHA256"

    const/16 v2, 0x1303

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_CHACHA20_POLY1305_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_AES_128_CCM_SHA256"

    const/16 v2, 0x1304

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v1

    sput-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_AES_128_CCM_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    const-string v1, "TLS_AES_128_CCM_8_SHA256"

    const/16 v2, 0x1305

    invoke-static {v0, v1, v2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object v0

    sput-object v0, Lcom/applovin/shadow/okhttp3/CipherSuite;->TLS_AES_128_CCM_8_SHA256:Lcom/applovin/shadow/okhttp3/CipherSuite;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/shadow/okhttp3/CipherSuite;->javaName:Ljava/lang/String;

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;Lkotlin/jvm/internal/g;)V
    .registers 3

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okhttp3/CipherSuite;-><init>(Ljava/lang/String;)V

    return-void
.end method

.method public static final synthetic access$getINSTANCES$cp()Ljava/util/Map;
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/CipherSuite;->INSTANCES:Ljava/util/Map;

    return-object v0
.end method

.method public static final synthetic access$getORDER_BY_NAME$cp()Ljava/util/Comparator;
    .registers 1

    sget-object v0, Lcom/applovin/shadow/okhttp3/CipherSuite;->ORDER_BY_NAME:Ljava/util/Comparator;

    return-object v0
.end method

.method public static final declared-synchronized forJavaName(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/CipherSuite;
    .registers 3

    const-class v0, Lcom/applovin/shadow/okhttp3/CipherSuite;

    monitor-enter v0

    :try_start_3
    sget-object v1, Lcom/applovin/shadow/okhttp3/CipherSuite;->Companion:Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;

    invoke-virtual {v1, p0}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->forJavaName(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object p0
    :try_end_9
    .catchall {:try_start_3 .. :try_end_9} :catchall_b

    monitor-exit v0

    return-object p0

    :catchall_b
    move-exception p0

    :try_start_c
    monitor-exit v0
    :try_end_d
    .catchall {:try_start_c .. :try_end_d} :catchall_b

    throw p0
.end method


# virtual methods
.method public final -deprecated_javaName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/CipherSuite;->javaName:Ljava/lang/String;

    return-object v0
.end method

.method public final javaName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/CipherSuite;->javaName:Ljava/lang/String;

    return-object v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/shadow/okhttp3/CipherSuite;->javaName:Ljava/lang/String;

    return-object v0
.end method

###### Class com.applovin.shadow.okhttp3.CipherSuite.Companion (com.applovin.shadow.okhttp3.CipherSuite$Companion)
.class public final Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;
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

    invoke-direct {p0}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;-><init>()V

    return-void
.end method

.method public static final synthetic access$init(Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;
    .registers 3

    invoke-direct {p0, p1, p2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->init(Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;

    move-result-object p0

    return-object p0
.end method

.method private final init(Ljava/lang/String;I)Lcom/applovin/shadow/okhttp3/CipherSuite;
    .registers 4

    new-instance p2, Lcom/applovin/shadow/okhttp3/CipherSuite;

    const/4 v0, 0x0

    invoke-direct {p2, p1, v0}, Lcom/applovin/shadow/okhttp3/CipherSuite;-><init>(Ljava/lang/String;Lkotlin/jvm/internal/g;)V

    invoke-static {}, Lcom/applovin/shadow/okhttp3/CipherSuite;->access$getINSTANCES$cp()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1, p2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p2
.end method

.method private final secondaryName(Ljava/lang/String;)Ljava/lang/String;
    .registers 7

    const-string v0, "TLS_"

    const/4 v1, 0x0

    invoke-static {p1, v0, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v2

    const-string v3, "SSL_"

    const/4 v4, 0x4

    if-eqz v2, :cond_15

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_15
    invoke-static {p1, v3, v1}, Lxc/l;->w(Ljava/lang/String;Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_23

    invoke-virtual {p1, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    :cond_23
    return-object p1
.end method


# virtual methods
.method public final declared-synchronized forJavaName(Ljava/lang/String;)Lcom/applovin/shadow/okhttp3/CipherSuite;
    .registers 4

    monitor-enter p0

    :try_start_1
    invoke-static {}, Lcom/applovin/shadow/okhttp3/CipherSuite;->access$getINSTANCES$cp()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/applovin/shadow/okhttp3/CipherSuite;

    if-nez v0, :cond_2d

    invoke-static {}, Lcom/applovin/shadow/okhttp3/CipherSuite;->access$getINSTANCES$cp()Ljava/util/Map;

    move-result-object v0

    invoke-direct {p0, p1}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion;->secondaryName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lcom/applovin/shadow/okhttp3/CipherSuite;

    if-nez v0, :cond_26

    new-instance v0, Lcom/applovin/shadow/okhttp3/CipherSuite;

    const/4 v1, 0x0

    invoke-direct {v0, p1, v1}, Lcom/applovin/shadow/okhttp3/CipherSuite;-><init>(Ljava/lang/String;Lkotlin/jvm/internal/g;)V

    goto :goto_26

    :catchall_24
    move-exception p1

    goto :goto_2f

    :cond_26
    :goto_26
    invoke-static {}, Lcom/applovin/shadow/okhttp3/CipherSuite;->access$getINSTANCES$cp()Ljava/util/Map;

    move-result-object v1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_2d
    .catchall {:try_start_1 .. :try_end_2d} :catchall_24

    :cond_2d
    monitor-exit p0

    return-object v0

    :goto_2f
    :try_start_2f
    monitor-exit p0
    :try_end_30
    .catchall {:try_start_2f .. :try_end_30} :catchall_24

    throw p1
.end method

.method public final getORDER_BY_NAME$okhttp()Ljava/util/Comparator;
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Comparator<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    invoke-static {}, Lcom/applovin/shadow/okhttp3/CipherSuite;->access$getORDER_BY_NAME$cp()Ljava/util/Comparator;

    move-result-object v0

    return-object v0
.end method

###### Class com.applovin.shadow.okhttp3.CipherSuite$Companion$ORDER_BY_NAME$1 (com.applovin.shadow.okhttp3.CipherSuite$Companion$ORDER_BY_NAME$1)
.class public final Lcom/applovin/shadow/okhttp3/CipherSuite$Companion$ORDER_BY_NAME$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Ljava/lang/String;",
        ">;"
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public bridge synthetic compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 3

    check-cast p1, Ljava/lang/String;

    check-cast p2, Ljava/lang/String;

    invoke-virtual {p0, p1, p2}, Lcom/applovin/shadow/okhttp3/CipherSuite$Companion$ORDER_BY_NAME$1;->compare(Ljava/lang/String;Ljava/lang/String;)I

    move-result p1

    return p1
.end method

.method public compare(Ljava/lang/String;Ljava/lang/String;)I
    .registers 9

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x4

    :goto_d
    const/4 v2, -0x1

    const/4 v3, 0x1

    if-ge v1, v0, :cond_26

    invoke-virtual {p1, v1}, Ljava/lang/String;->charAt(I)C

    move-result v4

    invoke-virtual {p2, v1}, Ljava/lang/String;->charAt(I)C

    move-result v5

    if-eq v4, v5, :cond_23

    invoke-static {v4, v5}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p1

    if-gez p1, :cond_22

    return v2

    :cond_22
    return v3

    :cond_23
    add-int/lit8 v1, v1, 0x1

    goto :goto_d

    :cond_26
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p1

    invoke-virtual {p2}, Ljava/lang/String;->length()I

    move-result p2

    if-eq p1, p2, :cond_34

    if-ge p1, p2, :cond_33

    return v2

    :cond_33
    return v3

    :cond_34
    const/4 p1, 0x0

    return p1
.end method
