Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797335088;
	b=jsEO1UVRW/SycLDb0A0ouxcEn5TftcNqu1ZfYs1wJLjhPCsHjYStN8koyfqqjh6XN5FG
	 CoqTa1RBlPwFFIyAWw7h8s1ZAiSDsXIG4AK8d15yqayIStQo0Z2MTlv3jUDfkuA5Ra8GB
	 ti5ADI5YVahjEZRBSGEfHCuHkD2NH1QJyjxBjhoUA8mrGKruQDXpFTLOKFYjwQfAXLyy/
	 /ou+9L5zHHJapXNZurfeh1GFu51mMrXwpgOrXulPG69Z2nEzgUl1qxuJ3Gn646HeOvlb6
	 +CQhKXom41+sD9kGb3Um9eF/btMg3XPphDWJ+JihZHfcnNIFPjFkcHJFzE1M5nQQhLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797335088;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=13i9beLKU+48REGleN52dPjgKoWBI/qz5EXtxDUoEcc=;
	b=kGSkgQIXODhBKzEdPpUkf18kD33PvPpojZcE9Wl1O2LEdyok4CA64ZF9gkmltJSpUvAY
	 WK6/xLLvlZzyeWsn04R/GVBduOa5QO4oIDXsstBokdnsX73o2SzDdZX3RaNulbYShHtl6
	 GvlmU+fUZk63qw1GhbmLbBLGy8WnVFA6Jh+JfH7hActtKvsOsypM+hRdLQ2E38oM2QuB5
	 y6A85pbx6F47x2OyE4UT+ITbYbS8m4ypMTzpbRVsVXuqeW5lmUwf4qI3T4vMRHxfsGBpV
	 BmrIG9CRI5r3CAq1DmzAU6LIpeedbXV9Y50K/Tn51EnqNHWg/YjuZyJvB6ZzhqGnmDg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLFATuXg;
	arc=none smtp.remote-ip=209.85.215.174
Received: from mail-pg1-f174.google.com (mail-pg1-f174.google.com [209.85.215.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93573606A327
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 11:44:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93573606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLFATuXg
Received: by mail-pg1-f174.google.com with SMTP id 41be03b00d2f7-ce15b24ec2fso247756a12.3
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 03:44:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797335087; x=1797939887; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=13i9beLKU+48REGleN52dPjgKoWBI/qz5EXtxDUoEcc=;
        b=gLFATuXg6wJgbBkUJTZyJ/4jlHHx45pb30aJnLV0waD5xbkRBwgYz1SfJsnOrESa11
         ttfgPVdMLwYQ6A2KWrC2i9YSefqxmoklprguboOJpWu4XxUdPz5elwbNRxGuqJY8Cn/a
         SHgLsdSov9WB59CyhbcZfi9RuGVulbzCUjROz+CQf4RRHbSeXDFfby1ECSsSdjLJ45wq
         dlCX8LuU8O88F8Rtu3begh+rUMYhdQSthtvPjXN0ygrmtQsJj/lQa6fKK5WMNp0s/GfJ
         +qCyN0FzVsy54WJX4/wvaSTql1QX2mtrmA9nnOCDc0LY8XiIwsy73IooW+RokvyzVRwC
         z5ug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797335087; x=1797939887;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=13i9beLKU+48REGleN52dPjgKoWBI/qz5EXtxDUoEcc=;
        b=FHoLGspFDUvZq3vX+7dqyRlG6TgGO58RtdfAJ0npwvC+yCLLOhFU2ImiJ/bzrEXV7y
         VMjnQFQPInLi90ddb+30TUSCH7DWSa+mpaItxlRyT7GBfSEkgtb8RItZ6J9efy7F1+Hv
         /7Og+J++RxqR5BQK3C3D58CBxJC5meyPk49Z714+fOVfAmRgsabENntUupdfPkC8VtSG
         l1xF/QIfbYS0M80woJSHUtsMaaPeBe3AAHNK+cCsz2Ejgnka1+UJ+sqd68LvpveC9lyP
         GegYxrvur8N/EGt7FBwvp0eSpU6SbR3k7r/dd7g8GqFESGyhLot+I9rTgQSkuMnNMKrr
         TOVw==
X-Forwarded-Encrypted: i=1; AL+hErE9U5FwV15Fi704bI1bBjd0AOK53GJ8e6I7CogD2ndn6WKa4IJ+NbObvY+eoIQgMiUXtG42HOs1Gwc=@vger.kernel.org
X-Gm-Message-State: AB4q+uHZdqi0cZq+SIZGZWUX3PyohV/3f9NsJbkenE9qJa4n+XQ0ZcB+
	ODgEjjsU57D8L6bdcx0K+3cp78u1fM1VtTiKPCPF/7p4Auz7+ox6HNGH
X-Gm-Gg: AZFdTZdnV0xC3id9A5WxvYCnXzjkIG5W8h6EjzNTWMyoYdtNBJVAajCK3//Nqam5bM4
	4UEUPIqMC8YnMj2akAkiptmbpVSrvgjBJg5nqfy178lg1FfODQsg1Z1LpSXq4D0Jopp5RYSdS/8
	604KrgvxUdbr303YeWMxUy08VaMsOvnaOU5nmRBXrK1opSCXFAeahVCtdUX1HYrhh2TqMrgJuUn
	QZY7KsHpteE1Xc8YKuO+3VUQeHcn0s6852MIXQ/rF52/7a1agBpSLbdYEn9d4OnAAlsIyQ3I6RX
	ovG1XqoFcMO7zk1oC/upRQ9kwd47PNgr+Qb445wcIfzIUYIOtCFlm5Rai8uCOvMbcQMHl6r4WIG
	6eDnuRjhuvGepv/ZEK5E1cY36aCI+yd8qSu92zv4JVhzred3A+7i5DZeAxcTcX6D49dbk0JtDLe
	Yk65rc5L7CWLRhG8v8k2MuRFiPYq7wVWre/o66UEqk9uP6sUHocLr11qTwXQt5olh0gRCpNXEBT
	87ZeOTJVMS+Wt/ZJk7kdzfeEb1xo4aNgXvB2J4Ne4r9pxQLBe+FRp0RDytOgCH9c/GxrLZSH3Is
	P+BKEar+xkGoe/JucM3WfPaxFfv/DKQ6
X-Received: by 2002:a17:90b:558b:b0:3ab:413:49b6 with SMTP id 98e67ed59e1d1-3b8ea02d6e2mr7856472a91.41.1797335086865;
        Tue, 15 Dec 2026 03:44:46 -0800 (PST)
Received: from omarchy ([122.186.156.30])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4c75sm4676336a91.9.2026.12.15.03.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 03:44:46 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
To: Marius Cristea <marius.cristea@microchip.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Subject: [PATCH] iio: adc: mcp3564: Pass new oversampling index into FIELD_PREP()
Date: Tue, 15 Dec 2026 17:13:47 +0530
Message-ID: <20261215114347.137106-1-vaibhav.chahar26@gmail.com>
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

In mcp3564_write_raw(), the IIO_CHAN_INFO_OVERSAMPLING_RATIO case
calculates the new oversampling index in tmp, but passes the old
cached value adc->oversampling into FIELD_PREP() when updating
MCP3564_CONFIG1_REG. On the next line, adc->oversampling is updated to
tmp, leaving the hardware in the previous state.

Pass tmp instead of adc->oversampling to FIELD_PREP() so the hardware
register matches the cached state.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Note: Not hardware tested ( Hardware not available ).
Verified that every other mcp3564_update_8bits() called in the
driver passes the newly requested value to FIELD_PREP() before
updating the cached state.

 drivers/iio/adc/mcp3564.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index 494b5d1c13..79ad4d15a8 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -950,8 +950,7 @@ static int mcp3564_write_raw(struct iio_dev *indio_dev,
 		mutex_lock(&adc->lock);
 		ret = mcp3564_update_8bits(adc, MCP3564_CONFIG1_REG,
 					   MCP3564_CONFIG1_OVERSPL_RATIO_MASK,
-					   FIELD_PREP(MCP3564_CONFIG1_OVERSPL_RATIO_MASK,
-						      adc->oversampling));
+					   FIELD_PREP(MCP3564_CONFIG1_OVERSPL_RATIO_MASK, tmp));
 		if (!ret)
 			adc->oversampling = tmp;
 		mutex_unlock(&adc->lock);
-- 
2.56.1

