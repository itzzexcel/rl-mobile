package com.meowarex.rlmobile.ui.screens.patchopts.components

import android.content.ActivityNotFoundException
import android.content.ComponentName
import android.content.Context
import android.content.Intent
import android.os.Build
import android.provider.Settings
import android.widget.Toast
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.padding
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.setValue
import androidx.compose.ui.Modifier
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.unit.dp
import androidx.core.app.NotificationManagerCompat
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.compose.LocalLifecycleOwner
import androidx.lifecycle.repeatOnLifecycle

private const val NOTHING_X_PACKAGE = "com.nothing.smartcenter"
private const val NOTHING_X_LISTENER = "com.nothing.nt_ble.notify.NothingNotificationService"

/**
 * Nothing headphones do not send AVRCP Fast Forward / Rewind when the paddle is held. Nothing X seeks
 * the active media session itself, which it can only find once it has notification access.
 */
@Composable
fun BluetoothSeekPatchControls(modifier: Modifier = Modifier) {
    val context = LocalContext.current
    val lifecycleOwner = LocalLifecycleOwner.current
    var granted by remember { mutableStateOf(hasNotificationAccess(context)) }

    // Recheck on return from the settings screen
    LaunchedEffect(lifecycleOwner) {
        lifecycleOwner.repeatOnLifecycle(Lifecycle.State.RESUMED) {
            granted = hasNotificationAccess(context)
        }
    }

    Column(
        modifier = modifier
            .fillMaxWidth()
            .padding(top = 4.dp),
    ) {
        KaraokeControlRow(
            title = "Nothing X Notification Access",
            subtitle = if (granted) {
                "Allowed · if holding the paddle does nothing, close and reopen Nothing X"
            } else {
                "Nothing headphones need this to seek with the paddle. It lets Nothing X read all your notifications."
            },
            buttonText = if (granted) "Manage" else "Allow",
            danger = false,
            enabled = true,
            onClick = { openNotificationAccess(context) },
        )
    }
}

private fun hasNotificationAccess(context: Context): Boolean =
    NOTHING_X_PACKAGE in NotificationManagerCompat.getEnabledListenerPackages(context)

/** Opens the Nothing X toggle directly where Android supports it, otherwise the list of all apps. */
private fun openNotificationAccess(context: Context) {
    val intents = buildList {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            add(
                Intent(Settings.ACTION_NOTIFICATION_LISTENER_DETAIL_SETTINGS).putExtra(
                    Settings.EXTRA_NOTIFICATION_LISTENER_COMPONENT_NAME,
                    ComponentName(NOTHING_X_PACKAGE, NOTHING_X_LISTENER).flattenToString(),
                ),
            )
        }
        add(Intent(Settings.ACTION_NOTIFICATION_LISTENER_SETTINGS))
    }
    for (intent in intents) {
        try {
            context.startActivity(intent)
            return
        } catch (_: ActivityNotFoundException) {
            // Try the next, more general screen
        }
    }
    Toast.makeText(context, "Notification access settings not found", Toast.LENGTH_SHORT).show()
}
