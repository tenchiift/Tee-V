###### Class ze.a (ze.a)
.class public final Lze/a;
.super Ljava/lang/Object;

# interfaces
.implements Lze/l;


# instance fields
.field public final a:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final b:I


# direct methods
.method public constructor <init>(Lze/a$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object p1, p1, Lze/a$a;->a:Ljava/util/LinkedHashMap;

    invoke-static {p1}, Ldc/b0;->o(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    iput-object p1, p0, Lze/a;->a:Ljava/util/Map;

    const/4 p1, -0x1

    iput p1, p0, Lze/a;->b:I

    return-void
.end method


# virtual methods
.method public final a()Ljb/a;
    .registers 2

    sget-object v0, Lze/b;->a:Ljb/a;

    return-object v0
.end method

###### Class ze.a.C0406a (ze.a$a)
.class public final Lze/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/LinkedHashMap;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lze/a$a;->a:Ljava/util/LinkedHashMap;

    return-void
.end method


# virtual methods
.method public final a()Lze/a;
    .registers 2

    new-instance v0, Lze/a;

    invoke-direct {v0, p0}, Lze/a;-><init>(Lze/a$a;)V

    return-object v0
.end method
