Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797585491;
	b=qpcRGmrNljV1daL0llcwEug0S6Z0d7+8DQEPkS854aAwJNzoXkERMMsssRN2CXCHHd5W
	 AvWzjhYTq9Z3jmXX2AjqbBzJxTU4L7rmDBA2Flle1nECco1ISmb1FHQYoxmwc3+kK9dp3
	 a7ab33yA98r3qDcf2x4FjqBQ+DurTjSgx1Tp+s1Pkk1mYvNAwBWNeLbfNNB8uZLnDbHyq
	 eODcwRmA/0dxAbHjilPnMgDme0yZSuQviYh790g0hppPgJmcrpjU7d1Kb/hJv50HZZwOL
	 9V3p+1//jZVFUli0FaxneQajwZyY9l5hWVjwJR2VNsSeMbtX/Phdvh4KJKNu15zkcoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797585491;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Last-TLS-Session-Version;
	bh=ZlrOaxiV/SHuz6ic4S8fp0FWyoyFFgWXFqjnuRSKd+Q=;
	b=J6ZqhPDuqERX36uwmFG749KDjOoT42pDxcBYT0V//bET6vCx9eTdC4GkmszPsfYXCE4O
	 ak+KCy+aI12J3z7Kt4yq+lgLvRRMdruo8gVKoJQe7xKixFikJDQOlySGEH+tSBFfaKeJS
	 fpVne85nWly5Er9Bydbd1kLSBQRhfi9sfqhAmB81auEMojivuVk6EX69A2v9CgWhqPxCn
	 W540mF5Xvl+LrjPC+BAq8a+giZXPy3xfojzbPcjtUPVkf3Natz3WYuRMxKhX2kOxpHsVf
	 St8Ag8GwSVV3vdDJzIAK//oNKcp6EUNuFsxMbVrXYXnQDxLTuS3tpFdTCqDbk7WnDEw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ze2+gLkP;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E20CB606A32D
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:18:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E20CB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Ze2+gLkP
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id B4DEDC072B8
	for <linux-iio@vger.kernel.org>; Fri, 18 Dec 2026 09:18:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id C3B066054E;
	Fri, 18 Dec 2026 09:18:08 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B364A103C1EAF;
	Fri, 18 Dec 2026 10:18:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797585487; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=ZlrOaxiV/SHuz6ic4S8fp0FWyoyFFgWXFqjnuRSKd+Q=;
	b=Ze2+gLkPadN20KZg02rd+RANoznTFAIA4kLA+jUqxii/gTm/B52o9Xp0faJTmEmfSxQzJF
	bOA11FO681akek8e8lMJzZK7Nn+S4Gqje25eO+VD6PtJVjdEE/V7bjKFkAwdWfAtmIap9Z
	pxh6bkK/g8gLDMJlj4cXufDU9fIcQBSpzX4z9yq6pk56AjKZJiHnQNKqnBhZK6mqsoMGCr
	6FMrU7CdmE0kaBtO5Nm+b9ud9s1yFR4yX/c0cvFW+tEvOmxrZJXAF/t6kAr18DMNGwt8+6
	D8DYBexPrcqTPGD0ofPKNm87p3+b5cJ+WfBeav2AETY7YOHGglB+H2Jp4Q3/7Q==
From: Paul Louvel <paul.louvel@bootlin.com>
Date: Fri, 18 Dec 2026 10:17:46 +0100
Subject: [PATCH 2/3] iio: light: cm36651: use devm_regulator_get_enable()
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
Message-Id: <20261218-iio-devm-regulator-get-enable-v1-2-b00a80ef4864@bootlin.com>
References: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
In-Reply-To: <20261218-iio-devm-regulator-get-enable-v1-0-b00a80ef4864@bootlin.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Kevin Tsai <ktsai@capellamicro.com>
Cc: linux-iio@vger.kernel.org, 
 Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 Paul Louvel <paul.louvel@bootlin.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797585482; l=2493;
 i=paul.louvel@bootlin.com; s=20260313; h=from:subject:message-id;
 bh=rRDCeUBi1IenfrGCQ/X4lQmYtus5BW96D5W7K8Rb1gQ=;
 b=tv+vpmlibIxjLR6u3qrSVLLuRTn9WbO5HYhKqQu5OEc5DJ/euxlpgsij1mqZ31gyCrVB3Zprs
 V0Mnjx+rnKtD/Ht0PHH24LY/WbiwuedUyscBb8Pzh1m2EQiLd9k3iSt
X-Developer-Key: i=paul.louvel@bootlin.com; a=ed25519;
 pk=eLW50NT18UAvUT5cAcYf88zNbBCZDLFXuptpyLVhVIU=
X-Last-TLS-Session-Version: TLSv1.3

The VLED regulator is only needed while the device is bound and the
driver does not use its handle after probe. Use
devm_regulator_get_enable() to manage the supply for the device lifetime
and remove the explicit disable calls.

Signed-off-by: Paul Louvel <paul.louvel@bootlin.com>
---
 drivers/iio/light/cm36651.c | 20 +++++---------------
 1 file changed, 5 insertions(+), 15 deletions(-)

diff --git a/drivers/iio/light/cm36651.c b/drivers/iio/light/cm36651.c
index 6ebd8ce4ca12..7d0931184bdb 100644
--- a/drivers/iio/light/cm36651.c
+++ b/drivers/iio/light/cm36651.c
@@ -131,7 +131,6 @@ struct cm36651_data {
 	struct i2c_client *ps_client;
 	struct i2c_client *ara_client;
 	struct mutex lock;
-	struct regulator *vled_reg;
 	unsigned long flags;
 	int cs_int_time[CM36651_CS_COLOR_NUM];
 	int ps_int_time;
@@ -631,16 +630,10 @@ static int cm36651_probe(struct i2c_client *client)
 
 	cm36651 = iio_priv(indio_dev);
 
-	cm36651->vled_reg = devm_regulator_get(&client->dev, "vled");
-	if (IS_ERR(cm36651->vled_reg))
-		return dev_err_probe(&client->dev, PTR_ERR(cm36651->vled_reg),
-				     "get regulator vled failed\n");
-
-	ret = regulator_enable(cm36651->vled_reg);
-	if (ret) {
-		dev_err(&client->dev, "enable regulator vled failed\n");
-		return ret;
-	}
+	ret = devm_regulator_get_enable(&client->dev, "vled");
+	if (ret)
+		return dev_err_probe(&client->dev, ret,
+				     "failed to enable regulator vled\n");
 
 	i2c_set_clientdata(client, indio_dev);
 
@@ -650,7 +643,7 @@ static int cm36651_probe(struct i2c_client *client)
 	if (IS_ERR(cm36651->ps_client)) {
 		dev_err(&client->dev, "%s: new i2c device failed\n", __func__);
 		ret = PTR_ERR(cm36651->ps_client);
-		goto error_disable_reg;
+		return ret;
 	}
 
 	cm36651->ara_client = i2c_new_dummy_device(client->adapter, CM36651_ARA);
@@ -695,8 +688,6 @@ static int cm36651_probe(struct i2c_client *client)
 	i2c_unregister_device(cm36651->ara_client);
 error_i2c_unregister_ps:
 	i2c_unregister_device(cm36651->ps_client);
-error_disable_reg:
-	regulator_disable(cm36651->vled_reg);
 	return ret;
 }
 
@@ -706,7 +697,6 @@ static void cm36651_remove(struct i2c_client *client)
 	struct cm36651_data *cm36651 = iio_priv(indio_dev);
 
 	iio_device_unregister(indio_dev);
-	regulator_disable(cm36651->vled_reg);
 	free_irq(client->irq, indio_dev);
 	i2c_unregister_device(cm36651->ps_client);
 	i2c_unregister_device(cm36651->ara_client);

-- 
2.56.1

