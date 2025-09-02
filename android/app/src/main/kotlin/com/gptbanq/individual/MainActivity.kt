package com.gptbanq.individual

import android.app.Activity
import android.content.Intent
import io.flutter.embedding.android.FlutterFragmentActivity
//import id.laskarmedia.openvpn_flutter.OpenVPNFlutterPlugin

class MainActivity : FlutterFragmentActivity() {


//    @Suppress("DEPRECATION") // required by the plugin's current API
//    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
//        // Pass the permission result through to the plugin
//        OpenVPNFlutterPlugin.connectWhileGranted(
//            requestCode == 24 && resultCode == Activity.RESULT_OK
//        )
//        super.onActivityResult(requestCode, resultCode, data)
//    }

    // If you need FLAG_SECURE, you can re-enable onCreate:
    // override fun onCreate(savedInstanceState: Bundle?) {
    //     super.onCreate(savedInstanceState)
    //     window.setFlags(LayoutParams.FLAG_SECURE, LayoutParams.FLAG_SECURE)
    // }
}
