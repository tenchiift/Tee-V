###### Class t7.n0 (t7.n0)
.class public final Lt7/n0;
.super Ljava/lang/Object;


# static fields
.field public static final e:Landroid/net/Uri;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;

.field public final c:I

.field public final d:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Landroid/net/Uri$Builder;

    invoke-direct {v0}, Landroid/net/Uri$Builder;-><init>()V

    const-string v1, "content"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->scheme(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    const-string v1, "com.google.android.gms.chimera"

    invoke-virtual {v0, v1}, Landroid/net/Uri$Builder;->authority(Ljava/lang/String;)Landroid/net/Uri$Builder;

    move-result-object v0

    invoke-virtual {v0}, Landroid/net/Uri$Builder;->build()Landroid/net/Uri;

    move-result-object v0

    sput-object v0, Lt7/n0;->e:Landroid/net/Uri;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;Z)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    invoke-static {p1}, Lt7/g;->c(Ljava/lang/String;)V

    iput-object p1, p0, Lt7/n0;->a:Ljava/lang/String;

    const-string p1, "com.google.android.gms"

    invoke-static {p1}, Lt7/g;->c(Ljava/lang/String;)V

    iput-object p1, p0, Lt7/n0;->b:Ljava/lang/String;

    const/16 p1, 0x1081

    iput p1, p0, Lt7/n0;->c:I

    iput-boolean p2, p0, Lt7/n0;->d:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_31

    :cond_3
    instance-of v0, p1, Lt7/n0;

    if-nez v0, :cond_8

    goto :goto_33

    :cond_8
    check-cast p1, Lt7/n0;

    iget-object v0, p0, Lt7/n0;->a:Ljava/lang/String;

    iget-object v1, p1, Lt7/n0;->a:Ljava/lang/String;

    invoke-static {v0, v1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget-object v0, p0, Lt7/n0;->b:Ljava/lang/String;

    iget-object v1, p1, Lt7/n0;->b:Ljava/lang/String;

    invoke-static {v0, v1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    const/4 v0, 0x0

    invoke-static {v0, v0}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_33

    iget v0, p0, Lt7/n0;->c:I

    iget v1, p1, Lt7/n0;->c:I

    if-ne v0, v1, :cond_33

    iget-boolean v0, p0, Lt7/n0;->d:Z

    iget-boolean p1, p1, Lt7/n0;->d:Z

    if-ne v0, p1, :cond_33

    :goto_31
    const/4 p1, 0x1

    return p1

    :cond_33
    :goto_33
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 6

    iget v0, p0, Lt7/n0;->c:I

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    iget-boolean v1, p0, Lt7/n0;->d:Z

    invoke-static {v1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v1

    const/4 v2, 0x5

    new-array v2, v2, [Ljava/lang/Object;

    const/4 v3, 0x0

    iget-object v4, p0, Lt7/n0;->a:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x1

    iget-object v4, p0, Lt7/n0;->b:Ljava/lang/String;

    aput-object v4, v2, v3

    const/4 v3, 0x0

    const/4 v4, 0x2

    aput-object v3, v2, v4

    const/4 v3, 0x3

    aput-object v0, v2, v3

    const/4 v0, 0x4

    aput-object v1, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lt7/n0;->a:Ljava/lang/String;

    if-eqz v0, :cond_5

    return-object v0

    :cond_5
    const/4 v0, 0x0

    invoke-static {v0}, Lt7/g;->f(Ljava/lang/Object;)V

    throw v0
.end method
