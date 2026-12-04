Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796382844;
	b=L9G2w68KstXYJ3UNXDAaEvwV50QVXPLdCaj22KNZ0I9JFUeM6WvkzFfwjbymc1Pf0O3g
	 R1qhThaVDksQTZ3PR+x6NBrbVM3pBWMKHE35h+sk/Erz0fR9IY0Jdy4Szd2dneNRQsZBu
	 BwZnUHiff9qLirakA/aA5Un6xYy12xTR9sYQJj6bcUe/XyzWCo9jMJemONSU0Dp2rygj0
	 gmyr/Sq/gHHBJiAAq4HU2S1N4/bSTYt/Au6zh9qe/kxTInmxWhjN94x/7RI/vMpEeuQRh
	 HdAphlg2tOmf9objmhmUaFEL6teuWtSq19zCu2ldS0jsrCt5QZ58sF0+cNjwwiUzvkw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382844;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=/zcplS9k7ONouws0S5qPbnSGmXPpsuNTEsYZlzN2uIg=;
	b=SEMy6JTs3jqC9uw16lktBtGH6l+KEnQXFgITgmL4xEhA2cPEKGQMTsoOYXgERfQDF9cs
	 SBqI9MPaxpHcJ/j2fsrlemIIgOjxqobSTh4hXD3anojZgpyNtd0YhA0YsK618jQMI5tM3
	 iCxJY+njtJRKvireOCVDMA0GFarcfzYlgJ7ODveAzdN967IZZ3jbWcXcKRd5wW7M66YaL
	 xhcK6TPmwjmk3I/sTbQlp4Z5lbamDw89d9h8Q7sTBIekfqY1KumpLGYdeT/Olw8w98+B0
	 WFL2cnGFb1ob6OV2eiYs/Q0NNkNMYd5cHeFQsGBN8Oq2IkJ1e3kaWnMH9Ec0IItv/Pg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXCYgxau;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1F1F606A332
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:14:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kXCYgxau
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796382844;
	b=Dz4cJTNo0YU9ySbZyyLMhWs5vcD/6wFpxdUbfG46e/n9xYwHYX16Exp38JvsaekxhG3s
	 p43D1d+dVKwnOikuCFhXwE4EBH2AP11zbz4T3URcB+Azc5jwt8Rq27OJ80t3VvJ7g4f9U
	 +r/zfPfpBVI3UM9p5SWXRKH45/CRk9K7R/9hsoUVrIkOZ32olNmo2X84hn5EKkahjXekp
	 THq6wkik94/uzltiZg9iwpy8jpmYVMV9KQkJmx6ZdN9fQHUyQB2bCcOfDCp01wcOtOmMR
	 qB64AaPUE7PE2V/jxlC/e1xQwFzUGcJe9c58CcnYXqiYvO9sQnBQAKCnHgBUYIpI8EA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796382844;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=/zcplS9k7ONouws0S5qPbnSGmXPpsuNTEsYZlzN2uIg=;
	b=U+eWUuLkCZq+0u934WZm85cEPoIux0Lzntk/A7J1gKnAkvFBdqaGuotXRs3sf/sjPoeo
	 BMMXeXSNM9qgPcz/N8WsQfMEwIxPPe5rW7pNxjhLqcxSfS8npTIAB/4Jx/Kux52axptIP
	 8u6C6Dvv0qdqa/Yv/nm8EUJAYzVTWyS4/wIQabXOBWP4nZNP71+yroXnxWnFkeluBC0xP
	 wKGRThRAraJckfZn/2ucGlda+X578pQMsD1tN4n/z2DLNgrBshH8GlsuCyGthnmclWnXt
	 /TGb6Rxqyl7Jo2bFhiQOV7lyhMNIhIzkBrwmTT1N2uAhAjD5qAQ48qK+H08iNGX4Kfw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A778D1F00897;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796382843;
	bh=/zcplS9k7ONouws0S5qPbnSGmXPpsuNTEsYZlzN2uIg=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=kXCYgxau3JtoVREJkbRaET0B34I4IX2VRh/Zq6+PJO+TjfMV1PCu/Oeo3Zb7Mvv31
	 JhJcxAx1Pa+ybOvnQR2MZWtux+PeGTokTo9bYCgqMP+io+O6axt8WDFNi9cMAi7+ve
	 cYMEGwoJK+TmD4DSQ3tbFz+wnkl19fw5rtc1aVp2mdXj9t5J23lZuVtnrn9gmEF+bH
	 wYnloHKab3Td3swRabYM+roApsh4q33kxULmJYWXt6yIUQ+rTBP87oxonS2x7cPAKA
	 8p2LnDGJIdSEWkM7GeJgt4qihtHWbY/AX7IatdhSt6Tzh5W2rlKfH2XgwszVEQ6zTa
	 3b9VWJVBG0O5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 0BFCD4DA53;
	Fri,  4 Dec 2026 11:13:47 +0000 (UTC)
From: He Xin via B4 Relay <devnull+hexin.hexin.host@kernel.org>
Subject: [PATCH v3 00/18] iio: accel: add mount matrix support to 18
 accelerometer drivers
Date: Fri, 04 Dec 2026 19:12:51 +0800
Message-Id: <20261204-work-v3-0-c7b74b9bc63f@hexin.host>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/12MQQrCMBBFr1Jm7UiSSkpdeQ/poqajGYREJiVWS
 u7etEvhb97n8VZIJEwJrs0KQpkTx1ChPTXg/BhehDxVBqOM1bpV+I3yxvGhpt6Ss/pCUNWP0JO
 XI3MfKntOc5TfUc1mf/8C2aDCnpyr63SnzM3TwuHsY5phKKVslS7PEZkAAAA=
X-Change-ID: 20261130-work-ab0d96ec614e
To: linux-iio@vger.kernel.org, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Puranjay Mohan <puranjay@kernel.org>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Ramona Gradinariu <ramona.gradinariu@analog.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>
Cc: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 He Xin <hexin@hexin.host>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796382823; l=5693;
 i=hexin@hexin.host; s=20261130; h=from:subject:message-id;
 bh=wH7vVBTE5mc2majr8tudZS/EgV9kSj4BAMUCni4gVxA=;
 b=AlXi1w2ZwPYlrysDmfljnCXsOLWwxnXqYxPiqyXG96A/2KXdUcd+YxCZ5UBa+M5aK0ReZZ9Uh
 A9fgWYWy6JDA2dJEYYFZNOSUaR7o54EZyf2rq0KIKJXVipZLT2vpAMZ
X-Developer-Key: i=hexin@hexin.host; a=ed25519;
 pk=XShmjlZrsbSLtSY1GT4Ptl+4KQ/QVjE9VGdvbN87rFk=
X-Endpoint-Received: by B4 Relay for hexin@hexin.host/20261130 with
 auth_id=1691
X-Original-From: He Xin <hexin@hexin.host>
Reply-To: hexin@hexin.host

These drivers ignore the mount matrix described by the firmware, so userspace
gets raw sensor axes on any board whose sensor is not mounted axis-aligned
with the display.  A udev/hwdb override does not cover it either: it keys off
the sensor modalias and DMI, which do not tell such boards apart.

Each patch follows the pattern of the drivers that already support this: try
the ACPI ROTM method first, fall back to the "mount-matrix" property
(devicetree, or _DSD on ACPI platforms), and keep the result in the driver's
private data so it can be exposed through IIO_MOUNT_MATRIX().  The patches
remain independent of each other.

The ACPI tables on the platform this was tested on are part of the board
firmware rather than a local SSDT overlay, and that firmware provides
"mount-matrix" through _DSD today.  Adding the ROTM method to it later does
not require touching these drivers again.

Andy suggested on the mxc6255 patch that the matrix belongs in the IIO core
rather than in every driver.  I kept the per-driver shape because that is what
kxcjk-1013, bmc150-accel, mxc4005, bmi323 and st_lsm6dsx already do; moving
parsing and storage into the core, together with those five, is a separate
change and I can send it as a follow-up.

One behaviour change: a board whose firmware describes the property with the
wrong number of entries now fails to probe with -EINVAL instead of being
ignored, which is what the drivers that already support the property do.  A
board that provides neither ROTM nor the property keeps the identity matrix.

Not converted here, because the change would not have the same shape:
adis16201, adis16209 and sca3000 list their channels as array literals,
adxl313_core and fxls8962af-core keep the probe in the bus wrappers, and
mma9551/mma9553 differ in both.  hid-sensor-accel-3d, ssp_accel_sensor and
cros_ec_accel_legacy take the orientation from the HID/SSP/EC side rather
than from a firmware property.

Changes in v3:
 - read the matrix through iio_read_acpi_mount_matrix("ROTM") first and fall
   back to the "mount-matrix" property, as kxcjk-1013, bmc150-accel,
   mxc4005, bmi323 and st_lsm6dsx already do
 - drop the Reviewed-by carried in v2: the probe path changed, so the series
   needs another look

Changes in v2:
 - move stk8ba50 to patch 1
 - place the mount matrix before the __aligned(IIO_DMA_MINALIGN) members in
   adxl345, adxl355, adxl367, adxl380, bma220, bmi088 and sca3300, so the
   DMA buffers keep their own cacheline
 - add the missing blank line after the mount matrix read in probe
 - add the @orientation kernel-doc entry for msa311 and sca3300
 - shorten the stk8ba50 test note to the behaviour observed on the device
 - v1 lost its threading because the sending MTA rewrote Message-IDs while
   leaving References untouched; v2 is posted as a new series

Build tested with allmodconfig: drivers/iio/accel, 71 objects, no warnings;
checkpatch.pl is silent in default and in --strict mode.  Only stk8ba50 was
tested on hardware; the other 17 are compile tested.

Link: https://lore.kernel.org/linux-iio/5F08289E852625FC+20261127030810.3150676-1-hexin@hexin.host/
Link: https://lore.kernel.org/r/20261130-work-v2-0-9eccecc71702@hexin.host
Signed-off-by: He Xin <hexin@hexin.host>
---
He Xin (18):
      iio: accel: stk8ba50: support mount matrix
      iio: accel: adxl345_core: support mount matrix
      iio: accel: adxl355_core: support mount matrix
      iio: accel: adxl367: support mount matrix
      iio: accel: adxl372: support mount matrix
      iio: accel: adxl380: support mount matrix
      iio: accel: bma220_core: support mount matrix
      iio: accel: bmi088-accel-core: support mount matrix
      iio: accel: da280: support mount matrix
      iio: accel: da311: support mount matrix
      iio: accel: dmard06: support mount matrix
      iio: accel: dmard09: support mount matrix
      iio: accel: dmard10: support mount matrix
      iio: accel: mma7455_core: support mount matrix
      iio: accel: msa311: support mount matrix
      iio: accel: mxc6255: support mount matrix
      iio: accel: sca3300: support mount matrix
      iio: accel: stk8312: support mount matrix

 drivers/iio/accel/adxl345_core.c      | 23 +++++++++++++++++++++++
 drivers/iio/accel/adxl355_core.c      | 23 +++++++++++++++++++++++
 drivers/iio/accel/adxl367.c           | 23 +++++++++++++++++++++++
 drivers/iio/accel/adxl372.c           | 27 +++++++++++++++++++++++++++
 drivers/iio/accel/adxl380.c           | 22 ++++++++++++++++++++++
 drivers/iio/accel/bma220_core.c       | 27 +++++++++++++++++++++++++++
 drivers/iio/accel/bmi088-accel-core.c | 23 +++++++++++++++++++++++
 drivers/iio/accel/da280.c             | 27 +++++++++++++++++++++++++++
 drivers/iio/accel/da311.c             | 27 +++++++++++++++++++++++++++
 drivers/iio/accel/dmard06.c           | 27 +++++++++++++++++++++++++++
 drivers/iio/accel/dmard09.c           | 23 +++++++++++++++++++++++
 drivers/iio/accel/dmard10.c           | 27 +++++++++++++++++++++++++++
 drivers/iio/accel/mma7455_core.c      | 23 +++++++++++++++++++++++
 drivers/iio/accel/msa311.c            | 24 ++++++++++++++++++++++++
 drivers/iio/accel/mxc6255.c           | 23 +++++++++++++++++++++++
 drivers/iio/accel/sca3300.c           | 28 ++++++++++++++++++++++++++++
 drivers/iio/accel/stk8312.c           | 27 +++++++++++++++++++++++++++
 drivers/iio/accel/stk8ba50.c          | 23 +++++++++++++++++++++++
 18 files changed, 447 insertions(+)
---
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
change-id: 20261130-work-ab0d96ec614e

Best regards,
-- 
He Xin <hexin@hexin.host>


