Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812869;
	b=hRvcCrloCpZaIskyX3Zg0SVE7sCL8BXrMhIcqzGOV9VAvDIChQpYG2EECBbs8xb8ainw
	 yiapy1jSZ83UwYJNcU7G//ah2WvdgD4LnIHGfG7IWbQ3T8tRPe3kCvDC/U3Z7dt0E5hjL
	 dHMyna8WRjlHJZ66tXEVdMgwLt0QmEeUz0MB4ug7ThhplRTuGuFlbLmrho4rMHhusfT6+
	 0EnQFp5VXXOLs0qrv0z7Rv8A2LGgButcnPWj3HlCi5OIK7B9CN0XM8BEhOBZlAbUbR1gm
	 P4jvbpyxEU9HvYuWGPmE1buxtEbb8JpSWcTlI5Swr/JWSAlifremtKFaq93WsawVeEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812869;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JdO6MTfuqyRiYADfDGSHhI6omsBHwiayin+q2MzKz/M=;
	b=HKN5GDsLBivpDzHMdFAJu3cjakeZjDoGJGw/hGRt9ljzNxBkSOvL7VleBLY41AqA8lYK
	 jyOJ4iJEPcfN7HaIquTi70CWLwwdUSRh5oyjkYQZGr1Kw01aT5myl71n8oo6Iy1AWtssY
	 9nJrLxRsnhX7TgymTmsVKxZkSwN99DXlOHQvdvmFxq5jjHFKYLRAQfWDGTnsGVIUVACKK
	 9sinTlm9dCFnkxv6bvivbfwN6I8ZBJR7/DjdZETkFdfanQEjnYc6ewklZ8fD2eMgJgpc1
	 PF/ifwaOd1setwLn9qgrhviCiItHCMf9WpjOoP6KI98BoI2nhl0kHnhU/6Cbf3BhFsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otMIN077;
	arc=none smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2694E606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:14:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2694E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=otMIN077
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8f262056765so4287448b3a.0
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 06:14:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812868; x=1799417668; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JdO6MTfuqyRiYADfDGSHhI6omsBHwiayin+q2MzKz/M=;
        b=otMIN077vAB3rD+oXHKDHxqxDfihUbwT5VHR6MZq9DXIqRxvEQtCZozNiVj+9wMUha
         eSfc/tI5vdmdaKXTz7iI9/fHcEeIlAwurYdXck2Gk/esog+oOQb0r7bf3PdIs2o8beEH
         pyzPsGnNWOUtI2g2ZPrJMmnnFxa1AMyx7BtKtvynGca+2czQOORkFXHPtOW5KzvK2TY4
         V5Nb1i0o75U8xLoJqS9wbACZPiT4lhE8j4B3A4JeqfDNw/nOecyKJPjKGcQf6TTmCxSA
         0dHG2VDd+fOH57nQ0A3ewZqsfRiVJG1PV2uB/xYfq3mMQqcuBohi8uikanFSq9MA+RgJ
         y9fQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812868; x=1799417668;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JdO6MTfuqyRiYADfDGSHhI6omsBHwiayin+q2MzKz/M=;
        b=p/71WscVnjp0o6FZLWuj8U50lDr59GD19mKbsuEA3tOhU30oqjjn2aTjEfrWdz+3sk
         MqO9qn+VgfPKwG81XfqdpCL+6Vw8ezrpYAJkauexMt0KzT3Z6L23MJNSkYEuvY6Kaf0X
         2kvTZI89r07fnCN6Nq5tkocoHh237BQuWTd14IgRl+4eC6D31HrrwCUHd209oEDjm0D6
         BgxfkLZ1U/phom6kMktac8Wcu4WNpaIpToNHKsXkJWTiJ68F6ggx/7CfPO1pG/iDkIew
         pdyRG0WfcquWwtTcW/jlV0Ox3KnwHrZzvHNhj49BwQH8eh0Sc8iO8LxbVSEPulyWO8hi
         BbKQ==
X-Forwarded-Encrypted: i=1; AL+hErHVu15PEd8LIteMkgNePbV+0/YN7FfrDOXmtOINU/iNRKnw36b4Fdoh0dMEqkMuMf+O67xhImYxPLo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEzV2ApniudFe4t3GcUtPYp834D6lHaRhdTL9dezGieJMlRytLj
	Ri95aaU/0D7PSYM88PzzNX+3IuHTj7rPpWAoSFjm1kHhQ17iXskGwUD7
X-Gm-Gg: AZFdTZeLJSfkRhLC4YvpklBEzXSHde4NtDIrF4DDnXAF7KngvMTNjso8OECQliXmpMc
	BCRacJLuVwxJshpDw6pMvHFPJ78huMnvZ7FygdidtL/m9oDi5rELv6QYtfhD75uOR6j1ui7XPBK
	BMfidXDGP14mEl7/88Ef8X8tPfWn/xuB0hRW+e4g5sa40EA8kxwViULbCndv6vipqL7h+66tFgj
	A/CHiLQ26VcQwvfUQWjckliJwqXhpg5ihSL5nHRY8Zl/rbrlOZ/ORV6i2KDJovCl+0/pLNGTENT
	oXH5s0v9+sYIO8QfN7t8QHQavgtZO5W0RuEPrHB0CdVQh9LPmb7tQoAHutLY98cAgMoQIMzDs2p
	WEHnD4MFjRlAa+TisCcVv2cCA7dIMGON0cZewt/sQwDKUSGC2amNuP/l5ae4Wnbsfz9BVb+G+5b
	U0e9mUok5nC/6YI25MXPFkuqdn4kGRfPquXoJv+IeJLpLYJYUJ6ANVT8/KR3IhpJ01xMUHB4lnL
	nja87MDLJ5c+und9f7BkvLY5Y95BVOyyEf5UM9huoZneO2wBrlazoNIZr8KO+EdTflRLgALBOox
	6v9hdECaXWMtmQiuzpVQZJuRNkdjPZ7CRxYjQmz4oXYZD9JJT3gAQi9unspftT8ho4jWvu8v/3o
	I0nrtFueHxG9Lrp/NONk8G4kCZyNDotcdjvSx1ff5hQRyl2LTEbEYp9J7rQlb88le4aodHVlV
X-Received: by 2002:a05:6a00:4185:b0:8f2:3761:80c6 with SMTP id d2e1a72fcca58-8f274e210f3mr22154707b3a.48.1798812868583;
        Fri, 01 Jan 2027 06:14:28 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm28131955b3a.5.2027.01.01.06.14.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:14:28 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	carlos.song@nxp.com,
	rjones@gateworks.com
Subject: [PATCH 4/4] iio: imu: fxos8700: Check the integer part of scale requests
Date: Fri,  1 Jan 2027 23:13:56 +0900
Message-ID: <20270101141356.66-5-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20270101141356.66-1-carsonwhite060@gmail.com>
References: <20270101141356.66-1-carsonwhite060@gmail.com>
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

All supported accelerometer scales are less than one. The write
callback passes only the fractional part to fxos8700_set_scale(),
so a request for 1.000488 selects 0.000488 and reports success.

Reject a nonzero integer part before selecting the range.

Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
The IIO attribute test now gets -EINVAL and observes no register
writes for 1.000488. The three advertised scales still round-trip.

Coevon helped trace the driver callbacks. Codex assisted with the
analysis, changes, local tests and write-up. No hardware test.

 drivers/iio/imu/fxos8700_core.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
index 0f313e836..e2c0d47e1 100644
--- a/drivers/iio/imu/fxos8700_core.c
+++ b/drivers/iio/imu/fxos8700_core.c
@@ -581,6 +581,9 @@ static int fxos8700_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_SCALE:
+		if (val)
+			return -EINVAL;
+
 		return fxos8700_set_scale(data, fxos8700_to_sensor(chan->type),
 					  val2);
 	case IIO_CHAN_INFO_SAMP_FREQ:
