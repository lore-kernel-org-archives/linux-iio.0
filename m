Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440667;
	b=VBCyRvEdOyCX8M8pRihIfzmOhay5wk3Cs1ypMqMYbNcAl/xZln0htzXB4/nI3Cp3g6UE
	 6a1IuwBoQ4qd1SLhAn4pPScRCH9/9/NbuPkkaxyxDMslXzThDMsi5uCh1LorXTJvd2Xqf
	 YYwHkIKj1NQ1PP3B5QxfXrJTHn29XynIpoIHzOUf+Wq0FAUsnTPD1cvDscz7BOPwShUL/
	 LRYC97ClyjT2/T7uF97X739V2sl+nFnaaN1hbXvfNTUPPd0kWvicw6G12OcVKAhZkcEL/
	 GcBhQj1kcO00Vpd3jeNqJJZjv08RdLesdwXaH54qOj0/55s5EvzlppGVT/MhzFsgDAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440667;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EomV8svlCQPprta5dzZVergNSs8rsLtzdAoulF3Ijvg=;
	b=0oUByV7rtRvecGHAf+/dV1BsYsXGO3gRsZcca2q5qBCTn8Rn1+xrkHaq9o7CsNYS0cjp
	 Rjz2z0V+Z2+Sf0qjYYVs7mafsnRY1sZXKIleeqnqHitAgVh9NLbSyfQqYsL+HXx8fBVSH
	 nXcxEErJOuj7cc2x80cJ1kciOo8LJRScjspxQktYpl0LSBjerPLg+pl+RNUdJLjVD/onI
	 +Fy9NulnIXidH6dqBdD1vhQLSHReF5mBIyL8O+eMhfgFeLERdMQNzmqtreJIV6P1NDnPa
	 46wKjxnr+L/dm8wSDRStC+dsVLaS76fEwn1yOr2XUgbhwqli3t9rogx9D7JEfL10Evg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHAeLGWE;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36014606A327
	for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 17:04:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 36014606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EHAeLGWE
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8b271e573adso1216247b3a.2
        for <linux-iio@vger.kernel.org>; Wed, 16 Dec 2026 09:04:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440666; x=1798045466; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=EomV8svlCQPprta5dzZVergNSs8rsLtzdAoulF3Ijvg=;
        b=EHAeLGWESnaw5MfScHAjtMvFDDsjkteSB04171aNfWR/7yciv1tZhEtt0bw1345+59
         NSJi+Mnbi1/Q5e3Y4K7Cf6magIjnETocD5qJ54fAwxjQjZW3ZkGCjsJlfpE6xNGgFuZn
         O7JHKLhMl8EnCo5CG3CQj3OZy0RSJ9YFlLdS541fJ9PVAPg7BJwdKOvQEXlix/NWoWb/
         w5r+oE4J24tK9gRHvpnnViZT1JywtUFXZRwbJXxcIZIbTf9mZHZa5yORxP9imPFJ4A/v
         SZjuaIeUeoWBkQhQpWx9zUfOL/ZrRgbB8zx2av0XDkz+cETqYbwFEvLQRvgotROVU74H
         16+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440666; x=1798045466;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EomV8svlCQPprta5dzZVergNSs8rsLtzdAoulF3Ijvg=;
        b=2G/A+tOcYwDi5P/nKHxcJ9DvAQBYBWshZsul1o/sSVTKFaIW1zXyETeGh16uEii1bh
         BSsmdRgqBu0Pt3d5TGCEkteJipLpR+rmcm+qKQKyz5uHG1bpCxSXRV2LZzy/NIIhM+Hd
         Je+yOYNDZk70SDC5PZdoNKM8qkfo6OQ8Bn8YjQvIWTGLCtrU85Wc4wC6iJSHzksaGIT6
         6URSMmUBhPlpt4GFYTBAlPeyvEEI4KajDyYptmMdZfHK/BcVj3Zdy/OI4PQSp3uWZrL2
         /4hJEqtlATanOimi4sNE83Pu1eDs1yrabIZ/F5oLUYW0SYhv4zn99B+992JZGw100UpK
         QOxA==
X-Forwarded-Encrypted: i=1; AL+hErEuuo4E51vTJTZE93GqwtPC52TAhuhDF+XF+OuTyE7zTRDraxceQUxerZTaVZo+luqCsJ6wA6fUnZo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEYtcCaRqENpWNBmpb8cfnxvvsFMZMgaY07GQMVdfBFUCNvM440
	Ry9FoVcf5wxoesGlLEkN6J4jgw55Vl5y1jDQjIk6gfCUmWucWEEwow2U
X-Gm-Gg: AZFdTZdVUrZIuK79rbHM5b5SWgnOY2Ke9W/v9ZI8cizOcYATeSyOe+BPuWYbN6D2TeM
	SkzK0wybUZyD9vJppJ4fONdf/tOCD9XUY9gQm7F7VjfyxgUANNNqiHrN+IhyReO0epUvrauA93+
	IiJlS8Nf8WuC+ypPxvjtUSFQYwMXWJ9pccVfsNm9dxPyRLiwAj9ErPI7oWPC3LVStx9eVd4bq6h
	WBNKCp0dr6rCXL6BRjo3CcFtQigFyMnFXNMp9mjkv/Ynp06nG9v3rZANqOcHpAmXhXOs4D/25Pz
	TQdh8pK+0Zb+JQmEUcJzL0ijiAnBh56NHbxLgiIlB6Rvothd5+Nbt0VtK0Qn6h54m/9yeVkAPGv
	bBXwdPbnRBI7oquFxBUAB0FqtBwOsb69ozX6XGYkjXWnLYI9o9pRx8y/tEj5EISeE0bqtn7jUEO
	VjZi60i28onP3gX9P7HCq2arWS/XAXk891+x/V7k2abwexq2/SXoIj26l571NVTGBzsSRT44FLJ
	/jB3BxKaiZaa0j2o1XttHJLxR/Wb5JCD+Tnr8nERpEus/d5+YgL1Q7LsvFuT+KFsyaZrdbDMHj4
	tbJXq/nm9uIPGKOx67zCISsPN5TFWqO8BTqhN+ATcu1Q31lPNlBcjbbu0+yMAY9zTCkIywLggB0
	=
X-Received: by 2002:a05:6a00:3405:b0:8e9:3c5c:d588 with SMTP id d2e1a72fcca58-8f09f022af4mr2555690b3a.6.1797440666286;
        Wed, 16 Dec 2026 09:04:26 -0800 (PST)
Received: from omarchy ([122.186.156.30])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef79703a0esm6022679b3a.17.2026.12.16.09.04.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:04:25 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
To: Marius Cristea <marius.cristea@microchip.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Subject: [PATCH] iio: adc: mcp3564: Set .have_vref to true for mcp3461r
Date: Wed, 16 Dec 2026 22:33:37 +0530
Message-ID: <20261216170337.202936-1-vaibhav.chahar26@gmail.com>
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

In mcp3564_chip_infos_tbl[] for mcp3461r value of .have_vref
is set to false whereas all *r variants of the chip include
an internal 2.4V reference and have .have_vref set to true.

For known chips adc->have_vref is set directly from
MCP3564_RESERVED_C_REG. However in case of unknown chip found
err = true and mcp3564_config() falls to err branch and sets
adc->have_vref to adc->chip_info->have_vref, causing probe to
fail with -ENODEV ("Unknown Vref") when using internal
reference.

Correctly set .have_vref to true in mcp3564_chip_infos_tbl[]
for mcp3461r.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Note: Not hardware tested.

 drivers/iio/adc/mcp3564.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index 494b5d1c13..4ef3a3965e 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -704,7 +704,7 @@ static const struct mcp3564_chip_info mcp3564_chip_infos_tbl[] = {
 		.name = "mcp3461r",
 		.num_channels = 6,
 		.resolution = 16,
-		.have_vref = false,
+		.have_vref = true,
 	},
 	[mcp3462r] = {
 		.name = "mcp3462r",
-- 
2.56.1

