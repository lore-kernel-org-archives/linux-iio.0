Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796724442;
	b=3livwcBRc4KQIG7jO8mprh0Bnqv5RUq/CVTbbzZ3OollBMRhyk/Jl4wZZYU3R0R3pZpP
	 lwfmFUFnBfJr1CcW3QBIbZqTePC/Fmy0v0ldo3d6DfwJkl9w06Pyz8eqwGSkQyVoy8C30
	 7DVp42vIR1VsRyF0tjWC+0l79hOOsiSvTZCXnNGGtjjwNh6mybKStm7u7tGYTYF2WlKFI
	 Z73vi+2mcA1OdSyVV7KclBBrrAg29FsYb/t+SaX5Rnz1G+b3mYFRS79OVSscX8Z0yRhyT
	 xhSnalFRMx6LITWAdaLmv/lWjWnKt7FI1fZ4eaFdUQaLQ9OZYiLJbLdoJVo7OZIPaJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796724442;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=/BlJ1QZVxJy+iqZG27TYZehjeMwS/qtlDpwznggpe+I=;
	b=JFw2XrYerx+LQYsU7iYxy0cxOQSLgUWlct1fzWQTMwt4A9aGJtU09HZb+zr2ZLTAUzv0
	 /yChCGX6WRVYn1S6Q2pFR2ha7BEfUR325NaAaAjDB7RYL7RlnaSbqO3ePZHPB+pNDja0L
	 wL51VWkZeyjAoNGpr1lwJ262x0tauAEfAkqX1Bu9F5JQfg4gZjIAG2HUKzCs+SoyCZWcv
	 3ureFBzlrqkw60Cmr5o0rQo93eg+Y7HlhvlTGX/OjnG/onF6pb9XJ689TAjb6H4Wpb1Ye
	 IJX3ZkednnCLq6g657iwoFt6Ra8372PeSApBLE/5xFisNolVkB2nLcoZmFPNfDfyXNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=bRepBLMK;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MXJ9Ldkx;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B09D606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 10:07:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B09D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=bRepBLMK;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=MXJ9Ldkx
DKIM-Signature: a=rsa-sha256; b=bRepBLMKblvCncMr38HMVDcUNMDKWWNsFiOTFb550RFcHWnm3g2vrIo1KYSPkUw29ont7NLeYxcxS2h0wb7b22A79JUlbobIzC9U7qjbQrDuSg1XNYbRDUW+YOmL9S+FfgeagHI/qPm7uYjxJUQAehaPzNlKyI7iKSLRU2AeXzDNigR/LR0Z7fmm5VlqmJslfuALHv4+Ht6tHizkK63+puKCrm8MMjM9tzLbHtH+muCOpYwXKqS1GT5ZpvraiI9FNSPiKV9ZK9ECOXUgDetfXDtD6Gh/WbcXuq9vo8ullgilFbujSfx6pBZJMqwDosuISbJVcVyYeXtmOctinJ7VLw==; s=purelymail1; d=jakkapong.dev; v=1; bh=duZLb9bPtrJl+Y3eoOeKLUHlAdzvmWLvoOFiuhNzPtE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=MXJ9LdkxOMxMJMGeu7lGZEB6ZsoZMYeQGiAbVzynp3+25gXtxofgZ8rPeDy6j89lZN8WoXTyA3SWWm+aDfcfs286vkR7VunLNL8VlGzUcDuyz47wjTGyM717JC5qvOQYNVTrpwl8q2U+NKmTh5MsXRGAsF7TRc2bXQuYCyTimq13UsFh4HsGXBSfCNVAl2pycg/2V6hddEYCd7Cp02Jz9UjIW3tSzAL98PoLCZJkpl412huHtR5YkcYylD3ieQ1PzGZZeOurgkUTGd5R9S0vjY15hPTAZwykhjV1F5bwlq5XXJb7paqATIN/EGxmwz3lsOYT0b35TR1EQiUSUFVx6A==; s=purelymail1; d=purelymail.com; v=1; bh=duZLb9bPtrJl+Y3eoOeKLUHlAdzvmWLvoOFiuhNzPtE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1978296353;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 10:07:19 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	josua@solid-run.com,
	architanant5@gmail.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH 1/2] iio: adc: ti-ads1015: Use the chip's channel count
Date: Tue,  8 Dec 2026 17:06:56 +0700
Message-ID: <20261208100657.76724-2-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208100657.76724-1-me@jakkapong.dev>
References: <20261208100657.76724-1-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Use the number of channels of the chip, instead of ADS1015_CHANNELS, to
initialise the per-channel data in probe() and to check the channel
nodes. The timestamp, last in each channel array, is not counted.

This prepares for the TLA2021, which has a single channel.

No functional change for the supported chips.

Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    AI assistance: Claude analysed the problem, wrote the commit message an=
d
    changed the channel node check; a local Qwen model changed the loops.

 drivers/iio/adc/ti-ads1015.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index a677ec7abda2..416e1121f2eb 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -875,7 +875,7 @@ static int ads1015_client_get_channels_config(struct i2=
c_client *client)
 =09=09}
=20
 =09=09channel =3D pval;
-=09=09if (channel >=3D ADS1015_CHANNELS) {
+=09=09if (channel >=3D indio_dev->num_channels - 1) {
 =09=09=09dev_err(dev, "invalid channel index %d on %pfw\n",
 =09=09=09=09channel, node);
 =09=09=09continue;
@@ -984,7 +984,7 @@ static int ads1015_probe(struct i2c_client *client)
 =09 * Set default lower and upper threshold to min and max value
 =09 * respectively.
 =09 */
-=09for (i =3D 0; i < ADS1015_CHANNELS; i++) {
+=09for (i =3D 0; i < indio_dev->num_channels - 1; i++) {
 =09=09int realbits =3D indio_dev->channels[i].scan_type.realbits;
=20
 =09=09data->thresh_data[i].low_thresh =3D -1 << (realbits - 1);
@@ -995,7 +995,7 @@ static int ads1015_probe(struct i2c_client *client)
 =09ads1015_get_channels_config(client);
=20
 =09/* Channels without a label property fall back to the datasheet name */
-=09for (i =3D 0; i < ADS1015_CHANNELS; i++) {
+=09for (i =3D 0; i < indio_dev->num_channels - 1; i++) {
 =09=09if (!data->channel_data[i].label)
 =09=09=09data->channel_data[i].label =3D
 =09=09=09=09indio_dev->channels[i].datasheet_name;
--=20
2.47.3

