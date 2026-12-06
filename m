Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796594233;
	b=VT+d8ee2K3Y1EeqWBwVh8ibaq6TQRwrb2tJikh2WDzc4HnpuDSx8UPZRJZn37HH8f57t
	 wuJZjvK43nEYvy3iIsjCiWEa2tDYRcsQwPOL6FxxBPZri5pMynaLL1Eps4PmS7RBSsQI5
	 pukmytbkz4N+oHQjxmwSA3GHyC7BnRvarOUE+ygihLiokEQjSUbdVuaSjvZWac8G8g4I8
	 gkxdZHR5RTk4CGQ8boAVbvkxheCC4lv/5g2yaIr7U8ve6a1phKjoxDD8ptYqDugEzdqDg
	 Ifj0ebcIquswt7WJBZLsM+FOduWexzlmAMaa9hpylcLoWSb9glO5QMuGp8Vvd0y6I4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796594233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=t/bqxc4ccknm8kbMedgFh1+QPJaMhY+3mtqmt/EQTVU=;
	b=bDAeJdE8wgNkm5Xil6ynfTRm1722gqPUwvY1C3AmlyFFct3cBLcxl99MyvUcVkwrJeaR
	 NM6/MNQbHwEkBv5svBTNxaBy5axiX7bzqOjBGj2Gpw0h5HdFqOfKKy065DC0GTSQ+GYHK
	 KVwAITyyN+agRTpcXByHYOndvszPzx4DDziz1ActES91QsfuiXP637uzBUJFI2aKhDiNj
	 K3ZJvX/5+na3jaLoeFsZFKpvunM59BIQADJS37goUt1vfQEiQ6DRVyuXWGZlJHAwsbR6R
	 y7aA8ekxmv5M2Y2+v2IipRU6MZNmF+/ikWLRI45B/0jpVmvBmHV00HO4BUlcUoKrbpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfK1A0B4;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6209606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 21:57:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E6209606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DfK1A0B4
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-3866a784546so3755758eec.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 13:57:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796594232; x=1797199032; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=t/bqxc4ccknm8kbMedgFh1+QPJaMhY+3mtqmt/EQTVU=;
        b=DfK1A0B46DkflE98AN3NF0d+a2W8PAM6FfThf1Z4fyY/l05lP9xXY1ydlINKGIwidq
         LlsaXGs3dMWGuFz2ez+51GL/6LaDMd0oAG5UWjvWL9YvVbqdPNuZ4hLTCmwhJL0DF0/G
         wsPXj0ThVe0AyNrD/gCnxdsct8tMFSKLrEMvg7qfZADyXAzyz8uBs7ICx+M/FwyLp033
         tyLtdF8D6A1Nadiq4bhOhRV1XXGwwnO+S5kKP1pYHU4EzJG/Ak17UZ7dE82Cs4A/B+oc
         rGB1efafmekTQo1rnEg9aKnICWWzC0H7ihyVrc7Hh3qiHi6xFqf1asnQt++bulwONiaI
         FWMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796594232; x=1797199032;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=t/bqxc4ccknm8kbMedgFh1+QPJaMhY+3mtqmt/EQTVU=;
        b=D4jtymxptMjx/V9kNkmPv2AA6gUH73j4F7PBtL51DnN5hcdYrDwrShUQXzppP8/x8w
         pUwF5d8A8G6KfVwepTm8HqydjObmWh37ZjfrT9gbU0ramUvrIlJ1JMSNngMrKBk2TIgi
         27ymU7aK6wGgc3lH9/95DuUYTAWXDUoakgb1qGRGv03HHOSbCF5juUkFCVDDQZj6+EYr
         PaZMugWzCYg4GcXYCm3xJ4LwHEzj7TuzapzECkGB++WWsXdxVgzJPTkDqO2K8FWYuUDw
         YMu6XVmRGfZXi4N2q6TyMeQWi8HN5QWUhSTKFm+fGmN1Y8mRv28KSnVkvs7J/qzZx5vi
         9GrA==
X-Gm-Message-State: AB4q+uFarSS7Sn9rExLyZ70bD3qGKTOk5FoK75Gypi3O9Ifxxx2XhtWT
	xMXNlMybYKvIQpAA+vOkc1/95WzoGc5KkrOOuBWtizfGOYVINIT5+kQD
X-Gm-Gg: AZFdTZd1N+hZui+g7KQ+nzHFuvMqPPvuGIGPQ7RNip2RC+CK06POkhtF/uHAMkejc/s
	vJ1ewXp4oszLH8h6sVBCKqOu6vt87YpokEW0+/ojObdlY8RQhGSfKKQE/JAw7tcsMVS1I5/mYMY
	ZStergCnrQlrhHL34O6vHS6AL2SJbR8IrBZ7HgZ66ROUYZfBIfUtppwTHkgBVMeVtoafQK7sE/+
	g/yIN1RJuNX6dX3LpacyUy6n7jGuyOwI/YlFsz8w+hRLZmbtyoUa1+W6lTC87O+0MFQp1XYncdW
	/xwDQoJIPgnbPJSB8tACMlsQR5lco3pbIJ18NIwumm06TTTu7mIQw1asrxqxL6zkq1GuAkljq65
	NhSNPPyVxtbKaiqtP4zFAqQGuP+64TSWgiQCDNGm1em29XQaOqpf9eNBhCv0pA17/GH5KabuBfr
	kh8bBz6uuT9f15Muz+nPXgB/lxMJI2RBXNIHakB+j7r44JCvUpdH73t313x8fgBoKMcoUznABL6
	R69yRkQ5+AvZXbY4j9bMTQfc30DhOVcCuQVLYenXFAckb3rjHGn+p2lMePseCIaimjAVJkXwEIu
	xHljMkSmKU0ZTdVh5jCntlDGskOMgMCfmKn03PlwGHbteSK6wj/s9DpO1IXhByNaY8tk/REOMMj
	MBzbcFikhXyXihQiFtkzBnCDzETL/QVKOlFV9wh/uPwYAQQPa4po=
X-Received: by 2002:a05:7301:a05:b0:387:46bb:75f6 with SMTP id 5a478bee46e88-38752129223mr8621458eec.25.1796594232019;
        Sun, 06 Dec 2026 13:57:12 -0800 (PST)
Received: from andreesc ([2804:7f0:77c0:883:1fdc:70b9:f224:7e0c])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm34646369eec.20.2026.12.06.13.57.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 13:57:11 -0800 (PST)
From: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
To: Matteo Martelli <matteomartelli3@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Victor Duicu <victor.duicu@microchip.com>,
	Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
Subject: [PATCH] iio: adc: pac1921: Reject negative fractional shunt resistance
Date: Sun,  6 Dec 2026 18:56:39 -0300
Message-ID: <20261206215639.104032-1-andrescgoncalves@gmail.com>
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

pac1921_write_shunt_resistor() currently accepts negative values when
the integer part is zero (e.g., -0.120 ohms), leading to invalid
negative current and power scales.

Reject non-positive fractions when the integer part is zero.

Tested on x86_64 QEMU with i2c-stub. The fixed driver now
rejects -0.120 without changing the shunt resistance or scales.

I used an AI coding assistant to help identify the issue.
I reviewed and tested the fix myself.

Fixes: 9fdf1d033316 ("iio: adc: pac1921: Add ACPI support to Microchip pac1921")
Signed-off-by: Andre Sciarra Goncalves <andrescgoncalves@gmail.com>
---
 drivers/iio/adc/pac1921.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/pac1921.c b/drivers/iio/adc/pac1921.c
index 730416ba147b..98847e812733 100644
--- a/drivers/iio/adc/pac1921.c
+++ b/drivers/iio/adc/pac1921.c
@@ -808,7 +808,7 @@ static ssize_t pac1921_write_shunt_resistor(struct iio_dev *indio_dev,
 	 * INT_MAX. The check is done before calculating in order to avoid
 	 * val * MICRO overflowing.
 	 */
-	if ((!val && !val_fract) || val > INT_MAX / MICRO ||
+	if ((!val && val_fract <= 0) || val > INT_MAX / MICRO ||
 	    (val == INT_MAX / MICRO && val_fract > INT_MAX % MICRO))
 		return -EINVAL;
 

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.56.1

