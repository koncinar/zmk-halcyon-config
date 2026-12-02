zephyr_include_directories(${APPLICATION_SOURCE_DIR}/include)

if(CONFIG_ZMK_DISPLAY AND CONFIG_USB_DEVICE_STACK)
  target_sources(app PRIVATE src/usb_display_power.c)
endif()

if(CONFIG_ZMK_DISPLAY AND CONFIG_ZMK_DISPLAY_STATUS_SCREEN_CUSTOM)
  target_sources(app PRIVATE src/custom_status_screen.c src/straw_hat_img.c)
endif()

if(CONFIG_ZMK_SPLIT_BLE_CENTRAL_BATTERY_LEVEL_FETCHING AND CONFIG_USB_CDC_ACM)
  target_sources(app PRIVATE src/dongle_battery_cdc.c)
endif()
