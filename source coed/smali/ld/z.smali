###### Class ld.z (ld.z)
.class public final Lld/z;
.super Ljava/lang/Object;

# interfaces
.implements Lkd/r;


# instance fields
.field public final a:Z

.field public final b:Ljava/lang/String;

.field public final c:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/util/List;ZLjava/lang/String;Ljava/lang/String;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p2, p0, Lld/z;->a:Z

    iput-object p3, p0, Lld/z;->b:Ljava/lang/String;

    iput-object p1, p0, Lld/z;->c:Ljava/util/List;

    iput-object p4, p0, Lld/z;->d:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final a()Z
    .registers 2

    iget-boolean v0, p0, Lld/z;->a:Z

    return v0
.end method

.method public final getDefaultValue()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/z;->d:Ljava/lang/String;

    return-object v0
.end method

.method public final getName()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lld/z;->b:Ljava/lang/String;

    return-object v0
.end method

###### Class ld.z.a (ld.z$a)
.class public final Lld/z$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Z

.field public b:Ljava/lang/String;

.field public c:Ljava/lang/String;

.field public final d:Ljava/util/ArrayList;

.field public e:Ljava/lang/String;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    iput-boolean v0, p0, Lld/z$a;->a:Z

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lld/z$a;->d:Ljava/util/ArrayList;

    return-void
.end method
