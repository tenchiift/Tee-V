###### Class yf.b (yf.b)
.class public final Lyf/b;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lyf/b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lyf/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lyf/b;->a:Lyf/b$a;

    return-void
.end method

###### Class yf.b.a (yf.b$a)
.class public final Lyf/b$a;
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

    new-instance v0, Lyf/a;

    invoke-direct {v0}, Lwf/c;-><init>()V

    return-object v0
.end method
