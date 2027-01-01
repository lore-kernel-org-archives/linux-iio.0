Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798768606;
	b=zqAinXLlD+9pc5o/TUGkHZHvsQztkkEqYe5ofWk/r50+vf6l2OPRNj/DU+Q4EhEkGsxi
	 hkJVRC7pazvi3zkVXWb2kaUFYZnxH/8dPJVi4ZyLTVDTKkQnsIGzcwLwGymmG5AyTpRQ7
	 Kkx7PsmcCwA3uS2DNs36IfWxh7HDtje5SZFCk+mtJUybGnih5k9loOlHyUGden2PHSEam
	 YRifPDwhgtWxIzQ8WzC+u1wzpxwTPINi3m/GHrtXh2UpoCCVSvihvlOr7Z+cyTuU0oCs8
	 JNgLRkm7wJPcUkMO+H5cgp/nfbE9MWzQFLhY/uHBw+1/Mg83T44Fpjc8eMz8REig1kg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798768606;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FqmcryR9NmIe5xCP1md9tLjwKA5WiWpD6MeW40PFdVk=;
	b=LlQdyS4CifshWhnBuB9pwdm8FPliTNLtyiV552KYmvVnkMHmZJub29GpK9UOwGIs7Srq
	 HCyPpHFEeJxPk+gckIpEkTYVfRGIvqijK+0fX6v7QckyusFjk7NdzVlSX4K4wqX9YgDUZ
	 yspmNrggbXfCVdOn1uWfGORTYVFJ+F1kWYFKn7Rs0gXcE7+il0XJbJ4iynO0lmmIZHrLx
	 kJ1uJwhfgmGqVkHuJgjGYhfn7UCLf08tQ4QOC+pp6cg+1CSqtrLLdEfXejNBhlBOvzPd8
	 1afsppnTlhYbqKq3slGex206ex8mSl2lNxNkBePayhdfyz5UFx72wY+idMhOQSeR3Og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpPjNRwl;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7B52606A31F
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 01:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7B52606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FpPjNRwl
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bf4c07bef1so1859035e9.3
        for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 17:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798768604; x=1799373404; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FqmcryR9NmIe5xCP1md9tLjwKA5WiWpD6MeW40PFdVk=;
        b=FpPjNRwlLy6HpWJmv3ba3fTR+M2el5nXr1dnihGqvbuDQx6sVasBw45HvOMcaiBTy0
         f0I7NstJw3EGndoD6apZ8bUssp1c1zwXwGKCgk8heJq6hHT0O1aEXgCIOIyFs+wt+Rri
         c6tbBQ5SythVFqp0H4wYAcwyTtBVz4seQ2twq178muhPWcvO352bRHhFb/uMqeJmJMAl
         qsGgvJAY7nGRacKwLXqy76qh7lLDyi5HaCw9vP2hJH9X8+MSFmL2cPC7H3B2hjMI2ois
         pAWeNTH/Bh/JxWV47TvfKkJqGxPCCI6N8mct2tarFDpAhS2ABjm3OEh7Ud91wx6E3yda
         SkPw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798768604; x=1799373404;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FqmcryR9NmIe5xCP1md9tLjwKA5WiWpD6MeW40PFdVk=;
        b=AIm++c3Wz2PEUe2Q0SuqnR3WS0Y5ymjvonK2Ggirqcnt8tucVNraCiwmCiDSpOH3Bb
         lKKolvf0yTXUZdLd+gBe0up5YNo5vo7OUdcgWjlz2+pLhjw4IoVXccr6TIIj7Z0nvjfq
         yYKzBZvIesMqkwl5a9GLByR8NBtUZnHhh0aGkpX7HYSKmWfFpltMy4TwFjgl4vbW2eaj
         Di9obVHRNGGQwoZM7zbu1eG3UNmr8WJh2EhPQCFZXMUV6saECrNiHhdDCxd5f2881653
         HLy0qzM5UW+ssMaZBAtlIvf1DrZhdOT+UbNBUKDSNRxQXJbxLz9SajzE9iUp5WNH3ISq
         kOjg==
X-Forwarded-Encrypted: i=1; AL+hErGQ6yFN/YMQxQ2J+QG2elYdXCQ9GTAw32Itj8lSni7i7j1dXrulP/cqEiACXjjeTeFcLYD6svB6kww=@vger.kernel.org
X-Gm-Message-State: AB4q+uHlBL4D1dUQvio3mq19ID4ByuWes9HqRmnKksgHE2MqOOBDaq7I
	rcUzDUG3s07IaMw1SLc/Zo1VQAQS2/0kv6VY0s61aLdgUZTmv5LBGX8u
X-Gm-Gg: AZFdTZe8Rs2GWIXNqIyVe+qQANz6B3LHApQcGeWoejrIJhg+Mnwk0kECna61Dy8pWNe
	cuKoT88EfmInQnq2LusbsLYuvf/QbSo/KhPnRd/JbtoXho4T7vVkpwJL/sBnZDCTed0AHIOVTAX
	rakePPq56t+xfvxP6UDnNN0eDib5b24eMiHNNdvGpZb2yp3mr1PWtAqNoPi9jkaKzorUMnDnOV8
	7pR/2bvbH3jk21Q4zTLS1kwkj2/Sf5u+fnPy+yVNF02QGlbonTZGNkkxvfIRpnZUcWQiLdfcgpQ
	DP8h+/GTBQTbey1O1THfxdEzkiUDSKjaOx1NinIbTAf9wF5HdeJ6ea7CPCWKyrj+V2LUL11NU+5
	LeACUnDskJ4DvrhdQQcwNTQp60NucyFg1UQTnRBK7toi8NB9uAglzsLG3YS7RPKhQiyh5RGNKMt
	rZp36AAWQb15qKGqzvKiJeeTl+0CSx+kTOufrhTYRNBjbwWB0m1aVb1nu0lB1VHSnt1IHPKmVat
	NAKtBtP8WIXLaEk7lPTa1Fmc8X5PrKIeKdlggm+Iw61v4ZeDo3a1Dc/r+F82rJUTP0PEYTJENfn
	XOX2E93C4HS93IVEJAbXe149zvoLEithIbZP7X2t8d/UBdA=
X-Received: by 2002:a05:600c:3509:b0:4bf:3937:a99 with SMTP id 5b1f17b1804b1-4bf39370d84mr206640905e9.11.1798768604051;
        Thu, 31 Dec 2026 17:56:44 -0800 (PST)
Received: from bayram ([151.250.255.70])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdae2f8c51sm1005195435e9.6.2026.12.31.17.56.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 17:56:43 -0800 (PST)
From: =?UTF-8?q?Bayram=20G=C3=B6k?= <bayramgokdev@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Rui Miguel Silva <rmfrfs@gmail.com>,
	Carlos Song <carlos.song@nxp.com>,
	Jianping Shen <Jianping.Shen@de.bosch.com>,
	linux-iio@vger.kernel.org
Subject: [PATCH v2 3/6] iio: imu: fxos8700: Report the accelerometer scale in m/s^2
Date: Fri,  1 Jan 2027 04:56:29 +0300
Message-ID: <20270101015632.1437-4-bayramgokdev@gmail.com>
X-Mailer: git-send-email 2.55.0.windows.5
In-Reply-To: <20270101015632.1437-1-bayramgokdev@gmail.com>
References: <20270101015632.1437-1-bayramgokdev@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The IIO ABI defines the unit of in_accel_*_raw after applying the scale
as m/s^2. The driver reports g instead, so a device at rest reads about
1 rather than 9.8.

Convert the scales to m/s^2. They follow from 4096, 2048 and 1024 LSB/g
for the 2 g, 4 g and 8 g ranges, see table 2 of the FXOS8700CQ data
sheet, rev. 5.0.

This changes the values user space reads from and writes to
in_accel_scale.

Fixes: 84e5ddd5c46e ("iio: imu: Add support for the FXOS8700 IMU")
Link: https://www.nxp.com/docs/en/data-sheet/FXOS8700CQ.pdf
Signed-off-by: Bayram Gök <bayramgokdev@gmail.com>
---
Changes in v2:
- Add the data sheet reference
- Give the sensitivities in LSB/g. The values were calculated from those,
  while v1 quoted the rounded mg/LSB figures. The code values are the same
- Move the notes on tools and testing out of the commit message

Testing: build tested. Not tested on hardware.
---
 drivers/iio/imu/fxos8700_core.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/imu/fxos8700_core.c b/drivers/iio/imu/fxos8700_core.c
index 9d2eb6fba..bede27cf7 100644
--- a/drivers/iio/imu/fxos8700_core.c
+++ b/drivers/iio/imu/fxos8700_core.c
@@ -282,10 +282,11 @@ struct fxos8700_odr {
 	int uodr;
 };
 
+/* 1 / sensitivity in LSB/g, converted to m/s^2 */
 static const struct fxos8700_scale fxos8700_accel_scale[] = {
-	{ MODE_2G, 244},
-	{ MODE_4G, 488},
-	{ MODE_8G, 976},
+	{ MODE_2G, 2394},
+	{ MODE_4G, 4788},
+	{ MODE_8G, 9577},
 };
 
 /*
@@ -586,7 +587,7 @@ static IIO_CONST_ATTR(in_accel_sampling_frequency_available,
 		      "1.5625 6.25 12.5 50 100 200 400 800");
 static IIO_CONST_ATTR(in_magn_sampling_frequency_available,
 		      "1.5625 6.25 12.5 50 100 200 400 800");
-static IIO_CONST_ATTR(in_accel_scale_available, "0.000244 0.000488 0.000976");
+static IIO_CONST_ATTR(in_accel_scale_available, "0.002394 0.004788 0.009577");
 static IIO_CONST_ATTR(in_magn_scale_available, "0.001000");
 
 static struct attribute *fxos8700_attrs[] = {
-- 
2.43.0

