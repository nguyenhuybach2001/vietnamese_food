package com.example.vietnamese_food

import android.appwidget.AppWidgetManager
import android.appwidget.AppWidgetProvider
import android.content.Context
import android.content.SharedPreferences
import android.widget.RemoteViews

class VietnameseFoodWidgetProvider : AppWidgetProvider() {

    override fun onUpdate(
        context: Context,
        appWidgetManager: AppWidgetManager,
        appWidgetIds: IntArray
    ) {
        for (appWidgetId in appWidgetIds) {
            updateWidget(context, appWidgetManager, appWidgetId)
        }
    }

    companion object {
        private fun updateWidget(
            context: Context,
            appWidgetManager: AppWidgetManager,
            appWidgetId: Int
        ) {
            // Đọc data từ SharedPreferences (do home_widget lưu)
            val prefs: SharedPreferences = context.getSharedPreferences(
                "HomeWidgetPreferences", Context.MODE_PRIVATE
            )

            val solarDate = prefs.getString("solar_date", "--/--/----") ?: "--/--/----"
            val lunarDate = prefs.getString("lunar_date", "--/--") ?: "--/--"
            val temperature = prefs.getString("temperature", "--°C") ?: "--°C"
            val locationName = prefs.getString("location_name", "Việt Nam") ?: "Việt Nam"

            // Cập nhật RemoteViews
            val views = RemoteViews(context.packageName, R.layout.widget_layout)
            views.setTextViewText(R.id.tv_solar_date, solarDate)
            views.setTextViewText(R.id.tv_lunar_date, lunarDate)
            views.setTextViewText(R.id.tv_temperature, temperature)
            views.setTextViewText(R.id.tv_location, locationName)

            appWidgetManager.updateAppWidget(appWidgetId, views)
        }
    }
}
