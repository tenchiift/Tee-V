###### Class com.google.protobuf.l (com.google.protobuf.l)
.class public final Lcom/google/protobuf/l;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lcom/google/protobuf/k;

.field public static final b:Lcom/google/protobuf/j;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lcom/google/protobuf/j<",
            "*>;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lcom/google/protobuf/k;

    invoke-direct {v0}, Lcom/google/protobuf/j;-><init>()V

    sput-object v0, Lcom/google/protobuf/l;->a:Lcom/google/protobuf/k;

    const/4 v0, 0x0

    :try_start_8
    const-string v1, "com.google.protobuf.ExtensionSchemaFull"

    invoke-static {v1}, Ljava/lang/Class;->forName(Ljava/lang/String;)Ljava/lang/Class;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;

    move-result-object v1

    invoke-virtual {v1, v0}, Ljava/lang/reflect/Constructor;->newInstance([Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/google/protobuf/j;
    :try_end_18
    .catch Ljava/lang/Exception; {:try_start_8 .. :try_end_18} :catch_19

    move-object v0, v1

    :catch_19
    sput-object v0, Lcom/google/protobuf/l;->b:Lcom/google/protobuf/j;

    return-void
.end method
