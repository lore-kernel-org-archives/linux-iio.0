Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812879;
	b=d5KLC7JPW5lKQjQERDpjn3VxP0B76fT/6Z4GutJIp6avpCPT0XWCbfuneuF8k5ljyaGK
	 5ZUcySDm8VEkb0VNlTfJ22DJG0C7WN3XD4oQ9czN34wsZi11kJ5UTM/+EX0qjhWFA0Ng6
	 033rLlayMwC7ElWs99UQRbuIQRzj0uU854UPgrxQiEKC3ohq0hX1ICvY+8zmV2CIZ//Eu
	 CjBFnRAVKOLxIFOwh1sfwH6gUFMJnX4DsiNhbhLqTxARDwrn3I7hSKVDXjiTC5r+qoDsq
	 AJGW9ImCib+NIO7tFdCldPFT9OO5GhtGN1vWlAatrOjWjYf1xJbHr2td9ZdN+kWmbiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812879;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bLZfl6WJBmFfij6+yT/ZoOZ7j4rj84WVyBNhMPTmmoM=;
	b=lWHugDNrUqclDp/wkqhDtzZEdx6KlaPtX03JyLJQPZ8MxraX9s1HicNgBkVmmRg+Mc/6
	 8McjojDQs2y3vMDVbjb4yuXL/KSKgAU4d/STmA/7941Ftcq5Bl24NO7PrxV9qQPGGvZns
	 YtD7ioRU/Rty+vSNTnnDUX4sncV1Y2JLLnF6Qc5NFpnud3gr3QBf3skiu3DjZ0PErGn6Q
	 p0ERIYmpKoIS292iXHjAj8MdYbv9y6ve3OLoN+TcoUxHg6GYZZ4WqKACsRxQAilY8fpkc
	 s09Yu3E4YUWw4/DeDISBnMk1eg6gks9dOUgb1ZT8KfvNMOobsvJg1G2CuNglAwCfnGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6OPh2I8;
	arc=none smtp.remote-ip=74.125.82.52
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAE0606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:14:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2EAE0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W6OPh2I8
Received: by mail-dl1-f52.google.com with SMTP id a92af1059eb24-1b7839816d1so13304428c88.1
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 06:14:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812878; x=1799417678; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLZfl6WJBmFfij6+yT/ZoOZ7j4rj84WVyBNhMPTmmoM=;
        b=W6OPh2I8QtyJUiCft8UbcpKQRWQ2Q91wJBP8JQ+D6i85fvRn6lKMAPjV7lQ0gxspTX
         Dau7I/5d2BivZOzwJeHbfKCpVrb6wlPFzm8jkhGfZ+z/uTDrChFbIKVgFd7EEifVSSXS
         ycKP6nLMGeeA44VP4+gvoKvQDngm1E2CefISbHsqT/XZalr3hCERWA4FSeEBuMY8wcib
         KF21dFwhJK2Q7ekZqqR4sVPYtKmQdrTuoopqB6RK0MlfNfsKxc4es0BB1xaW3JzLdu3u
         qyozgCXuwlx58c/B+fUa6iqcHcE24itDQbF5netGXCuiU5Jeaob0SswaYbnAOCVzRz7l
         /sHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812878; x=1799417678;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLZfl6WJBmFfij6+yT/ZoOZ7j4rj84WVyBNhMPTmmoM=;
        b=nlSxcR+WSHPyvD828p+RZLrTlbtLgleWUnYX+an6wzxs7+Tw2pawJ0Lkwwk1XItsHo
         jn+PSgVZc6ckdoGyKMVq7zIb1S6DhP0Y7HJdwtdIrV/ftlYL6hgMgJOqO2EX72u9CEOA
         MxBb8pRf/6segNnAQCWBQiv64fcdQyT79UXtKdP4UhlQHAb5X7l9KPc6kNW/0UAEcdAa
         3v4zxDI3+dvYY0aAhtV7HaQEjLWYEEyy8+8F5OvNH/erCUbZ0G8jfWE8OfwvLjqVrJuF
         8XVmONLYrdJMDFWkyOVmGzr4nBe8yAp7jtzOw5EYSHL+WLTHoWfGA5YkKVrFZVUW7qwF
         ue1w==
X-Forwarded-Encrypted: i=1; AL+hErFbHwEXd/3UB/RhHcnGp2AFEObKdwTG4PXc7DaOY/qf2LZd5GB8BZKOxUn+uRfIil7g+3SMr1ZjRes=@vger.kernel.org
X-Gm-Message-State: AB4q+uFPyhx16Yt1g5Y49iVNFwARRfxpae/lUOxFndXo4eL3LTsZtbUF
	Apfr+HcgTRhXO2c62KtHOlhFp8LdAzhZaKgBqlsDs0mz88K3p+jSk73U
X-Gm-Gg: AZFdTZfklez/Wc767tADOnY5rAKW2Kocc2B6LssC/9sMh63LdK6F2vbqNDqm1ymqWV0
	msT4tB1Smo4PHt1sJPtLlJ/2SXpz/5FZ3xddk7fSV/PaEQ0gYRg3TCdhnuzN+/7jqjMPtee8Ymi
	xPo3pVWS/9q5X9MmgDaO0zb/YVz/MMHVzo82JMx99bxM0Z0Bzcne0/I3JD/74LHFY3NBpaiFqRt
	74lW3bheyhsGpfmWn0nLf0v0XmngzEnvd2emxxJBc36BPIAbbzdM2OhmpgJsQbb30nAlE+8lD1U
	Ty68wiCGWe5kM87ObPFWfqiGBUZiyCbyqCDCmCeUpbNIdNdNZMWjbuiT61GiByjFAiZOSzdB2/A
	cg6ixAYLJzGHMUFACmNhsJUFYjSmerD2aWF/E+X45Jkm+NPmeVEhLiM6bcG8sAXaYD064C0lkxG
	qPUH0dazfxQLM78955NkSgqDtXygOusPt5DVZl9xEXVnGGmGmo40cxSQ4tBdhkdAxAbuoP2mVi7
	WaIi2weODrY6b1ofmIGAgnz9lgbnNXE02HwcrLe3xtBpZPUPVLgKaQsifW6wBNN8Qp31AUd8q3b
	KLAAId0/n+aYRH1YR0JhqlKdOqHjYZJa82dogB7j3yH6MjnZiR0a/KkTo1RVE4SVtd+dc7ygA8o
	K7oOD2JJuUMh8mnVju8nfIIrzzDfKJlRA+dY2fZ7pb/3XjmsvFQn63Cqn/KkwgLf1zb3uUu1x
X-Received: by 2002:a05:701a:694c:20b0:1b5:283:79c8 with SMTP id a92af1059eb24-1c9b3640253mr34158945c88.4.1798812878115;
        Fri, 01 Jan 2027 06:14:38 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm132175562c88.11.2027.01.01.06.14.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:14:37 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	david@ixit.cz,
	digetx@gmail.com
Subject: [PATCH] iio: light: al3010: Advertise the writable scale for the lowest range
Date: Fri,  1 Jan 2027 23:14:29 +0900
Message-ID: <20270101141429.994-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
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

The last entry of in_illuminance_scale_available is 0.018, but
the scale table used by the read and write callbacks contains
0.0186. Writing the advertised value returns -EINVAL.

Make the list match the table. The gain settings and the scale
reported by the driver are unchanged.

Fixes: c36b5195ab70 ("iio: light: add Dyna-Image AL3010 driver")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
A local KUnit test in QEMU on x86_64 wrote each advertised scale
through the IIO attribute callbacks using a simulated regmap.
Three of four passed before the fix and all four passed afterwards.
The last entry selects 0x30 and reads back as 0.018600.

I cross-compiled the driver for ARM and arm64 and checked the sensor
nodes in the compiled Nexus 7 Grouper E1565 and PM269 device trees.

Coevon helped trace the driver callbacks. Codex assisted with the
analysis, changes, local tests and write-up. No hardware test.

 drivers/iio/light/al3010.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/light/al3010.c b/drivers/iio/light/al3010.c
index 481dad509..b78d16c49 100644
--- a/drivers/iio/light/al3010.c
+++ b/drivers/iio/light/al3010.c
@@ -31,7 +31,7 @@
 
 #define AL3010_GAIN_MASK		GENMASK(6,4)
 
-#define AL3010_SCALE_AVAILABLE "1.1872 0.2968 0.0742 0.018"
+#define AL3010_SCALE_AVAILABLE "1.1872 0.2968 0.0742 0.0186"
 
 enum al3xxxx_range {
 	AL3XXX_RANGE_1, /* 77806 lx */
