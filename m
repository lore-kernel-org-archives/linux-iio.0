Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787931;
	b=rMy7AwSlPiHyUhkKpueTfCQJCRo5U6/mV3auw8L79bHJJH4srn1VGJVWmyii4bPDOOQ7
	 /50ZxzsCgH7mg1HVQP/l+tSTCNxr847KBQgypCRTW7ipI8LTGTevCEYZWRTpbNtrTXWyE
	 XxVYYSUThH4NSvslDrq1Zhl2eSfcbuI2kYtspHUerIqmnRXMfszF+GtzynhKL/59963Kn
	 QLZH/ORXC6mX2ACcpwZ9+aOLI8/NK///ZgDOMpLS6JNVVTCIBWf0aAKhgmDqYymQMX9x8
	 NiRffM5ojlKHciz30yJZOcBHyVXmVlZGgsW/7nDx8Uwr3ae2kFhXoA+3eVy3GAS1NQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787931;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=gg4b9JieRfYY/wq6pXzYTAoHWJ/vhC2ZvzLsWVCKviE=;
	b=n7rzEjzlSbsDvoRNbScB655/s9otGEZAwjtlQgHtebPZA2DVP5oHlBb9nqgNr4/P7S2A
	 eapLcNMek1x62M7Yd2fO23j0nlen1JtuAM+9gFF3xBy0wIX1F2rXTlyfqxK0nE/VJza+J
	 M4DBq8O59sdhmSvxc6LlyItTsmC5D9h/WTJlWRwNHHMLvrcigni3x8VmoSRvTOru4o509
	 rL70yzfnATDxhNVgtO92g4tdCWHy0fuir/4CHJno9bFNQ3DVk9/rfA7zCEvetkR6uBlUj
	 Qn8O6ULvDYi4deqPgNq844oiHHHcfJCVYUm1hSGpKXN9iVRfBRYE7xTKNXKXk5sSCQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="g1wDJ/xz";
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F68606A333
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 03:45:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 67F68606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1wDJ/xz
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f04b676219so3440655ad.0
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 19:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787931; x=1797392731; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gg4b9JieRfYY/wq6pXzYTAoHWJ/vhC2ZvzLsWVCKviE=;
        b=g1wDJ/xzBwCB/ds7tUKwLJFMeyhHv/GdKQYCjdvnGshPWas2IcwuNFA/J9Q7lwdGZp
         NRdDvcOn2pWkKjUP62Hn0U4/OzgDEdy+TL+T68ISTH/8ZHHIOf2+KZHRhw4hp3H0N5Q7
         iEn8aEhGVd6WHVJDDKEEvOrcQI/XXov3xEI5zTSEKsxXGtO4BYrNoec1LGG6UezxrPTh
         6OxGvNjio/3DWsnH+tswxknroXzHNg731h3wb4gjCRv2ZTPahg98QGnRm0meMorC5HxV
         AF8Fhx+Ppa8E+e7QdL+N0aSIHuSm1h/MlnMXJZ8KaqjVHukSws7whQzK4q50gg7tZ0Wy
         ABAw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787931; x=1797392731;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gg4b9JieRfYY/wq6pXzYTAoHWJ/vhC2ZvzLsWVCKviE=;
        b=1RmXnThAHeupV7O0Nzr+mVIfOGi/x64GH531Jza3tmB6/TtFMU6TtTPbhPAWqnlaE8
         0ptFGU8No5DPnZAsWHiuPBkMTNlTEU70ku3Lak5DgYqIp1UZSYvJl9uZSDZyKnqKz5oK
         Swal1xKGBnpNuc7lT+GaBh/5L0B2n0M0C09Yhvs/hCa6J+0eTpZHaySnZbl4E80w1ng2
         EQpWLSKfdb9+e7ouDPkHXtyS51hybGSvoUPEJI0ru89peIQbXYVF/cBDl9AHBpt+5uVT
         ixI+4Q6YxeIvWuOeSGMDniDL+/WZq0sJ31CRj/s9KSky7U931RfUi+Xo4LAX38t5hFmS
         KDeA==
X-Gm-Message-State: AB4q+uE9f6jL22XZcYs+Styf2rFBiCN/Oz+HV0efwnUsIFtJL0DAnkh3
	P4aZZ6if4RRPl9yIXEpO/wLKBYrex5cHWa7Fq44+guWWF8LOfn1RyHAT4g5m4Nuzt2U=
X-Gm-Gg: AZFdTZdFBPwBXcZ1nx2WbB205ca6Zr8rDgRt++0IASeHdbORTzXN9+UgplTDkaZLOmf
	YKnD+7d2xw5rCTEoz//+PrRLERkBb8IOZ3rgV76pYcsfL0iEiYLvsfG42aS1UA7r/ckYwzQutex
	4iCjdsYQq2ImqRB0j+aa6QDQulhGylvcZoftb3BaSytD5rbZbTYaw+gPA1gt1Sdq3RN2FpHytg/
	gAQfUr9nfr4QwyJjs32zBwV8Ow9Np6kNaMMEpiqmjKCT48LOkBM0cZWWPV7vUyAX0XGQtfqGNUH
	poodszObdc/Oy/dJ0nTHiWECT1pk6UV9o39ICJsg66DI7vV5Fra2jLOSohrLhVKrfpuU7ok/X7s
	3WO3cWd49IiM6X3NJQypkYbruvv4ildfrX9bEAVnrKJC/fQQQ+qGv3s0asgpbG7eVe0mac0cV62
	3uXPq+t8JKPUG7WvatdVkVA9qGIcJjhhtN6gVUzCkQpJ/xCfXqo2/FDiqCpCPBkIsiZ0zev2jK1
	NloZqzNZ4B0uOviDlAvpNUwHgDN+lKn62vgJLw5CW44Y6s9jKBLdcfPgtH9P8zhWOsXUlBFiG66
	5Xt9aDtxrtmh42a0+/isZxC68E8Dj6Yw5jHZkrLKdXve43wacF7GnpxM0yVXPVnrqGpf1VZU7ka
	jAaYGNUCl3abgXRwbjWy8mNC62p2AxV8=
X-Received: by 2002:a17:90b:1d43:b0:3a0:4668:4cb0 with SMTP id 98e67ed59e1d1-3b86f7470c8mr1684419a91.47.1796787930705;
        Tue, 08 Dec 2026 19:45:30 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0db16sm45211a91.5.2026.12.08.19.45.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:45:30 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 09 Dec 2026 03:45:28 +0000
Subject: [PATCH 1/3] iio: potentiometer: max5481: Protect DMA buffer with a
 mutex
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
Message-Id: <20261209-max5481-cleanups-v1-1-c9a76d882c65@gmail.com>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
In-Reply-To: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

max5481_write_cmd() modifies the DMA-aligned buffer data->msg and
submits an SPI transfer without any serialization. Concurrent sysfs
writes to out_resistance0_raw or simultaneous module removal can corrupt
the transmitted SPI frame.

Add a mutex in struct max5481_data initialized via devm_mutex_init()
and serialize max5481_write_cmd() using guard(mutex).

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index ec1b7bdc7..4bbb7a9c1 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -9,7 +9,9 @@
 
 #include <linux/iio/iio.h>
 #include <linux/iio/sysfs.h>
+#include <linux/cleanup.h>
 #include <linux/module.h>
+#include <linux/mutex.h>
 #include <linux/property.h>
 #include <linux/spi/spi.h>
 
@@ -42,6 +44,8 @@ static const struct max5481_cfg max5481_cfg[] = {
 
 struct max5481_data {
 	struct spi_device *spi;
+	/* Protects SPI transfer buffer msg */
+	struct mutex lock;
 	const struct max5481_cfg *cfg;
 	u8 msg[3] __aligned(IIO_DMA_MINALIGN);
 };
@@ -63,6 +67,8 @@ static int max5481_write_cmd(struct max5481_data *data, u8 cmd, u16 val)
 {
 	struct spi_device *spi = data->spi;
 
+	guard(mutex)(&data->lock);
+
 	data->msg[0] = cmd;
 
 	switch (cmd) {
@@ -143,6 +149,9 @@ static int max5481_probe(struct spi_device *spi)
 	data = iio_priv(indio_dev);
 
 	data->spi = spi;
+	ret = devm_mutex_init(&spi->dev, &data->lock);
+	if (ret)
+		return ret;
 
 	data->cfg = device_get_match_data(&spi->dev);
 	if (!data->cfg)

-- 
2.53.0

