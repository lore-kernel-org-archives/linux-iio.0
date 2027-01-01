Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798812846;
	b=MCmmEieLd09tA5PmGYz7F/WnfBjXOB8+GZf3PGAudndEn4gPbWKGzjSFFT/HeZiQ56pk
	 1KOpaT0urq25Jw46C2mN+H4WGUcXyB69bZ6vEnP+KsFakNu6q4KwEjKFUuQ2KuTXl0QYh
	 N8X/wny8DpSEGp+TUJrKfW/lfouAbmvUzI6EIO3+PT74jRcm0iS2+5TiKon7jpJx43AA9
	 AEbQ4/DqyJDLt2e6f5LsIp3/bqWlvCMTvTDKpP9k9RILoH2LLFSnj5wNgctiL2/m67H8N
	 98ZMMHCJIVO81MkyQ2pijWKPxxndbgGZ/ceKmIe/aaxoKcGpDnmZg//ZwtIfeXM9K1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798812846;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BHvYeGELNXbtiFuRlKh7/v7x4ElYw+pecuv/3/lujII=;
	b=2S6+wsdsy58HG2LRnmmTFbs+FVMvKwhbu4rwZ4ndRm1rNa42BW3t417cFW35R6S26GmC
	 Rb+jLTKKuxSCKc6/LF+rLSQNvE2IoaS2s8zwWL/e5ono1m2AMruhrFkOWo+YVM/6froCc
	 EEGJGSO/xoegFAD8sCfurd0P7H+lHi0B+txxKqDbqvVMmJ0MWdPprTGRb/eIfQWygNWbN
	 yO2xh+W7j43iLODfBFD29zKc/230cltABLm+1XIhJM0+h1vfK+2LpbjQcNwkfVs71gH2r
	 ET/ypq3Ci2auR8YaiND7ETbEuSknUIq/VmT/XgG8NP42Ocjb/Vy8eVxrhTndjCHAXrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viEsTg6I;
	arc=none smtp.remote-ip=209.85.216.44
Received: from mail-pj1-f44.google.com (mail-pj1-f44.google.com [209.85.216.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800AD606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 14:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=viEsTg6I
Received: by mail-pj1-f44.google.com with SMTP id 98e67ed59e1d1-3b9c2ca9474so3985469a91.0
        for <linux-iio@vger.kernel.org>; Fri, 01 Jan 2027 06:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798812846; x=1799417646; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BHvYeGELNXbtiFuRlKh7/v7x4ElYw+pecuv/3/lujII=;
        b=viEsTg6IAbdDEXK+UpMUuiAdkKUznk0M5jg84QSV5eNFJ8k7zZTF7X+zmuaYvNMg+P
         qlzn04yrACQFO7I68Sr9y1UO5v4EyAcAcU95WgaPQqMkiKKi0jCUuqn+1PzNI1L0h3fB
         af/lCteLjTXYSk/Bc4fncBHnDJFNRWxZK/WUFveNrS9ErbzLT2557BbB2OfF2efxxgqk
         gmZOeF5RVoZaY9ggEeKZ+hN+RzSwIqhXPX5Lqn9+7eVsSunTTymj2ioLhunWXcaJwpI5
         mLqaOisBWDC3wDyOkqZM7tHWLe3ctQVDgtY9/gyC6P+txuA8HmlLT1u9/sTzjmEwg1Na
         T+gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798812846; x=1799417646;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BHvYeGELNXbtiFuRlKh7/v7x4ElYw+pecuv/3/lujII=;
        b=TVlPL5g87y7sW+shEwc8dM2AQBeDwoqGGKijEK9WD73286BKAGSQRy5QkvM2IgnG58
         VkO8FjEN8DnYrOrs5UrnhJm71CaI2C7YANoOU3yNaNfXHZWOUWhS/k61MrK23n84+nXA
         lOr1st98DaOcuuYP1e+rmooAvDqILrUCXo4eRzoj2odPOGN9ebae4POxzEcJN5yJFDFt
         6Jbxap12rRngKTW6zoUXIabmRLqfpO++8rSC6Ub1JGlm9RlOtWyfEGR17kAds4hy58pn
         EdK7ZgCI+tu3HrKge+q9M0XYMfDH6O+xoJfOXW16dpbBgHxmRqkgnp1ZKWoECk/DMilP
         /A3Q==
X-Forwarded-Encrypted: i=1; AL+hErF09sGbvCyD7xJaoaw3ZPMw7yd/gD7O+QuMRg0fBJWFew1SKakhMFXIWrOQEpHqpInGOblLBUiV+Oc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGGrt2b6sZSgyLk3Q0rWzOLxTxutg1oKMbMSaA/suPBFBhphAz5
	Niy7vrzzJYhetuWP1YsJsha89DCYJsg0kPdPEX/W+xHb3X8j0BUKgQ3O
X-Gm-Gg: AZFdTZevp6BF1KI6t5D2P23JXRWyEVC+cC8aQiUB/wrrcI5w3rvpRLD223LrQw8eNQu
	7sqNj/JjIpKqtPgGnqh+Qkx+HoaZOZHy6VjrwXy/5P+XOrMIrVWTt2e3vxwUkYB+1IMxc6Hz6Ge
	cvrhQSrfV8ZCG0v+zIZKtZzvxBJGHU1leQUoVretc2pJcRAXHhloa2DF4Liy0K+CTM2FISV4LuD
	/1LLTTzFCk0Lrq7i4/hAV2rdLR0pg1+5ayW7fezu5vNls+gjX7BB/M58PlFlP+LlNy+1/Sx8Wsb
	d+WjVZrBopF245HbURVzTwEVXvGC5IWs98bDME0zERs1RLoJpI7GTUpW69ff3uoDDQOUxzbMuyG
	ixUt8usSFkLKmN3syIufpoitw/i986Nw82OQH1ns92guJW+0NlB/NpVwFVA+8/CHYaKlThuH6xk
	wqOkqd1LzprXzRxlztg43oPNJHX55jSaHmZReVGRUn+su5dTehp1oeQIuXfQx7R/X6Cj9v0+fyR
	qw1xT/3dzl//d4rtA+4hqeyZlL1pyMgMSzt4WzqFaRD8j7Ba9Ngpg78ec48rJcjaCwg1Uo0v0sh
	DDCmdprPJdkUV0gnqfwjvmzZwyzjCbeVzF9vD3D5zesYTggxtfU1I8mW43nkQDRn2ARr9LJXVcm
	ynIV5bMF7q+ebUsn0XTdyu5ij6vw13jIa/xD+gTL4EzAsSkwsMr1ATNjgPh2BvAn6dT4LK23y
X-Received: by 2002:a17:90b:478f:b0:3bb:7487:6390 with SMTP id 98e67ed59e1d1-3bbbb48b57fmr18941910a91.17.1798812845885;
        Fri, 01 Jan 2027 06:14:05 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([89.167.172.7])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f2460984d9sm28131955b3a.5.2027.01.01.06.14.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 06:14:05 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	carlos.song@nxp.com,
	rjones@gateworks.com
Subject: [PATCH 0/4] iio: imu: fxos8700: Preserve settings during configuration changes
Date: Fri,  1 Jan 2027 23:13:52 +0900
Message-ID: <20270101141356.66-1-carsonwhite060@gmail.com>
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

Changing the accelerometer scale can silently change the sampling
frequency reported for both sensors. For example, after selecting
100 and writing 0.000488 to in_accel_scale, the frequency reads
back as 800. This series fixes the control register restore, keeps
failed requests from leaving the device in standby, serializes the
transactions and checks the integer part of the scale.

With a local KUnit fixture in QEMU on x86_64, I exercised the IIO
attribute callbacks against an in-memory regmap. Across two frequency
attributes, eight rates and three scales, 42 of 48 combinations
changed the selected rate before the fix and none did afterwards.
This checks register settings and IIO readback, not physical rates.

I also checked error paths and concurrent updates, cross-compiled
the driver for ARM and arm64, and built DTBs for boards including
the Gateworks GW52xx and the LS1012A RDB.

These changes do not change the advertised scale units. The test
values above refer to the base tree, before the separate proposal
to report acceleration in m/s^2.

Coevon helped trace the driver callbacks. Codex assisted with the
analysis, changes, local tests and write-up. No hardware test.

Carson White (4):
  iio: imu: fxos8700: Preserve the sampling rate on scale changes
  iio: imu: fxos8700: Validate the sampling rate before standby
  iio: imu: fxos8700: Serialize configuration and sample access
  iio: imu: fxos8700: Check the integer part of scale requests

base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
