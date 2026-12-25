Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798201021;
	b=EP7LqvE7l4KKC7A05sV11q9dJVycwB8Ti6h/QuRbqg/pn/RpHNLO5LhHmENtTDoeOP7f
	 P6Cz1c5NiePeon7wPFBnRvef/NJhOZ0IZXpacPC2iXqkr7R4Y2J/9T4fP7jJGsii3B2oQ
	 sagzLlnM11PnLp8m2VGQ6EjXHGsylQ+EufCmdqvkSDxT3nMs8Ee5gNOHGSRFSEETrMR0o
	 D1a7xyVVxWFmUIrxJGYfM9Bkv+hVE3uj6VpJpLE/sUF4wvTXhKwBcarXzZXL9qQ3Jva6F
	 2qblLxW8bmL0xU5aJwPw1JXvgHDxWKlMNneqqHUOZFmiIc3a3jW8V8a1iBeWmLQ8ASw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798201021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=2UIdewZjRr87X556YRh3F/lV+XeQXGw6zTwy2ABKRcg=;
	b=NrbW5IH68dJ0pU9oTchQey6kdS3PmYtFeDftJ1JDaLD8ndSWvBTNZTQmiv8XM0qJBxXe
	 vJcx3+ENnc7Ua2SxOZO42MGHPqfBEU1gcj0PDkcEZ/4g07v/iXoQfbqkKGWDhPHW4xcF1
	 nuuoNk6Td2aMTUiQJL6mX1h40fejsk3StNks8hVJlhzyV3eIUL8vEvSu1nQSRMLONZ02g
	 qI+PKxl6lC22uQI6ZAbmCyhWaWzPU8DPKXThibpPugByLQAMe9EKyjlOWqVqyG77pqimM
	 NlxbEWLXQPT3WU+Rsdw9H2Qbk7iMgBvC4/o85OOuGTwZ6yUM06NDbFIecdy5x4s9jnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2QynW2q;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9DBE606A31F
	for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 12:17:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9DBE606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=D2QynW2q
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f7c08fa3bdso4785165ad.0
        for <linux-iio@vger.kernel.org>; Fri, 25 Dec 2026 04:17:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798201020; x=1798805820; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=2UIdewZjRr87X556YRh3F/lV+XeQXGw6zTwy2ABKRcg=;
        b=D2QynW2q3lR6aGT5emG3tO4YYO3p1+Vd96uN0391ky/kp54sWg/Nc8gZ577hr/VrPF
         K3IJODcxGBhIg6gTE/QVqQhtqaUInnBogQB8tPLm8+2l1Qhyw8JuJPCu26TcswPTk43f
         JpN+XgTvKA+1h52CxlhvXGmz0zSEffUW/EoLHVi/pKGiQa2R2RhJY6nE7Gje2HzvWmEf
         amcToB5TDZlcIzA4OffRKESwF9uS7TqfR2aucCXYdSx9ojviAb2Wfb9eCbO/jnJ9Vquj
         s7Fcn0p0/ftat2+7DPSniMq9p3W+LJeJOXw1Gge7nDx76srl5RROGj5qHrVBBB73uvrd
         b8fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798201020; x=1798805820;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=2UIdewZjRr87X556YRh3F/lV+XeQXGw6zTwy2ABKRcg=;
        b=uRwfBi4xDcwFA7FhtBr5rmj58ans7xwY6BM3G9KgRujBh+GaYyFEk+vcjoHShm4m4L
         rBaB8Pupqx0uCiKEcIjWirCkHnASfTurSMz0vtnk+R7pHxMtHbnIUxwqgTjP6Cq4ru3L
         vKmF1SuQni+chN8dlrEsfJ+LueVnpavHpIb7jTvFaD+helVbkGZ/5OHu3zRqy7Z3zPBB
         bPkAHAJ4ib6LMKkdUKo3C2Jd0k2Bt3meFFeTD75xXMugqC42SZt1v2Cl46sEUET7HClA
         P8lGsEAqQYFYWI6aDsiEeawgxPD0ez+0wAnO9rXjzosjvQy/J6DnCNVtm0dP0OcpjH+O
         edZQ==
X-Forwarded-Encrypted: i=1; AL+hErH6Xy/KOfa67gk9p0yEKOh9mn2MvZHDAFgPZ2g6U0B/0t64Br93/FmXCyC5RmMUEBwct8kmuZVnJ3Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uHV5raaFkwqH8PwL00avlExdsjKRZXBhzzAQIl4qxTDdRDbk568
	1pdSmMSSh7LlKi9G/AWKCMWiVqdjfYIfkCezvebb+QWfslztYR8CCqSw/C6jpkWTnXRC75ar
X-Gm-Gg: AZFdTZezR5FH1Kna3bi+95Q5/132iTNT0ZG37VFxrNl4CNL+JgoMVN16cwOmXyOHDrd
	3f3Er4qH/eUAXZxTPamR88hw3JBUbMMOCZs8Ncv/KxvZOKuXspUcXPskfJHyVNg7F6ANYGHiTaB
	9/NkA1Fs9PhDg148cVYMyedOizgThbqFuGG3wAek2Vc1ZcBfJPh1APFRNCSQvSGPRwQ+V4ccxM3
	PVOoPgKNI7PORZSGoRvo63cmeOFUC+Qmpz9ieXsGavwrxpjcVLDdlfPUToTw8L5+Vo42QWRaPMj
	Ux5t1Hgu4pFVsg83wWTs68JwRO/Er2pUXl2Yn88cVKkPt4pGpFesR/b97SstQPpRgN6PW8jR6I+
	/GS2AJXeCidN4n7IBK1FjOVIi/bAP3GnpXNTUwJ5GcuTc1lAU9eTlcLieQ0snnZH+soCH6KHoOH
	XwFZQNyzHTiKjYsb8ryWfHovLTbCW4J08obwcz1ZLOAN2QjgAHccT8ctrotAx/QXE/fP7tH7tDs
	FM6LaPOSS1OL/yQqs3U4VK1VaHBf4ZCbxMucyGIbwImSu9Xv7zSBzcZALanfQWudvjG/r5B7o87
	0MovFq5j+zZOjPNVWrkOmtTzROXWhfefVox8zQ1XEd+NULmJwtdxR6OgIkmRP5SPy6F3P6M7eVh
	lAAX1eZ8RWfgTTDvcpIZ+ZJ55tiSVz6UKKeYuHmAH9A==
X-Received: by 2002:a17:90b:5606:b0:3bc:1581:1bb5 with SMTP id 98e67ed59e1d1-3bc15811df6mr3955427a91.65.1798201020268;
        Fri, 25 Dec 2026 04:17:00 -0800 (PST)
Received: from zhang-vmware.localdomain ([171.83.83.139])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b060bc78sm32687020a91.6.2026.12.25.04.16.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 04:16:59 -0800 (PST)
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
	devicetree@vger.kernel.org
Subject: [PATCH 0/2] iio: imu: Add support for Bosch BMI423
Date: Fri, 25 Dec 2026 20:16:39 +0800
Message-Id: <20261225121641.64137-1-zichun.zhang.dev@gmail.com>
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

This series adds the Devicetree binding and initial I2C support
for the Bosch BMI423 6-axis IMU.

Tested on a Raspberry Pi 4B over I2C.

I wrote most of the driver code myself and used OpenAI Codex and
Google Antigravity for coding suggestions, code review, testing
assistance and help with the patch descriptions.

References:
https://www.bosch-sensortec.com/products/motion-sensors/imus/bmi423/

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
 drivers/iio/imu/bmi423/bmi423.h               |  14 +
 drivers/iio/imu/bmi423/bmi423_core.c          | 276 ++++++++++++++++++
 drivers/iio/imu/bmi423/bmi423_i2c.c           | 117 ++++++++
 9 files changed, 442 insertions(+), 1 deletion(-)
 create mode 100644 drivers/iio/imu/bmi423/Kconfig
 create mode 100644 drivers/iio/imu/bmi423/Makefile
 create mode 100644 drivers/iio/imu/bmi423/bmi423.h
 create mode 100644 drivers/iio/imu/bmi423/bmi423_core.c
 create mode 100644 drivers/iio/imu/bmi423/bmi423_i2c.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.34.1

