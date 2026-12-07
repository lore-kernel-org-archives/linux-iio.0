Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796683334;
	b=cT69l3imh+GZ3eu0du+MKNfoPRZl01/YXRa+vM9YWynjihbc1AfEAtvpLqkbhsIBc47o
	 Cq3eT3IERxaJLWYiMVERLjDFA4/1mSbd38yARuRDx6I1Et1quO50XjYfbIcvuKylTa6d4
	 ySdJCBiauaO6USI6RFMBH1cunIg3psa4GNNvcf8pBJ3jpRP0BrNuraLbZGuag/XFctakZ
	 xizxdHvGGSsji52BGx2dH3GDK8DXov2OCNoRo27Z1cRn7vkASEp2z/Ktl4Gm7iWQ2q8d7
	 eruF/4s325ZQkW51Q/4X55NlCGmOOTNM6sqX2ZzMVglY9i97iZ3dGEMd71rTdJBc8lA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796683334;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=p3EvTYcTUYfoIvWtrp+u9wOrtw0uii+mE8eQIWbKaCg=;
	b=UQ17XKJa+G6vfiLjOpJObH4vrrOE7pKn6l/Pdk1/V7QHIb7o7GjfPePYIXtlTfCFHs54
	 8Bi5Tr/sJaBWmuuB20jfnVImSswL0Js9X/JD2EjmuMO6j2oORBYAA42mbTToKe6FD+xYU
	 kQSpqrMv2AE+tCQMIITHvUW3TN77AYUjsMTcxAa33fOJtlB07IgjgfNIx/F355HOnTf17
	 sOtAuU5+zFS2UIs0pK1ddbEIv4sn75S79YVmS7cQzfTsFKk3Emcal8N9KtuD7K9Shuk8r
	 M9Aj0dKPk3bUdxOyBtc5LfQ8jocTZQIgXRA3ZI8ZqeklqcbRecmex1QsKgmIiOTS7ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0H1bn0Tg;
	arc=none smtp.remote-ip=74.125.82.47
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31F8D606A339
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 22:42:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31F8D606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0H1bn0Tg
Received: by mail-dl1-f47.google.com with SMTP id a92af1059eb24-1a3c08d6928so5692655c88.0
        for <linux-iio@vger.kernel.org>; Mon, 07 Dec 2026 14:42:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796683333; x=1797288133; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=p3EvTYcTUYfoIvWtrp+u9wOrtw0uii+mE8eQIWbKaCg=;
        b=0H1bn0TgeKraJ00hqF9uAhbgRankWvi69ugGFGmlceSeEsFnxDWFDCDLChZXLW7JvV
         rxmp9A2f8WeP61zF6cKA8dYKcN/tlCOVi2F27Nfjgq/o7Ch6W6n0vuDMTBPWTwbk6ZzH
         6ldIgQ5Gv2bNIS4l2m1pdnwdjftPvXy8BldY9sdtHzlV5to0nCVeX/wR0dVoht9clRc3
         IPorJYj294lnV2FLmQ0NLDZKx1I2FENI1PCnCzmQ8r5EpJUhCnT5ZKA54Smqlui7oFpM
         yv+nMBIX8+wFeQbE2cbwzbM6sajyskD5qYzeOROHAgFb6fAMN3jz+8m+lOiKpBjLt0UD
         /zSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796683333; x=1797288133;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p3EvTYcTUYfoIvWtrp+u9wOrtw0uii+mE8eQIWbKaCg=;
        b=LN+zyy7qnP5QHi727I7c8iWVD0pGorEHH4w5XFQS4mvFKjWI6uCGN2Vhds1o72JGgW
         DyHEEJOPAgHj6cGr3VA2LAULMOb0RGV/+bDGNZW6dtw4VNW9UU1efvSzRP9qA7ji/ejn
         Er8kcxIetILdTnyfUlGuR3Fnk4l19AerhH+2f1eR8o0xdLhbGA2zarcD5eeql8Fv44xe
         CBRfheKxSfT5y1WCYoFYjvPVxiUXxFLXDpdKmE50Rrjbw+pXASHKKq2sMlSQUc881HDB
         azTDTx/qhn8L0pH4+WqWe3nKFFKvMqRsOZm1W0UpTmhwFZCilU9gKydWrTRxiAxyhrGf
         kZMA==
X-Forwarded-Encrypted: i=1; AL+hErGvqU6YQ+La3WBm9YG5XYzMIOoglnl8ibRv2B7i5EyzEzMnL/OchzosJLP1+Al/PicbJY5zuQCABXY=@vger.kernel.org
X-Gm-Message-State: APuU4Z8fKm/o6sp+vLtRp66KEwwQO/0IInbkUReaGPFdr+0NWqbJZWeg
	IPpUW+YDcIdMKsfdkAz/f6gvIg3zW4tTupo7iwy0vLq737fXoYiBtrie
X-Gm-Gg: AZFdTZcXLsytOWga45Op+CD5ZdvqbURwny5KdY+ptPeb26Ig5/uRWnrEpZefLxAqA2c
	KyGNCYwt656/myRI5zhXKQu4MTKE94Gg3AeZHwS3XeQAO2Rx45fAACicxKKfz9iqhX/m+Ko+g0C
	AaishN13h+gDwix0X4DglrZ4A3VxEPpW08INH1hQjhG/2ne9HjW3iOC/9fmOTpikyTdw3TKQVvZ
	HIsvhmLO5j81U821etc1yxxqALo+TL5BJ/dg7TrD1S6UCiCpvhMFZuXF29oMvQ6P8IxuvMrV32X
	6NtG3RpryfmCd0vjiol1iWkyul+8j6whmqIEWJMwxA473AI9DhlAbCd8FMgTvFsYXDU7ZO4xbYU
	Z8LT/d9yXI6OnIhPH0ogNUUBrnfH+8eqbY4Rx1URQwIuf+vNz85QKEk8i6OSRC0sC7M8I7ZxAW6
	aYJJV9ikpUTLgIpluMnd9wD7QbBy0oSSM2gDOSyCvp7M8M7+Nl/OxEU3ZpemLhZfMqo30unT7Sc
	5fsU4KzdNUgDIFAYP+ik7s9KSd23G8y4B28QpBq0gE0CGo7beYagVqvSw19C4Q3HN50tkZJKIRq
	QlDI+7dNNzn/9zSil2GWkuVv0j64ns51K4p7rhJY1rnKYh0ADdTG+bbJkwg5F6EabdVYOVtznFm
	KrvaE2ChtvCxLwh3kbr+QAAspa+UOjl2DLiNulUymY1K8LP/3zSEy/E2gniPw7CrQ+20lc8l4vi
	DCaINldoILPV42F3vFadxyLR4hp8qhq6VyIpLQbsW9vQ==
X-Received: by 2002:a05:701b:4246:10b0:144:e535:3ef6 with SMTP id a92af1059eb24-1b5d7271b40mr12120986c88.41.1796683333043;
        Mon, 07 Dec 2026 14:42:13 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644171bsm37943686c88.7.2026.12.07.14.42.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:42:12 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: proximity: aw96103: reject fractional event values
Date: Tue,  8 Dec 2026 04:12:01 +0530
Message-ID: <20261207224205.390948-1-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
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

aw96103_write_event_val() ignores val2. The threshold, debounce period
and hysteresis are all integers and are read back as IIO_VAL_INT, but
the core parses writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5
is silently stored as 1 and -0.999999 is taken as 0.

Return -EINVAL when val2 is not zero. The sx9310, sx9324 and sx9360
drivers got the same check.

Fixes: 07b241262dca ("iio: proximity: aw96103: Add support for aw96103/aw96105 proximity sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Same check as the sx93xx fix Jonathan applied, but returning -EINVAL,
since he'd rather not see -ERANGE used for this across the tree:
https://lore.kernel.org/all/20261206160718.219937-1-kapoorarnav43@gmail.com/

Compile-tested only (W=1, checkpatch --strict clean); I don't have
AW96103 hardware.

 drivers/iio/proximity/aw96103.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/aw96103.c b/drivers/iio/proximity/aw96103.c
index 2ab92fac9a0e..d6e1d892b313 100644
--- a/drivers/iio/proximity/aw96103.c
+++ b/drivers/iio/proximity/aw96103.c
@@ -396,6 +396,10 @@ static int aw96103_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -EINVAL;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return regmap_write(aw96103->regmap,

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.53.0

