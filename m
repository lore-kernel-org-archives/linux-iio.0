Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.32.124.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928579;
	b=jhAsbwSlqXt6na83kQFy2VgBmX5DB2vRTxevWve5bBsd7UdIr2dG1SoLYujoZHZTKkgC
	 jjgn4Y0dr7cQ6bRzG3G6/9RReASUuSY7sTNHXI+YHWQSomQ42cgzApEBjp6T9+rXEkUua
	 zVuS+1A2n+YkcB/baUuctBazmexAINKCyt50bXlihCFk258EvpIeA9QCA0DhXW6BHMO45
	 R1hgkH24hJuwOtQCKoHhscR5/O/rdxgauTIbU4Q2Az3mYhuFiNgqnmJ9Ejv9tq+30STpJ
	 J+kKA+FhYUJs8ffs4k1BOk3e4h5MkI4uIhqjZuclSng7DDsULVQonkGb1uHn1fAJ55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928579;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=Tr2mD2EvmPe5Q54utpnZoeh4PkKnYILCUJ53qfYAcgc=;
	b=GWPCb1atuuJFyT73Q9GYG1pMZ28QmnNswuPgFfYOpFyLdImOxGHYPQE11VK6JXE45EFk
	 pGxur/JwfEOVF2DQNe6oTLp2O0sH1eb/Mg1F6OqJpkEnm8334huUOWlBQDfWsVyCHB9fV
	 ghItz1iCke0fK1dGf1ImjDZLG0MWi4Yh2wTK3vwSG4XmroOCvL7KIhqMae2V4AHLNfLK9
	 lo/KijlJAVvF4YQVbKfY/oMTBfsbeWUBBpWnEnjsM1vdEw6ayYx4IR2klMhS4hsTwpjVi
	 zWDQYK/p2Eo7o4Gkcc4wjUrfgA62BKCFMMIKjjHWP6n1SRvFyNDTeICjed949y8LTtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=178.32.124.100
Received: from 7.mo583.mail-out.ovh.net (7.mo583.mail-out.ovh.net [178.32.124.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4309606A6A4
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 18:49:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4309606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.109.231.204])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZf5smkz5wlH
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 18:49:30 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 50D73C2443;
	Thu, 10 Dec 2026 18:49:30 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q:T3
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:30 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004e7d8ff03-ca32-4d51-9852-498566d09ab7,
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
Subject: [PATCH v2 2/4] HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD sensor
Date: Thu, 10 Dec 2026 19:49:08 +0100
Message-ID: <20261210184910.14167-3-ardox@axos-project.com>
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
x-ovh-tracer-id: 17598378496563866346
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTGSmClWVEqQOWO9iJYF5NT18K1ki9lzoCC/7dG6aPp+EdKvmFRCayRb/ypCqNmpM+VIuNXEJ/kZ23P5Odh0oe0+eo7VGfnpcyAFz4EydA+7lI5zUzws93aLzQg/NkS9EtOVAedvUyqA7oatp3CUWmO4YKwQ7g5SChel/TggJi+SyZBrx6+V8RbGyyO7NjnTsjKnAKvmDEvvyyQDC1mauQMrGNgM3E3eHJaRlODY1oTLH9H63pVMKDbE5LK+ECBm0OiJI/PkM0gmtu7RdqzP0Zvdj0PDoOuwR9vHk63OSIvq1V3HlB85XwHConLgBLeYjxovOQ55adTtsWkqZGn5RJdTfGDPFAqSR0ELYdtoSG1JAPUE3JYsNs1Ls5PRmPWNumiSap1GCYaOrK7dwTx7jmHBJyruASaSO7xqh5TvAodlL/TC14pN9AJLrzxAKSIvuiNaq64JnkLUFy1V3wnPlQ5OXVGtC32ayte89Mwtbpw9V1H1j2Bdk0weC8AQNbzGI62l087Fezh/2mnBzRX+h+NyyTmbcu8tMAsuJSoHHGrq1Q43OBBJH4QQXGTGnL9BZLRDpMe9uMjM7g7psSipkLqcxTin5UjW6OORzPBVwzMI6CESPFjLjkhcgzwj5roGxyd4Fc0JpSgRH3eSzXBf5NsRWHPBje+HVuaALx3zn2tSoQ
DKIM-Signature: a=rsa-sha256; bh=Tr2mD2EvmPe5Q54utpnZoeh4PkKnYILCUJ53qfYAcgc=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928570; v=1;
 b=0KIny9b9qS2NbFlJ8pB9O08gY9kdUBw+a2o+1kKv/e2NDGMrj6fZiFrrFFSn5sXTDD0EL+yR
 kHdgbw6soIpXRwZT602qrBOMiLHgkHJWkmID/2exXrjslAMmPcgcdda+Mlepm0nf8UK7OHL5m6k
 HLwLyp0nsu2A7cYYsJPHAGIoEKIzQZ8bt0Hqa42jmk2O3zRh/vDbNPNdFEGtriyD3ZTtrXzeG71
 oyGUuNIg/XWjtRdMaW3k+8//7MiTxWRpE5AEPks9UBSnNVguyG1LIBau8yZ9xZkBy4nTtQpLQdQ
 meU6k2l6w5AW8RF5PlIJIVZkFHd4hECasTg9l7dUxkerQ==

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

