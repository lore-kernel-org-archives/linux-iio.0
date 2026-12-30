Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.158.110
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798637920;
	b=lcnjtLJSH+3cVQzXQt/pgTT3CqvU1s5m41TWnlRMRfVsnHnD0IAxaE7ANSl6a5Mgkgek
	 5ZZ1P/5X+ATggnxk0tBj4e/z/1XmGCxnBNyfG/cbX3zyGeD5gOUzA2FHFosvMq/yoLyrA
	 i6LJYAMfxs83zr4fXak+6IsOumq8PC04+G++hxk8NBtLUPmu8kniuNeAPCpPnq4okJxtg
	 KjDlaezAmELRdHTAHykDPzHvDlT4NWDLybBoknWCiisrLDOhS4ALP19cQ+fs5H4P/VENs
	 zVULbfn+8dK0KgZPq6wpewIy7WFoLVDHUCE6Ciuxsn11bJCA7hdeBhvVG3I1GngXU/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798637920;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=Tr2mD2EvmPe5Q54utpnZoeh4PkKnYILCUJ53qfYAcgc=;
	b=YoqJgX9r19nU4CGmXj0zKUhIUWOYffWOTnyxsOU//Xf1vzMzyFB8Fx8vcQ7L4QQLuSUi
	 RHi1K7EpMbzy5Sx19EBwz7bmDf0CXYCSJZ8VMkSHLjk+9TfK7pPUnZfAMDH/jsASRDP+V
	 kNmjfmg7M6luyDnpVhfm64Vu2FImYniw8YkvhALmjoUWnqiPg86DsFGUvhzYl6amJjS2N
	 ccAT6GgrKue+DTFwkXr4GCLdlt/mFNe8Ex7TmgC3yKPLt9Oyfzb6jd6rmMdy0gWtf0jmj
	 Kc0lTkXgPylXLRb7Z8DTmBl8iOe6AdGlZRhUdrJYNtaF4fY4JQcCvPFNKorbpGGV8FQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=87.98.158.110
Received: from 7.mo550.mail-out.ovh.net (7.mo550.mail-out.ovh.net [87.98.158.110])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85182606A68E
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:38:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85182606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director11.ghost.mail-out.ovh.net (unknown [10.110.43.142])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jzrkb5K5bz5x03
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 13:38:31 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-c7prl (unknown [10.110.168.82])
	by director11.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 59386C290C;
	Wed, 30 Dec 2026 13:38:31 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-5ff4cb4fd7-c7prl with ESMTPSA
	id rOGrCFYJNWswEgMAryvmLw:T3
	(envelope-from <ardox@axos-project.com>); Wed, 30 Dec 2026 13:38:31 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S003875c24b9-cad8-4139-98ca-437d43f07b34,
                    E03DE417A2298C30D69F14E6336AC09E6FAAE612) smtp.auth=ardox@axos-project.com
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
Subject: [PATCH v3 2/4] HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor
Date: Wed, 30 Dec 2026 14:38:38 +0100
Message-ID: <20261230133840.35156-3-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230133840.35156-1-ardox@axos-project.com>
References: <20261230133840.35156-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 673006673306905322
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGswId2RauQOdqz9HNgpTmqTLRVtUaRzxCehlBhxX65VITMcA0f97l8tXCqZ4KAph4ymY8/ZPV6Te1V3qLiemNfKYV9XFOnKDsIDj13Sy/KweLycFSDtBePljET8k8zi4w4KFEHg+0CNJHaRRt9yi8UZbIchtl8BcV1JjzHNhAqyVJhUrDwjIBzdILfL5lDqhFdN5GTd8OseA92o23cgPprV4NDe0rSCNoR4aW+VLPsUpZ6pIqgpvjKucy9piLqu6Usjn4CDFrYA/mX6GCIihwmKlwy3zuaFmgM+X32V3BWuMd7pO7z8+puxrLfcEBixDWpWgcP4CNSEyJ4WxKgTiufEostGhB6x0GXeYr4IM2KQfOjeFikTrHLxCr9TuovWBlqikXDrvXi7DbMQrZpVdgzq1N8vaffySaGNuVygPHzM+FxUc4S5Hi6ojfebIzmtdoY10vq4gVUI1gNqR7bsypHtLx3A91DWKKZnMc6qIDQukyt9YQ82ljg0pO6JZPN3B3QFNxcv+LUopspGqMkwSpLRkotmQqTq8yz23rmtYM6PLYzjc0FPwHtk7FHbJR2mUzylCA11jf5ExG8769tki2H0pPh5DjdE7W6hdoLsl7Y3+VOMIJB3ydJqrQ5AX0Qc51GwTAU8ZXyYX7TB1eKAlt+AHDeF/ldA7WKUDvOH2+fUQ
DKIM-Signature: a=rsa-sha256; bh=Tr2mD2EvmPe5Q54utpnZoeh4PkKnYILCUJ53qfYAcgc=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798637911; v=1;
 b=m1yn6XFEKuP+0nsZf4uRp0UbpWG7ZtDK36/lbdO4ABLfRG+zLDssDOEUEgn4tFzrMSWVErJv
 vEkTbwbBuTLQe8bHKBxkMxf2BA5facQJCs+zRO6U3msp96RpLEiW81jt8H+Ku8dZxqBDQNp8Lik
 ohntjpVTI4RVBBauHdAAbI4u0QRpBMqdd7GYrz/+nDAa1G7rzboL2dQhyszV2Ro1u09MWckfD7J
 iWs5s+LEgotiZjYKI12jW8zicauxw7+lkWS0TEdVuOT6K2nnT80BPHNV85aDoGjpa7Jy93UuqIU
 6NL9uvGEKEjYNQObwQHeBhTlqwSTNZIWvJnaBAvRao8OA==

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
index 28d5faa3e..971685f46 100644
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
@@ -889,6 +896,44 @@ EXPORT_SYMBOL_GPL(sensor_hub_device_close);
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

