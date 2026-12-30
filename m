Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798604812;
	b=qkbjff4NP7h644OoR1Fcpp8O+vQTcsuUc1qS1kimgEUu8eNV8MI0hhzvyjaz0H728dP2
	 OnF+yvFTtO3SdQfIgOAHllnEnOE2jKiIrHL4Q3YVqUtVjvFfWaIbM9mHdd4jhEXdqQ60b
	 84EjU1nMNxBEo2dcHv/9P//d92yn9tAcsoerzXME15P/Skd4ihKdTFsDw8zpLFFj617qr
	 lmnShqgpnpVzWcFDxKi/bPfI1XfD2VuvI2fcwrA6jEIBU3VGaIqxjSA4bYFqweGluHU+L
	 ronz3Ph4k2B1/mqWpYorsy235rooDxdqGYMUidDC4A9Dh5Op+/FL/EaR9E17VREPPvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798604812;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=MHTb2PqQi6jvb+nVYvSJV/E6ffoFnh6S7kLHx9OJ/5M=;
	b=fwKLQEDNVQ8Ak4DE/+rJuxAbOfLvLzoM1pSdfOFpt8/9gGs5Z4tTcZofaBHHZRT+39/y
	 c+FuaL8C6/k377HYWD4tmiU3KKJ0+puaF8HboQUiWXns7w13YtSAnaMKeqqCgc/A9yaPN
	 H3BXWzSeX5jDD6gVYIXNCfbDwEkYUTUlwCoeFZt/Q30gWLrk8RVpITAHNUCwKFbS6faY8
	 MqtmTnypLztADFqdzcUgbsddqjDv1ucgwFTkXbnYR7Ov6gsHlwUIglx7HJ7tavJaq1f6M
	 6n1hJ0EetGaBvQXjmBmtLbhGh+2IL7HyT3OVhUoJFvdLuhRQcxAdO2HLb61rwHV2XXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="L/V3o3SO";
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A379606A335
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 04:26:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A379606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=L/V3o3SO
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f743644693so38458045ad.3
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 20:26:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798604811; x=1799209611; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHTb2PqQi6jvb+nVYvSJV/E6ffoFnh6S7kLHx9OJ/5M=;
        b=L/V3o3SOht13dhT0ypgFqFT/mGtfToq4c2+jmf5/gfmvbNJYzHAxxlADn2qc0GFpnW
         WzLDBo/Y3NVUyUllnCvieNZc1DOccE/p+f82yKl3DvnmV3PW4H5A5qJVS0EBsJhQ2Ytn
         r7DpFIgZ5HkgZeI/ojV/a5sjofjAB8m7yfB1TQ0xN3JTy5wi6knZzFV/5tgVIulpMS8Q
         KfjtUKX+IhBwpwBnQXENfJTiCNRcRz57PFWjA/qdDAFTSjPr3/+KwK1qyZuZgTYBv1Jo
         W3gVQtvJOHQv1afGdRvYu7Oh7WbBhf46ueoLBQsJqGCkERQguWvzylD0T6UisQtbC2MC
         U8iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798604811; x=1799209611;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHTb2PqQi6jvb+nVYvSJV/E6ffoFnh6S7kLHx9OJ/5M=;
        b=suzLJqByE/g9zh+3OQ+hL8+QZeHCTwh/QEVCeYw99yLdUkqPnaXe3SjZcTXBAAu9G1
         gZQr84ktdjsKRgrJKK17jUXdodCGsp0YTjrD3Bq2mEbRmmx9qI4rgAmutnT0DO+S365U
         YqAOlzsDxTcoNzsyoX5flLrSxackN6zdC66YslJq/TuRlN1C84WaiwY268vwkwd0mgwD
         g5yqNuB7C01FUamF+LqgvQ0/Nu4j0m2t5iXNetRab1oX11KBXdvHKvvPIFTXrZYnV0ZZ
         69y0w39YKyRkSgkB0uGfnyC4Buaex9jXuXenOtgCGRIZVS6494yTkCJbB+yA6UkBHDHi
         RH7A==
X-Forwarded-Encrypted: i=1; AL+hErFkbGiyZi+CnMpia71yxSOghzUzt4QsQY2WxFWCb+HemCmn99tfm5kp0/4J0KWDVUEc8h5ChyzvHLI=@vger.kernel.org
X-Gm-Message-State: AB4q+uGVV+9K/SZBNf9t/BLZmM7wAUL96qPkPT/6BP9KuJYg5/hRi7KF
	AM41VNpeYZ35nLAZdX2mjZJMU4yI7cNRpZIqn7DxTPdneFcmFru0FJCt
X-Gm-Gg: AZFdTZdayw+L1xTZqokgz22AKoHYaTO8jSwg2tjyz5NtWbZx5trGjj1TbHFQyIqHM6e
	YpCJy8tzN58aYmbLPCOBn5bfu2qV4xWehezQdqCyoDczuFGy2yrjFekbrH0w0mO7megwzdJhd/L
	I2uzFV2+69ejN/JS8hGS1kYdmZGGzS68bPhioMIYSUOixi3ALwlVyPLwhZF4IrsQJHmhI0Jk8j1
	lC04Z6T7rtgDB9PtGrE3hIaFJNaIx+loLCTLit9Tt5bBA0EFbR+inuEaR/hbza9otMfccSaRDVh
	6N1XVp3VLBMumnJGGEzbdr0mRsfrklf6MmCxcgPzWPYhD+9TlvI8AP/qdgReYBI8sAZfwt2R0wX
	9QbLCYMV7KzXyT8OULUdBHZDuFPjnqqMQdJpnHch5NlIZ8KDG1nt7GG5G1+aOhqihaX4QSflGNL
	bwdqJPteP6T00QT3xuBwum6dYxzHLBat0NiH++7NsaQ3a2IBCBDBpkye1LRB3Agoa6uQIdRUj4S
	o3PDTbCVL82ZzRYTUste4qUQVgqXooIAYTfsUSshKRanFHBlJm4HBEX5jXE4IDVnvJBVn2FGFlX
	7ai3JJ77uktORS60/41W3eJPq6Z3UHTPlBggoE3/KYT0tyYlju9UXw65jleObT5ywfv4gPXZ8fR
	MkPgzvEcWEKdY1kqzecQSWSlBZdh1xIEDUPkAEnfvMNj9RuZWbBpyaUv2Jg3suLScOq/3jU8i5d
	sdBMo0fKxWrd9m
X-Received: by 2002:a17:90a:dfcd:b0:3bc:5867:9cd6 with SMTP id 98e67ed59e1d1-3bc5867ad81mr8807219a91.12.1798604811161;
        Tue, 29 Dec 2026 20:26:51 -0800 (PST)
Received: from localhost.localdomain ([171.83.83.142])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3ba0f1dd4a6sm57114051a91.10.2026.12.29.20.26.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:26:50 -0800 (PST)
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
Subject: [PATCH v2 0/2] iio: imu: Add support for Bosch BMI423
Date: Wed, 30 Dec 2026 12:26:32 +0800
Message-Id: <20261230042634.107495-1-zichun.zhang.dev@gmail.com>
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

Changes in v2:
- Rewrap the binding commit message and collect Krzysztof's Acked-by.
- Enable both regulators and allow time for power-on reset before
  accessing the device (Sashiko, Jonathan Cameron).
- Remove the redundant sign extension and document the sample format
  (Sashiko, Jonathan Cameron).
- Improve error reporting for boot and configuration failures.
- Check for the required I2C adapter functionality.
- Add a 2 us delay after successful I2C writes, as required by the
  datasheet.
- Report soft reset failures during cleanup.
- Reorder register definitions, simplify error handling and remove
  an unused header.

Link to v1:
https://lore.kernel.org/all/20261225121641.64137-1-zichun.zhang.dev@gmail.com/

References:
https://www.bosch-sensortec.com/products/motion-sensors/imus/bmi423/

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
 drivers/iio/imu/bmi423/bmi423_core.c          | 311 ++++++++++++++++++
 drivers/iio/imu/bmi423/bmi423_i2c.c           | 132 ++++++++
 9 files changed, 491 insertions(+), 1 deletion(-)
 create mode 100644 drivers/iio/imu/bmi423/Kconfig
 create mode 100644 drivers/iio/imu/bmi423/Makefile
 create mode 100644 drivers/iio/imu/bmi423/bmi423.h
 create mode 100644 drivers/iio/imu/bmi423/bmi423_core.c
 create mode 100644 drivers/iio/imu/bmi423/bmi423_i2c.c


base-commit: 0531f18b3cf9074eba0455214951a50fda55ea2a
-- 
2.34.1

