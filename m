Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798287512;
	b=0LYXQCMSwVk/+3DUVORMX3w4LcuxJ/QZqff3HNhutOCY4TRsPbkM9u2gpUFKCHU7cRX9
	 /UubyiWq6PLj9SExwkjgT4EC00uegCjGcfitSg6VkAufpxyILr/oSr821eg3hAT2fAqnw
	 dX8VpZbdpnC0TSCLb+LEQB4r3q5/mzTdME+ji7CaFlGB1aIEDWzejdzY6wHt1yRDXvIpa
	 DkW+G5WY0Vmv72cnbRntvXnoY3PTuiCeydvR4Fh1p4Zyf2R21zCNFZN5JQkYtwNN1UNc/
	 cNwnxm+jbpoKRdYsIwdD9L6IddPMLGamwe0drR6JHnUOL/mAwZj+Ha5WYSQgTtAUk3Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798287512;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6QURbQKBmEEPu9xSam8/JP4RjPDQpax4X2f4sjr8ycw=;
	b=eJHkWKiHcpdfn+/asx3PSCR7W9rxfe9HeuYt7Ih05qsjN40T1wkdSQQlqgivE8YZquvZ
	 JX9xJiOxVp9UH8dCKr/c2lp7kGr3Nw+Xl/jTG+sYzQixyolqJivNT1e7NaYU2teJmwmET
	 WcC9CYPE3Jd4W6FAtZkA1cWlKVPrXeSZfDOYBuePC9YgPUnl6wYrFG8JJICZRFrjb3OYt
	 NWss0LermdDj4GqmoNsqCHfyi2ERvoKPfVrfmwEJm4njH3GrOEJF/iZ1VNwPDrP4Q5pyV
	 x4Aklr+f+Hj6Ye7ogchVLDa8i9E0Kf5Z16mVi/1GMovpGEMMinyoDXAPYS3RwF4lhHw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIF23r9x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7CE6606A31A;
	Sat, 26 Dec 2026 12:18:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RIF23r9x
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798287512;
	b=PGy/FlSZoeryxBKRLNOtfdlyqoRlbn1halxkP8yvPHcS9328FnxL7+frJfPrfHVsxbrZ
	 wo8O2B9Wh/qaQtSbWP+E3PUDbA+nNfqtJbgN9iO1S+2XZM5lR4et/Ib8cwDGQs88qXLv7
	 gv7wCa0z3Q8Ik3hV0gHJnWbwZ7xNmNUOr7sO8BulLGmoYcFj0FH7PU2m5qPBfsKQBMjol
	 FykUFeDj0cR60L6AabBdFncB/sbCEYpR4aEs2ed6AgQYZMfFm5XmODwmbSXxz7jrmewpv
	 H3TqlJQ12AzuE3QKkAw8QYCSLhVTgtdpZexY6UgY/6MEWoywbDBl2zd/2U4l7cXE8Zg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798287512;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6QURbQKBmEEPu9xSam8/JP4RjPDQpax4X2f4sjr8ycw=;
	b=cG7NeLA7+kkgIgOMTlpLbSWvwaxr21aGErj2wwpx3IOhQuUjYmCfb97nv91jhYTPpY/O
	 OaCMvSoqkCgkiVZHe6iyc0QDrxni66ZFIMZ/ZVU4ZWZjrTEXT3BKhJGu9e5OId5AOEb7k
	 DtwjgMJMh86SvHH8L+VKjs4DQYKr2dbg3IflhbcJgC7cKjMphB1DTscBPYka3XPzZjEs1
	 NKbUOYPqnhVMIQJdOKJiNeYsgdjywr42SoE5DITVIDh5gIJttM0jHR6dfLx8DR8oJGMpq
	 b8KyofPVmNyPedgg8oOGYR2cdG8R/x6G2fR6uk4XlkTrk5GNiLPxp/ov5QTswsaHekg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id CC5351F000D9;
	Sat, 26 Dec 2026 12:18:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798287512;
	bh=6QURbQKBmEEPu9xSam8/JP4RjPDQpax4X2f4sjr8ycw=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=RIF23r9xrlPvfrlpPgyhwMJ7FZNxwsnhGEyUNV0VP1vQhjDA5EX8m+o/Ji8UWjYv4
	 8jcUh1Krx8cGm/Y7Bw49+17+hpUroiAxzFw4K/pBmXAWz+EYisEbRtCaiE0HHB0g53
	 KxwVt3NUVJNsJQrLw6slzKT3lhlFNhepoL0rAmdmP4DTGOh6a9rgE1NTHgw9x8qMwc
	 8n+/TupiIqDMIcFIUdscA0NFDBL1d/yxX7VrW/sITNZXKs7KvdghA+c3TuESrRuWNS
	 evZTkMFtIJDZFfRrFZZzmK6U2w+KeRA7gtOVFHrn8JijCfW//o0ipZnnTUcDQf2RRp
	 CYLo/NssqpJFg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4BFF057CB0;
	Sat, 26 Dec 2026 12:18:31 +0000 (UTC)
From: Ram Jhydell Balala via B4 Relay <devnull+rjbalala.thefrontier.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 20:18:25 +0800
Subject: [PATCH] staging: iio: impedance-analyzer: ad5933: Fix CamelCase
 macro names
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
Message-Id: <20261226-iio-ad5933-fix-camelcase-macros-v1-1-2f245a6a02c0@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/x3NUQrCMAwA0KuEfC9gMla1VxE/YpfNgFulARmM3
 V3Yu8DbMay5BWbYsdnPw+uKGbgDLG9dZyMfMQPKRRKLJHKvpONw73uafKOii32KhtGipdUgvV2
 N08DyMsYO8Nts8u0cHs/j+ANb9Pv5cQAAAA==
X-Change-ID: 20261226-iio-ad5933-fix-camelcase-macros-a87e16512be1
To: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: linux@analog.com, linux-iio@vger.kernel.org, 
 linux-staging@lists.linux.dev, 
 Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798287510; l=2275;
 i=rjbalala.thefrontier@gmail.com; s=20261226; h=from:subject:message-id;
 bh=3jNN4UvoLWQIQ6Z7zTPAaNKLXtIyMRd72hNsGVc6znU=;
 b=y+QMsZaPXejvu0pe3wnG7jYxWEfZ+mXBVU/ZjLKxBr/oxP5rAuYiOYGy0ta3eLUGkohuG0e1z
 EsTqPqzfO+TCHm511/LIVL68Tjr7hRg9JAwRZhyEOKQX/TIRGgQvw4O
X-Developer-Key: i=rjbalala.thefrontier@gmail.com; a=ed25519;
 pk=s3HXxlLBzG3qmaiRTitDiqOwxXR3yGnMA9nGlBePHxY=
X-Endpoint-Received: by B4 Relay for
 rjbalala.thefrontier@gmail.com/20261226 with auth_id=1996
X-Original-From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
Reply-To: rjbalala.thefrontier@gmail.com
Content-Transfer-Encoding: 7bit

From: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>

Rename macro definitions with CamelCase unit suffixes (Hz and mVpp)
to uppercase to follow the Linux kernel coding style and resolve a
checkpatch.pl check.

Signed-off-by: Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>
---
 drivers/staging/iio/impedance-analyzer/ad5933.c | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/drivers/staging/iio/impedance-analyzer/ad5933.c b/drivers/staging/iio/impedance-analyzer/ad5933.c
index 51d73c5ab9a1..e3b08046a919 100644
--- a/drivers/staging/iio/impedance-analyzer/ad5933.c
+++ b/drivers/staging/iio/impedance-analyzer/ad5933.c
@@ -45,10 +45,10 @@
 #define AD5933_CTRL_POWER_DOWN		(0xA << 4)
 #define AD5933_CTRL_STANDBY		(0xB << 4)
 
-#define AD5933_CTRL_RANGE_2000mVpp	(0x0 << 1)
-#define AD5933_CTRL_RANGE_200mVpp	(0x1 << 1)
-#define AD5933_CTRL_RANGE_400mVpp	(0x2 << 1)
-#define AD5933_CTRL_RANGE_1000mVpp	(0x3 << 1)
+#define AD5933_CTRL_RANGE_2000MVPP	(0x0 << 1)
+#define AD5933_CTRL_RANGE_200MVPP	(0x1 << 1)
+#define AD5933_CTRL_RANGE_400MVPP	(0x2 << 1)
+#define AD5933_CTRL_RANGE_1000MVPP	(0x3 << 1)
 #define AD5933_CTRL_RANGE(x)		((x) << 1)
 
 #define AD5933_CTRL_PGA_GAIN_1		(0x1 << 0)
@@ -70,8 +70,8 @@
 #define AD5933_I2C_ADDR_POINTER		0xB0
 
 /* Device Specs */
-#define AD5933_INT_OSC_FREQ_Hz		16776000
-#define AD5933_MAX_OUTPUT_FREQ_Hz	100000
+#define AD5933_INT_OSC_FREQ_HZ		16776000
+#define AD5933_MAX_OUTPUT_FREQ_HZ	100000
 #define AD5933_MAX_RETRIES		100
 
 #define AD5933_OUT_RANGE		1
@@ -304,7 +304,7 @@ static ssize_t ad5933_store_frequency(struct device *dev,
 	if (ret)
 		return ret;
 
-	if (val > AD5933_MAX_OUTPUT_FREQ_Hz)
+	if (val > AD5933_MAX_OUTPUT_FREQ_HZ)
 		return -EINVAL;
 
 	if (!iio_device_claim_direct(indio_dev))
@@ -693,7 +693,7 @@ static int ad5933_probe(struct i2c_client *client)
 		st->mclk_hz = ext_clk_hz;
 		st->ctrl_lb = AD5933_CTRL_EXT_SYSCLK;
 	} else {
-		st->mclk_hz = AD5933_INT_OSC_FREQ_Hz;
+		st->mclk_hz = AD5933_INT_OSC_FREQ_HZ;
 		st->ctrl_lb = AD5933_CTRL_INT_SYSCLK;
 	}
 

---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261226-iio-ad5933-fix-camelcase-macros-a87e16512be1

Best regards,
-- 
Ram Jhydell Balala <rjbalala.thefrontier@gmail.com>


