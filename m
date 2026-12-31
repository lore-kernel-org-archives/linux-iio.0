Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=43.163.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798699957;
	b=yEamDwXEgLFpC/d9Yu3oUkUTHmjAtTtjtdRRXoFZNOJEJhpp1wx2Gw6AQXPIy35vW2A0
	 4EdhHvbnYLZJCXTrrcAvkWu5tTR8X2PO22OGQzeaxF+IUmukHfRKRxe+CCIwCzm42rIP6
	 ST5GH8Yreh5+xx2CZg42T1hlPFljRmKmHiD4wwXyZ8mGAVXe/WzXDJ/YtxnTmTepxxMCe
	 IkRCzzIJKjPotre5ESZhDvy2TPWGCyx9K03K6hV0z/O2xyLefQ+lZO8FjSHZ5T39TB4yZ
	 At/+nYUo5pdWlNGT1hyRpCiR7mHIvJijaH7Zw05T+VXwFZBsmVWpdbERZbQv3b7Rcxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699957;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=4w6gny5dt/4AfIiwWFH+Yu3EtpaAuOKsbJKypjlFBNU=;
	b=nEIMVPwEq8ltKosp22sV3z72v5yOWI25JtXLlneEjrzbzwWbdEZ5LDyfFifzW6q20Un1
	 NcLo9McG/vL36q+Xqzl8TXv6yxyupCEZczpxMOEUSOG3da09fhyTgJE0oJ75Qz4/KFj06
	 RAHo7wYD+IbeIb0E5+HM33FqeF2xGdy+LS8Qpv1RzcZbkIiukzptx44zymTIdMOsCYIha
	 1PZKiuerO7Iy5Jqw87RxroQAZqQI1B1j0e9TDu6hOKwH+xg9jzbihHlTrJOftbLW97IXb
	 Jj/2+lD8JfdUCHvymopGCWXJqriEnL1a/Tuo0fL7uXq3cDE870AS750mxDYhhFhlU8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=l06vGigU;
	arc=none smtp.remote-ip=43.163.128.50
Received: from xmbghk7.mail.qq.com (xmbghk7.mail.qq.com [43.163.128.50])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B72E5606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 06:52:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B72E5606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=l06vGigU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798699952; bh=4w6gny5dt/4AfIiwWFH+Yu3EtpaAuOKsbJKypjlFBNU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=l06vGigUM+zHWNCREkPxl/fftgR1Qa10mY7ijf2rTmjvtDzcVucqRFB+yC/KO5GVP
	 zyODksqbV6ThO2H30KwjDt140+PLDMbizDSKnVGMchbf+LAcjoMJ2psziT4zucjmJD
	 Bk8SGGwouPCXomCBewaaChUcJ3YNhGf+wL3hYYpg=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrsza73-0.qq.com (NewEsmtp) with SMTP
	id D1E08C84; Thu, 31 Dec 2026 14:52:30 +0800
X-QQ-mid: xmsmtpt1798699950ta8b43axp
Message-ID: <tencent_577A2ED88311D23BA57338F71292548D9607@qq.com>
X-QQ-XMAILINFO: OQac6g2KrvnWwqTxBBZBGc5Bun3KpXFc4gj9qbCQDj6l0Ib81l9cKwUEleXQ6Y
	 M9CMoXYm5yQfyZVhKGv+oxT22d05DuMEBQvdsomeASC9xDBkxQofnn5JPQK+bvXLM7sUEirQR0XQ
	 8h/fEJy856fZ5ihIXPkLrCbQKiBqED4HhQP1SKt+Nb6+eqqXIRcSp0gB3ZpnfdGbWGNBMHBKxAI4
	 2n7AR9R+V6AY4Lh9syTJU0ZHZ6gLKEmLq4xROjRZmXkBLUg5M4iQblq3da34JK6dKjlkvFQI+YPs
	 G76FzvWTSKvOsRdbl80dV2f8/Y5xcFhhrEL+kQb/UAcHiR5h9cxQyAryISYj7gNaa6Kl6awx9DiP
	 AJlDIFoxpDDf93eH9nO0UhAM6Ke2FNuJsPlEB0usYOE5GRULNSau3VKUdXDiEWxJ1ul4nLnM9Au4
	 8ThxGOTyaor9XpNhOtWqnvnyb43r/le4EnG384c3m1PUiBmOgmjyKyxYhWdbi4OOLEw3jLDQTGY5
	 T07B7o5K6nG/cX4U88jl87ZYIXWeqnQ5/4DmVam5fkRpA/aw7oi+ypzL3awEpg+dLsinlrI07Ite
	 Ouu5wiEDbVskjYO489Re9NCXfIB/nE+6AK/TVSWhawJv6g1y2MLSw53v8iiLkihitClJhqTwa0yL
	 osfxmLIXSUnAxd1d97fN+45Y2C6oId5XTCyR1+sfI484vBt+6tIYLzzOuVbRr7LrIZ5/NdzgnLTl
	 2/tY6JYsfzQk1YtHoLszwmBEgKsjJ8yj9li/q2XIJiCwzwbwLcp/AE3W40JXDuvLaIwoD8gWOF/K
	 o8GBOUFytGU0VLvJs212meP0W+IXvNgwmG1rOQBNBNe6dORQjUAJIwM6hJIbufZaBJ0DnLxbzcP4
	 L5HHckc686KlnDWuXvOYkqYZMx3nApG0b6rNnoAcwwwlQ7PvH4u4SxdRKZ8PvX/2+Sa3i5Bvsi25
	 JR4fsYuh0op7yv52xdcZzVgQtZauR4jAdQ9EvmipZHumsh+NwFWKlkrU+fdYq/JyJReZu9MstaF5
	 BKgkbFwTneSkREDwquiYCwa2cNN1wP9Bi5sWHZN07tUAHiSSpf22QXLw9Ry19djuLsyFmahLL28Z
	 5blVVE9Hc71SUg2IYb1IRFFRGvX68abnEi/2hpO267X3/g+eY=
X-QQ-XMRINFO: MPJ6Tf5t3I/ylTmHUqvI8+Wpn+Gzalws3A==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH v3 1/2] iio: chemical: sgp40: fix indentation in sgp40_exp()
Date: Thu, 31 Dec 2026 14:52:31 +0800
X-OQ-MSGID: <20261231065232.10272-1-2653430692@qq.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <tencent_A25B89482A4CCB0757D6812669B5D228DC06@qq.com>
References: <tencent_A25B89482A4CCB0757D6812669B5D228DC06@qq.com>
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

Use tabs instead of spaces for indentation as reported by
checkpatch.pl. While at it, sort local variables in reverse xmas tree
order.

No functional change.

Signed-off-by: Congqiang Gao <2653430692@qq.com>
---
 drivers/iio/chemical/sgp40.c | 66 ++++++++++++++++++------------------
 1 file changed, 33 insertions(+), 33 deletions(-)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index b2b5e32a9eb2..356ab207304e 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -105,41 +105,41 @@ static const struct iio_chan_spec sgp40_channels[] = {
 
 static u32 sgp40_exp(int exp, u32 power, u32 rounds)
 {
-        u32 x, y, xp;
-        u32 factorial, divider, xmax;
-        int sign = 1;
+	u32 factorial, divider, xmax;
+	u32 x, y, xp;
+	int sign = 1;
 	int i;
 
-        if (exp == 0)
-                return 1 << power;
-        else if (exp < 0) {
-                sign = -1;
-                exp *= -1;
-        }
-
-        xmax = 0x7FFFFFFF / exp;
-        x = exp;
-        xp = 1;
-        factorial = 1;
-        y = 1 << power;
-        divider = 0;
-
-        for (i = 1; i <= rounds; i++) {
-                xp *= x;
-                factorial *= i;
-                y += (xp >> divider) / factorial;
-                divider += power;
-                /* divide when next multiplication would overflow */
-                if (xp >= xmax) {
-                        xp >>= power;
-                        divider -= power;
-                }
-        }
-
-        if (sign == -1)
-                return (1 << (power * 2)) / y;
-        else
-                return y;
+	if (exp == 0)
+		return 1 << power;
+	else if (exp < 0) {
+		sign = -1;
+		exp *= -1;
+	}
+
+	xmax = 0x7FFFFFFF / exp;
+	x = exp;
+	xp = 1;
+	factorial = 1;
+	y = 1 << power;
+	divider = 0;
+
+	for (i = 1; i <= rounds; i++) {
+		xp *= x;
+		factorial *= i;
+		y += (xp >> divider) / factorial;
+		divider += power;
+		/* divide when next multiplication would overflow */
+		if (xp >= xmax) {
+			xp >>= power;
+			divider -= power;
+		}
+	}
+
+	if (sign == -1)
+		return (1 << (power * 2)) / y;
+	else
+		return y;
 }
 
 static int sgp40_calc_voc(struct sgp40_data *data, u16 resistance_raw, int *voc)
-- 
2.34.1

