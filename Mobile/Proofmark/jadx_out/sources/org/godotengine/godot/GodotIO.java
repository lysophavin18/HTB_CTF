package org.godotengine.godot;

import android.app.Activity;
import android.content.Context;
import android.content.Intent;
import android.graphics.Rect;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.Settings;
import android.text.TextUtils;
import android.util.Log;
import android.view.Display;
import android.view.DisplayCutout;
import android.view.View;
import androidx.core.content.FileProvider;
import androidx.core.graphics.Insets;
import androidx.core.view.WindowInsetsCompat;
import java.io.File;
import java.util.List;
import java.util.Locale;
import org.godotengine.godot.error.Error;
import org.godotengine.godot.input.GodotEditText;

/* JADX INFO: loaded from: classes7.dex */
public class GodotIO {
    public static final int SYSTEM_DIR_DCIM = 1;
    public static final int SYSTEM_DIR_DESKTOP = 0;
    public static final int SYSTEM_DIR_DOCUMENTS = 2;
    public static final int SYSTEM_DIR_DOWNLOADS = 3;
    public static final int SYSTEM_DIR_MOVIES = 4;
    public static final int SYSTEM_DIR_MUSIC = 5;
    public static final int SYSTEM_DIR_PICTURES = 6;
    public static final int SYSTEM_DIR_RINGTONES = 7;
    private static final String TAG = GodotIO.class.getSimpleName();
    GodotEditText edit;
    private final Godot godot;
    private final String uniqueId;
    final int SCREEN_LANDSCAPE = 0;
    final int SCREEN_PORTRAIT = 1;
    final int SCREEN_REVERSE_LANDSCAPE = 2;
    final int SCREEN_REVERSE_PORTRAIT = 3;
    final int SCREEN_SENSOR_LANDSCAPE = 4;
    final int SCREEN_SENSOR_PORTRAIT = 5;
    final int SCREEN_SENSOR = 6;

    GodotIO(Godot godot) {
        this.godot = godot;
        String androidId = Settings.Secure.getString(godot.getContext().getContentResolver(), "android_id");
        this.uniqueId = androidId == null ? "" : androidId;
    }

    private Context getContext() {
        Context context = this.godot.getActivity();
        if (context == null) {
            return this.godot.getContext();
        }
        return context;
    }

    public int openURI(String uriString) {
        Uri dataUri;
        try {
            Context context = getContext();
            String dataType = "";
            boolean grantReadUriPermission = false;
            if (uriString.startsWith("/") || uriString.startsWith("file://")) {
                String filePath = uriString;
                grantReadUriPermission = true;
                if (filePath.startsWith("file://")) {
                    filePath = filePath.replace("file://", "");
                }
                File targetFile = new File(filePath);
                Uri dataUri2 = FileProvider.getUriForFile(context, context.getPackageName() + ".fileprovider", targetFile);
                dataType = context.getContentResolver().getType(dataUri2);
                dataUri = dataUri2;
            } else {
                dataUri = Uri.parse(uriString);
            }
            Intent intent = new Intent();
            intent.setAction("android.intent.action.VIEW").addFlags(268435456);
            if (TextUtils.isEmpty(dataType)) {
                intent.setData(dataUri);
            } else {
                intent.setDataAndType(dataUri, dataType);
            }
            if (grantReadUriPermission) {
                intent.addFlags(1);
            }
            context.startActivity(intent);
            return Error.OK.toNativeValue();
        } catch (Exception e) {
            Log.e(TAG, "Unable to open uri " + uriString, e);
            return Error.FAILED.toNativeValue();
        }
    }

    public String getCacheDir() {
        return getContext().getCacheDir().getAbsolutePath();
    }

    public String getTempDir() {
        File tempDir = new File(getCacheDir() + "/tmp");
        if (!tempDir.exists() && !tempDir.mkdirs()) {
            Log.e(TAG, "Unable to create temp dir");
        }
        return tempDir.getAbsolutePath();
    }

    public String getDataDir() {
        return getContext().getFilesDir().getAbsolutePath();
    }

    public String getLocale() {
        return Locale.getDefault().toString();
    }

    public String getModel() {
        return Build.MODEL;
    }

    public int getScreenDPI() {
        return getContext().getResources().getDisplayMetrics().densityDpi;
    }

    public float getScaledDensity() {
        int densityDpi = getContext().getResources().getDisplayMetrics().densityDpi;
        if (densityDpi >= 640) {
            return 4.0f;
        }
        if (densityDpi >= 480) {
            return 3.0f;
        }
        if (densityDpi >= 320) {
            return 2.0f;
        }
        if (densityDpi >= 240) {
            return 1.5f;
        }
        if (densityDpi >= 160) {
            return 1.0f;
        }
        return 0.75f;
    }

    public double getScreenRefreshRate(double fallback) {
        Activity activity = this.godot.getActivity();
        Display display = null;
        if (activity != null) {
            display = activity.getWindowManager().getDefaultDisplay();
        } else if (Build.VERSION.SDK_INT >= 30) {
            display = this.godot.getContext().getDisplay();
        }
        if (display != null) {
            return display.getRefreshRate();
        }
        return fallback;
    }

    public int[] getDisplaySafeArea() {
        int insetTypes;
        new Rect();
        int[] result = new int[4];
        View topView = null;
        if (this.godot.getActivity() != null) {
            topView = this.godot.getActivity().getWindow().getDecorView();
        } else if (this.godot.getRenderView() != null) {
            topView = this.godot.getRenderView().getView();
        }
        if (topView != null) {
            if (this.godot.isInImmersiveMode()) {
                insetTypes = WindowInsetsCompat.Type.displayCutout();
            } else {
                int insetTypes2 = WindowInsetsCompat.Type.systemBars();
                insetTypes = insetTypes2 | WindowInsetsCompat.Type.displayCutout();
            }
            if (topView.getRootWindowInsets() != null) {
                WindowInsetsCompat insetsCompat = WindowInsetsCompat.toWindowInsetsCompat(topView.getRootWindowInsets(), topView);
                Insets insets = insetsCompat.getInsets(insetTypes);
                if (this.godot.isInEdgeToEdgeMode() || this.godot.isInImmersiveMode()) {
                    result[0] = insets.left;
                    result[1] = insets.top;
                } else {
                    result[0] = 0;
                    result[1] = 0;
                }
                result[2] = (topView.getWidth() - insets.right) - insets.left;
                result[3] = (topView.getHeight() - insets.bottom) - insets.top;
            }
        }
        return result;
    }

    public int[] getDisplayCutouts() {
        if (Build.VERSION.SDK_INT < 28) {
            return new int[0];
        }
        View topView = null;
        if (this.godot.getActivity() != null) {
            topView = this.godot.getActivity().getWindow().getDecorView();
        } else if (this.godot.getRenderView() != null) {
            topView = this.godot.getRenderView().getView();
        }
        if (topView == null) {
            return new int[0];
        }
        DisplayCutout cutout = topView.getRootWindowInsets().getDisplayCutout();
        if (cutout == null) {
            return new int[0];
        }
        List<Rect> rects = cutout.getBoundingRects();
        int cutouts = rects.size();
        int[] result = new int[cutouts * 4];
        int index = 0;
        for (Rect rect : rects) {
            int index2 = index + 1;
            result[index] = rect.left;
            int index3 = index2 + 1;
            result[index2] = rect.top;
            int index4 = index3 + 1;
            result[index3] = rect.width();
            index = index4 + 1;
            result[index4] = rect.height();
        }
        return result;
    }

    public boolean hasHardwareKeyboard() {
        if (this.edit != null) {
            return this.edit.hasHardwareKeyboard();
        }
        return false;
    }

    public void showKeyboard(String p_existing_text, int p_type, int p_max_input_length, int p_cursor_start, int p_cursor_end) {
        if (this.edit != null) {
            this.edit.showKeyboard(p_existing_text, GodotEditText.VirtualKeyboardType.values()[p_type], p_max_input_length, p_cursor_start, p_cursor_end);
        }
    }

    public void hideKeyboard() {
        if (this.edit != null) {
            this.edit.hideKeyboard();
        }
    }

    public void setScreenOrientation(int p_orientation) {
        Activity activity = this.godot.getActivity();
        if (activity == null) {
        }
        switch (p_orientation) {
            case 0:
                activity.setRequestedOrientation(0);
                break;
            case 1:
                activity.setRequestedOrientation(1);
                break;
            case 2:
                activity.setRequestedOrientation(8);
                break;
            case 3:
                activity.setRequestedOrientation(9);
                break;
            case 4:
                activity.setRequestedOrientation(11);
                break;
            case 5:
                activity.setRequestedOrientation(12);
                break;
            case 6:
                activity.setRequestedOrientation(13);
                break;
        }
    }

    public int getScreenOrientation() {
        Activity activity = this.godot.getActivity();
        if (activity == null) {
            return -1;
        }
        int orientation = activity.getRequestedOrientation();
        switch (orientation) {
            case 0:
                return 0;
            case 1:
                return 1;
            case 2:
            case 3:
            case 5:
            default:
                return -1;
            case 4:
            case 10:
            case 13:
                return 6;
            case 6:
            case 11:
                return 4;
            case 7:
            case 12:
                return 5;
            case 8:
                return 2;
            case 9:
                return 3;
        }
    }

    public int getDisplayRotation() {
        Activity activity = this.godot.getActivity();
        Display display = null;
        if (activity != null) {
            display = activity.getWindowManager().getDefaultDisplay();
        } else if (Build.VERSION.SDK_INT >= 30) {
            display = this.godot.getContext().getDisplay();
        }
        if (display != null) {
            int rotation = display.getRotation();
            if (rotation == 1) {
                return 90;
            }
            if (rotation == 2) {
                return 180;
            }
            if (rotation == 3) {
                return 270;
            }
            return 0;
        }
        return 0;
    }

    public void setEdit(GodotEditText _edit) {
        this.edit = _edit;
    }

    public String getSystemDir(int idx, boolean shared_storage) {
        String what;
        switch (idx) {
            case 1:
                what = Environment.DIRECTORY_DCIM;
                break;
            case 2:
                what = Environment.DIRECTORY_DOCUMENTS;
                break;
            case 3:
                what = Environment.DIRECTORY_DOWNLOADS;
                break;
            case 4:
                what = Environment.DIRECTORY_MOVIES;
                break;
            case 5:
                what = Environment.DIRECTORY_MUSIC;
                break;
            case 6:
                what = Environment.DIRECTORY_PICTURES;
                break;
            case 7:
                what = Environment.DIRECTORY_RINGTONES;
                break;
            default:
                what = null;
                break;
        }
        if (shared_storage) {
            if (Build.VERSION.SDK_INT >= 29) {
                Log.w(TAG, "Shared storage access is limited on Android 10 and higher.");
            }
            if (TextUtils.isEmpty(what)) {
                return Environment.getExternalStorageDirectory().getAbsolutePath();
            }
            return Environment.getExternalStoragePublicDirectory(what).getAbsolutePath();
        }
        return getContext().getExternalFilesDir(what).getAbsolutePath();
    }

    public String getUniqueID() {
        return this.uniqueId;
    }
}
