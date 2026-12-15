Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=CVq13rgpxRBuprFHY0N72nWj9IMhYoD/Z7/ax82Q0sr5gfGGThJuWH58sYI3l6d4geNp
	 hKw8FGdhv6JbkEWSSVS/o01dxOnZxMtqxOyDmKsMNgZMNpmpZPKNxstMxR+v6BvppWdRw
	 osPwLY0syf/NR2tlAlOPzC5MBd/Y3iPoUV3R2qcH4g3l0KyZfkKKh5xpU0iPudxVEshiI
	 gb/8T7gmpXDXDvfQnc03QfouVE3cr+SdJnwodk+qxfo+RtAwBT+nHPwnTBd1m3Unigo9Q
	 9MtukgMrftY8RtuNfyE8xsWae6Fl7KAU/o8IH9jlNt+EeBGLgfPKIoR8KcjOEPJ1MZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
	b=HlP5JVPgx4F+zZB6NfffU5+8uAkRIvB2hwx+Ft2Qu9ioQ7QmGG0Abs5doqABqDmxhFMg
	 YPj1lJWi+WUuz2gRUkDG/UQqeeyt7DqwHns59umhQCmlOUHqDKgknK4ql5HqugBeU4/np
	 WnWbYE31Gg1wBHTV63mXWiyzmtzDPbd9z1tubrOBDVO9cdxH64pBbzarsKDOexjqmWtkK
	 jeukUeFVwHFMCXA5ww4L6lPjDkV5xx+Bh6INxoA9p68O3bkd0WiWRVjAalvUmtymE7tD7
	 kXwKcIUDS52oQ92wjS0Q8Ze8zRbfpXYXPhS4bgETUeTX3U/3svDKyqHcbPjm/RatYtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EF8606A6B0
	for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 15:44:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85EF8606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=f8iJRejm
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c527383d51eso152619666b.0
        for <linux-iio@vger.kernel.org>; Tue, 15 Dec 2026 07:44:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349468; x=1797954268; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=f8iJRejmde4pt6FJs2jWx/RlgRmJVxs9eEmZE8qccx6VR+Pq3MmB32pIF8YgO58vY4
         gYY3RAYpjr0iLv0r+vOpJgaZceP2s26vUp7opdzx1tiQU1RBsoaPns3YV4rcAQBUqn3a
         0YskpvWQcUb/gh53/7t6PZrpcrrxHUTdkd0+e0INwOnscxT0xm0FqX3+cV4rTCFIQq3m
         G5GcfUcpw2HnC7jUZ7n60HlurT/l9IcLdhm6k7NB25GKB80uR/PoVaDqT5YK6Lb/GFnu
         M+VFKpKqswmUTkIAHDT1WVQmg6lGlLyu2hcGf9erjGC2noF7eAq9HkHb4hzOd19EkHWx
         dXPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349468; x=1797954268;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=DONRUAyUSZQOmCjXL4nOVzVVliV9n2/8LdPxhLz8Brw=;
        b=PwRi4kTD644enGCU/u/ZDdvWkLWeVBVOaSBmYJG98AX4w3TJsFJU3tCtQNQTYRJspF
         I4fFtZRGBW2k6/oYSdviwNSJq6lHy2aRyPsmw5B9tsJrQWLptw9apUfWjfqEdHweYgSL
         qG+FPhfRa7TCTPx6frTcQ/biCK5/2rZrRV29IHQR5rpazhm6yAE8+4ATmIkpE6G1rO95
         ZJgUtdZXSZrNx2QUwwcjrhwYYvhKqo6iCXcBU6MEdCMHsYiyZVhhrg0BCBhtFx3/LxIj
         SDztK6hq4Vj/EQ+ig1hYCB7bm/DUhNrGA2gf/cs6hBp02RSQnIrjlivfgWn7hI14oA3R
         WX3w==
X-Forwarded-Encrypted: i=1; AL+hErEG9zL7zVePiFFd0HE2/gIfD79zuSeBPIVHxlbk2eFD6XSDhWtcCvxpIBfj0ZYFIKNK8uyWsi0kFoo=@vger.kernel.org
X-Gm-Message-State: APuU4Z936r8YFvYJ14N2lc7QS3APCiKkOB0QXYAWNs9FjG2LZRdOFcDY
	/WalqqrvZH4ngoqvn7A37ZiHsegL5LapQs2FAK70jCrLoUOqmi19q4Rf/YqtXpTlo24=
X-Gm-Gg: AZFdTZfG5xuSp8EPxjDurCf1oTRiismZUYXA9wGs1p7La41hMgd5YNM8myi1BLeKceY
	+jEMoAbNen24VJ1X5B6Hc0HAttOyNUNnG5txrK5QVx3oTSUWcNBNb9ULfprZzWLEv0g8sN0fitu
	Wm6dxEoP0lQgYdoVRw5a5Ti0ENNvoT3fGYXsELaLhXNGXiVvVEFmrOvIsvW7n//d+sxMGXSQCyt
	1ivBoMbtHxd+wOgp9ZXwdlFSV+Vp9XYyEGuVit3yxcB/QoQjPrExcYyW59BcuzT738wD7RBf2Fd
	g/DeMMxJ7SDQx6oSMFzwaQmQyielSqAKyEIAQTDK/v3/aYRh6fG/MRkwM5XB0rYgvpw8nTx7X4X
	utWfhCG6RKAk1nTActEazuwAQCLUSXGwUU2v01pnm/kvi8HMVbO0NgvP0tKPxtE+5C/9EgUMV4j
	9yj1wYWtlgjDMBNHI3IHJvvybjkVkl7tk0ZbB3/RLn7YLj1QkgSrI94Yj6/x1Vzm//Ub4ijh+TE
	3r351qX0Eipy8WzwCQKEYqBchbpd+MOMg8qnA2aoKwHJSSQmHCqrt27OvpfAnMT4bU/dsdV/OA+
	1HNIKqUcXEe04q0Fz5VqJPSsSdvX4rj5wcXlWJmXgysfV0S1y5GiPFClF5fFJVgcBLGySEvPggQ
	Fb2XjxMXB1JRaveraqPk820ubu9wHBOd2GY/eVjk=
X-Received: by 2002:a17:907:7813:b0:c51:369a:4263 with SMTP id a640c23a62f3a-c564b36c68amr185150266b.10.1797349467919;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:15 +0000
Subject: [PATCH 05/11] mfd: sec: Add compatibles to s2mpg1x meter cells
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261215-s2mpg1x-odpm-v1-5-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The meter cells of the S2MPG10 and S2MPG11 are created by name only.
The resulting platform devices have no firmware node, so a driver can
not find the measurement channels described in DT.

Create the cells with their compatible, so that the MFD core assigns
the matching DT child node to them.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/mfd/sec-common.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/mfd/sec-common.c b/drivers/mfd/sec-common.c
index f8525645c730..303ef1884bab 100644
--- a/drivers/mfd/sec-common.c
+++ b/drivers/mfd/sec-common.c
@@ -43,7 +43,7 @@ static const struct resource s2mpg10_rtc_resources[] = {
 };
 
 static const struct mfd_cell s2mpg10_devs[] = {
-	MFD_CELL_NAME("s2mpg10-meter"),
+	MFD_CELL_OF("s2mpg10-meter", NULL, NULL, 0, 0, "samsung,s2mpg10-meter"),
 	MFD_CELL_NAME("s2mpg10-regulator"),
 	MFD_CELL_RES("s2mpg10-rtc", s2mpg10_rtc_resources),
 	MFD_CELL_OF("s2mpg10-clk", NULL, NULL, 0, 0, "samsung,s2mpg10-clk"),
@@ -51,7 +51,7 @@ static const struct mfd_cell s2mpg10_devs[] = {
 };
 
 static const struct mfd_cell s2mpg11_devs[] = {
-	MFD_CELL_NAME("s2mpg11-meter"),
+	MFD_CELL_OF("s2mpg11-meter", NULL, NULL, 0, 0, "samsung,s2mpg11-meter"),
 	MFD_CELL_NAME("s2mpg11-regulator"),
 	MFD_CELL_OF("s2mpg11-gpio", NULL, NULL, 0, 0, "samsung,s2mpg11-gpio"),
 };

-- 
2.56.1.987.g2ec0ab4260-goog

