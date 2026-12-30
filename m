Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798654848;
	b=lR5r5M4uBfICdkHAGuoe2F1BmTJnYpZk2Wm2tExbwiYJWMJqd6WCNYZbqhkyJtbLFDGF
	 +17NShEXz3UDVEtYD2kMyDJUwHt8IYjCWME+ZQA2H9OjVoFtbPP4qL2JA6vLsCRrVuK0F
	 ++ZKUxxqw8HG86FuzG5bBPHC0ru9i3hUFBs0oDfrcUgQby+lFGeAn18LSYxQ5Zeotvo48
	 OJj1Y4uYvHXaThK5UA7Y4mvYGMcrziWzgzCOqKMcCYWtpbtNWy7Zbkp/Kx5UDezJZCu/W
	 GjXSe5rpsbL+JFE9vuDiG0AITiY0t5iMjGhcoH8JbbexxbIYu9RcIxIhPZ1iKjDRcCg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798654848;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hAjDwgL5C1ZXDkC6b90tFe3RPrrOrJl+Ko5ilZ32nYw=;
	b=ijtVxV0qvaR6Xt3GtGUGycSi0rAW5ghdLlid0/xVo53ANLgYn2RH6fo1mcXio5o7/ALF
	 hRHiOG/4EQapRb/TTu+xCK00jtTyoi0FCDP6VS+T44dlzxcau9Xk/Y1VScLIqJKDv+6NQ
	 eImdB1nexv9RNyK5gwCND/L/ZvQdgdrmTDCkdYygOdKe5iU6VcMRivnk4gPt1CvkMPqIT
	 Ty9fcigx600GHnB7PZc3S7X19FoH5ypH+TdXK4VHQTsgwnuqZu/68cjJlFeO+d4KgNyow
	 /WGal0JpsNY4zQR/V2JjaH1A8O8i6PLAPIo2Q+JsMFCUVhLfc8JpKuqoL+fMo+FlICQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0CLO0I1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DD09606A31F;
	Wed, 30 Dec 2026 18:20:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e0CLO0I1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798654848;
	b=IkZZYUwnnl+/FoIqpCnQ1XL2iLlpy7B9n25AhwReNfNxhTUkHt2tl1qrBAc3vHli7vOx
	 zysblcil8H+GGpKZ7QV4KAHsNzllC/wnrW4G+qwtUyvqK/P8IpMibBKBhTys0h76zXeWA
	 LIpHLaM2PI6fihMPk4kgfrfJLm8LFdJ2qDU6RCotJvAswAEWJEhUsN+p8DxvgFfKgI0BD
	 FCgBD5mzIWFlia414mVYHBRQqKerSw3AcLxaUqaIXQEsLME/KP+ff4b7eu/aSbaQYtY3M
	 M0RcSh9FGPjQZyaafn3QXOsforD/+X1e2bVmVezxAd8/ty4g6QBs4tE+U6XAgmvs3rA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798654848;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=hAjDwgL5C1ZXDkC6b90tFe3RPrrOrJl+Ko5ilZ32nYw=;
	b=cwmJNvmLSPr/mwyTKnDTG1v44AMBgwLCkRhZYTPl1idkGU8ZH+G0LG3V651nLco3r+pq
	 rtwf+gyS/BKnzQlklu/96tmHS6+WVGkVZyNf/GGrM2LjLtkAXRNw22MHxWr334P3lkaOl
	 nFzJ8xKOErzhtB+F23OfQwN+K+KGtbdjYqcbmk+qmT7lDuopJG/1IJqk+Hmt2O9lprChj
	 t5HDQyksywVmlAiUpuslXbqEZzcw9WRJRS/ql9DtMNz50wxkdk5iYbkmwwhnnmyL08YEf
	 V24C6/27/2xSvidMiPs0CUil62aKPR+lT8TL9ORJC9DT/q7c85Z2YrHfx/IEtu/rfQg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id BA7DA1F000CE;
	Wed, 30 Dec 2026 18:20:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798654848;
	bh=hAjDwgL5C1ZXDkC6b90tFe3RPrrOrJl+Ko5ilZ32nYw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=e0CLO0I1XjloBwLvcF+SI2ESkpeqouf/3mes2xkbpqK0KPaNP8NBnGi66w/wNqmFa
	 CHII+NS88THW8LwdVJxLZ/zjNnnAajYZerr7ZJY0XPROGQdd/O7Pp58JjFBBXm3T29
	 mIo05pt9lxAb25wxyvPOo8Or6kThNDyFkt1Db95Ta+DdKE290N4LZqgPn2UOzBLxYW
	 J7LAoxzyMJN/yM69HWCLaJYmiUKyiNBNJXmH3Qp0FIsZB1Czh4S5kj27+Uf/cF6ZWL
	 O9l9VGTqu8BybU4iSzi419Ly2eGOLrqqmkIUWzG5aOmM14e0dCa8PYli6L9ob2aCAb
	 Yowb68qzKBRHQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 1B97758BEF;
	Wed, 30 Dec 2026 18:20:47 +0000 (UTC)
From: Pablo Gonzalez via B4 Relay <devnull+pablogs.pablogs.dev@kernel.org>
Date: Wed, 30 Dec 2026 19:20:41 +0100
Subject: [PATCH] iio: imu: bmi270: export SPI device ID table for module
 autoloading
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
Message-Id: <20261230-bmi270-spi-modtable-v1-1-ccce15a4af91@pablogs.dev>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3MWwqDMBAF0K0M99uBZJSK2Urph4mjDvgiKUUQ9
 y70LOBcKJpNCwJdyPqzYvuGQL4ipLnfJmUbEAji5OWldhxXk9ZxOYzXffj2cVFu2nr0yUmXmoi
 KcGQd7fyv7899P0T8nt1lAAAA
X-Change-ID: 20261230-bmi270-spi-modtable-473f1c029c4b
To: Alex Lanzano <lanzano.alex@gmail.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Jonathan Cameron <jic23@kernel.org>, 
 stable@vger.kernel.org, Pablo Gonzalez <pablogs@pablogs.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798654846; l=1902;
 i=pablogs@pablogs.dev; s=20261223; h=from:subject:message-id;
 bh=d9XtMam6sdsldKNO29sZ8WgHA77ZHmG3NVr+aUm3dS0=;
 b=fmnrLwd8RQknl10yJIEFdetQyX6xwiWNRgWsZXYqTc4sajdTit1MhgkF/9Q/DS1KdiNnVHM/9
 /ERSw3cFRIMAQQyCzm+Ewmvb3zrdyUoQxxh2S+QCQC7uNVdCyOsjqvF
X-Developer-Key: i=pablogs@pablogs.dev; a=ed25519;
 pk=o5jCUNo3TDaOu/G/S0risOpKT1Uj1yZM+Vzjj61TPVY=
X-Endpoint-Received: by B4 Relay for pablogs@pablogs.dev/20261223 with
 auth_id=1971
X-Original-From: Pablo Gonzalez <pablogs@pablogs.dev>
Reply-To: pablogs@pablogs.dev
Content-Transfer-Encoding: 7bit

From: Pablo Gonzalez <pablogs@pablogs.dev>

The SPI core reports devices to user space with a "spi:" modalias, even
when they are described in devicetree: spi_uevent() emits
MODALIAS=spi:bmi270 for a "bosch,bmi270" node. The driver only exports
its OF match table, so the module has no "spi:" alias and is not loaded
automatically when the device is registered.

Export the SPI device ID table with MODULE_DEVICE_TABLE() so that the
"spi:bmi260" and "spi:bmi270" aliases are generated.

The issue was found with Claude, an AI assistant, which also helped to
draft this changelog. The code change was written by hand. The new
aliases were checked with modinfo, and modprobe -R resolves them to
bmi270_spi. Not tested on hardware.

Fixes: 92cc50a00574 ("iio: imu: bmi270: Add spi driver for bmi270 imu")
Cc: stable@vger.kernel.org
Signed-off-by: Pablo Gonzalez <pablogs@pablogs.dev>
---
Commit 87359c88846f ("iio: imu: bmi270: add missing
MODULE_DEVICE_TABLE()") exported the OF match table of this driver. That
is not enough for module autoloading, even with devicetree, because
spi_uevent() never emits an "of:" modalias.
---
 drivers/iio/imu/bmi270/bmi270_spi.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/imu/bmi270/bmi270_spi.c b/drivers/iio/imu/bmi270/bmi270_spi.c
index 759b56b59e54..194c41bbbe0f 100644
--- a/drivers/iio/imu/bmi270/bmi270_spi.c
+++ b/drivers/iio/imu/bmi270/bmi270_spi.c
@@ -69,6 +69,7 @@ static const struct spi_device_id bmi270_spi_id[] = {
 	{ .name = "bmi270", .driver_data = (kernel_ulong_t)&bmi270_chip_info },
 	{ }
 };
+MODULE_DEVICE_TABLE(spi, bmi270_spi_id);
 
 static const struct of_device_id bmi270_of_match[] = {
 	{ .compatible = "bosch,bmi260", .data = &bmi260_chip_info },

---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261230-bmi270-spi-modtable-473f1c029c4b

Best regards,
-- 
Pablo Gonzalez <pablogs@pablogs.dev>


