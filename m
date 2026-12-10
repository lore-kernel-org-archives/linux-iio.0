Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.174.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796928577;
	b=WAPwjHQ9Pg0hPJiwgDoxcX0O0rTN5+T375czwpcqdTZ1o2PYMcblxDgrhIv7fsovSW9B
	 n0LlngEmWcFt0Z9CmXltz99Imq2lNq9EojftTP+Raa0bTUPjn+qfmTfGZts8henSU+r6n
	 LGx1+PBdPkH8Bk57qhbM0An/eC/otbcedH3Cz3HqF/2aG7LIlbQ/CmoUMlyEvSHIvQ5NV
	 nvBSLSUUGb2VvW2lRTIrR5IfGOPTZ5HoW065xkqn+cpdzfwduBgDCl8rnGAjStO7k+Rjj
	 uSetXwACOjcN29ukwDFafDBVCDaA02c8bI0rTehWaq1eC9oUUBUqiS7vpHwO2IwO7Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796928577;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=Ta6mJXcARdfHApaF8AMyXmlZd4w/9/yB1XZTgEvrvSo=;
	b=BT+ktowDD7ae0oABvNFlXpdxZZL/gwkMpch00VmLdUlQQ0ryRfzLDo3W+5+Ib5oGV3/f
	 fQKgy64C0ySNC6CK7XAyh3kc1Zver6uLHvnuzTXfFqkElFUD35EkXcMWgmMDsVk5X/ak5
	 svl3qk8jKZ2s/0SY+tJ53BQxlMjrjlzw9d9jP/ZgU4+1zETFucKZV723bCns41TNrYi7X
	 O6sCEMpdZccMDy3j/ylBjHy03/Iu0af5wRPhmvLpgkghGSv4uYZIImquzRhgL26ANhH7l
	 OMnnfV1cDzUzBB49AXh+LByglISGtULBAuBqfkbk4KyFNkyhhpc16o7yygQJ/D1cZ7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=87.98.174.144
Received: from 16.mo583.mail-out.ovh.net (16.mo583.mail-out.ovh.net [87.98.174.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EBAF606A685
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 18:49:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EBAF606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director4.ghost.mail-out.ovh.net (unknown [10.109.231.204])
	by mo583.mail-out.ovh.net (Postfix) with ESMTP id 4jlhZd2Q7Wz69W7
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 18:49:29 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-6sgp6 (unknown [10.111.174.226])
	by director4.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 8BE6FC237A;
	Thu, 10 Dec 2026 18:49:28 +0000 (UTC)
Received: from axos-project.com ([37.59.142.110])
	by ghost-submission-7ccd8bbbb6-6sgp6 with ESMTPSA
	id jY4vFjj0Gmv4QS8A3IVX6Q
	(envelope-from <ardox@axos-project.com>); Thu, 10 Dec 2026 18:49:28 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-110S004e0121900-06d9-47ed-a6bd-e5eaf1c5bdea,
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
Subject: [PATCH v2 0/4] HID/IIO: Support Shinetech ASUS HPD sensor and harden hid-sensor-prox
Date: Thu, 10 Dec 2026 19:49:06 +0100
Message-ID: <20261210184910.14167-1-ardox@axos-project.com>
X-Mailer: git-send-email 2.56.1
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
x-ovh-tracer-id: 17598097020010687210
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFD+JRPZI9yPqfRHmLJAotpYMMvyElEK+cOnNK3mwXb0lMfS/n/h+9QXTmu7i4ApvpK3ydKIrb6aCnM6QSNLPPUUkXk2s3rCTtTIEKuAk1gNiS+FgGtyGjVJiIi+ugeB6K/vintPfsTs2He0rtFAxOkmxbJukf5F0DfoJXyf14yIP1bfIE42w9Am3br6TU4PX2Ea+Ypn+JAk18Tg+n0LpUFgklMFOIfCXiJTwly8lVbgz9eE1NZBNVeLAOZh69rvTBgKgR54OTzeDJQKhtd3Hsu6Xv9Yl+Gxn5tLaoXXpQzIjEksnYZ7p2shhKeRHhR9uYD5BdRm8jBVX5WX6MFmcKvoS626ltDJS0ho4JpWaDESOsQ665UO/QPlD/Gr8AZN7LcFRMXOnEnS/M22XcrSrwoxZmUhhDmNBdLVkb5KuYivdzR58wxPwjpdzdl8vBWJz0cGlmykoRXHnBDcqxHat4Q1cI+yuV+62mq6MwGpYhxrthtWlEGwt//b0Gg98wCfsfrQrhqx4SO2TAXIEDtRdechQUMwSwxODoZh33tq/MfUBUOTjvRqMbrweLabd24ELyd2JVEEiDuqahXn1uRNSTzskv3A5Qmb4MTYLof4vUNgSIPQMVGLcZEbUJBu7jNE27UD0T4Qm2EVs826BjmlwmCd2sTeQDSLQSagD2Dn09iLA
DKIM-Signature: a=rsa-sha256; bh=Ta6mJXcARdfHApaF8AMyXmlZd4w/9/yB1XZTgEvrvSo=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796928569; v=1;
 b=BLTDMaPGhSg4650cbGH8w8BsuM3URMqbTixk4amTBxxnZusGjSMt8Y86edO/ZyCUPPYa3lJy
 YU0fAJH5/RjJ+dgvGFuS3RC+HUk0FRf0J4Zf9yLWCtY9JEtSftOpLBr5zcoaJzvvEfdu1K6WOaS
 z8hlE2V7jvZdSXyuHsO3wDgtLZS9UqjIo6aFM+SaIz4kvufCSW6VvpXfAMT8ga50qEHw5EQunDO
 kUO2xP5P9s4vFZrQ4eZkcYRDdQpcQgd7SzejV9alXjW8LM1j4NdiPV1VGBBKEq/165RZCs5G7+w
 p3VQjJzBUSSV82od7RzDDKAaXAgHPpBYSDsOkZe4euCkw==

This series enables out-of-the-box Human Presence Detection (HPD) on
laptops equipped with the Shinetech ASUS FHD webcam sensor hub
(3277:0059), such as the ASUS Zenbook S 16 (UM5606GA), and fixes several
general issues in hid-sensor-hub and hid-sensor-prox uncovered during
bring-up:

1. Filter HID NullState out-of-range sentinels and fall back to Ordinal 1
   fields when top-level fields report zero/invalid values.
2. Patch the 0-based enum logical bounds in the Shinetech 3277:0059 report
   descriptor to match its 1-based firmware values.
3. Validate logical bounds, signedness, and alignment in hid-sensor-prox.
4. Initialize a default low presence threshold (1200 mm) on probe and
   system resume when firmware leaves it at 0.

Tested on an ASUS Zenbook S 16 (UM5606GA) by verifying presence state and
distance readings via /sys/bus/iio/devices/iio:device* across cold boots
and s2idle suspend/resume cycles.

Changes in v2:
- Drop the pending buffer locking patch (already addressed by Lee Jones's
  "HID: sensor-hub: Serialise synchronous read teardown under data->lock").
- Add Fixes tag to the Ordinal 1 / NullState patch and restore block
  comment formatting in hid-sensor-hub.c.
- Clarify in the commit message that out-of-range NullState readings are
  reported as 0 in IIO read_raw and buffers.
- Use guard(mutex), devm_mutex_init(), dev_dbg(), min(), early returns in
  PM callbacks, and express sub-meter unit resolutions in mm in
  hid-sensor-prox.c.
- Use full legal name in From and Signed-off-by.

Adrian Arjoca (4):
  HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
    values
  HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
    sensor
  iio: light: hid-sensor-prox: Validate logical bounds and handle
    signedness
  iio: light: hid-sensor-prox: Initialize default low presence threshold

 drivers/hid/hid-sensor-hub.c        | 384 ++++++++++++++++++++++++----
 drivers/iio/light/hid-sensor-prox.c | 287 +++++++++++++++++++--
 2 files changed, 601 insertions(+), 70 deletions(-)

-- 
2.56.1

