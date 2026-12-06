Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796520545;
	b=nItsXJSsvupytj+7r4Dluvk0h9RzlI+jp7o9CfsPFWjQ7nxAb5Iad58ftwljeBqNHlX6
	 jHibApbM4+7hW8c87WBtgUsQb2jIIPnbwZDgzUFumGAoGSB3Fl4r+jYqTuEa8jgjU1LD1
	 qWWOrSnnfboN4IPDaj6gNj22M6u3hBaNboWQ06ZqwcR/bl9mIV81p0R2IGm9UN1GymRVs
	 2SIqtf0aETTXWRTaSXVlLc20YAOnPos4I2axxn3EZY/gMNUGwwfgGcHXioGYGxGwrnH52
	 dGcMBlNkQcRQbObKzMpzp9PYcI7BGJuA9Ve4vZbc5N4qoB5drCZtGEqFvw7pi8VWZjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796520545;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=3Yd6TMA46eQywvjt2HRIHe22G9ElQAxlxFwyodxQPJU=;
	b=1jqRN+ZOqZj3V6Nii+uE5//rfka0WrOGtgiXy87toqWMJeaNZG32iR5jNNHMEf4wj2k1
	 nGFpMl9FqCaHuA72TSaL8xb/DrQHA/+d0WGXNgBeDw56WO6ja5ACZWIAbADAXf/Hd4iNR
	 mIjIvAGTfJzJ9dCOD1U2iwvrywOCOQpyJS+djyqIt0B/HWH+wEvqiBGlNAbNAbf4qYyZG
	 DKlFE6kwln+YQUfAW/TYPAM/kUJHmQRxULF9fBqqs9ZX7sJCvduxyw/WGnxPghcG9r46C
	 2Vmah5oENBn0OrBo+EPgAgVwrfNw1E1FYx72YJDgVzv4PNzLYz8ugIFwbZNs2faGjKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smYrtcwi;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B78606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 01:29:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B78606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=smYrtcwi
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so16927435e9.3
        for <linux-iio@vger.kernel.org>; Sat, 05 Dec 2026 17:29:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796520544; x=1797125344; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3Yd6TMA46eQywvjt2HRIHe22G9ElQAxlxFwyodxQPJU=;
        b=smYrtcwiBZjmFB32z5/sblpj4ar1Yp5lh2W2HUoizLXmda5EE3X5Y3bW0B2F82VGDz
         tZbWg+Ddxh5PlPNIpzDzP28R6wcOfnyO/5+oZXxYiPP1b0K6thgy1+LOOA+cA/v+J3Qp
         GtTJZe7gY4w3tMhTHh1sNA4KM2BUUa8Bf/0TabGLJcrOIsim6M61LvG7SOl2I1cvt7To
         kZ3GsSTgudeN4wNb575cskmsp2zzQ2sQFYs3y7/Y+fXG9wPy4biTxQhbItoQAuBG4UYf
         Ua/5xbVyrGW9APhlSz+hjU0zKIuNtsU+fpeA8c3PuIQd/6VPT+wfjW/+ktG3KEOhwZXT
         q9Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796520544; x=1797125344;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=3Yd6TMA46eQywvjt2HRIHe22G9ElQAxlxFwyodxQPJU=;
        b=dYYu+/Ivp/qTMQNgeMfXC3hh3Px4/WKCp5Mjnxa0f0wfu7OuO6jRR/jJyatMqVud2U
         /mow65qZW82vhx8Ao8Jfg2p6AlOGL7uDEPaWiYhWX4kAnAGTNNhIECsz5dM8+/7mpu/f
         KitsVj7zPBd63RZvXdFK+kMn+QburYc6MOp0Uv4mBKPUN+l+/Gy1DNC77kRSca88f7KX
         6kI5Jt/O3OFiKyAQ29lwtxBGKi82KYVDJq8jB2EaxpX9fzSA7dtl3V51OSeINMgkrrMZ
         T0FJsSP1EkqTNdVAZMJBQwJ6hp+ChMy2ot7bWCqPmyNXVe+tCr6Hg9BxeX7vDr9Csaxc
         fyZg==
X-Forwarded-Encrypted: i=1; AL+hErFlj9n0jpFEHXNJ4d3INKNgTd4PAH7MBowvm1EHaifBa//XQqF/o45ZtRZN+quyHdomKOzgK/dvxGU=@vger.kernel.org
X-Gm-Message-State: APuU4Z/y2faDH84A2jy4f5vS0GNLJ3knNb//t5uvE2KUcpqLXlxcP8nY
	m/7YaJI1mCx/KDyWUM0wP0ss7PZ6whSFH1k8nYqrYNID8eCvNZJVyeon
X-Gm-Gg: AZFdTZfddHQrwNrXybw28nDpNxgMkftwVvTjsUFQCKoVLbUJxr8BIVSb6ozxqHyxWh8
	eBVwt6GmZe58RPxArrXZfjphR8ZtdSbgKatzkI2rvWtXE6cytUgWW8p6IwA/gI9u45yDs/m9QV0
	bWMplo5LH473DX7j4ee1oZlm2lUa9SRj0mCzz0bhfkmBoZOo4ofXnnlb1n+S1l8Ji46yApcWp8q
	uGjJOFoF3o8eK4jvOMVHXrE7XBn13bY2Ves+FoJRhId1zj1mpS60PCpnLKPCa+YM/YFlr1samMs
	mvfS2+NmfMP3rW8dlYhhWM4JHzlei1ed+KUwV/ICDo+XQXOQXyO3juZnx68bWLfidm/5POjCEsh
	FMYfnoJFav3OmSDyO5a6C0qchYMAuXuc1px+ON3Ydw0kQ66/ETFKq2+sYQ2jkLk6f9ypWnHxKRb
	XHkVjIhRhq92sB3FP3UKq079nJpv4x+MhcVtxbhuACfgKn8M5+qsC9JSgqLPKUdGj8fODIMb98m
	idSOVqjSQJBln8QQ4OM9TxYhmhItK2IlwllAOPtASrADWj/4muUJm8ToOu0pPEYo/YnM9TDIoEG
	FTBtzixb4Tk9npMPUd1u3A7SvUMzhhgr8lWF+eW5kzdNXJegBK2vxYM=
X-Received: by 2002:a05:600c:8b67:b0:4bb:e1f0:1fd6 with SMTP id 5b1f17b1804b1-4bbeb6fbfa9mr140712355e9.4.1796520543629;
        Sat, 05 Dec 2026 17:29:03 -0800 (PST)
Received: from legion.. ([5.43.81.125])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8a92sm14002820f8f.19.2026.12.05.17.29.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 05 Dec 2026 17:29:02 -0800 (PST)
From: =?UTF-8?q?Adi=20Kadu=C5=A1i=C4=87?= <kadusicadi1@gmail.com>
To: jic23@kernel.org
Cc: =?UTF-8?q?Adi=20Kadu=C5=A1i=C4=87?= <kadusicadi1@gmail.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org
Subject: [PATCH] iio: adc: ad7768-1: check the filter index in ad7768_get_filter_type_attr()
Date: Sun,  6 Dec 2026 02:28:41 +0100
Message-ID: <20261206012842.168165-1-kadusicadi1@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ad7768_get_filter_type_attr() takes the 60 Hz rejection bit and the filter
type bits of the digital filter register together and uses them as an
index into ad7768_filter_regval_to_type[] without a check. These are bits
7 to 4, so the index can be 0 to 15, but the table has only 12 entries,
and the values 12 to 15 read past the end of the table. The driver itself
writes only valid values, so this only happens if the chip or the bus
returns a bad value.

Check the index against the size of the table and return -ERANGE.

Signed-off-by: Adi Kadušić <kadusicadi1@gmail.com>
---
 drivers/iio/adc/ad7768-1.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ad7768-1.c b/drivers/iio/adc/ad7768-1.c
index 75e62b872925..73df88ebfa98 100644
--- a/drivers/iio/adc/ad7768-1.c
+++ b/drivers/iio/adc/ad7768-1.c
@@ -907,15 +907,19 @@ static int ad7768_get_filter_type_attr(struct iio_dev *dev,
 {
 	struct ad7768_state *st = iio_priv(dev);
 	int ret;
-	unsigned int mode, mask;
+	unsigned int mode, mask, idx;
 
 	ret = regmap_read(st->regmap, AD7768_REG_DIGITAL_FILTER, &mode);
 	if (ret)
 		return ret;
 
 	mask = AD7768_DIG_FIL_EN_60HZ_REJ | AD7768_DIG_FIL_FIL_MSK;
+	idx = FIELD_GET(mask, mode);
+	if (idx >= ARRAY_SIZE(ad7768_filter_regval_to_type))
+		return -ERANGE;
+
 	/* From the register value, get the corresponding filter type */
-	return ad7768_filter_regval_to_type[FIELD_GET(mask, mode)];
+	return ad7768_filter_regval_to_type[idx];
 }
 
 static int ad7768_update_dec_rate(struct iio_dev *dev, unsigned int dec_rate)

base-commit: 27bae9cc834c13108eb5f362da8f3fa5904a4955
-- 
2.43.0

