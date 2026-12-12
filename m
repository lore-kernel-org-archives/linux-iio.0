Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797111877;
	b=Z5K/vGDzbDN0UfbZFXcrEf7wfxFMBflevNn6fC6BWg+uxGuCQuljIvsVNx1ZNrw2448B
	 5R7C9L3ri/jmMCvaeetyjHGzuQlmdotdbdpyynWorAAyk0dBwcHOUXi0N/kbG4hjxLll/
	 0eZCYjGO/KnT6EuXdz1jlDTKMXLuH0gMeu/9Yj28ZF1C4pLeBp3fKopMrS/oWM8KLX2ib
	 ogHrJfLp8Hust3N8GzlIEIoXBozMFUlIVhR3W8oMqks6JRONLjf+rydH7Ev/pFUAVFpAP
	 /MNx40Spzc10B4JPdBBs1xPEx0aNi6whT+bGvc+puGY0eLpw51MiZwI1qe1IS7aJOiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797111877;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=YGVEK/4e12Fktun3ux5p0gd6GahZnu1Qd3j/oSlzD0w=;
	b=JgwvE4dyvTrr6QON9L8C7hUGKMj4AUNAl/mRx4IJQ98/qJSGowGRvqRtURuETPTomS/O
	 MblLqNqTDyNR7qw9f5cfwutlzOuFtunJPZlOiXfJweCC0DZgTx+JXwbuqhLs0T9ig9pX9
	 DoaMASonTltDDfvzmvgihrU/34HfAWtZg68oSECYrpKczgypoFi5YtPC6+yr7do7yz+TI
	 /xpnTM+N+QLyCVhtQMpg9wEhWJ5kVZoagXtwYWY2HTod8hwrv8KkqMK3tcVuyfDH5F8LW
	 cnL5HfNKoq2bPM+XFYX7BuDSUA9bPipNWOdAgli4gIx1j9oLMiy6zPHGRweaSbgXLdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNs9GJvC;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F837606A31D
	for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 21:44:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F837606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNs9GJvC
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-387486ad5abso3857419eec.0
        for <linux-iio@vger.kernel.org>; Sat, 12 Dec 2026 13:44:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797111875; x=1797716675; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YGVEK/4e12Fktun3ux5p0gd6GahZnu1Qd3j/oSlzD0w=;
        b=KNs9GJvC/049Bfx5zRmEMrn9mJhIjjeyeFuI68rtXtpwXMaTKeXAmtyZtKcuBQiSHj
         gJ0PH/Yoh4GuC9HiQbQ61m/9hPb6vmFliof9fNtzsKJkeAXmIKBs9KtH+sDyJ95v8X+k
         bDfnJPEqnCJ6d/wn05Ci5nUG13/l8S/HFZBbUqHef6jGp/d+wRbWXvikJI9U6DLV96ru
         UZ13VBIQcXavQMrAMvYdA0CE6VkLOflgQE7Td+qjJGyyoOtJ6aceHiTn92xRLFEPOa2v
         yves8+edgghEsO08h80wjxnEWXGqfW7QKDx8Lfq8i9AAEPZrz2k0bNSXwL30Qy7aFCDl
         dhbQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797111875; x=1797716675;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YGVEK/4e12Fktun3ux5p0gd6GahZnu1Qd3j/oSlzD0w=;
        b=YrigkAPx0fYtUwSz9ZzLQf3qr2SThHrkiXk2JnjaYrLvXuuy+d36cIKT4qCFULjLF1
         qDBx2i+1KDkSVRcZFBUysmqcKBnZIr7H7p9cV14+zUPN0ag0b8OfoadSonoCWsaLYZ6A
         usVQx+PMdr7ilI9LjFFyhiGxMqFC10E/QzLogK1nVdetPABqoDgLVEXocUHqF7pxgH1X
         bufg7nmbItDF1SsYKo6f2wrc9Y4Bl3lasF7osLyHtz8SG/LFuYnSYNWBmrp2YKkUBXz6
         zmzxmeszfwd+NhF8lzabxw170tSTa2DhFo+eR+iLpD/FQpN4BQAnjHMnXMSGO43rGn+0
         PpHw==
X-Forwarded-Encrypted: i=1; AL+hErHIhbDTq/wCNypd++pcNXOv1UJgcwR48i5y7ymFu9Am3k7x8KcnFWy1MATEWBdzN76Vj1qTaviUTF0=@vger.kernel.org
X-Gm-Message-State: AB4q+uHYVp0GkHbidyODsN6/hJHpMhUJiiFpNLf8yTkatOBu2MCqLu+a
	FrUPHDAflLZN/gekQkCO7LELZZdGH7a26nxSO4El8XV5AXX5gSBldVl2
X-Gm-Gg: AZFdTZcxAQJ8AwNuE33asJR3xRUNp04l1D6T/Nz4GMQ6rjGQjbS4ctTggnX2rOxMf1Y
	xqY/ovv/KBbdRgEGkekoHvAvPTZHRRtT985AZS1ivt9fLIIAvJa/GsXxfnUJThN83WMxm9X0YBC
	dKkGHS8gFXS/MHQpPVEags+vMB7lUbHL1bGsXLy6y2eopsx8DnU5I48KY8o2UaF6PzqkASDGEw8
	MjiAtYED+fvg0pWc7VxzKAK+e/3Hh6AT7ph2w+Xa5DhITZ0h45hq8HF4GMSPSgZeSLFpr793jHD
	5Njv86zgPU1nH2Xe8s3JOX1JTKAsx27bBorKLICplVsAVq4faeK1VrlgZQFg/ihUjbmh6P1T87S
	Qm3fbs/t5GfODsigbPNuKROLwGEmndPVEc1Wh5SNPgTn9bA+befUmqx8out/vbkym1YPr615w3t
	kzudbkH2aQtjXVikNC9up+ktosK4xlP8UOYJjIPNW9ySlJMBWOpU8caoOr0fT9TrdL0KHuQPUaW
	CVik8PIqqMdKX0Soc/QMEcISRxYqinbyoR3IR+hu2VyzCKBHzl+GZhCBB7pe+8qByk8IX/ADmn+
	J0u5sAyUObl81wqIpE/YiJ6U5nAeou6lS80xnBbHmePz48yxe3TGwVbHPA5E++FQwvdhcMHSalL
	AV3wFvTOYRStXRSHkKVVIPqUcahArFhR9NzeqZUc0ZuuwGbEOp3yJe7Jivx1LIau1TJPCMjpiCU
	xdpKAOOzywN3jlHdbzhWsjqhMjjxlehgkepbprjAQWrNw=
X-Received: by 2002:a05:7300:6da3:b0:386:a16d:1bce with SMTP id 5a478bee46e88-389f64733d2mr2940904eec.36.1797111874917;
        Sat, 12 Dec 2026 13:44:34 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.237])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f7714a03sm12440884eec.25.2026.12.12.13.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 13:44:34 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: Waqar Hameed <waqar.hameed@axis.com>,
	kernel@axis.com,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH] iio: proximity: d3323aa: reject negative threshold values
Date: Sun, 13 Dec 2026 03:14:24 +0530
Message-ID: <20261212214426.20708-1-kapoorarnav43@gmail.com>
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

d3323aa_set_threshold() only checks the upper bound of the threshold.
A negative value passes the check and is then converted to the u8
detect_thresh parameter of d3323aa_setup(), so writing -1 sets the
threshold to 255 and writing -200 sets it to 56. The conversion is the
same on 32-bit and 64-bit.

Return -EINVAL for negative values too.

Fixes: e3d455def515 ("iio: Add driver for Nicera D3-323-AA PIR sensor")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
Compile-tested only (W=1, checkpatch --strict clean); I don't have
D3-323-AA hardware.

 drivers/iio/proximity/d3323aa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/proximity/d3323aa.c b/drivers/iio/proximity/d3323aa.c
index 1f43c1fed342..b53e21779e6a 100644
--- a/drivers/iio/proximity/d3323aa.c
+++ b/drivers/iio/proximity/d3323aa.c
@@ -541,7 +541,7 @@ static int d3323aa_set_threshold(struct iio_dev *indio_dev, const int val)
 {
 	struct d3323aa_data *data = iio_priv(indio_dev);
 
-	if (val > ((1 << D3323AA_THRESH_REG_NR_BITS) - 1))
+	if (val < 0 || val > ((1 << D3323AA_THRESH_REG_NR_BITS) - 1))
 		return -EINVAL;
 
 	return d3323aa_setup(indio_dev, data->lp_filter_freq_idx,

base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
-- 
2.53.0

