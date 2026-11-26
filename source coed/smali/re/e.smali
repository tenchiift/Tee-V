###### Class re.e (re.e)
.class public final Lre/e;
.super Lre/c;


# instance fields
.field public final c:Ljava/security/MessageDigest;


# direct methods
.method public constructor <init>()V
    .registers 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/security/NoSuchAlgorithmException;
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/16 v0, 0x20

    iput v0, p0, Lre/c;->a:I

    const-string v0, "SHA-256"

    iput-object v0, p0, Lre/c;->b:Ljava/lang/String;

    invoke-static {v0}, Ljava/security/MessageDigest;->getInstance(Ljava/lang/String;)Ljava/security/MessageDigest;

    move-result-object v0

    iput-object v0, p0, Lre/e;->c:Ljava/security/MessageDigest;

    return-void
.end method


# virtual methods
.method public final a()[B
    .registers 3

    iget-object v0, p0, Lre/e;->c:Ljava/security/MessageDigest;

    invoke-virtual {v0}, Ljava/security/MessageDigest;->digest()[B

    move-result-object v1

    invoke-virtual {v0}, Ljava/security/MessageDigest;->reset()V

    return-object v1
.end method

.method public final c([BII)V
    .registers 5

    iget-object v0, p0, Lre/e;->c:Ljava/security/MessageDigest;

    invoke-virtual {v0, p1, p2, p3}, Ljava/security/MessageDigest;->update([BII)V

    return-void
.end method
