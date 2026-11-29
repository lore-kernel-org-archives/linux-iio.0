Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795986460;
	b=O9HwG21HP+GF/z2n0OjegmLzmAtzxP6NIf2XurvUvm5n26sAvGrXC2gf4D2yQNWlRjEl
	 16NJtsGN/9jItBa4cJ9RDA+B2wjqWww7E0f+jvABIYYspNA4wvEfFTfU2xCcze2jlX7t7
	 c3ZILi1bSckuBviBIqzefIBIhunSEkDSSVMaJDZS7t9t6y50SSgF/aIUq3eBm6mBO4MKM
	 zyoMuZGXZYGk0i2HrgYSi6yhcRLEJ6Q+k4WRGZW+5lsoOqKj1ps3lcp/1o8oY9OqWu8mY
	 xp6OHNcTMCAntF7h/orrYb+Nu3F9wc1ninkOlMN/rmTkfsLAY0pblh4yXgniVs+0dJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795986460;
	h=Received:DKIM-Signature:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=61GxI5/EeGqYisPcZsUdbs1VeOamm+PpcNSKxmx9mOE=;
	b=ujCQ5RvV9MTqRobSgGXHWRiDK+828S7s47WL+ZdT0C3zHhIaxsXl1iB7+NdVccwmKhpi
	 fU8ae/utQSMwESXTD1PEYmdzKPIXT3lz8WbusRNx4epPIN7w5SuFMVy8WK4okemQi3hcJ
	 KockgdJDGB38mI6MHbFrztGyn2HsKa3PeNhUOOgKqM/G4K8kJrVLzz9TLcPdk8G3ZBxf8
	 sLAWF+eJ2+rz1FdD7LMmPL7UDx8XH5+7/z6lPf+uEv8tIvIfeqpa4tUcyH14VoNyeS7ZE
	 WCvH9jfQPUpTMs5ENx5bl+jSVosfemAkV/0EA94bAg4Z5ISlJZgUm6I43Kv3JH+Ti5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CE47i3zp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4142606A31C;
	Sun, 29 Nov 2026 21:07:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CE47i3zp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 706D31F00919;
	Sun, 29 Nov 2026 21:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795986460;
	bh=61GxI5/EeGqYisPcZsUdbs1VeOamm+PpcNSKxmx9mOE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc;
	b=CE47i3zpPx7pJi2rBGJhhyXYJefUnNaq/MpKFvi1Pzy282BYPQNUZlNevMjfDIv8s
	 4JwdAts9GMpC9sl3YgbMpHmjX0ioH/DU4Sj/1TrUxtYkEju8oWBH6QebrJp3h7478W
	 edC2TU6hCD34Rz1uI5jMc/qdnTbp8BSHhUIf6zIyr2R5bc+RgYi5N/4AmapHYVxifr
	 S/mjvTRQWx9gjo0DqPasxfoYdS0YZ9Vm+n1zg83M7d0G2ygygrnWqDPSCVZ3VW1II7
	 MiDCslke2ZWlbc7wjBs3lBsL1OlVFMOSTO57xFl6UPjw1oUoOKdlZIJgzuqYWzdOYN
	 FuJpUYXfkzMmQ==
From: Jonathan Cameron <jic23@kernel.org>
Date: Sun, 29 Nov 2026 21:06:22 +0000
Subject: [PATCH 11/25] iio: imu: adis16400: don't push stale data if the
 SPI transfer fails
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
Message-Id: <20261129-messing-fixes3323-v1-11-f01aa73aa628@oss.qualcomm.com>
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
Cc: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>, 
 stable@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1337;
 i=jonathan.cameron@oss.qualcomm.com; h=from:subject:message-id;
 bh=2VOamS2vbpsMom/tkauTZ9o2XDxpSiLClK4xBv/bq4I=;
 b=owEBfwKA/ZANAwAKAVSFNJnE9BaIAcsmYgBrDJPalt4vBEbX0D5qr9SPNtC31OaFAAkghtKCM
 t1rKoWGXueJAkUEAAEKAC8WIQRuKWazh4QGUpEmgbFUhTSZxPQWiAUCawyT2hEcamljMjNAa2Vy
 bmVsLm9yZwAKCRBUhTSZxPQWiFtkD/47QCP7pjIF09IMnHsKXdIDIc1Gv270iUC2ZyA1hYN4RSI
 x/2TqvFK87j+pW/vRn7KkMbuJwbtKw9uIOkRVc2LCHXhQ5Lm2JXLwQgv6O2ai/lz0df6QcOWDv+
 NMiJEeEH3oEzbHslinvfY3q5k2YCf4kbCEnWI2IElk24TT2zpJqVFaKXVs0/nNXt67hlyXBYZJ9
 0iSfxeaFV9lgiPgh5WW4qy2QiVccHyPLXtVOJNK9KsZRtccf1R7x7nS7PYk75FjkxogCfFKMNjs
 bE5zmJm6w6ef14/CGgZoQaXHM0dkFK4rnjWDUOgYX51jT3Cg2TEAlyOQc/adUrOgLZO6D+KFGHf
 56GCZs8jvoCo+1lMIn9dNVCwlzohk+0+SvnksMZNlUhoSTae8ewjMAQN9cA0R7EEvyoIAfBb5gD
 7l+GF4Vg9kX7tCL0e5JW6X8guDU2CuXZwS8h3IBI1UZis5G17a5uTCyk7oZZWzCff/Nh59fuslq
 UaoFW1QVvDAY9X4KTmluYOrekJKo9s5Zh/fpkWMqcgPI+XBNYsdcKdBGwvuiYWD1Ji29zvp5Gw5
 +Ia+EJI7vbrooaZKNJpfdCVdmWnKvu4tkjy7/Z4AusQ67rqfsyTqghdH4n8vtN9T1tIR4xpLGhw
 6XPhzwJI8ZB6pkESxlfBOVEnsxAcao9TkWI9AzA==
X-Developer-Key: i=jonathan.cameron@oss.qualcomm.com; a=openpgp;
 fpr=6E2966B387840652912681B154853499C4F41688

From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

If the SPI transfer fails, the trigger handler logs an error but still
pushes the buffer, which then holds the data from the previous scan.
Skip pushing the buffer instead.

Fixes: 5eda3550a3cc ("staging:iio:adis16400: Preallocate transfer message")
Cc: stable@vger.kernel.org
Signed-off-by: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

---
LLM found during prep of a large rework.  Will be back to do more
thorough cleanup of this driver in that series.
---
 drivers/iio/imu/adis16400.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/imu/adis16400.c b/drivers/iio/imu/adis16400.c
index 79f2974d3777..af6042ecdd76 100644
--- a/drivers/iio/imu/adis16400.c
+++ b/drivers/iio/imu/adis16400.c
@@ -616,8 +616,10 @@ static irqreturn_t adis16400_trigger_handler(int irq, void *p)
 	int ret;
 
 	ret = spi_sync(adis->spi, &adis->msg);
-	if (ret)
+	if (ret) {
 		dev_err(&adis->spi->dev, "Failed to read data: %d\n", ret);
+		goto out_notify;
+	}
 
 	if (st->variant->flags & ADIS16400_BURST_DIAG_STAT) {
 		buffer = adis->buffer + sizeof(u16);
@@ -636,7 +638,7 @@ static irqreturn_t adis16400_trigger_handler(int irq, void *p)
 						   pf->timestamp);
 	}
 
-
+out_notify:
 	iio_trigger_notify_done(indio_dev->trig);
 
 	return IRQ_HANDLED;

-- 
2.56.1

