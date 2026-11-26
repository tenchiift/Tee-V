###### Class x5.g (x5.g)
.class public interface abstract Lx5/g;
.super Ljava/lang/Object;


# static fields
.field public static final a9:La9/b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, La9/b;

    invoke-direct {v0}, La9/b;-><init>()V

    sput-object v0, Lx5/g;->a9:La9/b;

    return-void
.end method


# virtual methods
.method public abstract a(Ljava/lang/String;ZZ)Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/String;",
            "ZZ)",
            "Ljava/util/List<",
            "Lx5/e;",
            ">;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lx5/i$b;
        }
    .end annotation
.end method
