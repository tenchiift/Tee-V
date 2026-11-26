###### Class qe.a (qe.a)
.class public Lqe/a;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Lqe/a;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lqe/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    const-string v1, "org.tukaani.xz.ArrayCache"

    invoke-static {v1}, Ljava/lang/System;->getProperty(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "Dummy"

    if-nez v1, :cond_10

    move-object v1, v2

    :cond_10
    const-string v3, "Basic"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_2f

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_21

    sput-object v0, Lqe/a;->a:Lqe/a;

    return-void

    :cond_21
    new-instance v0, Ljava/lang/Error;

    const-string v2, "Unsupported value \'"

    const-string v3, "\' in the system property org.tukaani.xz.ArrayCache. Supported values: Dummy, Basic"

    invoke-static {v2, v1, v3}, La0/a;->b(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/lang/Error;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2f
    sget-object v0, Lqe/c$c;->a:Lqe/c;

    sput-object v0, Lqe/a;->a:Lqe/a;

    return-void
.end method


# virtual methods
.method public a(I)[B
    .registers 2

    new-array p1, p1, [B

    return-object p1
.end method

.method public b(IZ)[I
    .registers 3

    new-array p1, p1, [I

    return-object p1
.end method

.method public c([B)V
    .registers 2

    return-void
.end method

.method public d([I)V
    .registers 2

    return-void
.end method
