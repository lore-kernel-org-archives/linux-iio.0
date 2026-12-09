Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.127.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842596;
	b=vTYq6zeJsSdASQYCQ3NmPbQCb+pVhtfXzstBtgKlBt42MJAmjHPklmENxkI6TOgaR9Ue
	 DeHc7k5IdbtjP3nuvsMkMqqVNWQTc01nRqOtdP8NZ4h5DDdAaDzNASLFDXPtd1VkbQ2H/
	 squVyAcf6MT4gDz4tpSjUC2Gf41ORQaZ7Dpl1kFhfWvQqS+trTFmBq/fC4FFeBCy9AQxb
	 jXBudKSHHxmK0RixkIk5F7GdFoEvPxcs+fNuyeRXq7N+x7n2uoQ586DSpT5+movNuE6nv
	 pk/N3S/m3HK1bZhCs1LzQxy0GN6mSdUbUe4uKoEMWMkFlv+nE46ypaSUYM/cYwhvtZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842596;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=U0vzlFKoXz4a3TiOF8b33riBSg0Yt56b4WJv1n/qlqs=;
	b=eqoEtc4HA1tMuWnhiQAx2MsOJcvx3uOpqnfRgJEg7t4yF7ul45XGz+SyM00Mk9xm/0yW
	 ZbNOEhMX2oI7PR6bO9wThpe8QGEBaqUfJrgWezBP5XAp43owLqtK8SxVHteA1GBitGENq
	 vxsV67sgqZin4z+Jj3yAUma6ttErBfcwGKtPKzIvPEejSuxWnWjjs0hwbX5jAZ/ZoTrsM
	 S3exU9WI+kSGSykK5AVnC2GYvzyN4J2mLjPh8HTwLQtrTk3YKrHAoWF9l8YfgGXtGo4OL
	 hrC/jx24KYVNWlzY2dCsapH+6vjHwKFH5SiBllvqR6nNczL1ZOH1Cua8cB/ByWFim9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.127.22
Received: from 1.mo550.mail-out.ovh.net (1.mo550.mail-out.ovh.net [178.32.127.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7A31606A33A
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A7A31606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.109.231.204])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n75CvSz5y1x
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:27 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 56549C1299;
	Wed,  9 Dec 2026 18:56:27 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA:T4
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:27 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S00812d7ac3b-7370-4575-ae91-32d9df0cbdd3,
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
Subject: [PATCH 3/5] HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor
Date: Wed,  9 Dec 2026 19:56:32 +0100
Message-ID: <20261209185634.144123-4-ardox@axos-project.com>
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
x-ovh-tracer-id: 11843059645670484714
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEpj/BQ+xfVL2pyYF/JAd+FSaV8CnlXmIZ4Udr6iz2M6kDgrN45Ods4tfzccdIvaWtdFbO+Rzt9KVTjr+5bdiUFBSzU9yH1i6JBZSRQaZpQ9xeXD7EiSsR+fn6Pldz4LPnq/K7CvBhLo7cES1Db0u8L7otFEY7RidSRo24ixxa7FyO0lVaLRJ0ZXOLrxURVoKLmdNFN2/2QbxfzK0OF895HzPpYKy/3M88xHvKE+hLw84Fnvn8S1kX/POKS2UW0t8vfbFWCc3v7HFgucVDHaKj9njdvDTA1soLJImztLxVJA9aq99Z1ZnfAV29/e8hASNObUbIZRtIzLyZoEVLkgFQLSN+V+FnYMFh0clJ1uqYJOhwdEQjeftRqRIP/gX6bMNFXZecdOWTsPt/yX9Y79Y+YbmVkORncH1GSSL1VPTmLa9eV+kGW8lFTniJE7qCC8Htu4TWGstVyn5P8egamD2IUrt07w+mbKCV8JGrMmw45t4RFtK0JOvqvfBvKRqNVLT//wgduZ95J+/M0QbiqIszvX2iRm6MiGP0sshbPBhTKLnuUbbjENGKDjh4P3Et9dyj1AGIjXQzluj8XWJn5UU34+r1vYa9BD1p3vO1HZFOaeOyuIuZ8Q47LTNdaDS5Wczo5aWPaheHA8dTdDMIeQ2TyeU6c2ASRFaVEjpnkqQitFQ
DKIM-Signature: a=rsa-sha256; bh=U0vzlFKoXz4a3TiOF8b33riBSg0Yt56b4WJv1n/qlqs=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842587; v=1;
 b=q1uTwmHF/ErABhOiKEemFwx/FGfL845gTQDUaRS6HD9JWni9D3Jd5nnESTDx8iM7ABjihzwX
 mNFEwi8+RXPNuIrpNexhA7t8RkXUqdqGIsqlWedtz1O2ECXFlRN8C6+JrU2RveLpzTXbTsU6Dzd
 9cs2jJlFBuLb9uHURz6hrCoMXTmeLelWAIbkVzd1oIA8bJmz3x1PvM6KrW8y1V8ARm3ftvDGY/c
 SriTO+qtGUv4BVM2bfN4ONe1Zt0uZmiTZos2nzYwYutyI7NIBct9jwt8YJRRWYqetV3+DK0Xsjy
 +xHX+sc5P6ucyxaieU1tsxh4X4vlV1+5qZGtHujNyEKUQ==

The Human Presence Detection (HPD) sensor integrated into the Shinetech
ASUS FHD webcam (3277:0059, found on ASUS Zenbook S 16 UM5606GA) reports
1-based enum indices (1..N) in its firmware reports, while its 971-byte
HID report descriptor declares 0-based logical bounds (0..N-1) across
seven enum collections.

Verify the exact descriptor byte patterns at those offsets and shift
their logical minimum and maximum from 0..N-1 to 1..N so HID core and
hid-sensor-hub do not reject valid sensor reports as out of range.

Signed-off-by: LeVraiArdox <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 45 ++++++++++++++++++++++++++++++++++++
 1 file changed, 45 insertions(+)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 3945f2331..1c6cd3798 100644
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
@@ -903,6 +910,44 @@ EXPORT_SYMBOL_GPL(sensor_hub_device_close);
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

