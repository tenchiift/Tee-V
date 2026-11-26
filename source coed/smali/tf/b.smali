###### Class tf.b (tf.b)
.class public final Ltf/b;
.super Ljava/lang/Object;

# interfaces
.implements Ltf/f;


# static fields
.field public static final a:Ltf/b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ltf/b$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ltf/b;->a:Ltf/b$a;

    return-void
.end method

###### Class tf.b.a (tf.b$a)
.class public final Ltf/b$a;
.super Ljava/lang/Object;

# interfaces
.implements Ltf/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation
