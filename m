Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003071;
	b=dCxnGNldrDI92C7yYLTxhGJlyFFqm/ryco2wyJqcq6I0jedKRnch5Vuqvnh/Qp+pWVD5
	 ggUpL2yl/JdPe36EvhW9OLt1BFJEcF3lXxbbxrWyDbKq5beF6zZR8Ux+zpRUvfxxPis1P
	 DxzcdVLXv6PdVI86LpSwcEBT56jIUFYPlbPZvXIM7rBdBj1zT7lLQhUDeWYl9uJZNgtrR
	 YIt1DTcTd50G9EF7/UnbjXZsaJieGb/YSs47avmbob5hE6EydTChU7UYTRbc3QE0FAoiF
	 5QTNRuAOmruX9lxXKa50lkxVq0h7Ke2Uso/K7j9L5YJgA5fPgCEAOUrHVAHUL+CEXcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003071;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=By6MxXUWVu/paFjWvSnuP9b2J7P4p/9p4D/xbZ27wqo=;
	b=DOLyQCKDEk1NDsIQYha32rzQw6xf/QXhGkZcztXiVXs5qT1iCb4PlxMwLWih7mlomDjf
	 nfzx18iE2Gs4LD1X2SWu2ksIM2p0/ChjAU76xQ6R0/4SqI8AhDD4+ILX+XFSDHWvNqJId
	 qTRf6WgEFMmVaPL1cIfxrLUDCi/hX6075j2W3dFdt9bIbKcZo0GtFT5NqwSSt0r7EEJjA
	 PNFbCMLXo1cf9buWKHB7IxX1xdrAiw3+7zWrgbvJcxVWReqONcOtDLlmS6KcQ2g4GYL52
	 2XC1A0/+7Tdv1d3xJ0483CR2doF9siC14oWbTnHWozGnI+e+e7EBjUJpjnkmhdyfuXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OooHMFTb;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40248606A32D;
	Fri, 11 Dec 2026 15:31:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OooHMFTb
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CA0D31F01569;
	Fri, 11 Dec 2026 15:31:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003071;
	bh=By6MxXUWVu/paFjWvSnuP9b2J7P4p/9p4D/xbZ27wqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OooHMFTbnejDIJDyxx7P/6tUa++YsQ68+RaIfjQOhVxwITjcIgRgMGhbI6G/208f4
	 AdA6e7DRLjh6me1OWv7e6dMd2cvvEC2d0Nw9YDrDux4htF+SgQwKsAMrFi217V8egf
	 93IVxdT5z/t26w4av9rNM87sVCugtoUw4HaRwDnbicTE1pEQKr4GCNY4Azmrsn2sHh
	 3U9ScEw0ZLr78gMEbcD/Qikmp4UETZgoIiIDHKW0ZoVovk5G/RREMuNOlTjiIU9H+f
	 s/gEZpBOTsckh/LuGYfVOvm6Wo7c9cW0+UxgEwfPR5XpL9/hN0YN44xQ0BcbM6cx7F
	 XicjB1b368BaA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Cosmin Tanislav <cosmin.tanislav@analog.com>,
	Linus Walleij <linusw@kernel.org>,
	linux-iio@vger.kernel.org,
	linux@analog.com
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH 04/12] iio: addac: ad74413r: Reject sub-ohm shunt resistor values that truncate to zero
Date: Fri, 11 Dec 2026 15:29:18 +0000
Message-ID: <20261211153035.4095032-5-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261211153035.4095032-1-lee@kernel.org>
References: <20261211153035.4095032-1-lee@kernel.org>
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

ad74413r_probe() divides the shunt-resistor-micro-ohms property by
1000000 to obtain st->sense_resistor_ohms.  Values below 1000000
truncate to 0, causing a divide-by-zero when reading current scale via
iio_format_value().

Fail probe with -EINVAL when st->sense_resistor_ohms is zero.

Fixes: fea251b6a5db ("iio: addac: add AD74413R driver")
Closes: https://sashiko.dev/#/bug/linux-f9ce07ef-3f9a-4831-bdf5-20edafb1539b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---
 drivers/iio/addac/ad74413r.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/iio/addac/ad74413r.c b/drivers/iio/addac/ad74413r.c
index c171733f6c03..90b0f1449653 100644
--- a/drivers/iio/addac/ad74413r.c
+++ b/drivers/iio/addac/ad74413r.c
@@ -1381,6 +1381,9 @@ static int ad74413r_probe(struct spi_device *spi)
 	device_property_read_u32(st->dev, "shunt-resistor-micro-ohms",
 				 &st->sense_resistor_ohms);
 	st->sense_resistor_ohms /= 1000000;
+	if (!st->sense_resistor_ohms)
+		return dev_err_probe(st->dev, -EINVAL,
+				     "Invalid shunt resistor value\n");
 
 	st->trig = devm_iio_trigger_alloc(st->dev, "%s-dev%d",
 					  st->chip_info->name, iio_device_id(indio_dev));
-- 
2.56.1.987.g2ec0ab4260-goog

