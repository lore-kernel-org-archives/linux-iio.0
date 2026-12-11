Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020656;
	b=xjz8GoMinl5ZgZhaIAH1q2KNcgUaD3Iy1fAUgrjrmaSkMfHGi6p6+Gk4xQ9/MYr68Zw7
	 hnVP6LpIzzkOtqq6XxL6L0XfWRl89ckA3K/oKdQfO6nOdRxEK1uw2o1/LtLlrDKw/r/Y+
	 erXJnVjGxMrM+Jgq4R9A5FfjmnMKAZxUM7i05mG6QM1kO6ooTPbChSnVGUXRw+luL6w5h
	 GcaaGLvBvp4k3BNwhnSb5Ah0f9GAW4OhtwK8KdoYyZLyOA4Tb/83BYk0oerdpH2mBRRBE
	 /VBf/GV1akGE2lvAI437KLJb7InwMAX/ekZ3JUuN0URF8SHBJC/2nlEhbPhwQKTRxig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020656;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p+YGQyUAA5gu8fpXfrrPYJUOnH3QIf1Y6X63Tpivn/E=;
	b=4/G+B0Xr+0zzQLmggF7EDoCYh4YzC4ttkIc0VnJETQJWEQoZoF0Rc7n4gmQU1amlcrOa
	 lG3tAh0iD/6hfLjWqcqvAEOckJE8d2DyVmscaTeSdG17t9lGGQIqqhPsXUUvgqbNXDDPo
	 8DRaHqqnBuvwrRlI70T1W+7b2EflNOTrHP3EYXuhazuoO0x+GqPmzP8B3CdUIDNae+lyg
	 zK5ltSA2YWGq8ZMJFXjTPOWD2daVWmRANZFyNoGWtGF1KAeNlpPT9/ks2/zTkw3tk3EsI
	 51RbjwfIr38OjJGeLiuqPd33L2DrY3D6CsxfYFtedUKm8GB1Nfq1rJAZy6Ff24RyEWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPg3SnJ4;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4823D606A693
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 20:24:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4823D606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EPg3SnJ4
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-386b3524415so140744eec.0
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:24:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020655; x=1797625455; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p+YGQyUAA5gu8fpXfrrPYJUOnH3QIf1Y6X63Tpivn/E=;
        b=EPg3SnJ45Qs6fAXXcUBrLm2LNLfKTQ2fxtEP4C5q2GLUmFdQL4t8jr972QQLWXdIZA
         25aNo3f5YOH1TUJmWVbofmyTnAqEyhq3gK9EJWUF6kAJ/eXVefGfcIgJL5wO2s+7JGWH
         KvFpWy18Nu7mxBh+NINmYkafie0hnj/DPdROmSNuSIa8z8/eUPVBhT18sRUmQ5JPIadO
         B0NFm+GYzGFJNwbyd9BKn+5lgbaxV/+NdbQZu4J4xPp1sqk6EbTKVWj7U8MR7mD9r1vX
         aamEQEpHLxmcAuveT/wt0zPMHRyDvr7yoWyBupRA2huF5Gy/6qsmUhHGomWua4I15dgp
         wqmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020655; x=1797625455;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p+YGQyUAA5gu8fpXfrrPYJUOnH3QIf1Y6X63Tpivn/E=;
        b=ti89261saUk/eFa79RJj4KTfZru+rovEdLfQbIEoKcTOKbWLi3Q3TiwttK/wNpVAcz
         qiJc1NHDE49JLNtu5gWm3dZd2kp7leySAczTSyc+CA4UmVL20LNkdE/4V15Gx4JvL52h
         kIEEjR9l4fomtndm72A75VroYcV2+ryIfZzfr3lzHv81VaiZgiNiXuRokwUjqJK2f5Tk
         zDxv8KBS9w53LdOVJbeDy5wZs9UyN40Ax/Ngtuamt+McNg87GNzBQ4aW2HESWoiLnUpF
         R2dBgBJlRWhhoqGzjmbPS3SnEAA6zPsjaerPyErsOsA/ZQW71G7YMWrWmRZfMqSVeZ/E
         UP+A==
X-Forwarded-Encrypted: i=1; AL+hErGCRCptfNcuDKM0k5iwTQgu3R374K1wMAaVtLz50hskkQa7frkdVx8ol+SNcBLlLKyKgBEDJ1r0mbo=@vger.kernel.org
X-Gm-Message-State: APuU4Z9/9HwlvXw1F+CwQV2H+/CHNdfJzVrnkvCHvLFcfd/K2r/ZGijR
	W3hx51qyIAHnmnFnlybIfIAE9/VsRU+VUBrJA8DDcKJnrSp0TEQHtyhj
X-Gm-Gg: AZFdTZfD2Mi3P1mNk1yb1D7HFzSM9gzLD433Ls0x4/zIdPdS7phLwZFW6ORpB/bpmF3
	PjVTTA9vkyKGh7Gq4Sg8UfJPjMtfJ4FwH/dHCUGOUNI3u1pAazNFcMZt8vgkvekY7kET/IQNHrd
	Jdwr629xrPvPgHg6wR+/SFs+ASoo5LDDjnk7P7v5qqwQxJWfXaSChopLry90TzcacCXb0gw1iFe
	+EYnAwO3q09jn6RUgkPjYA+KAORjhvhlaFbwt0iecHZ4IS7dDX70lRuOndt1MTAAPKEcfv/2OM0
	Dx0HbvFXMn6oJhTYiMBmlSeSL5csY8KWW521Hy0G82VNbsMYe/E1COud44+juKrrvCCEKUC5hMZ
	WA2GngszIbYXYTOFMm+u4RzTXD9DyhAtcZzawECY5rEbWNAr/IRl4DTGEj3h262WhhPe3cFwn8i
	GQNaiFbR/oE/pIJXKxhnTXZXI59PJCbcinrVflAhyhP1LqesqaCn+kC+mUu4Hl2U5LwUQz1FjE8
	nBHHPNu3ZpZ0J59l1CT2e0zHbR+df6NsmGBUF2GjEgC19M/GSKRiYHzUr3mCVOAhsmCzfr5n5Cn
	fW0eNUm75RKtM1GCrnoMBYGDudw0EKh6RTtIB5FhxybPQYXXocILLkeFSVjyR9fATYz774nbARi
	w2IphCe8kJCR2hCLHcpORTj8oo30q0ErmLP0n1uwsGftMxOAg1hPrTm5VmIwdB/hfyS4KjTHJQi
	X8CxpBXPQpcNvs2r6nT2s1/51Sp2JSsSM=
X-Received: by 2002:a05:7301:f02:b0:387:556f:93a6 with SMTP id 5a478bee46e88-389ea6230bdmr2752029eec.1.1797020655052;
        Fri, 11 Dec 2026 12:24:15 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f39137a0sm678826eec.11.2026.12.11.12.24.11
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:24:14 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH 1/2] iio: temperature: tmp006: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:53:26 +0530
Message-ID: <20261211202328.70660-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

tmp006_read_raw() takes the conversion-rate field CR (bits 11:9 of the
configuration register, which probe reads from the chip) and uses it to
index tmp006_freqs[], a table of five rows. The field is three bits
wide, and the datasheet (SBOS518E, section 8.3.3) names CR settings 101,
110 and 111 as low-power modes, so a chip left in one of them, for
example by firmware before the driver probed, sends a read of
sampling_frequency past the end of the table:

  UBSAN: array-index-out-of-bounds in drivers/iio/temperature/tmp006.c:114:22
  index 7 is out of range for type 'int [5][2]'

and sysfs reports whatever follows the table.

Return -EINVAL for a rate the table does not describe.

Found by running the driver against random register contents with
UBSAN enabled.

Tested on Linux 6.8 with a simulated chip, with and without the fix: the
file now fails with -EINVAL and UBSAN stays quiet. Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: e5a639421821 ("iio: Add tmp006 IR temperature sensor")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/temperature/tmp006.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/temperature/tmp006.c b/drivers/iio/temperature/tmp006.c
index d9f6449ec..d9ba83f40 100644
--- a/drivers/iio/temperature/tmp006.c
+++ b/drivers/iio/temperature/tmp006.c
@@ -122,6 +122,8 @@ static int tmp006_read_raw(struct iio_dev *indio_dev,
 	case IIO_CHAN_INFO_SAMP_FREQ:
 		cr = (data->config & TMP006_CONFIG_CR_MASK)
 			>> TMP006_CONFIG_CR_SHIFT;
+		if (cr >= ARRAY_SIZE(tmp006_freqs))
+			return -EINVAL;
 		*val = tmp006_freqs[cr][0];
 		*val2 = tmp006_freqs[cr][1];
 		return IIO_VAL_INT_PLUS_MICRO;
-- 
2.55.0

