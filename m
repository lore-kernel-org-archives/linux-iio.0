Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=162.62.57.87
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798547194;
	b=COqNBxXzbM+B1XB5KBwS9ljhNiKDjaTIKfpCEogzuvUCReE8KamfXWEpsBKSwkDGyRw9
	 mRmpnnlnTVbfmEAkA4Ud+OT923xCW86AU/KqIyEz0sY9uRaw9/weWb73z1iPHLhw2nCiX
	 /hiDpsZiGvQ2tXqv7JfFyIBZYiCXBQ04ezYpG8H9AYpm24BCH8y7LpBvBcC7Oi2pcB6B7
	 zNY0XINvCi0n9YW9P8jbz7S7KaOgzAIxyzBLJX7jXqswDkdsjHaYf/4ivoKceIGwaKTTP
	 v1sQGw6GXtl85WuTLxKbwZrEppQDyuwbEe9AsrAOwsb6h5BJqjOpKBoUPIy8TDNx6FA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798547194;
	h=DMARC-Filter:DKIM-Signature:Received:X-QQ-mid:Message-ID:
	 X-QQ-XMAILINFO:X-QQ-XMRINFO:From:To:Cc:Subject:Date:X-OQ-MSGID:
	 X-Mailer:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=GWrpdrAl4sHdofDqEHt+d3o9Vd/dJOK8FueAl/2FMLs=;
	b=TpEbcGphUTFwsXdNl/3KF7s67gdkpwc5/edOH0u1hMOH0c6OD2kULfh3WdKzB+nNlN7i
	 jQGqZWXzzbTFDE0/QqEeT/0SqBd7N9mpBKwLVcSOw7gSkfKczTwnHg0rddFdVriIFR078
	 cGey8+fCWRA2c/wi4IacV879NK9RY70NjRNvihxikWhE7TpFDuELmWgKdoISA0XLTqH/M
	 4sLyEzlVDoTk19BnoA7aFYM41UWWgmyZHYydiipiWBcDcnifCI+WURKlx6O7Avmj3E6rt
	 7K3MHrutOWDmU4HEMu45Y3tflkEMku7i6h2Qxcdorgc8RMPxpD42q+ZpenxpHOcrL8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=qq.com;
	spf=pass smtp.mailfrom=qq.com;
	dkim=pass header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T8dw+Ej1;
	arc=none smtp.remote-ip=162.62.57.87
Received: from out162-62-57-87.mail.qq.com (out162-62-57-87.mail.qq.com [162.62.57.87])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC63E606A335
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 12:26:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC63E606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=qq.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=qq.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=qq.com header.i=@qq.com header.a=rsa-sha256 header.s=s201512 header.b=T8dw+Ej1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qq.com; s=s201512;
	t=1798547188; bh=GWrpdrAl4sHdofDqEHt+d3o9Vd/dJOK8FueAl/2FMLs=;
	h=From:To:Cc:Subject:Date;
	b=T8dw+Ej1ACDME1AnUHIbfTurREZxXS/x87isiBJswjYNLFiHqONcHCHDKJwM0ajC5
	 JdlTq15lQji+ZroSjEnEd+0KGl6Zm+i5XYiW/JZhSLizVhzuXnM20g2vq0xijIJUas
	 uAK3nYGaygD1mRrZ/h2S84Wv4zloG4nDaHJpf2Zw=
Received: from DESKTOP-W23V6AM.localdomain ([36.62.198.248])
	by newxmesmtplogicsvrszb51-0.qq.com (NewEsmtp) with SMTP
	id 6993A6E4; Tue, 29 Dec 2026 20:26:25 +0800
X-QQ-mid: xmsmtpt1798547185tg4yajvpi
Message-ID: <tencent_78EBF66094F45B49010EB3E42BD5BF858305@qq.com>
X-QQ-XMAILINFO: MvUAcPkRmFBfzRf9CuIaLyensmSR62wOmatREN7oKqZRb8qX4J6lHLTz6TCp7z
	 qRS77W7KvfXtP9ZfrAdbneaOzmlFo7JFGbprEl8dx/UNGG4hXS8ROeki6e/n/vsYv6AXfABbldtX
	 jOxDvQf1AczhGnhycv9gGdJ1kI+NU90QuerO6wiFcnoQN4R2zmOFWjBykPpbXPoGFlo4yZZCo5QL
	 k/5AwlqiIxE7Xxl7s8YGtg9QUEwdULXAXZTtGzRNceNxdVUubwtWkNcbnAtPDSS8h+PfG8SJxqg+
	 5rAC/dtm9eLizUouDufc72wBoBtweT1luj7HSCCo8PlIcBD4xiNZ41QyV6sHDxvkMEWEslpgb3n5
	 LVid+VVcmmZQtmeeZVgUTpMLSaSvUeagRdYcbgxrrnVUsIWX+Lg1KiLKzO+TZ3HPIjYi4qwSTuVo
	 qJcG7W9wAwrVgKNnjJOU3QVI4pB++0Xwu6m12IlSADhTl/HYuWUkDpaENgbOspDw0M1abFrmxoBi
	 4hjD70d6EDDqM7ww7x00+ZNq2SLCYYJtohWEWhRIKQpA/d0Z9Ltq7ZXT1iz02jDKQqFzvNSmO1w0
	 Rf2+YvPRDIE0ciJWVpY8vf/rOzElRbFGZgUOMdn1mM7Ui4IDFpHi3jo33HFu++XYCkrcxQLV0hDK
	 V8xDUR+k1PAgGqKhtgyuZ+pCtPPY9Wx2mJ/4vFIpd+kl9maHOO5zLwm/jKWUuqGPBUEkN1W+xRCv
	 Eq0uZHre0KZr1hG0EDbLEQrBOESsiYhKKVjgH725/Nmr1Ydn+BTWnl+QhnOW00dUy+jCRwABnENf
	 ofkosd22zU5iDeZaOGYvom9cAkANb1ejLYLC9KVv3++FhHoasdSFKu4+srMK9kmol4jS35ZhyEhe
	 Yyg/wkIaZyTKDOaCM6IQxSa3cWyy1sEGLLc+3TGPVLvLdjOYxA8WQc/cNq3TRfeEpTbFpIAxz/eV
	 z6S+a8HmoZOWpMnDpR7DQ/3hzo8ejI49c//bw8FxHUyYFA3Fo9+VPoRKYNiMSknQuK3nlJndzQeM
	 Oq/TrJBHEPPLcZlyUd4uAHdyCDFVK+LrJpcA+JcU0ltGB3vPhjUbeIAtcqV/HlBI093Rf9cXVtBS
	 OeOhWtaqe584b9bPIPD1H1xVvZtpmgtgcoLMvd
X-QQ-XMRINFO: NI4Ajvh11aEjEMj13RCX7UuhPEoou2bs1g==
From: Congqiang Gao <2653430692@qq.com>
To: Andreas Klinger <ak@it-klinger.de>
Cc: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Congqiang Gao <2653430692@qq.com>
Subject: [PATCH] iio: chemical: sgp40: fix whitespace issues
Date: Tue, 29 Dec 2026 20:26:25 +0800
X-OQ-MSGID: <20261229122625.104168-1-2653430692@qq.com>
X-Mailer: git-send-email 2.34.1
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

Fix whitespace issues reported by checkpatch.pl: replace spaces with
tabs for indentation in sgp40_exp() and remove a superfluous space
before the closing parenthesis in sgp40_calc_voc().

No functional change.

Signed-off-by: Congqiang Gao <2653430692@qq.com>
---
 drivers/iio/chemical/sgp40.c | 68 ++++++++++++++++++------------------
 1 file changed, 34 insertions(+), 34 deletions(-)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index b2b5e32a9eb2..146122c7c84d 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -105,41 +105,41 @@ static const struct iio_chan_spec sgp40_channels[] = {
 
 static u32 sgp40_exp(int exp, u32 power, u32 rounds)
 {
-        u32 x, y, xp;
-        u32 factorial, divider, xmax;
-        int sign = 1;
+	u32 x, y, xp;
+	u32 factorial, divider, xmax;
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
@@ -179,7 +179,7 @@ static int sgp40_measure_resistance_raw(struct sgp40_data *data, u16 *resistance
 	tg.rht_ticks = cpu_to_be16(ticks16);
 	tg.rht_crc = crc8(sgp40_crc8_table, (u8 *)&tg.rht_ticks, 2, SGP40_CRC8_INIT);
 
-	ticks = ((data->temp + 45000) / 10 ) * 65535 / 17500;
+	ticks = ((data->temp + 45000) / 10) * 65535 / 17500;
 	ticks16 = (u16)clamp(ticks, 0u, 65535u); /* clamp between -45 .. +130 °C */
 	tg.temp_ticks = cpu_to_be16(ticks16);
 	tg.temp_crc = crc8(sgp40_crc8_table, (u8 *)&tg.temp_ticks, 2, SGP40_CRC8_INIT);
-- 
2.34.1

