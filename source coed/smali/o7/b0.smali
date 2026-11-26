###### Class o7.b0 (o7.b0)
.class public final Lo7/b0;
.super Ljava/lang/Object;

# interfaces
.implements Li7/a$a;


# instance fields
.field public final a:Lcom/google/android/gms/common/api/Status;

.field public final b:Lcom/google/android/gms/cast/ApplicationMetadata;

.field public final c:Ljava/lang/String;

.field public final d:Ljava/lang/String;

.field public final e:Z


# direct methods
.method public constructor <init>(Lcom/google/android/gms/common/api/Status;Lcom/google/android/gms/cast/ApplicationMetadata;Ljava/lang/String;Ljava/lang/String;Z)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lo7/b0;->a:Lcom/google/android/gms/common/api/Status;

    iput-object p2, p0, Lo7/b0;->b:Lcom/google/android/gms/cast/ApplicationMetadata;

    iput-object p3, p0, Lo7/b0;->c:Ljava/lang/String;

    iput-object p4, p0, Lo7/b0;->d:Ljava/lang/String;

    iput-boolean p5, p0, Lo7/b0;->e:Z

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Lo7/b0;->e:Z

    return v0
.end method

.method public final c()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lo7/b0;->c:Ljava/lang/String;

    return-object v0
.end method

.method public final e()Lcom/google/android/gms/cast/ApplicationMetadata;
    .registers 2

    iget-object v0, p0, Lo7/b0;->b:Lcom/google/android/gms/cast/ApplicationMetadata;

    return-object v0
.end method

.method public final getSessionId()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lo7/b0;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final getStatus()Lcom/google/android/gms/common/api/Status;
    .registers 2

    iget-object v0, p0, Lo7/b0;->a:Lcom/google/android/gms/common/api/Status;

    return-object v0
.end method
