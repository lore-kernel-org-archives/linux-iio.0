Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686939;
	b=O9LzJPtZtlb+dXiK6edu3elBdaz7SRCXFjOM1leSkiRoJHozXfDB5n75leBRsHHnNsMe
	 B43kJnF5QpTVZKxEiZOw19PoR1hHxjRwPp/H/MoNJa/j7sm3QYg8zySvlHCq7uCzfwwrX
	 IUn25XvQwToVs/BpeIwoxeHvjOfCcC18u4GPKz1A2Z3N1R4ljbV3UFF8qUwWU4wRDzxAn
	 WVRYW0Z+of/xjr7DBQDe+WWdYLWesb82Tdmzpi5G6sZEG2ox5g4VBG4dgu1+jToclElYq
	 geUCvX1nO4sW+tu5hWPuryznbAiRHlOeJU0eMQl590eM72UGjolILmBYGxeaUh3I8CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
	b=SMS1QTLDMCTlUo4HBBUrZPf+XziXdEmatFcx+rPfDxp1KvmtmEHxUFk0u61dlXJd7sMD
	 fAwNDXyniPiZEkFNZM70Elh++GllFJbwfSkHhibuzUVk1B5+Ao0Id2m8X1s+KH2MvwyNN
	 KkkcDLTioWdzrurkK0XZpN2ChhCinEojNGJEz/KGxmWJVjA5XZj5xEhT4n1N+GQQSwSFX
	 8UTFxEkp+0WJCBnPtrOZlrGjKMeRy5JeRXstVGU5XtjLnxlsVfio3VgvounWwcLhmhgS0
	 NZGP5HbLQWOdtfzviO/FSgStZw+6+J4VwQxbAP3UH6Bf4dVp/81mz6dG0qrFKJbJFFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalqQrUl;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22722606A698
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 03:15:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22722606A698
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oalqQrUl
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f717c96531so46611045ad.3
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:15:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686938; x=1799291738; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
        b=oalqQrUlV1we17KFYHANzrv5gLnwWWxskPY+D5NMxhI9/qVrigfKFXHFemhcwhBuuu
         2L4FNFgJ9Xk9h5bVRbkUneHljhlwaG81z3+igbZCuRwjcXpCwiy+FEtPTysf+OQNG9i9
         KMlBxq/+/Apt8wkyfkjhILANSV2JDM4m34TkGJwjniYt5tXTCQVTAT88gYBv8CH4WFrv
         lj2Iy54K48L7J8jePiYOV+hLh1KNMJC534vO0kK51nKSbbndgxmWsJyHZRoQbvVG9ZQV
         CrROXM/BtshIoPZF8jnE21yvBvheuy2IpXMx/ord9psW+d9pU6ISDkzYkuyPKgLPpZ4v
         YVwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686938; x=1799291738;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mNXD9pK7C7o4AGeFh7zoWT9GdgXsHzRPwd4nscir374=;
        b=QhfagPqv1CVrphtZ6Var7LFfCGYcdDUybCy4SjIR7hcAcV0lnbaUmrmBrc799GtsR6
         GbLxalEsjgAp7ACroX2QCSNZHd4Ck9LU0wYta5DRZXXRiJSGdM8HzEsi9rdpYz8xPgkk
         nqxb9NSMT7wrBbvxN11yYUf78kSGTr+ZBKNx7PoAhlEqFFvlE/1Q1tPEXATYjkW7pb9f
         bsaLm0Yfh9Wiu/gYxf2v41ZE+cI2tn+83lLqYtFdKyvTcNgoIT8MyeTIZGOdlopjDBXo
         vlmE0A+9jfcodCN4k+GRYfLzL1pLPp+oteKw8eJeU6G/tkrhWqnB0mw8KmVvfa0CxSXK
         a8VQ==
X-Forwarded-Encrypted: i=1; AL+hErHx6LglsmVEInUPgAfK41NLuJUdvL20CTPSNk/LgpTnN6ewjyTq4EVfr3KGWr2E+g8UpnKn6ldT8JM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFED/Cr7uflyBZ+8OATn1A93zjtfkaEPbGLEPk465PbeVPio6p7
	slQrrJ1tQaVPi/45tHMBTOkGX12BozxZS58uWV44aMTOxd9vLOQLlK/X
X-Gm-Gg: AZFdTZf5IScHQ3RXFZbX2kx7dp3LYQrpMkjLGjJCxIMWAWgBVMijdE4b1X5gCy1PIUk
	BsuwO96WSn/6Muz7bOtKtzgpBDazU84rhJMgf/nJ9cNozLYuab+g45iLxuhvExQZVjUxaBwdUe+
	95pxpUW4DTvZhG9czb7Oa/Rs3bh8KmgEo3bx+o+a73OEkXsWbPh+daIXP4u3JRNPjP+NwnVXBxd
	2CzRe5ZW/AvfICnGhNnaRfDO3Qf+K++TF2zA5BfnNPXvpce+wd+p3oSrQqr8ADyadGkxKfpkDn4
	6eyCPcPshzEaIPW+AF/O6b/gzLD7L6BVwn1EZseVRDHC2yXpFMPZYVd5xQ3KiIQECsJItiNBPmG
	SJkrTAXcDPvVVu8muAkCyM0hCFB1lKGJKbQTuODMYRMYy4AskRjXuOecOSQLlw69StwC4o/0uee
	YLFuiH//EZglrS7KamczwVHsT0YRImTWw/PL2fiWomdlO7DHG+ztWLoEUs8zIqPFL+ZLuvssuw8
	tmO4ipoBAVGgv5185kZU4kH9BgRNOlURjhZM1aYcSeMIVhlKFlCPzsmgXGPX3DcFtao5y7uEoGe
	BeH0qder8DtFaZrZvOOccL/60dqF3rGTRB3mtg+3gobEQFfwLYkhBTPtmfO3urCTJb5ljotnMYS
	YzbJzusBpUm/D6GiEMqOad35ItI6bvJy/G6MS18D9lJ0Hi3Bxp9vVrdYVNEfvIHKYlf+UT3IGP7
	E=
X-Received: by 2002:a17:902:e545:b0:2f7:4a19:f48e with SMTP id d9443c01a7336-2f77215fcd0mr218896835ad.56.1798686938125;
        Wed, 30 Dec 2026 19:15:38 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:37 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 2/3] iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
Date: Thu, 31 Dec 2026 12:14:55 +0900
Message-ID: <20261231031457.56-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031457.56-1-carsonwhite060@gmail.com>
References: <20261231031457.56-1-carsonwhite060@gmail.com>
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

Input 4 on the TWL6032 is calibrated for voltage measurements but
is exposed only as a raw temperature channel. A current-sense
shunt cannot derive a current from that raw code alone.

Append a processed voltage channel for the same physical input.
Use the existing conversion and calibration path and leave all
earlier IIO channel indices intact.

Count logical IIO channels separately from physical calibration
entries. The voltage channel reuses the calibration for input 4.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/iio/adc/twl6030-gpadc.c | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/twl6030-gpadc.c b/drivers/iio/adc/twl6030-gpadc.c
index 59f064c4b..86aa83c16 100644
--- a/drivers/iio/adc/twl6030-gpadc.c
+++ b/drivers/iio/adc/twl6030-gpadc.c
@@ -104,7 +104,8 @@ struct twl6030_gpadc_data;
 
 /**
  * struct twl6030_gpadc_platform_data - platform specific data
- * @nchannels:		number of GPADC channels
+ * @nchannels:		number of physical channels in the calibration table
+ * @num_iio_channels:	number of channels exposed to IIO consumers
  * @iio_channels:	iio channels
  * @ideal:		pointer to calibration parameters
  * @start_conversion:	pointer to ADC start conversion function
@@ -114,6 +115,7 @@ struct twl6030_gpadc_data;
  */
 struct twl6030_gpadc_platform_data {
 	const int nchannels;
+	unsigned int num_iio_channels;
 	const struct iio_chan_spec *iio_channels;
 	const struct twl6030_ideal_code *ideal;
 	int (*start_conversion)(int channel);
@@ -841,6 +843,7 @@ static const struct iio_chan_spec twl6032_gpadc_iio_channels[] = {
 	TWL6030_GPADC_CHAN(14, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
 	TWL6030_GPADC_CHAN(17, IIO_VOLTAGE, IIO_CHAN_INFO_RAW),
 	TWL6030_GPADC_CHAN(18, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
+	[15] = TWL6030_GPADC_CHAN(4, IIO_VOLTAGE, IIO_CHAN_INFO_PROCESSED),
 };
 
 static const struct iio_info twl6030_gpadc_iio_info = {
@@ -849,6 +852,7 @@ static const struct iio_info twl6030_gpadc_iio_info = {
 
 static const struct twl6030_gpadc_platform_data twl6030_pdata = {
 	.iio_channels = twl6030_gpadc_iio_channels,
+	.num_iio_channels = ARRAY_SIZE(twl6030_gpadc_iio_channels),
 	.nchannels = TWL6030_GPADC_USED_CHANNELS,
 	.ideal = twl6030_ideal,
 	.start_conversion = twl6030_start_conversion,
@@ -858,6 +862,7 @@ static const struct twl6030_gpadc_platform_data twl6030_pdata = {
 
 static const struct twl6030_gpadc_platform_data twl6032_pdata = {
 	.iio_channels = twl6032_gpadc_iio_channels,
+	.num_iio_channels = ARRAY_SIZE(twl6032_gpadc_iio_channels),
 	.nchannels = TWL6032_GPADC_USED_CHANNELS,
 	.ideal = twl6032_ideal,
 	.start_conversion = twl6032_start_conversion,
@@ -961,7 +966,7 @@ static int twl6030_gpadc_probe(struct platform_device *pdev)
 	indio_dev->info = &twl6030_gpadc_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 	indio_dev->channels = pdata->iio_channels;
-	indio_dev->num_channels = pdata->nchannels;
+	indio_dev->num_channels = pdata->num_iio_channels;
 
 	return devm_iio_device_register(dev, indio_dev);
 }
