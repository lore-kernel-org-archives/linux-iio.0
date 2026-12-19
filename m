Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797665946;
	b=wnoC2RjeDLL4vEAStLUjTkvgytnAsORZWgXATPlaeTqpi8jlA4vsc/MlGpyKVDTvJ4pF
	 Bn+HNz+bUEKBg1LgYSxrFY4UXPPE/zEy60omarBQcIN9jXvP3Rn6r095fw1yzLO/avPHJ
	 m2mUZwItkkTd2CJOIPmY/P/i+N++54Du3rHKpY9wNMvc297j9ELPoM6j+nsPbba5WR5gf
	 fASmcKgD5ujq92oIB2X7uGDxMtE2sRTzadgkSSO71r6Md5UrIx+U8FOt184UFacimShA4
	 2HoakwLK3/J2zJFvUeokXjrSn9FCTL6kdnADEoAb+lZlGw8Ip1USdvvyB2uVuxnIZQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797665946;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=j4KjmvHLk3ArmdzNC8wmymljRqfFmv61TDMm+AAiILI=;
	b=ERMylmKgDFX96FtHryWB5ISs/iVbLj/YwouFr8tT9J92AJoVd/K0UxL0sQ2I5sVUcjpa
	 r68Ku4ukd4UVRFu+OEVrfbe34AxBFuVZjwjypPTaViLkOgYuUePktR6IoqVtXJMEmjFJt
	 5MNmzguH2EFhU7OrUjQPVpJrPIWTeYRkLWkmWRKXMNOVp4NkquMEqLUTio9AITMPseXpu
	 kaT9EGv3ZujjmLtvz/hmQNEDAUJWuE5wraoaB1ke/SvhyN5/Te6GDvFnEZz9RAvtRl9Ak
	 NqVp79h8MTbr/WN3Paj+nRX53ebUlgbuySQw9FlozZ2S5i9/69L6xyjAw34v/q1G0fQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=n7IiG4LG;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b="CZdGm/E9";
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E218F606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 07:39:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E218F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=n7IiG4LG;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=CZdGm/E9
DKIM-Signature: a=rsa-sha256; b=n7IiG4LGuLR1N9RecvmsbfboFgPCMWbxDdlEhz4xkht+aljWx616vZcYNVYk5/98zpdEKdmFw6gcODNQApvwNupUCyOrunLSGG9JAIlFx1SLwW69cxG4Lcj73U7Li3Kdyirz6xrH/W5CB4u3S91Eqz7VEJoUgP4iE3+5F1716wSn7LDPFSwMAJ+AbEFCChaWFejSXuZZ0GkM+OSPn4OmSzlfXqR22d0KNDcNbXK9pPTd61F+rVBe25ryv6/DVeMHb5435/clyYheg9pf4AeFh436P7J6codKkBwWcNkKgwx//egmHj8d0uLmUPS9mF+Ww7UrCQxMpCfyUCBtfpe4RQ==; s=purelymail3; d=jakkapong.dev; v=1; bh=yC+fdlxU71uIfXGebeiOSNOenves0apTja7g49+Dnig=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=CZdGm/E9vyx70oZGoA3N/hbw1oK+EfcxO/KjGohhXamDmMLNAHcVcvHlE1MEqa2YgOeNZPOB1SVw44dr1Y/GpBbwjuI2j4NoKaxo7iCuKjS9SJ5grn8waiBNlhoMJADzAKPFVtCYAeQmWUKdQi9vyMI/9rUWuOOgD3ka9SQANywntpquO31QRImLgpwh4nTqBFn3NkTLPRW6BDf39do05IlGWZQufUUSagEai3M9mqhv4NGwFCnKDvmQ3uaZXNfiuooyZHAcfBt5Tkq7Qn2AcZdMGziUdJi9pTo6nXMxEk7vvIZyrndrk4JBApNO1VedQJtkpN/xHViNdrqIOpSRRA==; s=purelymail3; d=purelymail.com; v=1; bh=yC+fdlxU71uIfXGebeiOSNOenves0apTja7g49+Dnig=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1312071283;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 07:39:03 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	josua@solid-run.com,
	architanant5@gmail.com,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 1/2] iio: adc: ti-ads1015: Use the chip's channel count
Date: Sat, 19 Dec 2026 14:38:38 +0700
Message-ID: <20261219073839.8387-2-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219073839.8387-1-me@jakkapong.dev>
References: <20261219073839.8387-1-me@jakkapong.dev>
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
index a677ec7abda2b..416e1121f2eb0 100644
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

base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
--=20
2.47.3

