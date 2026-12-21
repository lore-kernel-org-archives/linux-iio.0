Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797846860;
	b=FADy6Eft+2R3YIFf9HlpJma/D7TS63bnQGNat93Dwj2Y8akzGHpvbhN7pAcBw1EPwMme
	 N8SnUihJteVfFRl98makwqxLQGVp3Qtt99PevB9VA9/g7A0eQ/Qx9/wPBe/DDUpNrqDJy
	 3iZuS+8Mj4j6Llkm0BFiFNeUoQB2NWMvQSM5ZHqJh6ho+g1a6Z7Gdq8EbUcMzuCBgwf8L
	 WflmrK7Wy47yeOJZwkdGSO/YpItT6dL7zBgaTFJ9Kk1eE7CDZ1cGPrnolyd4ek6tUGarZ
	 7RNmL4r1Pv+BnoTVSjMHtTBvkLbROLFI6hRXMXKPmuLxqtTTchsQGf9Spl9bN23z9Aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797846860;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4r/0Ijd9P9uSNBAJf8XWDXLRfFUF3uLEecdLnWZo90Y=;
	b=grK2Q7A6/xxniw2Mj/Q4VYBSgf+PlWXtNI6ifU714zWubM6orIMeCk43HARGYAaHvz+k
	 EcK6ZjeQ+rGmF6LdW20BwTS1MlF/ymogX61D5vVQeg3jGwCz1v90jOG1ZpoAgl90RAshT
	 NoKPgezcfjhxNXpfKmO2VrzgcmLCMWdf62qpei/zz13aCTLD6tQbe+ORFSXaj+HwDHxAt
	 +kvWXNjNgYXfG8aO0H+QgDPwbl5mJpOxN57JbeFhnk37WHxcFi0kfo8cPyUiocwDiQxen
	 lwcY0KQf3sMJu7eoY7lmthUl3Ps4EUcplhRjnRBfPpRIn9hGiMVyCYpuB8cD7/jdrAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNgwJkG;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F09E5606A332
	for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 09:54:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F09E5606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=cuNgwJkG
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8dfd7870927so2234303b3a.1
        for <linux-iio@vger.kernel.org>; Mon, 21 Dec 2026 01:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797846859; x=1798451659; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=4r/0Ijd9P9uSNBAJf8XWDXLRfFUF3uLEecdLnWZo90Y=;
        b=cuNgwJkGmds6Tq9XhVoV7uJmH//HAdM0iD4Q+vqd5t8bmPVYVV5PUlnu5wLEQK3KC3
         2FYrIzFmrBf/C10G9uNXbIgaJ5sbbtabRvIxkEd4FkjQtpwNRG98Z3HnbtYnnD7Dbb2h
         aMQiwmUUYSjZEGTKsZCXmbviRZHZIp30GBTSd2STOLvbXaQZ4bzq7VAok/G2bXvRV1XE
         m/cGvdol+8NLSHoU4Ef2xL8OEnHjgHTxvdDOwNIOdp01kw7oOnnG0dowF5Td+OyHWTgR
         aoRex1EXFo5mtSnTHJtGtVk7PBd3GkCC29aV8utm3Za83PdNaRxo4xXpJadJLei/aAtQ
         13Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797846859; x=1798451659;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4r/0Ijd9P9uSNBAJf8XWDXLRfFUF3uLEecdLnWZo90Y=;
        b=aRH4N4eaK81q8FnUByS0MSyEGmTWjVcnnWhwiZPH3lQCr/egB+1oBvdpQGsPOxfixN
         uk1pm24o5G6HQWpsZlqI6Mq3xWXg5km518kfgrOuhnbG18hQtRcc+rUjDvvp1zcdtDAA
         RocYYvvUphXxNmtC0qPBVQ+teNGrRfALqd3spUBWd+0tNpfTXoOF0AcrGLc/9HDJzRLz
         U3i9PN6+VQrWx4dr/HWtVwHOL9Y9t2U8GunawIBTJSHHuYFMPgmiAZgBprW7XVCwJYR2
         sp4Fu1xdlr0jgAy22vbuzOUkZAbiSqftYip/95Oe/5O5lm23hX7WN1COEVOcOifvZfpg
         3CYQ==
X-Forwarded-Encrypted: i=1; AL+hErFkHeKMvZ6+D7M1vGjwh7WiYB97yFNRZdqtNVbx6lLBa+cidJnX1EudXlhUaoEKSKN/zINZkbb5Hno=@vger.kernel.org
X-Gm-Message-State: AB4q+uHRcR5Z+F4AdRSSqXpRc52A639QLvUH2ta7fX+YsKspJGc7URuD
	PlHZQHafWhV8fEY+RyKiCVvewS+CGa/p6liolQdzIYV3Wej7muK+VWWS3aatdQ==
X-Gm-Gg: AZFdTZfbVsYKml/+LWeynccnnasT9G22dOTw0Fnsrih9Resj6I1khNcGXw89L9QcEGh
	HgzInK3Sf6DypEff9M8hRmYX7dEehH9maVyI0TTC8ohYJDproNUcCH5/qnZ71SDqxMs64zcyNal
	/lZBNKneApyz3pv0RGiTR/VU413UTWK5D7Db1jxX+J/hJoYhcyq3Wy+Q0VRkyGZQwjJmtt3B3CC
	+LZjbzM06KI/l0CMbtj1OYP675jyKNKe/78mAdyCwtxj+wbiFl5QltU6BhBmYeBjcXyzEngv23P
	83rClerExObZPMaW5xqWWN5VGSUIXJfbScb+EASwO80vT2a35WFr6kX0ue9AJJEXy11xHRT+j+U
	Z1+8GdqDSCb8vFNb+QQvnvFy5uZ6a4H5fxxlyvuzhTtsc2AKH/5r1iejuJ32Ct+IXUL3T/55Dly
	SVfBTGueMxUjWvvzSRggb4l/SCWh7z87YsnVY5nQLoeBqAt6/7xiLWB4l3uvh0vzQ7bPdTlbt9S
	6PjrveWrIvndS+J6OyQ13HwM/B+/526NF4TKGez4vQN+P5jj1LXw8tfh/b24Sk/2SaFB/eiq792
	3hicALETwIC+y4KHaBMSi3obtiCv7jbe1XYkfzzdrfrS/hMnh+wRNiQIgHO2AEMfzA==
X-Received: by 2002:a17:902:fc8f:b0:2f1:aae1:6e15 with SMTP id d9443c01a7336-2f58d219faamr52044495ad.60.1797846859188;
        Mon, 21 Dec 2026 01:54:19 -0800 (PST)
Received: from vineet-kernel.. ([115.242.144.166])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f75afe41d3sm4101655ad.41.2026.12.21.01.54.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:54:18 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	Nuno Sa <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH v2 0/2] iio: adc: ad7124: fix divisions by zero in sysfs writes
Date: Mon, 21 Dec 2026 09:45:45 +0000
Message-ID: <20261221094547.68304-1-vineet789thakran@gmail.com>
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

Two fixes for the ad7124 driver. Both are divisions by zero that a write to a
sysfs attribute can trigger:

 1/2: writing 0, 0.0 or a negative value to the scale attribute
 2/2: writing a very small (0.000001) or very large (33554432)
      sampling_frequency

Testing: there is no AD7124 hardware here, so I ran the real driver in QEMU
(arm64, KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that
emulates the registers the driver uses during probe. The before/after output is
in the notes of each patch. The fake controller is a test harness only and is
not part of this series.

Changes in v2:
- 1/2: clarify the testing table (Andy): 0 and 0.0 are the same input, UBSAN
  reports a location only once per boot.
- 2/2: add Fixes: b3af341bbd96, the 32-bit wrap predates the fractional
  frequency support (sashiko).

v1: https://lore.kernel.org/r/20261219164054.155340-1-vineet789thakran@gmail.com

Vineet Thakran (2):
  iio: adc: ad7124: reject a zero scale value
  iio: adc: ad7124: do not divide by a zero or wrapped sampling
    frequency divisor

 drivers/iio/adc/ad7124.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)


base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
-- 
2.43.0

