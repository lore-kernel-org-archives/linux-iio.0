Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798550385;
	b=kH+RbMqFkhEH6X6RkuzmRJKjhGZaOhrm9K54A+CsaP3/p3xlD/33MzF9ZOMR4UI8sKrT
	 d4eNcPTfoKihtTpLNYnXi4+jsLkjn/nweKpUsE3OdKObRP/iOzysAQ1ZJVF2SJoRK8rak
	 SboZf9eZhk9XbYa+irddy35h7x6nIbYiz55lHBEixUa/Rm8kxwX8yrs6OxzHX21TJDVBC
	 9Ar5cHqValS7xLQqjsNjTj8XUe+biY0oXwePsy1vpRiWodLwEbnUMYmonF2ZkUqKnQT3O
	 FhPEtGi2mckDIQt0Q6lYVofI7S+sjC50ngsS/KrhxWOfK8clMRw+2o/OYkXiX2VK7Ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798550385;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=egsnLLtuLz/Ikz8oxhvWG1azPO+ogW+27U0z4m/Lgaw=;
	b=4hShO28A5w0mBqwq/i1JxwepAErD+jO981podDIxAv1vMCK1kd9f/XtP51k0ztb9cWAi
	 aXDIlItIRDTWBK5i1LkPNxOCpA/EV3+cjWxVPH0KgSs0h3wo9mTMdqGy1DFqXtJIS6uf8
	 Cf/tCzCYqoNNs5ULJc8deBq7wRxyTns6k8E9lG6EBzvx9enVqDnYH/NM3PWNOLpx+Vu8Q
	 xIQjjYkHxSkq1Ls5Rd/B4XLqKYARH7Bv7rgz/GLjC1lj50Ay4PlfhUhetwAd0sHH4om8b
	 QNRh8a4RgQpt4cCvAbyi5vP5rHZgzBmW3BmfxHLXFslLpMLjMHYtxE0RM+q9AT08vUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="QK+Yua/u";
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3CE8606A683
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 13:19:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3CE8606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QK+Yua/u
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso55043835e9.3
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 05:19:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798550383; x=1799155183; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=egsnLLtuLz/Ikz8oxhvWG1azPO+ogW+27U0z4m/Lgaw=;
        b=QK+Yua/uLRquLpbjv9JPAppFoYaEdhn3Fm2DCycIx4CQjQO29qK1aRCmP4Hl9xvySf
         DtcdYej4eDzIN1DobyOZRCSwt/hRHE1X/IiQ28aAq/YOc6nEeCkJLlFtxGYDDv7eISPC
         bNoO80Ms2Arrp7dylUaTvQQenFR7YMQR/MkbApZkwr/lNVv2v5vGDN8RG2a/6V6Z07Di
         qsdlPXMip1EioQf1lqdUttyV8TcEoVcCKZMLyk4dv8BaThUc4ICpfCPxY28EvgKWnx0o
         yBKkj24t75MIsY1reuUeNkdiFf011Laze3qfptLHVF7lB8hWKPqNzT+BL5MeD7RhUiFM
         uSSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798550383; x=1799155183;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=egsnLLtuLz/Ikz8oxhvWG1azPO+ogW+27U0z4m/Lgaw=;
        b=PC2BktdeddxXjZnpOJSqxloFqW0OozlGuNYGxEolXKQYBcFjMa210036C0JLVtOIC+
         dlrKKV2s10aYv3XR2ly8cIOWOLktYcvHc5ShPWwgiijXCU45S3M8i5MzayzwLa3BP8gR
         iQGjwl+0ZnO+awb5pTXooOahgTuKkpNA/5RNEpRLyq5t+kc6e6a9GpbgLje3Itj6f9we
         bD6VvigQ4frsx7/gsguYi/8e7G5wf7mNAXLZlI8TW6DGdyNP03NmMA9mV/ZGZovzDoTX
         W/vDNhSBJO3PaXRgwUY135iW50Ph52bco6/0/EjJC7gEDeUeZxL4WhLiYDeEypGcGC9E
         XvJA==
X-Gm-Message-State: AB4q+uFHwtg2Jzvr7o19UCyPisKv8aPTT53e3j5YVwGVjyRKvSQxyt81
	AoLd0ZKHtKyFPpD6ZCy+58zDenV7xpbh+dsGv7kXqsjRAYSujy2+X/RN
X-Gm-Gg: AZFdTZdMk2IZhvO9k+JfIf1qKOtQhpPp+Trw6h1JkMxXI5gtBdY02AgM4Zfn6xT1I/8
	0emiZpYSgvpqcqfuVjgvXMEoboKL9VVhaTDUxqc/lf2n1YVfmgunE6z98N9hLy3fSH6fJb0u0mC
	d2Hb8pHLWm7I2BpfgbLBCZI0BqjkN2QCzO7Rj7vU4rojpDmiDcUTjF6odTCJMpBa8/0mtCtkg5+
	IwRbQMcOWHvvhX8J6CZMPZBFMBkRK/XFeLRCImbC1iqi/q3PwRZWDVAoxhlI6j/05cjzTsGtoxT
	bC7znTwbg9SktUQE6jdATBu6vZE7vM1SRhPVc8lNCwg2An7P16QqQjdXuDHBBw+fIyu5nmF/FFz
	P7rCAhIQMDfJnN8fl2ccymdz4EVRNxJTodDzaiB2cMgyNBgsqAKVIEuT0kHH8C+kGUfxAVoeD1T
	v+R3VvdMNpv6hkGK+kkfHKR4lSYwCgHR/CJSLKWM53NNRDl4i9DBygQCobOuOa4/aPC5PHzcSTZ
	YPLnHfSxIr1Pf0Qk3OScz937fdjb5VszFy+tdua7aZIkivKqacf317mxrJXpowOLWwmxnj4e+gj
	fKEDiGOGQoflVEstpf/sfEzo0M04ee/lGfJnGqOLNTbEECEpdS17oMI7mQllN7IHcxI6oeSvfSz
	ifqwMx44hFH0qcmefmjejzYZoqJPPvG/q/tvzAcCUax6L807JAcbz3Shv7AENAOewVbq8LBJSV6
	sDsXvz80xbv2KHUYWg5YyL+RpvBPSFGIGmjgVDTAevCYA7lRX22oKu1Sndz0OGyQ==
X-Received: by 2002:a05:600c:37c3:b0:4bc:1bc8:d17b with SMTP id 5b1f17b1804b1-4bdcf8e856emr404392075e9.29.1798550382712;
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
Received: from istiaq-Laptop-13-AMD-Ryzen-7040Series.. (p200300f0172027005816be4289be7364.dip0.t-ipconnect.de. [2003:f0:1720:2700:5816:be42:89be:7364])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb102afe0sm663630115e9.6.2026.12.29.05.19.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 05:19:42 -0800 (PST)
From: "Md. Istiaq" <istiaqmahbub84@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: linux-iio@vger.kernel.org,
	linux@analog.com,
	dlechner@baylibre.com,
	andy@kernel.org,
	l.rubusch@gmail.com
Subject: [PATCH v2] iio: accel: adxl345: Clamp the inactivity period to 255 seconds
Date: Tue, 29 Dec 2026 14:19:18 +0100
Message-ID: <20261229131918.9132-1-istiaqmahbub84@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Before commit f6f22950d925 ("iio: accel: adxl345: extend inactivity
time for less than 1s"), adxl345_set_inact_time() used min(val_s,
U8_MAX) to limit the period to the range of the 8-bit TIME_INACT
register. Splitting the whole-second and sub-second paths dropped
that limit.

Writing 300 seconds now programs 44 seconds while sysfs reports 300.
Writing 256 seconds programs zero, which causes the driver to silently
ignore a subsequent request to enable inactivity detection.

Restore the clamp so userspace that relied on the previous behaviour
can still request periods above 255 seconds without a write error.
Limit the value before calling the inactivity setter so the register
and the cached period agree.

Fixes: f6f22950d925 ("iio: accel: adxl345: extend inactivity time for less than 1s")
Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
---
Changes in v2:
- Describe the previous 255-second limit and explain how
  restoring that behaviour preserves existing userspace writes.
  The code change is identical to v1.

v1: https://lore.kernel.org/linux-iio/20261226222721.51276-1-istiaqmahbub84@gmail.com/

Jonathan also asked about negative periods. The whole-second argument
is u32, so -1 reaches the setter as an unsigned value. In the mock
tests, writing -1 succeeded and programmed 0xff both before and after
the fix. The reported period changed from -1 to 255 seconds. Rejecting
negative input would be a separate change to the input handling.

Built with W=1 and tested on arm64 in QEMU using a mock I2C adapter
for ADXL345 and ADXL375. A 300-second request programmed 255 seconds
and read back as 255. After a 256-second request, enabling inactivity
set bit 3 of INT_ENABLE. No physical hardware was tested.
 drivers/iio/accel/adxl345_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88..88d77b0dc 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -447,7 +447,7 @@ static int adxl345_set_inact_time(struct adxl345_state *st, u32 val_int,
 {
 	if (val_int > 0) {
 		/* Time >= 1s, inactivity */
-		return adxl345_set_inactivity_time(st, val_int);
+		return adxl345_set_inactivity_time(st, min(val_int, U8_MAX));
 	} else if (val_int == 0) {
 		if (val_fract > 0) {
 			/* Time < 1s, free-fall */

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

