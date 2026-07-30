package org.godotengine.godot.io.file;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import android.provider.DocumentsContract;
import android.util.Log;
import androidx.documentfile.provider.DocumentFile;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.channels.FileChannel;
import java.util.List;
import kotlin.Metadata;
import kotlin.Unit;
import kotlin.collections.CollectionsKt;
import kotlin.io.CloseableKt;
import kotlin.jvm.internal.DefaultConstructorMarker;
import kotlin.jvm.internal.Intrinsics;
import kotlin.text.StringsKt;

/* JADX INFO: compiled from: SAFData.kt */
/* JADX INFO: loaded from: classes6.dex */
@Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\n\u0002\u0010\u000e\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0018\u0002\n\u0002\b\u0003\n\u0002\u0010\u0002\n\u0002\b\u0002\b\u0000\u0018\u0000 \u00142\u00020\u0001:\u0001\u0014B\u001f\u0012\u0006\u0010\u0002\u001a\u00020\u0003\u0012\u0006\u0010\u0004\u001a\u00020\u0005\u0012\u0006\u0010\u0006\u001a\u00020\u0007¢\u0006\u0004\b\b\u0010\tJ\b\u0010\u0012\u001a\u00020\u0013H\u0016R\u000e\u0010\u0004\u001a\u00020\u0005X\u0082\u0004¢\u0006\u0002\n\u0000R\u0014\u0010\n\u001a\u00020\u000bX\u0090\u0004¢\u0006\b\n\u0000\u001a\u0004\b\f\u0010\rR\u0011\u0010\u000e\u001a\u00020\u000f¢\u0006\b\n\u0000\u001a\u0004\b\u0010\u0010\u0011¨\u0006\u0015"}, d2 = {"Lorg/godotengine/godot/io/file/SAFData;", "Lorg/godotengine/godot/io/file/DataAccess$FileChannelDataAccess;", "context", "Landroid/content/Context;", "path", "", "accessFlag", "Lorg/godotengine/godot/io/file/FileAccessFlags;", "<init>", "(Landroid/content/Context;Ljava/lang/String;Lorg/godotengine/godot/io/file/FileAccessFlags;)V", "fileChannel", "Ljava/nio/channels/FileChannel;", "getFileChannel$lib_templateDebug", "()Ljava/nio/channels/FileChannel;", "parcelFileDescriptor", "Landroid/os/ParcelFileDescriptor;", "getParcelFileDescriptor", "()Landroid/os/ParcelFileDescriptor;", "close", "", "Companion", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
public final class SAFData extends DataAccess.FileChannelDataAccess {

    /* JADX INFO: renamed from: Companion, reason: from kotlin metadata */
    public static final Companion INSTANCE = new Companion(null);
    private static final String TAG = SAFData.class.getSimpleName();
    private final FileChannel fileChannel;
    private final ParcelFileDescriptor parcelFileDescriptor;
    private final String path;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public SAFData(Context context, String path, FileAccessFlags accessFlag) throws IOException {
        FileChannel channel;
        super(path);
        Intrinsics.checkNotNullParameter(context, "context");
        Intrinsics.checkNotNullParameter(path, "path");
        Intrinsics.checkNotNullParameter(accessFlag, "accessFlag");
        this.path = path;
        Uri uri = INSTANCE.resolvePath(context, this.path, accessFlag);
        ParcelFileDescriptor parcelFileDescriptorOpenFileDescriptor = context.getContentResolver().openFileDescriptor(uri, accessFlag.getMode());
        if (parcelFileDescriptorOpenFileDescriptor == null) {
            throw new IllegalStateException("Unable to access file descriptor");
        }
        this.parcelFileDescriptor = parcelFileDescriptorOpenFileDescriptor;
        if (accessFlag == FileAccessFlags.READ) {
            channel = new FileInputStream(this.parcelFileDescriptor.getFileDescriptor()).getChannel();
        } else {
            channel = new FileOutputStream(this.parcelFileDescriptor.getFileDescriptor()).getChannel();
        }
        Intrinsics.checkNotNull(channel);
        this.fileChannel = channel;
        if (!accessFlag.shouldTruncate()) {
            return;
        }
        getFileChannel().truncate(0L);
    }

    /* JADX INFO: compiled from: SAFData.kt */
    @Metadata(d1 = {"\u00006\n\u0002\u0018\u0002\n\u0002\u0010\u0000\n\u0002\b\u0003\n\u0002\u0010\u000e\n\u0002\b\u0002\n\u0002\u0010\u000b\n\u0000\n\u0002\u0018\u0002\n\u0002\b\u0002\n\u0002\u0010\t\n\u0002\b\u0006\n\u0002\u0018\u0002\n\u0000\n\u0002\u0018\u0002\n\u0000\b\u0086\u0003\u0018\u00002\u00020\u0001B\t\b\u0002¢\u0006\u0004\b\u0002\u0010\u0003J\u0016\u0010\u0007\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u0016\u0010\f\u001a\u00020\r2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u0016\u0010\u000e\u001a\u00020\r2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u0016\u0010\u000f\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u0005J\u001e\u0010\u0010\u001a\u00020\b2\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u0011\u001a\u00020\u00052\u0006\u0010\u0012\u001a\u00020\u0005J \u0010\u0013\u001a\u00020\u00142\u0006\u0010\t\u001a\u00020\n2\u0006\u0010\u000b\u001a\u00020\u00052\u0006\u0010\u0015\u001a\u00020\u0016H\u0002R\u0016\u0010\u0004\u001a\n \u0006*\u0004\u0018\u00010\u00050\u0005X\u0082\u0004¢\u0006\u0002\n\u0000¨\u0006\u0017"}, d2 = {"Lorg/godotengine/godot/io/file/SAFData$Companion;", "", "<init>", "()V", "TAG", "", "kotlin.jvm.PlatformType", "fileExists", "", "context", "Landroid/content/Context;", "path", "fileLastModified", "", "fileSize", "delete", "rename", "from", "to", "resolvePath", "Landroid/net/Uri;", "accessFlag", "Lorg/godotengine/godot/io/file/FileAccessFlags;", "lib_templateDebug"}, k = 1, mv = {2, 1, 0}, xi = 48)
    public static final class Companion {

        /* JADX INFO: compiled from: SAFData.kt */
        @Metadata(k = 3, mv = {2, 1, 0}, xi = 48)
        public /* synthetic */ class WhenMappings {
            public static final /* synthetic */ int[] $EnumSwitchMapping$0;

            static {
                int[] iArr = new int[FileAccessFlags.values().length];
                try {
                    iArr[FileAccessFlags.WRITE.ordinal()] = 1;
                } catch (NoSuchFieldError e) {
                }
                try {
                    iArr[FileAccessFlags.READ_WRITE.ordinal()] = 2;
                } catch (NoSuchFieldError e2) {
                }
                try {
                    iArr[FileAccessFlags.WRITE_READ.ordinal()] = 3;
                } catch (NoSuchFieldError e3) {
                }
                $EnumSwitchMapping$0 = iArr;
            }
        }

        public /* synthetic */ Companion(DefaultConstructorMarker defaultConstructorMarker) {
            this();
        }

        private Companion() {
        }

        public final boolean fileExists(Context context, String path) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(path, "path");
            try {
                Uri uri = resolvePath(context, path, FileAccessFlags.READ);
                Cursor cursorQuery = context.getContentResolver().query(uri, new String[]{"_display_name"}, null, null, null);
                if (cursorQuery == null) {
                    return false;
                }
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    boolean zMoveToFirst = cursor2.moveToFirst();
                    CloseableKt.closeFinally(cursor, null);
                    return zMoveToFirst;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(cursor, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                Log.d(SAFData.TAG, "Error checking file existence", e);
                return false;
            }
        }

        public final long fileLastModified(Context context, String path) {
            int index;
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(path, "path");
            try {
                Uri uri = resolvePath(context, path, FileAccessFlags.READ);
                String[] projection = {"last_modified"};
                Cursor cursorQuery = context.getContentResolver().query(uri, projection, null, null, null);
                if (cursorQuery == null) {
                    return 0L;
                }
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    if (!cursor2.moveToFirst() || (index = cursor2.getColumnIndex("last_modified")) == -1) {
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(cursor, null);
                        return 0L;
                    }
                    long j = cursor2.getLong(index) / 1000;
                    CloseableKt.closeFinally(cursor, null);
                    return j;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(cursor, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                Log.d(SAFData.TAG, "Error reading last modified for", e);
                return 0L;
            }
        }

        public final long fileSize(Context context, String path) {
            int index;
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(path, "path");
            try {
                Uri uri = resolvePath(context, path, FileAccessFlags.READ);
                String[] projection = {"_size"};
                Cursor cursorQuery = context.getContentResolver().query(uri, projection, null, null, null);
                if (cursorQuery == null) {
                    return -1L;
                }
                Cursor cursor = cursorQuery;
                try {
                    Cursor cursor2 = cursor;
                    if (!cursor2.moveToFirst() || (index = cursor2.getColumnIndex("_size")) == -1) {
                        Unit unit = Unit.INSTANCE;
                        CloseableKt.closeFinally(cursor, null);
                        return -1L;
                    }
                    long j = cursor2.getLong(index);
                    CloseableKt.closeFinally(cursor, null);
                    return j;
                } catch (Throwable th) {
                    try {
                        throw th;
                    } catch (Throwable th2) {
                        CloseableKt.closeFinally(cursor, th);
                        throw th2;
                    }
                }
            } catch (Exception e) {
                Log.d(SAFData.TAG, "Error reading file size", e);
                return -1L;
            }
        }

        public final boolean delete(Context context, String path) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(path, "path");
            try {
                Uri uri = resolvePath(context, path, FileAccessFlags.READ);
                return DocumentsContract.deleteDocument(context.getContentResolver(), uri);
            } catch (Exception e) {
                Log.d(SAFData.TAG, "Error deleting file", e);
                return false;
            }
        }

        public final boolean rename(Context context, String from, String to) {
            Intrinsics.checkNotNullParameter(context, "context");
            Intrinsics.checkNotNullParameter(from, "from");
            Intrinsics.checkNotNullParameter(to, "to");
            return false;
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final Uri resolvePath(Context context, String path, FileAccessFlags accessFlag) {
            Uri uri = Uri.parse(path);
            Intrinsics.checkExpressionValueIsNotNull(uri, "Uri.parse(this)");
            String fragment = uri.getFragment();
            if (fragment == null) {
                return uri;
            }
            Uri treeUri = uri.buildUpon().fragment(null).build();
            DocumentFile rootDir = DocumentFile.fromTreeUri(context, treeUri);
            if (rootDir == null) {
                throw new IllegalStateException("Unable to resolve tree URI: " + treeUri);
            }
            boolean z = true;
            List parts = StringsKt.split$default((CharSequence) fragment, new char[]{'/'}, false, 0, 6, (Object) null);
            String filename = (String) CollectionsKt.last(parts);
            List<String> folderParts = CollectionsKt.dropLast(parts, 1);
            DocumentFile current = rootDir;
            switch (WhenMappings.$EnumSwitchMapping$0[accessFlag.ordinal()]) {
                case 1:
                case 2:
                case 3:
                    break;
                default:
                    z = false;
                    break;
            }
            boolean isWriteMode = z;
            for (String folder : folderParts) {
                DocumentFile next = current.findFile(folder);
                if (next == null) {
                    if (isWriteMode) {
                        DocumentFile documentFileCreateDirectory = current.createDirectory(folder);
                        if (documentFileCreateDirectory == null) {
                            throw new IllegalStateException("Failed to create directory: " + folder);
                        }
                        next = documentFileCreateDirectory;
                    } else {
                        throw new IllegalStateException("Directory not found: " + folder);
                    }
                }
                current = next;
            }
            DocumentFile file = current.findFile(filename);
            if (file == null) {
                if (isWriteMode) {
                    DocumentFile documentFileCreateFile = current.createFile("*/*", filename);
                    if (documentFileCreateFile == null) {
                        throw new IllegalStateException("Failed to create file: " + filename);
                    }
                    file = documentFileCreateFile;
                } else {
                    throw new IllegalStateException("File does not exist: " + fragment);
                }
            }
            Uri uri2 = file.getUri();
            Intrinsics.checkNotNullExpressionValue(uri2, "getUri(...)");
            return uri2;
        }
    }

    @Override // org.godotengine.godot.io.file.DataAccess.FileChannelDataAccess
    /* JADX INFO: renamed from: getFileChannel$lib_templateDebug, reason: from getter */
    public FileChannel getFileChannel() {
        return this.fileChannel;
    }

    public final ParcelFileDescriptor getParcelFileDescriptor() {
        return this.parcelFileDescriptor;
    }

    /* JADX WARN: Undo finally extract visitor
    java.lang.NullPointerException: Cannot invoke "Object.hashCode()" because "this.second" is null
    	at jadx.core.utils.Pair.hashCode(Pair.java:35)
    	at java.base/java.util.HashMap.hash(HashMap.java:338)
    	at java.base/java.util.HashMap.getNode(HashMap.java:577)
    	at java.base/java.util.HashMap.containsKey(HashMap.java:603)
    	at jadx.core.dex.visitors.finaly.traverser.state.TraverserGlobalCommonState.hasBlocksBeenCached(TraverserGlobalCommonState.java:35)
    	at jadx.core.dex.visitors.finaly.traverser.handlers.MergePathActivePathTraverserHandler.handle(MergePathActivePathTraverserHandler.java:174)
    	at jadx.core.dex.visitors.finaly.traverser.handlers.AbstractActivePathTraverserHandler.process(AbstractActivePathTraverserHandler.java:19)
    	at jadx.core.dex.visitors.finaly.traverser.TraverserController.processHandlerImplementations(TraverserController.java:43)
    	at jadx.core.dex.visitors.finaly.traverser.TraverserController.advance(TraverserController.java:156)
    	at jadx.core.dex.visitors.finaly.traverser.TraverserController.process(TraverserController.java:79)
    	at jadx.core.dex.visitors.finaly.MarkFinallyVisitor.findCommonInsns(MarkFinallyVisitor.java:404)
    	at jadx.core.dex.visitors.finaly.MarkFinallyVisitor.extractFinally(MarkFinallyVisitor.java:284)
    	at jadx.core.dex.visitors.finaly.MarkFinallyVisitor.processTryBlock(MarkFinallyVisitor.java:202)
    	at jadx.core.dex.visitors.finaly.MarkFinallyVisitor.visit(MarkFinallyVisitor.java:135)
     */
    @Override // org.godotengine.godot.io.file.DataAccess.FileChannelDataAccess, org.godotengine.godot.io.file.DataAccess
    public void close() {
        String str;
        String str2;
        StringBuilder sb;
        try {
            try {
                getFileChannel().close();
                try {
                    this.parcelFileDescriptor.close();
                } catch (IOException e) {
                    e = e;
                    str = TAG;
                    str2 = this.path;
                    sb = new StringBuilder();
                    Log.w(str, sb.append("Exception when closing ParcelFileDescriptor for ").append(str2).append(".").toString(), e);
                }
            } catch (IOException e2) {
                Log.w(TAG, "Exception when closing file " + this.path + ".", e2);
                try {
                    this.parcelFileDescriptor.close();
                } catch (IOException e3) {
                    e = e3;
                    str = TAG;
                    str2 = this.path;
                    sb = new StringBuilder();
                    Log.w(str, sb.append("Exception when closing ParcelFileDescriptor for ").append(str2).append(".").toString(), e);
                }
            }
        } catch (Throwable th) {
            try {
                this.parcelFileDescriptor.close();
            } catch (IOException e4) {
                Log.w(TAG, "Exception when closing ParcelFileDescriptor for " + this.path + ".", e4);
            }
            throw th;
        }
    }
}
