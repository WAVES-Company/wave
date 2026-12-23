package com.wavescompany.wave

import android.graphics.Color
import android.graphics.ImageDecoder
import android.graphics.drawable.AnimatedImageDrawable
import android.os.Build
import android.os.Bundle
import android.view.ViewGroup
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.ImageView
import io.flutter.embedding.android.FlutterFragmentActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.embedding.engine.renderer.FlutterUiDisplayListener
import io.flutter.plugin.common.MethodChannel

// local_auth biometrics require FragmentActivity.
class MainActivity : FlutterFragmentActivity() {
    private val channelName = "wave/secure_flag"
    private var splashOverlay: FrameLayout? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        showWaveSplashOverlay()
    }

    private fun showWaveSplashOverlay() {
        val root = findViewById<ViewGroup>(android.R.id.content) ?: return
        root.clipChildren = false
        root.clipToPadding = false

        val night = (resources.configuration.uiMode and
            android.content.res.Configuration.UI_MODE_NIGHT_MASK) ==
            android.content.res.Configuration.UI_MODE_NIGHT_YES
        val bg = if (night) Color.BLACK else Color.WHITE

        val overlay = FrameLayout(this).apply {
            setBackgroundColor(bg)
            layoutParams = FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT,
            )
            clipChildren = false
            clipToPadding = false
            isClickable = true
        }

        val pad = (56 * resources.displayMetrics.density).toInt()
        val image = ImageView(this).apply {
            layoutParams = FrameLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT,
                ViewGroup.LayoutParams.MATCH_PARENT,
            ).apply { setMargins(pad, pad, pad, pad) }
            scaleType = ImageView.ScaleType.FIT_CENTER
            adjustViewBounds = true
            scaleX = 0.72f
            scaleY = 0.72f
        }

        try {
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.P) {
                val source = ImageDecoder.createSource(resources, R.raw.wave_orb)
                val drawable = ImageDecoder.decodeDrawable(source)
                image.setImageDrawable(drawable)
                if (drawable is AnimatedImageDrawable) {
                    drawable.repeatCount = -1
                    drawable.start()
                }
            }
        } catch (e: Exception) {
        }

        overlay.addView(image)
        root.addView(overlay)
        splashOverlay = overlay
    }

    private fun hideWaveSplashOverlay() {
        val overlay = splashOverlay ?: return
        splashOverlay = null
        (overlay.parent as? ViewGroup)?.removeView(overlay)
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        flutterEngine.renderer.addIsDisplayingFlutterUiListener(
            object : FlutterUiDisplayListener {
                override fun onFlutterUiDisplayed() {
                    hideWaveSplashOverlay()
                }

                override fun onFlutterUiNoLongerDisplayed() {}
            },
        )

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, channelName)
            .setMethodCallHandler { call, result ->
                if (call.method == "setSecure") {
                    val secure = call.arguments as Boolean
                    if (secure) {
                        window.setFlags(
                            WindowManager.LayoutParams.FLAG_SECURE,
                            WindowManager.LayoutParams.FLAG_SECURE,
                        )
                    } else {
                        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
                    }
                    result.success(null)
                } else {
                    result.notImplemented()
                }
            }
    }
}
