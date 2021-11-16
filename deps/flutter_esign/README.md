# flutter_esign

## ios
使用开放平台中获取的licenseKey替换EsignFaceSDK.plist中的licenseKey
下载license文件替换EsignFaceSDKRes.bundle中的license文件

## android
```xml
<activity android:name="com.esign.esignsdk.h5.H5Activity"
android:theme="@style/Theme.AppCompat.Light.NoActionBar"
android:launchMode="singleTask">
    <intent-filter>
        <action android:name="android.intent.action.VIEW" />
        <category android:name="android.intent.category.DEFAULT" />
        <category android:name="android.intent.category.BROWSABLE" />
        <data 
              android:host="facesdk" 
              android:scheme="esign" 
         />
    </intent-filter>
</activity>
```