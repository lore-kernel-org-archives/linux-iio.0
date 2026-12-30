Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=37.230.196.243
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798628475;
	b=cksc2goUsPlwOpbBwlGMN2eSZKnATqi8i1uOsjJHBwPhbmUHh+sb2R/5Tn9QWR4wBBIC
	 7NFdJNsG+HjVpqD0dPBHou1i49IDn5KqZ38pOBfabrEF+zDY/LwOtg6QHOCg22EIKXOnO
	 D7RKHCAdDZpfQLvUFmg6RYSszSEp/iZJSZiuBwfxsHsIUwxwa16cWR3JynIoT7rTWYhxJ
	 YgzbhXYxkR/LaZI1uDQKSHiQgmuJI0zt/u7/lrxd6C/uyyFp8OpGgaeNxJfwYsOoRfLhP
	 NItc2NeTOl/SZdGSI9TQvdlDNwY0MbTARSk/1DJeZPfrIAQLbjxib3khB/oPvv1HzGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798628475;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-KSMG-AntiPhishing:X-KSMG-AntiSpam-Auth:
	 X-KSMG-AntiSpam-Envelope-From:X-KSMG-AntiSpam-Info:
	 X-KSMG-AntiSpam-Interceptor-Info:X-KSMG-AntiSpam-Lua-Profiles:
	 X-KSMG-AntiSpam-Method:X-KSMG-AntiSpam-Rate:X-KSMG-AntiSpam-Status:
	 X-KSMG-AntiSpam-Version:X-KSMG-AntiVirus:X-KSMG-AntiVirus-Status:
	 X-KSMG-LinksScanning:X-KSMG-Message-Action:X-KSMG-Rule-ID;
	bh=zdZ9eU1TkvMZ6wjb7cVHopiK6xIkTchIX8xj554zwnw=;
	b=0j8c0TZnJI4vs8Cw6CtcNpuUV6Yg9mTs1Y7xCY/ndzV0WK3OztoUK2xXnGDdfX3YkptJ
	 M6oC1XfM1Rj9xFWUuYjRvNbJKMo5LDYlOCzmmlENazttC1I7Te6/aci3suoz/PXgNyur1
	 5k4DbYIYC8y+3OG3iSeuxEFMTZ5kqsQKtgW0Docpqli4hUJIS0tXX/LewGqE9tnqHVZ41
	 /WHib3guOE/jAtQ8kzc44S9x5GaWwSUJCUMQq3zhivlQu4ViqYn4jzBmiTOIBeI+juMG0
	 YVifsQCgv+/T02wGz6d6Q++j61Ew/TeQDAQcaj39d6ARXKvLe7XI3SJek0UJ8uTl4ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=astralinux.ru;
	spf=pass smtp.mailfrom=astralinux.ru;
	dkim=pass header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b="KCTdH/w7";
	arc=none smtp.remote-ip=37.230.196.243
Received: from mail-gw01.astralinux.ru (mail-gw01.astralinux.ru [37.230.196.243])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C208D606A31F
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 11:01:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C208D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astralinux.ru
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astralinux.ru header.i=@astralinux.ru header.a=rsa-sha256 header.s=mail header.b=KCTdH/w7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=astralinux.ru;
	s=mail; t=1798628464;
	bh=KzE9fOb5WxNuWcx9M4wnh0LzzAvSs6hCq3Y6xzkbjk8=;
	h=From:To:Cc:Subject:Date:From;
	b=KCTdH/w7ulYuvQ4Cx/4rkZuM0SsgLJh6wLOLpvJIQrkdrWTCE1qJk9r6tn9wKjHMM
	 albxehm+8WaWTdJBSx+WhNUWZ2lfz5WBp/R9ylSBLW02stOw6eYQMAo9Nl7997NOCe
	 9MgOk6WbXCE9N/41SstlCtS0WKoe2S9WyRZDJOMpD6/o/EJxi19M1usxCzlP9QxxVR
	 HqKdVAVFT/qwG8b64Fu+FM78Q8wPXWP4LP50j9KBTWHoMbDerVnziRQ9kWNItul3ek
	 Ijp/a1RPthht2NCnV3xbJOt5LrN2TQXvu5N0UmlJ8gg/vwvSfRxx1FIGFb0V7KqckQ
	 96JfqMcg3JnQQ==
Received: from gca-sc-a-srv-ksmg01.astralinux.ru (localhost [127.0.0.1])
	by mail-gw01.astralinux.ru (Postfix) with ESMTP id B3825258CB;
	Wed, 30 Dec 2026 14:01:04 +0300 (MSK)
Received: from mail.astralinux.ru (unknown [10.205.207.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mail-gw01.astralinux.ru (Postfix) with ESMTPS;
	Wed, 30 Dec 2026 14:01:03 +0300 (MSK)
Received: from rbta-msk-lt-302690.astralinux.ru (rbta-msk-lt-302690.astralinux.ru [10.198.49.121])
	by mail.astralinux.ru (Postfix) with ESMTPA id 4jznDv1MQkz1SWD;
	Wed, 30 Dec 2026 14:01:03 +0300 (MSK)
From: Alexandra Diupina <adiupina@astralinux.ru>
To: Mudit Sharma <muditsharma.info@gmail.com>
Cc: Alexandra Diupina <adiupina@astralinux.ru>,
	Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Javier Carrasco <javier.carrasco.cruz@gmail.com>,
	Ivan Orlov <ivan.orlov0322@gmail.com>,
	linux-iio@vger.kernel.org,
	lvc-project@linuxtesting.org
Subject: [PATCH] iio: light: bh1745: validate gain and integration time selectors
Date: Wed, 30 Dec 2026 14:00:38 +0300
Message-Id: <20261230110038.22794-1-adiupina@astralinux.ru>
X-Mailer: git-send-email 2.30.2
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
X-KSMG-AntiPhishing: NotDetected
X-KSMG-AntiSpam-Auth: dkim=none
X-KSMG-AntiSpam-Envelope-From: adiupina@astralinux.ru
X-KSMG-AntiSpam-Info: LuaCore: 139 0.3.139 774ac3deb691ec43dc651ed21a61d7679e3f8555, {Tracking_internal2}, {Tracking_from_domain_doesnt_match_to}, astralinux.ru:7.1.1;mail.astralinux.ru:7.1.1;127.0.0.199:7.1.2;d41d8cd98f00b204e9800998ecf8427e.com:7.1.1, {Tracking_test_seen_ips_negative}, {Tracking_test_seen_urls_domains_negative}, FromAlignment: s
X-KSMG-AntiSpam-Interceptor-Info: scan successful
X-KSMG-AntiSpam-Lua-Profiles: 208924 [Dec 30 2026]
X-KSMG-AntiSpam-Method: none
X-KSMG-AntiSpam-Rate: 0
X-KSMG-AntiSpam-Status: not_detected
X-KSMG-AntiSpam-Version: 6.1.1.29
X-KSMG-AntiVirus: Kaspersky Secure Mail Gateway, version 2.1.0.7854, bases: 2026/12/30 09:31:00 #29085583
X-KSMG-AntiVirus-Status: NotDetected, skipped
X-KSMG-LinksScanning: NotDetected
X-KSMG-Message-Action: skipped
X-KSMG-Rule-ID: 1

BH1745_CTRL1_MEASUREMENT_TIME_MASK is 3 bits wide (values 0-7),
while bh1745_itimes[] only defines selectors 0-5. Values 6 and 7
are marked as forbidden in the datasheet. If the device returns
one of them, iio_gts_find_itime_by_sel() returns NULL and
bh1745_get_scale() dereferences it unconditionally.

A gain selector missing from bh1745_gain[] is currently only
rejected indirectly inside iio_gts_get_scale().

Use iio_gts_find_int_time_by_sel() and check both selector lookups
for errors, returning the lookup error for unsupported register
values.

Found by Linux Verification Center (linuxtesting.org) with SVACE.

Fixes: eab35358aae7 ("iio: light: ROHM BH1745 colour sensor")
Signed-off-by: Alexandra Diupina <adiupina@astralinux.ru>
---
 drivers/iio/light/bh1745.c | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/light/bh1745.c b/drivers/iio/light/bh1745.c
index 68baf5cc14b5..b2e3186ed2cf 100644
--- a/drivers/iio/light/bh1745.c
+++ b/drivers/iio/light/bh1745.c
@@ -255,8 +255,7 @@ static int bh1745_get_scale(struct bh1745_data *data, int *val, int *val2)
 	int ret;
 	int value;
 	int gain_sel, int_time_sel;
-	int gain;
-	const struct iio_itime_sel_mul *int_time;
+	int gain, int_time;
 
 	ret = regmap_read(data->regmap, BH1745_MODE_CTRL2, &value);
 	if (ret)
@@ -264,16 +263,19 @@ static int bh1745_get_scale(struct bh1745_data *data, int *val, int *val2)
 
 	gain_sel = FIELD_GET(BH1745_CTRL2_ADC_GAIN_MASK, value);
 	gain = iio_gts_find_gain_by_sel(&data->gts, gain_sel);
+	if (gain < 0)
+		return gain;
 
 	ret = regmap_read(data->regmap, BH1745_MODE_CTRL1, &value);
 	if (ret)
 		return ret;
 
 	int_time_sel = FIELD_GET(BH1745_CTRL1_MEASUREMENT_TIME_MASK, value);
-	int_time = iio_gts_find_itime_by_sel(&data->gts, int_time_sel);
+	int_time = iio_gts_find_int_time_by_sel(&data->gts, int_time_sel);
+	if (int_time < 0)
+		return int_time;
 
-	return iio_gts_get_scale(&data->gts, gain, int_time->time_us, val,
-				 val2);
+	return iio_gts_get_scale(&data->gts, gain, int_time, val, val2);
 }
 
 static int bh1745_set_scale(struct bh1745_data *data, int val)
-- 
2.30.2

