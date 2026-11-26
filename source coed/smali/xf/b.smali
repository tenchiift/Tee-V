###### Class xf.b (xf.b)
.class public final Lxf/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lxf/b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lxf/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lxf/b;->a:Lxf/b$a;

    return-void
.end method

###### Class xf.b.a (xf.b$a)
.class public final Lxf/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Lwf/d;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# virtual methods
.method public final a()Lwf/c;
    .registers 2

    new-instance v0, Lxf/a;

    invoke-direct {v0}, Lwf/c;-><init>()V

    return-object v0
.end method
