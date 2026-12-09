Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.108.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842596;
	b=HWVWlIFXhL1lcHww9iOzrUsHE5l8Kbml9MLxjZa8wESoS7NEnM46+ljJA0A0GPLBDnJB
	 L/KbJzEdMKJmo28q+2+7e+3GDwB84c94Qc2u18BytrC7NiusfN+6Sz+SykDTXecddzdXQ
	 eEUdmbT5s8jwt+f45DCY0y2Zc89iuIyCJZsZAK6oge8feN2yaj/vcnDH/EtlzLj03SCcJ
	 9BBR+J5skVmmIU7J5cTo9CzReEdeRxV/rxkDZuJ+bghDGSRLzMLRl5mc40P8f0tVVp4jY
	 SQo9Z7Bdt5DXNF+PzAgC+RVEWKSe7O2cD0V5LGuWvkVK7OI5lYEuGVI1HjCXKTySucw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842596;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=d7STMtj+330YP7DpWmTRzDKVfDKzvqFeOp6NAZGW32I=;
	b=fn+tMrOyPLzulHbylEVnX5UYF9gvGVI8940MF/pQ/x00NVGBgPwr0mMhXt1tXBMhS9nV
	 lOTTV4DPN8n7cvybxMfWx78rIODNLwv9UieGGRDJBRsl/UVwATItBsI/BylHB+i11mW5b
	 24QwH1yV0F1nRLoxg33kHLhF5PZEYAxi5lKw3rM7S2BIPT9uZYvkZi47twPfa/JtsGl7S
	 /+LuHRFcNHD7snW4knZzu65HD++zcJcL0eCafgW5JfT2EcWBZ/4bqS4c4v2QqgLcM8D9s
	 7jIGUrQiVxvZ63tV4e18HWiYVmwnGwxJgv+biUZmMwN/0aYSEePwml39NQwjXq8bPVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.108.172
Received: from 9.mo550.mail-out.ovh.net (9.mo550.mail-out.ovh.net [178.32.108.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0893606A698
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0893606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.231.204])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n81gblz5yL0
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:28 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id D71B0C12CD;
	Wed,  9 Dec 2026 18:56:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA:T5
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S0086fa01d0f-f36d-4a91-b01e-4116b3a7a221,
                    6BD4AAD100884CACF8FCF518D06D915DCB440ED9) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: LeVraiArdox <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	LeVraiArdox <ardox@axos-project.com>
Subject: [PATCH 4/5] iio: light: hid-sensor-prox: Validate logical bounds and handle signedness
Date: Wed,  9 Dec 2026 19:56:33 +0100
Message-ID: <20261209185634.144123-5-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209185634.144123-1-ardox@axos-project.com>
References: <20261209185634.144123-1-ardox@axos-project.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
x-ovh-tracer-id: 11843341120541223658
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEpj/BQ+xfVL2pyYF/JAd+FSaV8CnlXmIZ4Udr6iz2M6kDgrN45Ods4tfzccdIvaWtdFbO+Rzt9KVTjr+5bdiUFBSzU9yH1i6JBZSRQaZpQ9xeXD7EiSsR+fn6Pldz4LPnq/K7CvBhLo7cES1Db0u8L7otFEY7RidSRo24ixxa7FyO0lVaLRJ0ZXOLrxURVoKLmdNFN2/2QbxfzK0OF895HzPpYKy/3M88xHvKE+hLw84Fnvn8S1kX/POKS2UW0t8vfbFWCc3v7HFgucVDHaKj9njdvDTA1soLJImztLxVJA9aq99Z1ZnfAV29/e8hASNObUbIZRtIzLyZoEVLkgFQLUlvoadcAckxy0UuQwB6Hu49Q5OtdO6RKlHiQrmws+db9tJeQpO8Z2Jg5bij8wDrokrQ/BKF/G8A089FGYAQqWdTJ/PTbJQXfJL92n/fKK36pCjti7d0xO8eI3qZi7xIVsGuEzs7KUWSuc99rrE20so1o/Aq5BNL1dej5LM2rtz3WUUQLy3uXqv1Y4OzTq6B+HomztiNd/E+5uhehHURZ/iDIFNW4SPUkehagOOgsond9W9u9Scu9AH/zWE68n/8Ml6Q/7JQqSjx1mCXN3t1Whw8WB89SEJa0xAXLv3hbXx48JPEoS0ALxJK8bG50+hy0OjbBO4iCHJhtoQ14CIevig
DKIM-Signature: a=rsa-sha256; bh=d7STMtj+330YP7DpWmTRzDKVfDKzvqFeOp6NAZGW32I=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842588; v=1;
 b=AsLfQxMKdx4gDUp6FPnFJMFCpZm6zQqcuKCAXpIza3qGfAPjO1J8/qdCWkACw2niexy59Vu3
 nMqv8Iwe52RQQnsZUUayiD/lTJLQkCvM4SqNOogG0VRRL62Ssx3UGN7y0S8LuSKm75jXlvsYUw2
 wfegvbuJ318AcwGXW0bgzmXdLQBMPtCRzKlD22PC1Fy/ZdjkiIiTShSl4ugy93s4SG4Jj+O4HsK
 DWdejvIXpolYfWkBmWn1nNeA3USVRuU+bHrdplywESZqT7FdV80aVN7x4jJJHXhFlR2+mXkhmYk
 VlK1svAHbVXupQOCngk/3BzDMCAHi2CiztqKUFgZRmXhA==

Proximity and human presence sensors can report out-of-range NullState
sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
is uninitialized, and may declare either signed or unsigned logical
ranges.

Validate raw readings against [logical_minimum..logical_maximum] in both
prox_read_raw() and prox_capture_sample() (clamping out-of-range values
to 0), respect attribute signedness and alignment using
get_unaligned_le*(), set the IIO scan_type format accordingly, and add
HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses.

Signed-off-by: LeVraiArdox <ardox@axos-project.com>
---
 drivers/iio/light/hid-sensor-prox.c | 63 +++++++++++++++++++++--------
 1 file changed, 47 insertions(+), 16 deletions(-)

diff --git a/drivers/iio/light/hid-sensor-prox.c b/drivers/iio/light/hid-sensor-prox.c
index 63fd3eff1..5b7af46f5 100644
--- a/drivers/iio/light/hid-sensor-prox.c
+++ b/drivers/iio/light/hid-sensor-prox.c
@@ -9,6 +9,7 @@
 #include <linux/module.h>
 #include <linux/slab.h>
 #include <linux/hid-sensor-hub.h>
+#include <linux/unaligned.h>
 #include <linux/iio/iio.h>
 #include <linux/iio/buffer.h>
 #include "../common/hid-sensors/hid-sensor-trigger.h"
@@ -44,6 +45,7 @@ struct prox_state {
 static const u32 prox_sensitivity_addresses[] = {
 	HID_USAGE_SENSOR_HUMAN_PRESENCE,
 	HID_USAGE_SENSOR_DATA_PRESENCE,
+	HID_USAGE_SENSOR_HUMAN_PROXIMITY,
 };
 
 #define PROX_CHANNEL(_is_proximity, _channel) \
@@ -67,6 +69,17 @@ static const struct iio_chan_spec prox_channels[] = {
 	PROX_CHANNEL(false, 0),
 };
 
+static bool prox_value_in_range(const struct hid_sensor_hub_attribute_info *attr,
+				s32 raw_val)
+{
+	if (attr->logical_minimum < 0)
+		return raw_val >= attr->logical_minimum &&
+		       raw_val <= attr->logical_maximum;
+
+	return (u32)raw_val >= (u32)attr->logical_minimum &&
+	       (u32)raw_val <= (u32)attr->logical_maximum;
+}
+
 /* Channel read_raw handler */
 static int prox_read_raw(struct iio_dev *indio_dev,
 			 struct iio_chan_spec const *chan,
@@ -77,6 +90,7 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 	int report_id;
 	u32 address;
 	int ret_type;
+	s32 raw_val;
 	s32 min;
 
 	*val = 0;
@@ -91,14 +105,17 @@ static int prox_read_raw(struct iio_dev *indio_dev,
 		hsdev = prox_state->common_attributes.hsdev;
 		min = prox_state->prox_attr[chan->scan_index].logical_minimum;
 		hid_sensor_power_state(&prox_state->common_attributes, true);
-		*val = sensor_hub_input_attr_get_raw_value(hsdev,
-							   hsdev->usage,
-							   address,
-							   report_id,
-							   SENSOR_HUB_SYNC,
-							   min < 0);
-		if (prox_state->channel2usage[chan->scan_index] ==
-		    HID_USAGE_SENSOR_HUMAN_ATTENTION)
+		raw_val = sensor_hub_input_attr_get_raw_value(hsdev,
+							      hsdev->usage,
+							      address,
+							      report_id,
+							      SENSOR_HUB_SYNC,
+							      min < 0);
+		if (!prox_value_in_range(&prox_state->prox_attr[chan->scan_index],
+					 raw_val))
+			raw_val = 0;
+		*val = raw_val;
+		if (address == HID_USAGE_SENSOR_HUMAN_ATTENTION)
 			*val *= 100;
 		hid_sensor_power_state(&prox_state->common_attributes, false);
 		ret_type = IIO_VAL_INT;
@@ -184,7 +201,9 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 {
 	struct iio_dev *indio_dev = platform_get_drvdata(priv);
 	struct prox_state *prox_state = iio_priv(indio_dev);
+	const struct hid_sensor_hub_attribute_info *attr;
 	int multiplier = 1;
+	s32 raw_val;
 	int chan;
 
 	for (chan = 0; chan < prox_state->num_channels; chan++)
@@ -196,19 +215,29 @@ static int prox_capture_sample(struct hid_sensor_hub_device *hsdev,
 	if (usage_id == HID_USAGE_SENSOR_HUMAN_ATTENTION)
 		multiplier = 100;
 
+	attr = &prox_state->prox_attr[chan];
 	switch (raw_len) {
 	case 1:
-		prox_state->human_presence[chan] = *(u8 *)raw_data * multiplier;
-		return 0;
+		raw_val = attr->logical_minimum < 0 ?
+			  *(s8 *)raw_data : *(u8 *)raw_data;
+		break;
 	case 2:
-		prox_state->human_presence[chan] = *(u16 *)raw_data * multiplier;
-		return 0;
+		raw_val = attr->logical_minimum < 0 ?
+			  (s16)get_unaligned_le16(raw_data) :
+			  (u16)get_unaligned_le16(raw_data);
+		break;
 	case 4:
-		prox_state->human_presence[chan] = *(u32 *)raw_data * multiplier;
-		return 0;
+		raw_val = (s32)get_unaligned_le32(raw_data);
+		break;
+	default:
+		return -EINVAL;
 	}
 
-	return -EINVAL;
+	if (!prox_value_in_range(attr, raw_val))
+		raw_val = 0;
+
+	prox_state->human_presence[chan] = raw_val * multiplier;
+	return 0;
 }
 
 /* Parse report which is specific to an usage id*/
@@ -236,7 +265,9 @@ static int prox_parse_report(struct platform_device *pdev,
 		channels[index] = prox_channels[i];
 		channels[index].scan_index = index;
 		channels[index].scan_type = (struct iio_scan_type) {
-			.format = 's',
+			.format = st->prox_attr[index].logical_minimum < 0 ?
+				  IIO_SCAN_FORMAT_SIGNED_INT :
+				  IIO_SCAN_FORMAT_UNSIGNED_INT,
 			.realbits = BYTES_TO_BITS(st->prox_attr[index].size),
 			.storagebits = BITS_PER_TYPE(u32),
 		};
-- 
2.56.1

