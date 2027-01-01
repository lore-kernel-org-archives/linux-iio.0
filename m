Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798773591;
	b=fOPV9GXHsKusQMjZ9B/VGJ1IGwI2B3BgXicgSGiAxyr9alsGxeoguaZg6WseXNtE6l6Z
	 ylHDbIuSc8ktYvomvacb9sBmpCbBO+qF0g08Tr8if6YUBMurVdLZiaUHJlI8H44IpnBj1
	 1SFUVu2eXta1oA2ZDKYK5FXJop7EU5CKo8uRsCwp/LuhhCUKGHmHPvm++av0WOP7+1N0E
	 w6+ooyNrVO5zdp/mKGu4x53axlEscEMlSJ+isEp30ZTb69R89Z8iX0PLva8or2NlVtA3X
	 MVYK7k2bCpbnvmSRvOXypfpg8piXyU/RjECX1t9LyUZUhN4XBm4g1PsA/Gxn9RWMSOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798773591;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JuGgpp7RrM7SJaSmlwWjM4h7OXuZIAc9NTHIH9q1hpc=;
	b=IDkHaT20SFZO8lG6k4K9bzULxJVHEinp8U0pcMJTNqaSknDNgw/JW/RJ0P3orrVY1TlR
	 utSg+Oos9XIfKuXEj0dH+5fsl0uezIcIs4zsuVJbyzlQPeFq3au/TNjSnFrwi48HqLEEY
	 vRIbnWAMFevqKfXZj/wXVA9s9rKJjvgqPOtel3EwMzhQeOQZfIz/7TbnsXve5RajYty4C
	 9dPAIZX0E+0O+suljSTm+53lc9Ww4l9O18NqDdKf1ItT/LY8NeKiwr6YBzzbI6pxzECwY
	 jVEmvbUFJPE1h0o/5GRwl0onAcl41SnCFpGGhVS/R+7jhdiNImMIlY5152oayctU88w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3qmNhsf;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14024606A683
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 03:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14024606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K3qmNhsf
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3bc6a363646so2148177a91.0
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 19:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798773590; x=1799378390; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JuGgpp7RrM7SJaSmlwWjM4h7OXuZIAc9NTHIH9q1hpc=;
        b=K3qmNhsfa+UJ2HhNI7G1Ns00ePn/+TFTiIX+fku90acNPquan06jEP8eSPrVqJ/Q/9
         hEDFZQxkfBYbMuT30YrYSMhQbELg0+Jv/aiezPQ5gnj5DaW2lJgqFzur1aZWT50FVHRr
         o8sbZ1FLhBFszaOwoEb9qmM8xv5OWmtbOjQXUPw/fiUPw9cGnGiAatGBltIp1VXDR/W9
         eIGWlMQWcMyOAy9SXO+558c0S2UM79A2CYHJJCMES/9sehWQdzsce7tbU+F5x1u7PgDY
         /lLENLF0Am8ERskgWfYW8ZTvi3st3QokULwt/7b7XsnJRPgJ8r8BJW82bXNCbbxRCtDv
         0XCQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798773590; x=1799378390;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JuGgpp7RrM7SJaSmlwWjM4h7OXuZIAc9NTHIH9q1hpc=;
        b=GwMAg+Qz9R1I84ZwTgp0jHwO5jn97tOCOPXiEFG1nmHCT51PN7wARThUE+GmcuEJQc
         wIbhbgXHEPJYxVXcJB5xlR/eTZCRm+OfQlTM4JKHjo0AbYtO3oLAYbm9xeg9R0fC5bTc
         HPu/GlroiWAlIFrxGCwuiH501YN8RiNZXdxvZE7ln3jIkfRQbHklB9hFMmsq40m8NosH
         066Obf19e0sTY0b5+92CMm2pzsYvHs8fwrUl1oqBMU7ewjIrioBzsTzlfi7wzRa5Mwdh
         VrF7yKHpxJ7LQl79dv4oAuWcrulAQioKJy1NPEDkgfp+wDnqI348Dzw5ogHvFH1yYoAU
         R1rA==
X-Forwarded-Encrypted: i=1; AL+hErHjBLPXswMXOuYR70ktfiJR9toslZMhnC5wBLZcXuawB+h1h5dXNIERazhsSM7Co274wAVoeaYzwWo=@vger.kernel.org
X-Gm-Message-State: AB4q+uHLlx+KH0I9al6VnVzbX03ydLvl4sCCPUxxolA+NEB1hxEYiDUQ
	BXC1W0BXTGZfIjBVK0hYkR4nxDY+KRUwdXFk/AYj3zszmWPPMQGCgkIV
X-Gm-Gg: AZFdTZdlzJlpsY+Xb6Nl4mqwN8K179kvtmfuXJLM2hVmm1EGF+KDfj9P/kU2JEWmRwW
	fp6VNAjVYxQzUj+wC7ChmtdCMuRI+Ue90uJ5iPi7rbzyGTdi/TLl0RJbqy/te4iKJB1Tbu23yjQ
	YQf/XkaUJhm/Vv4jlJ/MDzDKsYWn4I1s3OgUczhiEg+SM/qCXPKP6EsQJUrryRkUHyL4NxX4jIW
	rtGuPJKmMWBT/H7bwl/3oMVVr0x48MHEI5ZPInososmfK01XTpYSrayLXvD7Yc3uQsMZJvWC527
	swGb+adC5SviWLNvhZuAA1+R5RivWuXxCWt1FfFAoXnIA7Fkw2e8HTI8l7V/GKCcylzwS3zUQEv
	b1TcMSwPgTFt6oBNMzzgiwNSQSmTdoZLxKbGQyHF9NjS8b++45L4WTIHzqgGBGCSF8/EnLdU3+5
	eN1B5NBG6DOFahlCx00nwwf1Mkmka87GUNEeAQFMGCeBm+bbnDXcqnlkFlrZt5jJAF3hMyoUlw2
	Gzl1DFcOyHOAgvbSpgfKBZ65fds2GfhgYAwsRrDih4cwGnljGvdgNkcRbHnB4rp9lZWe4UZlZdC
	+t4JozdkKRjIa8/7V2bTPEBe7X6AOUoYlKMDf14NvgJOJ/nsIjpRrWLQ28ObrY3E/n+zl01QWJt
	JnUEd2MbUm8sxgzihOq80MeDucT5k5dztDcqMN6uAwQu5LDe0gUi0jhVrUbbD3sSOswi5x/llF7
	d2WPuSNMWH23xU/KBraXSY4kH/GEAStOi6e9Ii2g==
X-Received: by 2002:a17:90b:3d8a:b0:3bc:2e3c:b7e3 with SMTP id 98e67ed59e1d1-3bc2e3cb8a3mr15873907a91.56.1798773590319;
        Thu, 31 Dec 2026 19:19:50 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9ae221f3esm68360175a91.0.2026.12.31.19.19.45
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 19:19:49 -0800 (PST)
From: Zhang Zichun <zichun.zhang.dev@gmail.com>
To: jic23@kernel.org,
	jagathjog1996@gmail.com
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	crofts@kernel.org
Subject: [PATCH v3 0/2] iio: imu: Add support for Bosch BMI423
Date: Fri,  1 Jan 2027 11:19:19 +0800
Message-Id: <20270101031921.26689-1-zichun.zhang.dev@gmail.com>
X-Mailer: git-send-email 2.34.1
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

Hi all,

This series adds the Devicetree binding and initial I2C support for
the Bosch BMI423 6-axis IMU.

Tested on a Raspberry Pi 4B over I2C with an always-on supply.

Changes in v3:
- Add missing header includes (Joshua Crofts).
- Use unsigned int for register values and the chip ID
  (Sashiko, Jonathan Cameron).
- Make spacing consistent in bmi423_configure_imu()
  (Jonathan Cameron).
- Make the 2 us delay after I2C writes unconditional
  (Jonathan Cameron).

Link to v2:
https://lore.kernel.org/all/20261230042634.107495-1-zichun.zhang.dev@gmail.com/

I wrote most of the driver code myself and used OpenAI Codex and
Google Antigravity for implementation suggestions, code review,
test scripts and help with the patch descriptions.

Thanks,
Zhang Zichun

Zhang Zichun (2):
  dt-bindings: iio: imu: bmi323: Add Bosch BMI423
  iio: imu: Add initial support for Bosch BMI423

 .../bindings/iio/imu/bosch,bmi323.yaml        |   4 +-
 MAINTAINERS                                   |   5 +
 drivers/iio/imu/Kconfig                       |   1 +
 drivers/iio/imu/Makefile                      |   1 +
 drivers/iio/imu/bmi423/Kconfig                |  19 ++
 drivers/iio/imu/bmi423/Makefile               |   6 +
 drivers/iio/imu/bmi423/bmi423.h               |  13 +
 drivers/iio/imu/bmi423/bmi423_core.c          | 315 ++++++++++++++++++
 drivers/iio/imu/bmi423/bmi423_i2c.c           | 136 ++++++++
 9 files changed, 499 insertions(+), 1 deletion(-)
 create mode 100644 drivers/iio/imu/bmi423/Kconfig
 create mode 100644 drivers/iio/imu/bmi423/Makefile
 create mode 100644 drivers/iio/imu/bmi423/bmi423.h
 create mode 100644 drivers/iio/imu/bmi423/bmi423_core.c
 create mode 100644 drivers/iio/imu/bmi423/bmi423_i2c.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.34.1

