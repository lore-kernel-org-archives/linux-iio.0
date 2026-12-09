Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.35.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796842594;
	b=ioNg88lOQQ+kq/DJtBftpkCMQSwtJbpcyXgZLOwTU6QXoYiDX+MErSx53V6FtbRDlY1M
	 /hKTzXRMRfHbkWKCU4hqel7mhFn++9cB/Nfmo5mlarjT62QHaTJVc3Wm1vqTMYsDF6Wks
	 rHnU0a1UGKz6lzPFNfNnoIhC8D1FANKBOZBojjh6GD1D4wA9AfmvOJAXSDnYi05XgA9z2
	 gVEvwwVeRAQavFwJzDcT/UAqqiqN+kA3NcDh6aqQMLMF/HFnqXwTybx/C1UcNTAu5H+aA
	 0dq54LC6eesfqAlepDrcNy02wf1srkB+k/g1jqvETB0BvTgT+jdeK4IAwvC2iCKrOEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796842594;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=WZXTNJ/6xJFWK2WHbrhEIGjKjCnINUuZudunvMCvJ2w=;
	b=T+pCYt/QQ/gPWjZeAdhSdpXyJvmObGUGuRGLczDaOYXe7nFHMpM8RiBL6dRo1Ft8xxUZ
	 b64EMTNIQEf2gtQ88yOqsDBdC7W/lFps9tpBdm4GlAK4ZhTOJ1SLw8PojaF9VqYZF6ZdD
	 mls3WIf06eoSqpVIwsRUeY40V0ZM4leC/cK3DMzH5BSSSFM1nE26xVmF+USfZbJZC5F1K
	 Y3P/yZPf4Lpj+yuqbZqryfgciZi6ArAhzn8OGiUbRquBrLDWnuLb+Hsx3zvYkmMJcMsEQ
	 B384PnyX12SwiMBkKK6+/B/glFXDaN1NRJ+lNh7Cer6I/L0ZJKnzSdWejtUJPlnUvQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.35.72
Received: from 18.mo550.mail-out.ovh.net (18.mo550.mail-out.ovh.net [46.105.35.72])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB641606A323
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB641606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director1.ghost.mail-out.ovh.net (unknown [10.110.43.65])
	by mo550.mail-out.ovh.net (Postfix) with ESMTP id 4jl4n615q4z5vqp
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 18:56:26 +0000 (UTC)
Received: from ghost-submission-7ccd8bbbb6-gnqgp (unknown [10.109.231.55])
	by director1.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 94DD0C0F66;
	Wed,  9 Dec 2026 18:56:25 +0000 (UTC)
Received: from axos-project.com ([37.59.142.114])
	by ghost-submission-7ccd8bbbb6-gnqgp with ESMTPSA
	id S6ofG1mkGWurRi0A/cY0UA
	(envelope-from <ardox@axos-project.com>); Wed, 09 Dec 2026 18:56:25 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-114S00858a2b16f-6bfb-46ee-aed4-ad519b67c3de,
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
Subject: [PATCH 0/5] HID/IIO: Support Shinetech ASUS HPD sensor and harden hid-sensor-prox
Date: Wed,  9 Dec 2026 19:56:29 +0100
Message-ID: <20261209185634.144123-1-ardox@axos-project.com>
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
x-ovh-tracer-id: 11842778172773559018
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTEyg3eVRFfLXUy3AzTjYBIHClbYrLa+8dIxZAMZu3CDIwSQjLb0K88KdCUritKIlYpI/6Zbfw6Dh/pTnblChNNabVd0hgEnDG4fPm3WMwGJYw2sgy3qag56a+Xdf/j4EWcEPGD8Y1YdZcAlZoF9sEIOl2XViIwVihtNxrLVnXS2IO3jzOxttMF0OEse3d5x3TyyPFcmpfE2wccy8PBGBk8FHIwjxmYFsTZGrf94MTtpEY0HotpQi6bv8qSRfNHcOERSOgCM0++hpMRf94WdjFD+jEwZSIzaDT7E/zLVXma4vYdDvWKM5MRbigInPJqDBmRs7aBuEfI2ChaYc8WXo8bWdcQIwyMdfR1cDLKohV4J0Ql5xPLbGYCqkca6TUPgIX+j5iN0kXM5A5zUbmuFcrZvsZOoztfweCNzF7pBwUPnjIL51BpG+3EIZtOGXpe4p/iL8wRX78bJILoTRCo0NK0VIn89qGFuosehAVogzBsax4r3gs/fIRohu4tsEIUaOJxCMeKGCVgqaZAA+PmHvuc7Z3F0eYdVg54Rg2qrlVAYLdJ94CF2qfffkgLlnK/5arGRT0Jk6Y6//wmntWkOWmpMeF4POJ8wAGgLDTrGjdNECmkW7yL2rd9r8faLqYB3Sc20sf2juEG+TAWRZCXzy2VKTgEMu0eEUvLDEW3nZZ8BzA
DKIM-Signature: a=rsa-sha256; bh=WZXTNJ/6xJFWK2WHbrhEIGjKjCnINUuZudunvMCvJ2w=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1796842586; v=1;
 b=PL/0fkdxuc7Z7tAuAYl4rHY/1MIcmmzuBgNk55RlwOq5IgzzZf+p7XNFBgxe7ZtBCuFteYYB
 H6j290swAnRewwk9y8hrKTVMZCHVNdZ8HjCLLO6P+AXsr0csDJJgZzDV17mHTHMZftQc5eeq2rH
 95lZM0TZn3BPIwZO0ODU7f7qoP9t7tNkSwH4OVOj6AToDOu03kC936i40qq2tfj50DLjZzKmNwj
 ZOsbpWbkm/3PmBo73ES1kqkNAmdgz9pVw13E8lLUoglUAZGUSA0MS710wBOtrNhivnZLdHd/Raz
 QVkylTZL9ltUUwrIOb4pTUTSJ3nIoUuMOmqXo42w9n3kg==

This series enables out-of-the-box Human Presence Detection (HPD) on
laptops equipped with the Shinetech ASUS FHD webcam sensor hub
(3277:0059), such as the ASUS Zenbook S 16 (UM5606GA), and fixes several
general issues in hid-sensor-hub and hid-sensor-prox uncovered during
bring-up:

1. Fix a race condition and unaligned memory accesses when reading raw
   synchronous attributes in hid-sensor-hub.
2. Filter HID NullState out-of-range sentinels and fall back to Ordinal 1
   fields when top-level fields report zero/invalid values.
3. Patch the 0-based enum logical bounds in the Shinetech 3277:0059 report
   descriptor to match its 1-based firmware values.
4. Validate logical bounds, signedness, and alignment in hid-sensor-prox.
5. Initialize a default low presence threshold (1200 mm) on probe and
   system resume when firmware leaves it at 0.

Tested on an ASUS Zenbook S 16 (UM5606GA) by verifying presence state and
distance readings via /sys/bus/iio/devices/iio:device* across cold boots
and s2idle suspend/resume cycles.

LeVraiArdox (5):
  HID: hid-sensor-hub: Fix pending buffer race and unaligned access
  HID: hid-sensor-hub: Support Ordinal 1 fallback and filter NullState
    values
  HID: hid-sensor-hub: Fix 1-based enum bounds on Shinetech ASUS HPD
    sensor
  iio: light: hid-sensor-prox: Validate logical bounds and handle
    signedness
  iio: light: hid-sensor-prox: Initialize default low presence threshold

 drivers/hid/hid-sensor-hub.c        | 438 +++++++++++++++++++++++-----
 drivers/iio/light/hid-sensor-prox.c | 272 +++++++++++++++--
 2 files changed, 620 insertions(+), 90 deletions(-)

-- 
2.56.1

