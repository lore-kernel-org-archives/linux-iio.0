Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=188.165.57.91
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928574;
	b=zn4lRLX2VM0hT26rzguN+WfVuagnlYz2rmrLIRxKkFzp950AWAMwCfog5lHI4ygtfvzU
	 YSZu6IGEkVKfx4HLK1zC2bV/wIPWLNOgMsezXcLGoUPedBgD8gxTEzmsVN+daeANrvY/k
	 qa3xf/syh8eLlUcSVBVj4b8H2TE7vO3VYas1x+Pfb6F1JTGwmCb93zp0bNbhuR1UxTEA7
	 aimiynihTlIbtobGDJphMI8l4lAj4UVt03No4WHm6IDtG7aMPug3zenDuQB62RysU7e8T
	 kEetry8Qx7qFPKEYbpwPUgxC4cf21oXtsObJFxHJEBAwhbE9HL0nRv9GZG4dqTpRxOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928574;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=LfvyVPfop1P1T4N87DtZt8h/Q/QNjATByM3dNrxJvDE=;
	b=J7j4IsANdesOFTq6KnC7DEpU3vs8AgcSZwUROvPriuqIQH9x6yIPOORabsXC83lqsQqs
	 YLZZdBclikJeK2JO95kKbOWkQn2lN/NY+uHS1hDqztGD3alYbc+0wbLXbtdemc3TlAHcE
	 G+bFFerbwxsnspR6Skc0Nkc+iRUIbZjXZRAXeWEbUhb1enr8rLriSruKPHoBEGYFmtInk
	 KDae5SzQ4hQ1492vPYXrjxeYvOOwq4zMqseul9hQ59rFeUkqnkO5k80xmjH3V/fdPIO2q
	 JuXr0Llhi+H/TJj8vXAFWaK/NquAjOeX15OKu75jCP+R4f/yr+tX43+d24j3BzWbxgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=188.165.57.91
Received: from 1.mo583.mail-out.ovh.net (1.mo583.mail-out.ovh.net [188.165.57.91])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66287606A682
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 18:49:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66287606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.0.129])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZg3tr0z69XJ
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 18:49:31 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 0614DC237A;
	Thu, 10 Dec 2026 18:49:30 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q:T4
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:30 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004b34f2c1f-5d62-4de4-bf9b-a932f715f8a0,
                    6D0831E5C9A758DA2E89FBCDFB80E6B5C633EC0C) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v2 3/4] iio: light: hid-sensor-prox: Validate logical bounds and handle signedness
Date: Thu, 10 Dec 2026 19:49:09 +0100
Message-ID: <20261210184910.14167-4-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210184910.14167-1-ardox@axos-project.com>
References: <20261210184910.14167-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 17598659971672107754
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGSmClWVEqQOWO9iJYF5NT18K1ki9lzoCC/7dG6aPp+EdKvmFRCayRb/ypCqNmpM+VIuNXEJ/kZ23P5Odh0oe0+eo7VGfnpcyAFz4EydA+7lI5zUzws93aLzQg/NkS9EtOVAedvUyqA7oatp3CUWmO4YKwQ7g5SChel/TggJi+SyZBrx6+V8RbGyyO7NjnTsjKnAKvmDEvvyyQDC1mauQMrGNgM3E3eHJaRlODY1oTLH9H63pVMKDbE5LK+ECBm0OiJI/PkM0gmtu7RdqzP0Zvdj0PDoOuwR9vHk63OSIvq1V3HlB85XwHConLgBLeYjxovOQ55adTtsWkqZGn5RJdTUJxHlfQA1PvZ1zXJcDRVMOktlmxcgdC/s0VQgB9RXR+ZWqjWqMIuuyz7r5/GA5mXrn6VIAZ+gwQahwHfHEugi0Y9Q3QtOGh7g8IirXb/P55hBGQDBHhmVFo/mOQBD7ERzDjIcZwHjRSFv8T21kUrtDNYeB8XhMtOvdXq4qJpHbxqcecu1dX1HZVx0/iGXEbGsx5v6S/5y5cf28Xtg3CEuc4LkWFa2WYm2hbpCPwrQRIwaE2T21lAjj5VUuMmOsLne3n/WeEi+PYs8xM6X1IlNzR6SPrT6ROjP9fXcy/VsZuNBvSqUUMGSh/DWu2k2U3hPOXCHZRXWMydWc1pN5Vt6g
DKIM-Signature: a=rsa-sha256; bh=LfvyVPfop1P1T4N87DtZt8h/Q/QNjATByM3dNrxJvDE=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928571; v=1;
 b=pANgXXij9/s/63NjkV/X074ddL3MV7uUcaK+M10HiFcHl87VCTkdiPHKSIAirJNliXxSmqEG
 3K8/hwsncZ5ppFH8i9H1zObCQOomo9oJTa57WIa1mQsxl1t1tQk85ALO+aoto+GNZ9aA3txkKtB
 FuuaRTLr+0n+39NLLWSiVmaYGHeaAtAbiWqtaFWyAeCzorUel0UNq5iSgykXMMlCZhzSjWEVxUu
 SxiKTBf2nNTbd6R7vspdIGSP5gZnzwZrAoAcn4b2OiE1FzmeMWHwvwg4LCIoXZ0jBUfATFBXbzK
 Bsyi4YnckcUIfcc4ONgiArtXsW9WcUVdUwXm9J2dkxueg==

Proximity and human presence sensors can report out-of-range NullState
sentinels (such as 0xFF/0xFFFF) when no target is detected or the sensor
is uninitialized, and may declare either signed or unsigned logical
ranges.

Validate raw readings against [logical_minimum..logical_maximum] in both
prox_read_raw() and prox_capture_sample(), reporting 0 to IIO read_raw
and buffered samples when an out-of-range NullState sentinel is
encountered. Respect attribute signedness and alignment using
get_unaligned_le*(), set the IIO scan_type format accordingly, and add
HID_USAGE_SENSOR_HUMAN_PROXIMITY to prox_sensitivity_addresses.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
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

