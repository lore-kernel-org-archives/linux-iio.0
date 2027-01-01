Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.33.111.247
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798813177;
	b=NfY6Lr76T7jtNmgNE6dbxDKnb99ZPt/k4Ej4JMN6OsjE/hH3WTcXM0b6gfqWciGNmGAo
	 7X2MG2bgMUuMaaRWggOOx9bAINccGAwQeFHptNS1cYZcy7mCv/tLDnMKDQyhJ8pRAlr/b
	 eXC+fkVii1A25WjqnZMnBPy93kD+udaHZgUExXL4e63uALAWmjHLKv4kgXOHrOTye6vBX
	 xmHT+xRwIyBfKCms+zF++Bqc70/UuzD804OgDDEgUYzxJomuJS8r/uAWJW2B1ymLhcaOk
	 699Jc8JvVUssqbzQmA0SspvTcngSLt3TiHlBlyMKhIgHYuRU/H0VO2CplECBt1tCyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813177;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=zkixnh2fS87YijAWgQbJpYN9GFpxDc9pCaBpZDX1O5c=;
	b=czvm2KnmDPtVlIfknf65mF5vqrxw27/GHJ4eCfMGSxlXqzPW6YcKJMz40qupu8E6H6ha
	 gHHPtd5VSJcCaG+matLnJCAloQZTb4s/0s3zJbNU1MoaYJ39gkN/yD90iOnZafBe4xgcW
	 Pq5Q0tkodpD5b7yocm9UwyuZshGTP1OVSMi/7qTGruiUxpuW2jvYltEtLU74PC/EZOLXX
	 d5WPLxSJzhAfDx1WfIOfc5kPuzJg9DkpHkwVMctD4nuVm/6pjrfoPLAwpnxc06JRaqtk4
	 DFRj5Y88bTVNo2HOf/ViSvv+vzSre+eVwbLL4CiBfcAynf5r+Qm2XfW8+ezDCqwgCtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.33.111.247
Received: from 4.mo583.mail-out.ovh.net (4.mo583.mail-out.ovh.net [178.33.111.247])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60916606A688
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:19:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60916606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.110.0.134])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4k15Xw2nBNz5wtS
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:19:28 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-94qxv (unknown [10.110.58.234])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 3B158C22FB;
	Fri,  1 Jan 2027 14:19:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.96])
	by ghost-submission-5ff4cb4fd7-94qxv with ESMTPSA
	id 05kaO+61N2uhWwYA2SdpGw:T4
	(envelope-from <ardox@axos-project.com>); Fri, 01 Jan 2027 14:19:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-96R0013b3a71e8-ba24-40d1-b971-fad1a9724602,
                    C0AE4B5A74269D7861B7958D6CE7F1C8C7669332) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:78.123.62.154
From: Adrian Arjoca <ardox@axos-project.com>
To: Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>
Cc: linux-input@vger.kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Adrian Arjoca <ardox@axos-project.com>
Subject: [PATCH v4 3/5] HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor
Date: Fri,  1 Jan 2027 15:19:37 +0100
Message-ID: <20270101141939.61434-4-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20270101141939.61434-1-ardox@axos-project.com>
References: <20270101141939.61434-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 13109978516492708586
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGlg5tQQtGrs/N5YVU0wAZoS7LybuhxEoNSTIBCgoBhGaLosiW8+Zrs1fJY7GMEnUlxM5H7QJ2ifx3Kkdtx8PI1m2qa+QNjTaZbLaQtif4PJwTcFnEyGj8hkPm6qR5J+ZkwqHCTEqcWjJEgrAeoVFZFdEXfjr+yV+f3DiwTo9co37pJwinbWw43D9tMpKpg5zQHU8rAyBJkvcgHWgjIVHGMU0prV7hk3aWuMFp0hfgwJ9yv4C4w0mo61aOHS0q6E340w/9SsPRs0UmyC3TFeh14y+RYvHR2uK+XrrPo65j7c6d3jGZrTLnETLGVQwiu4y91Bxo9u805QfZW8SH+5HEALk1ya+7/iry6lqGl03inuKNag77ihMQrFSSZA4rdsirSnjygglWIbcBZi4WjXgZfOt55mbeEQ+rFO4BlzAgdK8t6PoCUj6ezmA+xDUadAoX59c/UCAfZpCM/2EJSPjXtxQeZ3TThyVhnc5s57JefPfoGGqiLQ96hrljHup2RVvIFPKw1ZhUZczbLefPIiv+M90Fv6RRw+KjTO0EX/LVlEJj4tR+VxVphbOZ9H7226JiQhT2SICN5s9gVhbgDVDFnLDQZ6a9KAxAEHhaDcojSGaEEvVDEUEgOD7me87kFwwI/eIy0kojCXfMcI2eieJ9wRfJ/XwZ+5c37xLNaB7YmcA
DKIM-Signature: a=rsa-sha256; bh=zkixnh2fS87YijAWgQbJpYN9GFpxDc9pCaBpZDX1O5c=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798813168; v=1;
 b=KDjOy/8SatUvyPYDoCNHgKw04AlQAjBlJ9dwGW0mFTGzkwP4hYieXf2kT9padeBdIb3kYKCS
 mkZiW6CUFSmUO9cbNAXetkq4FHB1ProvTzjhMkiUT5gX7P6DWfc3wZqhGd+XKlOpOhQWHOyTwUD
 iuJXMPpeuGUW738mvIGzhyIVtOb+BUaMKweCJQ6d8ouz6BrTcnW5wfx5cgZFVeS6NZik5N8n/WY
 tmwFHzKQu0Mcczg5BC4us+E7Cmlcbm3sIAHcg2ndXecq8xodD2XSm5kNLHiCdfyMKh63IaD3knT
 nQ0D7++SKe20y4Iazrm4WBDTLy8A+rxFfY97H2PTHouYQ==

The Human Presence Detection (HPD) sensor integrated into the Shinetech
ASUS FHD webcam (3277:0059, found on ASUS Zenbook S 16 UM5606GA) reports
1-based enum indices (1..N) in its firmware reports, while its 971-byte
HID report descriptor declares 0-based logical bounds (0..N-1) across
seven enum collections.

Verify the exact descriptor byte patterns at those offsets and shift
their logical minimum and maximum from 0..N-1 to 1..N so HID core and
hid-sensor-hub do not reject valid sensor reports as out of range.

Signed-off-by: Adrian Arjoca <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 45 ++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 4b440fdac..3f83017a9 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -17,6 +17,13 @@
 
 #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
 
+#ifndef USB_VENDOR_ID_SHINETECH
+#define USB_VENDOR_ID_SHINETECH			0x3277
+#endif
+#ifndef USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM
+#define USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM	0x0059
+#endif
+
 /**
  * struct sensor_hub_data - Hold a instance data for a HID hub device
  * @mutex:		Mutex to serialize synchronous request.
@@ -863,6 +870,44 @@ EXPORT_SYMBOL_GPL(sensor_hub_device_close);
 static const __u8 *sensor_hub_report_fixup(struct hid_device *hdev, __u8 *rdesc,
 		unsigned int *rsize)
 {
+	/*
+	 * Shinetech ASUS FHD webcam (3277:0059) HPD sensor uses 1-based enum
+	 * indices (1..N) in firmware, but declares 0-based logical bounds
+	 * (15 00 25 0X = 0..N-1) at 7 enum collections in its 971-byte report
+	 * descriptor. Shift all 7 ranges to 1..N after verifying the bytes.
+	 */
+	if (hdev->vendor == USB_VENDOR_ID_SHINETECH &&
+	    hdev->product == USB_DEVICE_ID_SHINETECH_ASUS_FHD_CAM &&
+	    *rsize == 971) {
+		static const unsigned int enum_offsets[] = {
+			19, 44, 72, 106, 140, 450, 487
+		};
+		bool all_match = true;
+		size_t idx;
+
+		for (idx = 0; idx < ARRAY_SIZE(enum_offsets); idx++) {
+			unsigned int off = enum_offsets[idx];
+
+			if (rdesc[off] != 0x15 || rdesc[off + 1] != 0x00 ||
+			    rdesc[off + 2] != 0x25 || rdesc[off + 3] < 0x02 ||
+			    rdesc[off + 3] >= 0x7f) {
+				all_match = false;
+				break;
+			}
+		}
+
+		if (all_match) {
+			for (idx = 0; idx < ARRAY_SIZE(enum_offsets); idx++) {
+				unsigned int off = enum_offsets[idx];
+
+				rdesc[off + 1] = 0x01;
+				rdesc[off + 3] += 1;
+			}
+			hid_info(hdev,
+				 "Fixed Shinetech HPD report descriptor 1-based enum bounds\n");
+		}
+	}
+
 	/*
 	 * Checks if the report descriptor of Thinkpad Helix 2 has a logical
 	 * minimum for magnetic flux axis greater than the maximum.
-- 
2.56.1

