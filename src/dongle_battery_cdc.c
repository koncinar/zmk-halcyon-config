/*
 * SPDX-License-Identifier: MIT
 */

#include <stdio.h>
#include <zephyr/device.h>
#include <zephyr/devicetree.h>
#include <zephyr/drivers/uart.h>
#include <zephyr/init.h>
#include <zephyr/kernel.h>

#include <zmk/split/central.h>

#if DT_NODE_EXISTS(DT_NODELABEL(battery_cdc_acm)) && \
    IS_ENABLED(CONFIG_ZMK_SPLIT_BLE_CENTRAL_BATTERY_LEVEL_FETCHING)

static const struct device *const battery_uart = DEVICE_DT_GET(DT_NODELABEL(battery_cdc_acm));

static void format_level(uint8_t source, char *buf, size_t len) {
    uint8_t level = 0;
    if (zmk_split_central_get_peripheral_battery_level(source, &level) == 0 && level <= 100) {
        snprintf(buf, len, "%u", level);
    } else {
        snprintf(buf, len, "--");
    }
}

static void battery_reply_work_handler(struct k_work *work) {
    ARG_UNUSED(work);

    if (!device_is_ready(battery_uart)) {
        return;
    }

    char p0[8];
    char p1[8];
    char out[32];

    format_level(0, p0, sizeof(p0));
    format_level(1, p1, sizeof(p1));

    int n = snprintf(out, sizeof(out), "P0:%s P1:%s\n", p0, p1);
    for (int i = 0; i < n; i++) {
        uart_poll_out(battery_uart, (unsigned char)out[i]);
    }
}

K_WORK_DEFINE(battery_reply_work, battery_reply_work_handler);

static void battery_uart_isr(const struct device *dev, void *user_data) {
    ARG_UNUSED(user_data);

    if (!uart_irq_update(dev)) {
        return;
    }

    if (uart_irq_rx_ready(dev)) {
        uint8_t buf[16];
        bool got_data = false;
        while (uart_fifo_read(dev, buf, sizeof(buf)) > 0) {
            got_data = true;
        }
        if (got_data) {
            k_work_submit(&battery_reply_work);
        }
    }
}

static int dongle_battery_cdc_init(void) {
    if (!device_is_ready(battery_uart)) {
        return -ENODEV;
    }

    uart_irq_callback_set(battery_uart, battery_uart_isr);
    uart_irq_rx_enable(battery_uart);
    return 0;
}

SYS_INIT(dongle_battery_cdc_init, APPLICATION, CONFIG_APPLICATION_INIT_PRIORITY);

#endif
