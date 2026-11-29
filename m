Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986493;
	b=BQLZWqFyS1n8V6YT2M+fCuQ0AuGGcIYGmw7MHnFZDPkLuTJwqeCY+Cohw6E8mZKGyZko
	 zJn2RhQ/wxEU6f2BmIPU1To7RFvqTPVCCI9fXl8kgVjNaRoXC9CGiWnVyPs803bxglPOc
	 qeCO8K8IJJV61p8xZdsjcnUOQOdhGZBPI/miXl9goUCUCHrLB1MITKQh95DI+PB0pOj0I
	 NSNYbQNvs9a328kl6LRKI4V8rhCWQs4Xm3+6YhPh1EpjVyHDGXh2kGelKzm2R5rd6/6ZQ
	 q2JzfJ6zAlOJ3CtGohVx1E00tp+RWGsGZW85lnW1o0P/NQ4inCkFknoJzaoPo63cuUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986493;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=9FtMCqAtt6LeBOmcUnjoczh0Z8QWCP3k9d5ZWkZOcNs=;
	b=xnvaOXfXPFy0FCaDPUHgdInL2HGodu9+QRFSU+V27GVtDh87YWq5j0PVpGlGy3W73Auo
	 HI2DeC9HmgJBSjUBdCOgh8KtDQVuLbNiuwd7GQsV/BntU2+a67PIJHeHqqaKMBI9I/g9J
	 ANhzm8qNsFhmqhQQYqpOyHIU2G4IN3w62gReuLEEehkCSuq5JR/AG/jL6T5TEVvihcOQu
	 fWuDhOCP1ty06IBNm+QqiDNMEtsdbFYycNc7MCbeFXe9I6w3bDlTXmUKIGEP9nvjue0EV
	 HHV55l7Ug+qWq4ZKsOc3NgbhPWwxueouSxlAeLQYiBVC6SDPU2qtuC/HU/KqsKLS7Hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkNmMbbn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14663606A31C
	for <linux-iio@vger.kernel.org>; Sun, 29 Nov 2026 21:08:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkNmMbbn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 365A51F00926;
	Sun, 29 Nov 2026 21:08:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986492;
	bh=9FtMCqAtt6LeBOmcUnjoczh0Z8QWCP3k9d5ZWkZOcNs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=WkNmMbbnxK+woRyctkwiSZ35PXhlSp6G1FzumDLeHHMUP9S5wq5lhRkheGxH4SWqL
	 vYAzK0y5Wx6b2lpi3KRYGYB4g/OAKaWHJEQM5v5QXF2ye4PDkzVwFPWnvkAPnX6tr2
	 GBI+O3XBm3g1Yda95z/G12ZEOae0dEfRGvJmgl7s1k5tAF222vRo6uU3Z+lrV7xGxH
	 M5Pkhf7Y8HyQZBa0k1tVjU1AV36LwqWWXKlALTTrJjPKezyXhl77dPDr9AI1yUQK1q
	 Z/S4sp0TFqs7VGhsoBulhJ8UjASLGqpwulfPZU/0Z7pXyIE6HmKKfKyWaafaUiVH4I
	 +A6bsqBy92Jag==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:35 +0000
Subject: [PATCH 24/25] iio: light: veml6046x00: claim direct mode before
 starting a single read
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-messing-fixes3323-v1-24-f01aa73aa628@oss.qualcomm.com>
References: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
In-Reply-To: <20261129-messing-fixes3323-v1-0-f01aa73aa628@oss.qualcomm.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Tomislav Denis <tomislav.denis@avl.com>, 
 Matt Ranostay <mranostay@gmail.com>, 
 Abhash Jha <abhashkumarjha123@gmail.com>, 
 Petre Rodan <petre.rodan@subdimension.ro>, 
 =?utf-8?q?M=C3=A5rten_Lindahl?= <martenli@axis.com>, 
 Dan Murphy <dmurphy@ti.com>, Sean Nyekjaer <sean@geanix.com>, 
 Tomas Melin <tomas.melin@vaisala.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Lars-Peter Clausen <lars@metafoo.de>, Leonard Crestez <cdleonard@gmail.com>, 
 Peter Meerwald-Stadler <pmeerw@pmeerw.net>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dixit Parmar <dixitparmar19@gmail.com>, 
 Matti Vaittinen <mazziesaccount@gmail.com>, 
 Stepan Ionichev <sozdayvek@gmail.com>, 
 Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>, 
 Joachim Eastwood <manabian@gmail.com>, 
 Tiberiu Breana <tiberiu.a.breana@intel.com>, 
 Maxwell Doose <maxwell@maxwelld.cc>, Tomasz Duszynski <tduszyns@gmail.com>, 
 Alison Schofield <amsfield22@gmail.com>, Christian Eggers <ceggers@arri.de>, 
 Andreas Klinger <ak@it-klinger.de>, linux-iio@vger.kernel.org, 
 linux@analog.com
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2049;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=w5MFH1yZ16HMmrXt2UevzfQd6Z954ZDW5+SrHk4lPLw=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPc5VoO8ylV7RxI2V9A5STYcflJ+NWgVJixg
 rPeZqRMtSyJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT3BEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiLYBEACwMqExbdByVNXBZOlIBw8BgZHsaONXRL1pT0P7vZccDyC
 US6okSbNHw5YotRuClnUreFENbPR6zhsKTppLiJdnvqBF72BUWSfz8u6KcA9//hGq3+xXZXr9HS
 NJkLg0XSnWzUcYdBnWh3uPvjhiViXBQB3UdmGGFmbGDB6u0O2gVTcPwmCBmMzwWBsarYbzMIxMt
 T8q1oXZS3OKeZXSmVNGNVxTIXjmkKmSRo8cajZjLKOxurHS/hvoT2hiP46DNLmxi7lVpDB5GPSP
 /0rDjw6GXv7Uf+v97Ioxn5Uu69GeZIKB7vjARHnuydIsae/WzRQlSCRfkVcaYcLRmjsyds5laxx
 Ioqj1qPiSPo8cHSUnTY2O3CbyQp1TIK6bHGKVafrldL23s3ts+EfQRY/JLbwWufnqt9rgl69l+g
 ICDyrC4uJHPjagDHKjD2xWUoNZlkEAzVIqC2+SoeMN0imduckzRYvGUjVMuXV1tifKHRC5ekA5M
 mtcO5qFsBD1zMbt0xSxrN7r+jntyShZ1G3WMLqoDimGtLafCeQgc0EJsdCnh0puYuQV5bUOn4e0
 X1WajOuCt4YBGZVfk1a4CfAT3Qu5+O00b05p/Pxlru2xmUjWXX5iUkI+oShchsrlAtYT/Lrvco4
 rc7FHMW74CEc6Esly938Cs7+x4QlmKS6E6bw5ig==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

veml6046x00_single_read() only claims direct mode just before reading
the result, after it has already switched the device into single
measurement mode and triggered a conversion. A raw read whilst the
buffer is enabled therefore takes the device out of the continuous mode
set up by the buffer preenable callback before failing with -EBUSY,
disrupting the buffered capture.

Claim direct mode before touching the device.

Not entirely clear what impacts of this will be as a lot of state is
changed in this function.

Fixes: 4bfb29e8be73 ("iio: light: add support for veml6046x00 RGBIR color sensor")
Cc: stable@vger.kernel.org>
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
---

Build tested only.
Found during LLM assisted preparation of a much larger rework.
I have no idea what impact of this one is, but it definitely looks wrong!
---
 drivers/iio/light/veml6046x00.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/light/veml6046x00.c b/drivers/iio/light/veml6046x00.c
index b40b70679640..d28b404c1b49 100644
--- a/drivers/iio/light/veml6046x00.c
+++ b/drivers/iio/light/veml6046x00.c
@@ -661,9 +661,13 @@ static int veml6046x00_single_read(struct iio_dev *iio,
 	default:
 		return -EINVAL;
 	}
+
+	if (!iio_device_claim_direct(iio))
+		return -EBUSY;
+
 	ret = pm_runtime_resume_and_get(dev);
 	if (ret)
-		return ret;
+		goto out_release;
 
 	ret = veml6046x00_get_it_usec(data, &it_usec);
 	if (ret < 0) {
@@ -694,13 +698,7 @@ static int veml6046x00_single_read(struct iio_dev *iio,
 		goto out;
 	}
 
-	if (!iio_device_claim_direct(iio)) {
-		ret = -EBUSY;
-		goto out;
-	}
-
 	ret = regmap_bulk_read(data->regmap, addr, &reg, sizeof(reg));
-	iio_device_release_direct(iio);
 	if (ret)
 		goto out;
 
@@ -710,6 +708,8 @@ static int veml6046x00_single_read(struct iio_dev *iio,
 
 out:
 	pm_runtime_put_autosuspend(dev);
+out_release:
+	iio_device_release_direct(iio);
 
 	return ret;
 }

-- 
2.56.1

