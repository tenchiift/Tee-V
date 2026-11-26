###### Class zc.b (zc.b)
.class public final Lzc/b;
.super Ljava/lang/Object;

# interfaces
.implements Lzc/v1;


# static fields
.field public static final a:Lzc/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzc/b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lzc/b;->a:Lzc/b;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Active"

    return-object v0
.end method
