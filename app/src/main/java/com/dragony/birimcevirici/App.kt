package com.dragony.birimcevirici

import android.app.Application
import androidx.appcompat.app.AppCompatDelegate
import androidx.core.os.LocaleListCompat
import com.dragony.birimcevirici.data.Settings
import com.dragony.birimcevirici.ui.ThemeManager

class App : Application() {
    override fun onCreate() {
        super.onCreate()
        // Light / dark / pure black / pure white, before any activity is created
        ThemeManager.applyNightMode(this)
        val lang = Settings.language(this)
        if (lang.isNotBlank()) {
            AppCompatDelegate.setApplicationLocales(LocaleListCompat.forLanguageTags(lang))
        }
    }
}
