#include <android-base/properties.h>
#define _REALLY_INCLUDE_SYS__SYSTEM_PROPERTIES_H_
#include <sys/_system_properties.h>

using android::base::GetProperty;

static void property_override(const char* prop, const char* value, bool add = true) {
    prop_info* pi = (prop_info*)__system_property_find(prop);
    if (pi != nullptr) {
        __system_property_update(pi, value, strlen(value));
    } else if (add) {
        __system_property_add(prop, strlen(prop), value, strlen(value));
    }
}

void vendor_load_properties() {
    std::string hwname = GetProperty("ro.boot.hwname", "ruan");
    std::string sku = GetProperty("ro.boot.product.hardware.sku", "");

    if (hwname == "dizi") {
        property_override("ro.product.odm.device", "dizi");
        property_override("ro.product.odm.name", "dizi_global");
        property_override("ro.infinity.device", "dizi");
        if (sku == "n83glce" || sku == "n83p") {
            property_override("ro.product.odm.model", "24074RPD2G");
            property_override("ro.product.odm.marketname", "POCO Pad");
        } else {
            property_override("ro.product.odm.model", "2405CRPFDG");
            property_override("ro.product.odm.marketname", "Redmi Pad Pro");
        }
        property_override("ro.radio.noril", "yes");
    } else {
        property_override("ro.product.odm.device", "ruan");
        property_override("ro.product.odm.name", "ruan_global");
        property_override("ro.infinity.device", "ruan");
        if (sku == "n83p" || sku == "n83glp") {
            property_override("ro.product.odm.model", "24074RPD2G");
            property_override("ro.product.odm.marketname", "POCO Pad 5G");
        } else {
            property_override("ro.product.odm.model", "24074RPD2G");
            property_override("ro.product.odm.marketname", "Redmi Pad Pro 5G");
        }
    }
}
