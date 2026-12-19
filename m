Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698489;
	b=d0If2YbQFTCJsOte0fQS0WFn0UBCUa4EU5Lq1hxFKW5WFCnZkAfZHPnjfDUn+l8SjHTa
	 X9Qn/+UmwyPBT0pSjdcz4+vd7YFMlT+R13vm0TSdif7BOlFwXjO8JMA+c/F3hAtlk8PDe
	 4mNaYVK0ej8lGkNbDvnJ1a6zqGDHugaMIrCDEis0nIwHw4DaGpfe7UviHqhcN26RAUTq6
	 uucVKRtyLTVJKu7zUIIjrB/9XfyWLsfRrUNtAJt24/NdxYuunvWlcwloOdwCoZjVBWOox
	 6crs4h4jVs5tAoDfSUml99U22fXsptM1q7c1+PwU4DcIPgCKfMxwv+zzkfq33aejnGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698489;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=Vc+8Q4bxgtvTQrI9QJg9CAhoG3VbGu3DJ5Ky1tXfBmU=;
	b=EPrgGEU0nFEr2saNOin2gIdqiTvaBeFVgYejGV6w3ZweCE4A+F28T8m8hqSXB+mqnxiG
	 OCE1KPi6DT6WrW8cQSoi/SXqm/5N/Io6gHxTuQGsQOLe0XuJQCgFAimDq0YlLpy93yAoZ
	 n4qSoZ0TpHTWPDsi2UUaAD1lnxukVjGB4CAYFDVfW3dLQk12p7rBvmoWYJvsi7VgR1KD3
	 BxIyKZo70GWUdymUeVE48+/NOFCbaIMOWoq0ak8Qo3Z5GRJQgEJ7J5ieOCqq/qKhPFMdM
	 q3ppgK/+fCKgwbOecMrDzI+qUQMQmgaBS7kl3wPBwvvAc8t64ws3B097v/W02s4m3Qw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5YZJNSY;
	arc=none smtp.remote-ip=74.125.82.41
Received: from mail-dl1-f41.google.com (mail-dl1-f41.google.com [74.125.82.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26767606A338
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 26767606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=f5YZJNSY
Received: by mail-dl1-f41.google.com with SMTP id a92af1059eb24-1a3c08d6928so4523687c88.0
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698487; x=1798303287; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Vc+8Q4bxgtvTQrI9QJg9CAhoG3VbGu3DJ5Ky1tXfBmU=;
        b=f5YZJNSYzM5vQN3HXINXtBwTzohikI+Q0pShs2cJc8ahcQ8znNOUehL0U3njA1myTD
         mMDPWhr/IvP69I0okaXtM2of21dFrs/RBU51b8FvwYaC+Z9AD/POCNgyXEWHk2sDeloK
         gRQYgGhWwtgF4xy8EeoAaosxwZZCoIfCw0TeceOfJka6G/0ijSB4oKcZZZg4+klSVC5K
         fxb0l1Xv8Xw0dc0P9syFKhSduFYBz2tMpr4U9snFNcfyWB2Xbw2Tgmapk7hCb8Tu4oUw
         xXun0Q15R01Yr04qfRA+kUmIYfHDda0Jr3R8iRTUjLg6uRUxDezqvxXZW4CpcBjGTvey
         1Z8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698487; x=1798303287;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Vc+8Q4bxgtvTQrI9QJg9CAhoG3VbGu3DJ5Ky1tXfBmU=;
        b=wfHdCQUgqS6r2b2PQVz5Av0S2uvZH+3GFBd6hz1ARZVX4+6/cJGcojx8CFoaAGUFHu
         KY47r7O+IWNUIuoPZTkKoZXYoJwdbC5O5n+SznDp18C4+OyLnIhUZDK6KLubUc1l1CrZ
         CQ3pVAT5p5URdxVrp4QtwyBk9XsWkZkoCunR50CAyS5I8mnw2Hp2X65QSUOgljHOvD8Y
         5vGQaTF0Wbg4ZmF93xr8dgJQ9xJWydKNcQkAMc3vxCFgP7ympD1XpruBA5lV8AQUE2dl
         IdBmnl25i+yADy2S3QvlJuwVsyB7Gvf/Yfwho64w6QZJoTTP8jTZyADicDF4iAv6Y/AQ
         CivQ==
X-Forwarded-Encrypted: i=1; AL+hErElkKo5cCybaVZBZafFbvILNIk3Lr5ifwsCqY1LzoEA5ldGVpQjbqatZmlYJt6IdtgobiVJ7R1eHYo=@vger.kernel.org
X-Gm-Message-State: AB4q+uEWA3l/ndd4LXaJQq/OjaLwPtEsXtvKwPktEYUsL9YHW8lFrAhX
	a4hUoMWIFVA+1iW+7ukjyMAg0waoXVFCoGiVz5Il+2XunoUqGnw2eT5JVPhQSw==
X-Gm-Gg: AZFdTZcU/XV5li7STTpKd2S/iXPkUFNIjSySF1nAHm+T2PoNk0TkFTejIJV2HRzyxdM
	qRjBzr0mxfkUJyKXzuDpIMYZNWKFVHAIVlblB0ktGKh0nsGzcysN7FgCO78pohAQ+ckzU0VTM6p
	72Pzc0GGygo2csZsgDnV3FoTkO+qYHS4xaPsSHk7BAdtTFJ9Hdnu/rZj2pBhNwkQF+7+zdGW9X9
	nwkbbUH+YFFk3Noji4ou3sf8gV2lIkYNbhVMkoC2+N8kgQolk+KOaKbn60P1553/QN8La8jjAAX
	kChwtqcDmyUANaaluuPxIq30s8nuA1Ti4MXeXEnYWwP37wgqb2BeNz5njN81WtBmmTgBtamCjJ8
	hkvLUDJqs5Oq0Bpv7dPRBijvQwGvN13KbnyA2SVQfJIylJxYdHpZqqlFFIJT7iIVpNcJcyJauvN
	U53M6NbKW75fGw5yveA9cRVHjVoDYPE0ZBrm1v64Hh9nJl43nVkErd36jMgDbWrxkjGekf7FsgO
	iH2H3ljXcYXK5IxS8FuIhV4RXDMn16UG8MwLHIzNz8tjhKOJ3ac8/g9b/gUR7wppb2I2vnhWYJP
	ZcZz5Usz0F58Ai/GmODjOQ0RATFKoUkA1Ns+yXJeXIX6wsB4xQuxijiMiLpvmA==
X-Received: by 2002:a05:7300:b58a:b0:376:203e:7d7b with SMTP id 5a478bee46e88-38a99ff46a9mr3011074eec.2.1797698487132;
        Sat, 19 Dec 2026 08:41:27 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm7425015eec.20.2026.12.19.08.41.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:41:26 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 1/2] iio: adc: ad7124: reject a zero scale value
Date: Sat, 19 Dec 2026 16:40:53 +0000
Message-ID: <20261219164054.155340-2-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261219164054.155340-1-vineet789thakran@gmail.com>
References: <20261219164054.155340-1-vineet789thakran@gmail.com>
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

Writing 0 or 0.0 to in_voltageX_scale reaches ad7124_write_raw() as
val = 0, val2 = 0. The IIO_CHAN_INFO_SCALE case only checks val, then
divides by val2 to compute the gain, so the write divides by zero. A
negative val2 is not rejected either.

A scale is only meaningful when it is positive. Reject val2 <= 0; val
is already required to be 0. The ad7780 driver, which computes its gain
the same way, already rejects val2 == 0.

Fixes: b3af341bbd96 ("iio: adc: Add ad7124 support")
Cc: stable@vger.kernel.org
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---

Notes:
    Testing: there is no AD7124 here, so I ran the real driver in QEMU (arm64,
    KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that emulates the
    registers the driver uses during probe. Writes go through sysfs ->
    iio_write_channel_info -> ad7124_write_raw.
    
      write to in_voltage0-voltage1_scale   before                       after
      0                                     UBSAN: division by zero,     -EINVAL
                                            ad7124.c:879, write accepted
      0.0                                   accepted                     -EINVAL
      -0.000100                             accepted                     -EINVAL
      0.000598                              accepted                     accepted
    
    (UBSAN reports each location once per boot, so only the first bad write shows
    a report on the unpatched kernel; the others execute the same division.)
    
    arm64 does not trap on an integer division by zero, so UBSAN is the evidence
    here, not a crash. Not tested on real hardware. The fake controller is a test
    harness and is not part of this series.

 drivers/iio/adc/ad7124.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ad7124.c b/drivers/iio/adc/ad7124.c
index c2c1662bd10df..f4c2119a5f6cb 100644
--- a/drivers/iio/adc/ad7124.c
+++ b/drivers/iio/adc/ad7124.c
@@ -866,7 +866,7 @@ static int ad7124_write_raw(struct iio_dev *indio_dev,
 
 		return 0;
 	case IIO_CHAN_INFO_SCALE:
-		if (val != 0)
+		if (val != 0 || val2 <= 0)
 			return -EINVAL;
 
 		if (st->channels[chan->address].cfg.bipolar)
-- 
2.43.0

