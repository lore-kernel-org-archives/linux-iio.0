Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.75.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842595;
	b=UKyf56NIL2hHfgnoQxawpWpVP6mVFzE613FOKSc6ovWoLGviPK63SoZxX0Yol/C9g2M9
	 bhmOFikxAiRUa0mCbtQRjyrAUIiTSpE3NlIjjiLLrbl0wmg7Nn2IKe7klEiQYt8OPNf7Q
	 hSBshB+XUn2U6I2TEG3VRyrzCqFSFnhtTH+d07JLO0D5qldhpey0UNmVq62aSoePjdTkZ
	 vkn71w6Ds2999wwzSfbtpfwqqY3LJYkW4Wf2Lbk+ncRlJUQaQonUdxcKHFI9G+2gx0htc
	 xE5ocel1Cv9UVMWVTumgMOemmopNKpIsxryU381a5YKuaQ/3Tt0dYmSCLm6hPdwNoQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842595;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=w1cgGmsKgsFgXjnVklCilLEJy0QZDCQSqgmfpoUBKq8=;
	b=fgLBUh6y8l8IvhsLWHEeb/KjSToOxgbI6TOo1/VwiGWKtn3H46vhUuWeEzHdoC8YFNqf
	 +pb4RHcLVsil1puew0/TC+ZTyxui0ryqcG0I0rElsBXVHouSYUJ4wTya7S4q5SzpS0523
	 kM9R5T6TzHt7h4hrFGXgCvfUCAct53BB98e3hTD0xDlMMagVCRv6yHA90Aqo8l7lYdLcx
	 aoVF9JRM6sFTGRp9WwS/T9oQIbIfNpCAOZWRRxZtvGEZwCY6QCAArKVZ3EHKX9AW1SDEl
	 V3qhp5lpb6c8XNWc+33e1Wt0e/UjFoNQLmVIF6wRaeXu2Yp0b8TV87q3sm3NNhUDjeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.75.36
Received: from 2.mo561.mail-out.ovh.net (2.mo561.mail-out.ovh.net [46.105.75.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DC3606A32D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DC3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.0.231])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n64vllz5xwC
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:26 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 51EFFC1299;
	Wed,  9 Dec 2026 18:56:26 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA:T2
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:26 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S00852982dd5-7893-4d31-af2b-906d6dc74de1,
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
Subject: [PATCH 1/5] HID: hid-sensor-hub: Fix pending buffer race and unaligned access
Date: Wed,  9 Dec 2026 19:56:30 +0100
Message-ID: <20261209185634.144123-2-ardox@axos-project.com>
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
x-ovh-tracer-id: 11842778170747185898
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTE01vCqNFHEgo7w8ObjNY5azPBusxCgw94PyO+b+7HFayGWS0Tp89+Q6YUPuOscDJwZklMHvkF+ynKQcb21lgGOlwJmH+lSnPaTWZ9EkTOQHbKS+a43KULIhXiXm8o1su1HjJbnKHwqEpb/cdXE6CI6PT/wakcb67uu9WF4wEYtDIepknnIVuWarnan26PDptSFlM0ImqrSms5cPNN2FZCfmPrTJNYwthxanxCt3IooVfuwwq2rM6hFmlLCIQFspXoO8nJs84Zjfn3J60xvCW4yLC7v1/31VaMEkLG3YG+b2GBNC8kF2Rm5edKRnNYtHMHJxImQS0NnhZ7Z+GFuYfcOUC48VKggXfDHlUbV8oGdXqwgU6YQY2qynbQREusiLJecHNQnalPGrPIVA17dsKshp1jtER0Pkq1J3SpQ2xz3Vv1rsBepDuLQDjxtcAnsJc5+zI95G/eP+kTQgOxyXDi3/T/WRkZ/O2HFVVdSjwAxD51FNUyPAYys2IZXfQBrGiFCg2A5x229F70wPq7vUTYd6UpkYS/L8rQ7AHNRe1FWJUlP9pETXqhPghl/5VDSxboT9OCz67vP+1fuS+HTs2yVt7yPjZTrh7D5hrLE/fA2jB9963N+h/b74GESLTpvljMvIL9/0OLaf7hKsVh4RIRRwKUEhdj89/LYGpd6eIcUEw
DKIM-Signature: a=rsa-sha256; bh=w1cgGmsKgsFgXjnVklCilLEJy0QZDCQSqgmfpoUBKq8=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842586; v=1;
 b=QV9lqUOrGt3Ft0cdATmkZ6VAfRZ2nTkgxy5hznhhRzzLkJsM+6QSSMLCOcDjEug8HAfAStcn
 awbCd31LK/qq9rgxUhvyEkQGRd7OqOUHP5w6wqvd/4f9cbuS+6AB9nLWY2KlhOvrLdgseXORSkO
 5PUXn2Lu1gXmAHZFH33yYEOr/RNRlVk61LCtnvyKPxVeWPaY5nV7ytVmxN86TNXmUqXGEqDr0FX
 lyglwC9jSCiMI3GTB0Yxztf7xUOF/gjLcy+nhorwC825SpLLTW+4xihmaLcT8I//zO8eIDQPChl
 izK59lkwzLadZIl6VxZyXUFoOUZQofNIZn6WjLGRlk9Tw==

In sensor_hub_input_attr_get_raw_value(), hsdev->pending.raw_data and
hsdev->pending.raw_size are read and freed without holding data->lock,
racing against concurrent input reports in sensor_hub_raw_event().
Additionally, dereferencing raw_data directly as u16/s16/u32 assumes
natural alignment on a kmalloc'd byte stream.

Snapshot and clear the pending buffer pointers under data->lock before
freeing, protect pending.status clearing in
sensor_hub_input_attr_read_values(), and use get_unaligned_le16() /
get_unaligned_le32() to decode multi-byte values safely.

Signed-off-by: LeVraiArdox <ardox@axos-project.com>
---
 drivers/hid/hid-sensor-hub.c | 55 +++++++++++++++++++++++-------------
 1 file changed, 35 insertions(+), 20 deletions(-)

diff --git a/drivers/hid/hid-sensor-hub.c b/drivers/hid/hid-sensor-hub.c
index 6470a290e..1905c1dda 100644
--- a/drivers/hid/hid-sensor-hub.c
+++ b/drivers/hid/hid-sensor-hub.c
@@ -12,6 +12,7 @@
 #include <linux/list.h>
 #include <linux/hid-sensor-ids.h>
 #include <linux/hid-sensor-hub.h>
+#include <linux/unaligned.h>
 #include "hid-ids.h"
 
 #define HID_SENSOR_HUB_ENUM_QUIRK	0x01
@@ -335,7 +336,9 @@ int sensor_hub_input_attr_read_values(struct hid_sensor_hub_device *hsdev,
 		else if (cycles < 0)
 			ret = cycles;
 
+		spin_lock_irqsave(&data->lock, flags);
 		hsdev->pending.status = false;
+		spin_unlock_irqrestore(&data->lock, flags);
 	}
 	mutex_unlock(hsdev->mutex_ptr);
 
@@ -375,29 +378,41 @@ int sensor_hub_input_attr_get_raw_value(struct hid_sensor_hub_device *hsdev,
 	hid_hw_request(hsdev->hdev, report, HID_REQ_GET_REPORT);
 	mutex_unlock(&data->mutex);
 	if (flag == SENSOR_HUB_SYNC) {
+		u8 *raw_buf;
+		int raw_sz;
+
 		wait_for_completion_interruptible_timeout(
 						&hsdev->pending.ready, HZ*5);
-		switch (hsdev->pending.raw_size) {
-		case 1:
-			if (is_signed)
-				ret_val = *(s8 *)hsdev->pending.raw_data;
-			else
-				ret_val = *(u8 *)hsdev->pending.raw_data;
-			break;
-		case 2:
-			if (is_signed)
-				ret_val = *(s16 *)hsdev->pending.raw_data;
-			else
-				ret_val = *(u16 *)hsdev->pending.raw_data;
-			break;
-		case 4:
-			ret_val = *(u32 *)hsdev->pending.raw_data;
-			break;
-		default:
-			ret_val = 0;
-		}
-		kfree(hsdev->pending.raw_data);
+		spin_lock_irqsave(&data->lock, flags);
+		raw_buf = hsdev->pending.raw_data;
+		raw_sz = hsdev->pending.raw_size;
+		hsdev->pending.raw_data = NULL;
+		hsdev->pending.raw_size = 0;
 		hsdev->pending.status = false;
+		spin_unlock_irqrestore(&data->lock, flags);
+
+		if (raw_buf) {
+			switch (raw_sz) {
+			case 1:
+				if (is_signed)
+					ret_val = *(s8 *)raw_buf;
+				else
+					ret_val = *(u8 *)raw_buf;
+				break;
+			case 2:
+				if (is_signed)
+					ret_val = (s16)get_unaligned_le16(raw_buf);
+				else
+					ret_val = get_unaligned_le16(raw_buf);
+				break;
+			case 4:
+				ret_val = get_unaligned_le32(raw_buf);
+				break;
+			default:
+				ret_val = 0;
+			}
+			kfree(raw_buf);
+		}
 	}
 	mutex_unlock(hsdev->mutex_ptr);
 
-- 
2.56.1

