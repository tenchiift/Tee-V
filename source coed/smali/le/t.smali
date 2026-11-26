###### Class le.t (le.t)
.class public abstract Lle/t;
.super Lle/h;


# instance fields
.field public final c:Lde/a;


# direct methods
.method public constructor <init>(Lde/a;)V
    .registers 2

    invoke-direct {p0}, Lle/h;-><init>()V

    iput-object p1, p0, Lle/t;->c:Lde/a;

    return-void
.end method


# virtual methods
.method public a(Ljava/io/DataOutputStream;)V
    .registers 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    iget-object v0, p0, Lle/t;->c:Lde/a;

    invoke-virtual {v0, p1}, Lde/a;->z(Ljava/io/DataOutputStream;)V

    return-void
.end method

.method public toString()Ljava/lang/String;
    .registers 3

    iget-object v0, p0, Lle/t;->c:Lde/a;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    const-string v1, "."

    invoke-virtual {v0, v1}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
