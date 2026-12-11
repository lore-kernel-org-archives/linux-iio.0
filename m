Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797020871;
	b=baxbSbORG1s62XGol+Q+VQeMoUJmEWCduyeBsVsAx3L17gmsLOtqgpvoOnyMVqKY5byB
	 OKp+akded8cF/W+018jvDSJnucZa59IgQcXej46zUYbrvfayOj4F6zBDsXZQ+aHRyRmnE
	 wZ4aeWstaj1PyTiQefInmqVSSHZvmu9SxJj+Y9vuRTK5McNMGTTUBeMsaDb5fAT/M5lEb
	 m07INESCzLpkVtMgbtBPKIO8Kj5oeXmhMXRKSe1z+U9HwSgO9Ogj4SjPQYJjjyg5dBmfu
	 /z9s047NVSx96PKU9PITQ6jepSd1yOx9BjFBVMOs1JCBzKcSlhrGo/AK7Ho8qF8lOEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797020871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=az1j9WIGwOxBR+QfKjJTZJBhJ5Iyuv1r2qc8TaEvmH8=;
	b=ZhogFQZ2AKE0svR2RwyW7WFwgNju4FM4NGsgT3+YGJsYx56YGZ3nTRn2rCIOmoo/GW7Z
	 kJpr1YF6s/zj01UklIi1mm1sZzhFjWJd2182WAkKD8AFE9eUCsgZbIGxnmKuHvwQHXSNN
	 gb+w7vrEXmxdgLaCxr+eoN/8ZvSlYF7OHUnX7ZYDY/TRs37ZuxnKa1QILs3sudiX4teqj
	 sGScl6Nv7FsnMhPVb1GNer/2XIHaSPUJ9K+DWoOjcP3ggtNjdDPJP4zybDjBO/8ppAWSd
	 3/KgSXFr+JHnhvXq9TxNkVP4lISPFYvyaGkHXFu+Vb53wBXjiQAjOGOqVGku5sztGfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGfkKNll;
	arc=none smtp.remote-ip=74.125.82.48
Received: from mail-dl1-f48.google.com (mail-dl1-f48.google.com [74.125.82.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ACED606A32E
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 20:27:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ACED606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RGfkKNll
Received: by mail-dl1-f48.google.com with SMTP id a92af1059eb24-1b61c698e77so75855c88.3
        for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 12:27:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797020871; x=1797625671; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=az1j9WIGwOxBR+QfKjJTZJBhJ5Iyuv1r2qc8TaEvmH8=;
        b=RGfkKNllkDWV1Vy5pY3HgNnGEE4iPG9jcW7clqgVwpSoRRGAYbUmj8JmYsdf59u8GE
         7xsi2k9RP24wVsElRJNHdWGbIi/C3HzuarcpoF4kwcAFF7A/zMVp2yuc2ZQVIeXvAR/z
         Zw6nzwnn8TmNSdU6wNBLxwRT/GG3lEzlfcgC/IYPMsbY5sOa/wZw3OgS2qPjrfxsdC9E
         LYS1ioMCg3GTHGJyJikGwNHZhi1sVdUraU9AQh1KFR227DU64VKriJUnEroP5Czsdu/e
         Am8QjYxHhBwV89TDdVHYQHLynpmRU10fnDQsilzPJGy80YVsw7dTXvRyvEB1I5H+j6ff
         nJbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797020871; x=1797625671;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=az1j9WIGwOxBR+QfKjJTZJBhJ5Iyuv1r2qc8TaEvmH8=;
        b=x0I9aS1fNgFhFUZCILPOrxIGFMfBkJkhnAD40iPA+0uwTshPAYWKRL9siQi7dVf8Ym
         iKb0GGl1TOIG7wmxEVskqz5c07UW7Rm5Dn8fKMIzne95WSpm+JzjmRvW0KzkrjO3kp0c
         8p4kLNZkJbn99aCtOxzKCX7Hw6PHhOKV0pmvnrYn+Jts9WtgUDDu53ysWJhTaz39ykJk
         UYuJ3COuxqKim1gQwdbwGGaBVWakpvcMhdhT8tRIbICiTFCqWOs+4HH0pbVW+Vh/7ihf
         2dHND54koqLaQnUkdpah2SVbBVbBJbDO5qMSwqk5V3Yyl0Uykv1f5vQH4BDCfo6y4Y5a
         loLA==
X-Forwarded-Encrypted: i=1; AL+hErFmiT0ALpIuBLReK8xfAgc3PmMv8QllDeJpqSHJGarOR1G5XASHZpZv6uZV8NU08qYFrc3cMmtF1B4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXxjXRzdR4MdM63iJubTm+GxGt83GqIYfmCGqRuFhLYKDa5poD
	yiGlHc+yWPAtDCkWww4+FosjDilxT0mXnXxt5R7Xn3/9su3CvUo5p2t87TlJevLmcWg=
X-Gm-Gg: AZFdTZcL+ftSVoeEBqd2wJRrBNeC0AZ+YBEcEBI5kc4DSp5c5z9GBdpeY6vWkHm/rQA
	AjSlXNv78b+qh4PVQNJhWQ/LLbXGD7WYsi04Z1F/SHRmSEuDx0SSIFcgSrf5EnDKAP2xyMDzugU
	ZnmAXV5G+ff9S0pf7UzFQsWVYhlleW2v/rON4LVfjSISFvRWcOW2uJiJ5LgZaEMBmlZCxpu+q6i
	V24eyjoIM7iiIQi1vQf+W+1goFGTXK+YZOQuxIW+1rLjuLBjbZUzm22uH1h+JH4tEv15V3UZ+q4
	ZvHngapwtvq+WDxbAg46p+I0U5K3ryY5urhJ5XdZ6wXiDbEd1+KApw/po9UA8mTfwsh1DMWaoL6
	UZD8NU/R2rRfdrqGkRs52iPjqjQ6QqDCanUb3bZLJQ7UxFXpFQmJtqBg1depROsosAq8SbtPMsL
	qBb++aymy/8AUooGsbvxRwrtFSyyHVxkORcU58LIX1Q4xGsuD6ktxdjT4QlhyLUngLi4mgZT+4X
	lSRoqLQmRCbvrigYP7eISRVweFe7S3QeCuBcgV6zISosMf2n70IdDW4QDGUYAYwpr41lRmziZoC
	I71EHuiaSwvSaQ4ARaUHTjXchZ0x/azxl0J5JWJDXSUB0y9U0jakzHZ4BfKBEEe3fnqxBbZPntD
	TIDwPnfs97plmckbVcvVCQ8PkDEsSeQKlHZU3OTdlmoMsXSWpkkBAHUdiE2DfwVNXHKvMoT4FZV
	aegsxJGmAQiOE=
X-Received: by 2002:a05:7300:828a:b0:36d:cd5d:d809 with SMTP id 5a478bee46e88-389f47d1e9bmr125499eec.1.1797020870438;
        Fri, 11 Dec 2026 12:27:50 -0800 (PST)
Received: from localhost.localdomain ([2409:40c4:5c:8fde:4ca4:e194:67b3:5556])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f391737fsm1033362eec.13.2026.12.11.12.27.47
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 11 Dec 2026 12:27:50 -0800 (PST)
From: Ayush Kumar <ayushkumar2.0ds@gmail.com>
To: lucas.p.stankus@gmail.com,
	jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Ayush Kumar <ayushkumar2.0ds@gmail.com>
Subject: [PATCH] iio: accel: adxl313: fix out-of-bounds read of sampling_frequency
Date: Sat, 12 Dec 2026 01:57:43 +0530
Message-ID: <20261211202743.72134-1-ayushkumar2.0ds@gmail.com>
X-Mailer: git-send-email 2.55.0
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

adxl313_read_raw() subtracts ADXL313_RATE_BASE (6) from the 4-bit rate
field of BW_RATE and uses the result to index adxl313_odr_freqs[],
whose first row is rate code 6. A chip whose rate code is 0 to 5 sends
a read of sampling_frequency before the start of the table (6.8 line
numbers):

  UBSAN: array-index-out-of-bounds in drivers/iio/accel/adxl313_core.c:291:27
  index -3 is out of range for type 'int [10][2]'

and sysfs reports whatever precedes it.

Return -EINVAL for a rate code below the table.

Found by running the driver against random register contents with
UBSAN enabled.

Tested on Linux 6.8 with a simulated chip, with and without the fix:
the file now fails with -EINVAL for those rate codes and UBSAN stays
quiet. Not tested on hardware.

The patch was written with the help of an AI coding assistant (Claude),
which also found the bug with a test harness that runs the driver's
own source against simulated chips.

Fixes: 636d44633039 ("iio: accel: Add driver support for ADXL313")
Signed-off-by: Ayush Kumar <ayushkumar2.0ds@gmail.com>
---
 drivers/iio/accel/adxl313_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/accel/adxl313_core.c b/drivers/iio/accel/adxl313_core.c
index 6dc918c4a..d9483f57d 100644
--- a/drivers/iio/accel/adxl313_core.c
+++ b/drivers/iio/accel/adxl313_core.c
@@ -648,6 +648,8 @@ static int adxl313_read_raw(struct iio_dev *indio_dev,
 			return ret;
 
 		ret = FIELD_GET(ADXL313_RATE_MSK, regval) - ADXL313_RATE_BASE;
+		if (ret < 0)
+			return -EINVAL;
 		*val = adxl313_odr_freqs[ret][0];
 		*val2 = adxl313_odr_freqs[ret][1];
 		return IIO_VAL_INT_PLUS_MICRO;
-- 
2.55.0

