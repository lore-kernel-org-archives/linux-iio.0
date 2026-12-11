Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969258;
	b=Xs/C1w9/+up9etqfOwPM6OO+86Zfk0vl1tSGhN60bBucSuBNWTG7S8tSHoWLCPEAzCzR
	 nw9hM7oS7Uyn1F7L/QG2EBCRNkYgBUQlF1Xlnm5D/uhhV22955vhNW3p/z9BWylMrpRT6
	 +GCATz435Rwlw5Y5lF3uXLz+0JLkeXdXgokJSHgjF9wVwkM2MhOdIm24tQIZTh1v3EfHp
	 UTHvH1FH8AuEeSejmOrtkwSPzL6pvD+LBbM2WJk+2S0/F53E4MQyUKTU6QcZFQQBF6VA5
	 nQAig/o0v+r1Tx0QOJfAsO3IwIsW9mh6e9a9eLRznDZhQVzVrJ2maskMhLRdptKf9bA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969258;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=iW5Y6DSmv3mo4M8j1f3fncvFLgJhUVoqDVLP18y5N8Q=;
	b=lZpzuEO5yfRd7YWXvCHibv6tw+0gmSbVeHG81+Fozzpepk1JAVeJfGJw7N38iABCFQVj
	 /kb7JeZMbQzg9LynXh7PbQ1NI00Md3l8cdUTUd6Y+CUM6v+4VH/j+27dIfw6WP6KVW7hm
	 Y4mPOBCA/LdVohm1PnuQDFWwVB/Jpxbmlh6d6azAwSG8XK7Ui8DJxPcFxV3yW91ZY0n/c
	 LbQd2HIhKiQBWrml1ray85euHlZMWTi+uuzCPdNeQhD+Q6S5qNJqFSkWizGpZX1Dnbjtv
	 H1aHAFrou4R77lIiK0TBokEc11HYsCE2RCdcO+AZWq6P6XDmEwGlpd+iT2u1j1794pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM6Ngqjl;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAFF2606A6B4
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAFF2606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nM6Ngqjl
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0426a65e0so1883715ad.3
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969257; x=1797574057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iW5Y6DSmv3mo4M8j1f3fncvFLgJhUVoqDVLP18y5N8Q=;
        b=nM6NgqjlfoMlXrlEzL0TWWwrfbv5XnvFY+BjzYsGwszoXY+cdZ/ANs/UTDkgaWmY57
         FAulKzG1J1BQ+BOyePg+s5PD5oQvCMvpzliKHns86X2opdZYyhYcSWKTREILLqsfEfZx
         0CV0JLqkb9/hRN9g6Fp/VFLxDV8tpHwdRlIb2ssBp4Qtgd1E8/1CJuAexhFYrjfpDy/d
         AJyBLiRXkw0AZSSzgQlMdLolnyLYBMsbG5rqS6U5ybKHVFgaEkvM3fz37U8a4JvTFgVO
         cltHWwYj7Vz/w2/nZ8KDixTStOrXYfCpDuTQ11FdAjXLJCOZpmtr7l8HL+jRtXQV3IFo
         B/pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969257; x=1797574057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iW5Y6DSmv3mo4M8j1f3fncvFLgJhUVoqDVLP18y5N8Q=;
        b=kP2YuE4BA8YVBzdQPwBWWuQzz5qHTw3bJyVmW8DzRLsIseBPsBtkfFNdbfddFJCPBt
         hpNHXOxbaLt9+O/s6N5W+QPWg9you1KGGZtBvYGs1Ydnvxa2OuDd4xNUSSVYUEifHW5x
         yQzY/ASiWNemGV5dpYltu2h3ASrMG3ei5CHRBqMfmIFOyHrJaX6Vdq/M2D1ddeHQsj5q
         NUE3mmValf+iOOxGAervVsWW84A7v2uxzZXNsjnkUN1M4MTTtOI12RWxgsqAzuBA2AS5
         NPFDzzkZqVY73I95qQREy8DHZa9fv9gErczzJcGxeINTyIgAHnEb23cFzoVOHCUhbTqW
         QnAw==
X-Forwarded-Encrypted: i=1; AL+hErGv8tZ2NEHkNQ8Rs7hV2sY0Hgpv4sqvwB9CMj965XvpwG08hkcWB+wYoPTVyi8FPnphLa/CXI4HdTc=@vger.kernel.org
X-Gm-Message-State: AB4q+uGaF3hpiOMR+c/Hn7rOQTAuE9YvQsNwNlCeAUZdF1G2Mq25vlLn
	VueljgPWshIrskSO2LdkgQwZu4kWCMg9csC49bW9847ju2STKdHZsep52PBCNZxXDBo=
X-Gm-Gg: AZFdTZe5hRyL52PszxpsarnFR3UNiuu4ynmcTkrlxxa/s+qB+z4yXf10EP9toi7Kgv5
	B0M2RZPsW4I/CPlTLtpRR5LXCNOYj5sTklb0XXwl8UvonWcw6x3991qLtsQ6mwuCDz6Ml2EjQs4
	UwHXQQNvqWYonkwX/PuyaUvHBhxc1brTC1PwEG7tfuZQmx80Eu+u2htYtxhFe4V2jBkvThwbwB8
	8C36QrDszhmO6nwn4lxsrsRDI8htOauL99oyV0bkdy5Onnhsa1Vm9rBKuxYbL2PgeCmhH3VtXxO
	Nt0aahfnNJvBG6D5x+0xi2Uvq8hyhCLIbqa9qnT4EiBeXrf1GSFYg55z/pySskSNzCWUYDXeA3p
	K6uYEwnRzKYmn69yhcx+pNVzPI43l6ZGBf4klywAlhUin7n8gSop0SfFbBPkTNCJoIo/4XklfRH
	jHpgP9giDhks1bnKuXCq1W9NuavFr765XLl5xamYqy8kBK2Lb02M7c6NSPHhcNmg83W7g0wzevv
	Ad6V6IdpPsWWjpNrMtBeaWOpkklcie/4Zodel32xqxg/syWKUN6VoRr7DZ1mFf4b9SPBt3JEcVr
	fUNiNyvhy9JpMenqyMcQgVeguF2OO+Owc2NOOaBbK81HrnM44MnKgjFRW/16gi0HTyrmp8Nu8sa
	v7A==
X-Received: by 2002:a17:903:1c3:b0:2f0:4dea:d2b9 with SMTP id d9443c01a7336-2f47b8fb9d2mr16625815ad.28.1796969257159;
        Thu, 10 Dec 2026 22:07:37 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.07.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:07:36 -0800 (PST)
From: Archit Anant <architanant5@gmail.com>
To: jic23@kernel.org
Cc: dlechner@baylibre.com,
	andy@kernel.org,
	nuno.sa@analog.com,
	u.kleine-koenig@baylibre.com,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	joshua.crofts1@gmail.com,
	Archit Anant <architanant5@gmail.com>
Subject: [PATCH v7 01/11] iio: adc: ti-ads1015: use DEFINE_RUNTIME_DEV_PM_OPS()
Date: Fri, 11 Dec 2026 11:37:05 +0530
Message-Id: <20261211060715.22557-2-architanant5@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261211060715.22557-1-architanant5@gmail.com>
References: <20261211060715.22557-1-architanant5@gmail.com>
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

Replace the deprecated SET_RUNTIME_PM_OPS() with
DEFINE_RUNTIME_DEV_PM_OPS().

This also configures the system sleep PM operations to use the
runtime suspend and resume callbacks, ensuring that the device
is properly suspended and resumed during system sleep transitions.

The new macro also handles dropping unused functions when
CONFIG_PM is disabled, eliminating the need for explicit
preprocessor conditionals.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 12 +++++-------
 1 file changed, 5 insertions(+), 7 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 0f9244107c6dd..7211cefc731d1 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -1089,7 +1089,6 @@ static int ads1015_probe(struct i2c_client *client)
 	return devm_iio_device_register(&client->dev, indio_dev);
 }
 
-#ifdef CONFIG_PM
 static int ads1015_runtime_suspend(struct device *dev)
 {
 	struct iio_dev *indio_dev = i2c_get_clientdata(to_i2c_client(dev));
@@ -1110,12 +1109,11 @@ static int ads1015_runtime_resume(struct device *dev)
 
 	return ret;
 }
-#endif
 
-static const struct dev_pm_ops ads1015_pm_ops = {
-	SET_RUNTIME_PM_OPS(ads1015_runtime_suspend,
-			   ads1015_runtime_resume, NULL)
-};
+static DEFINE_RUNTIME_DEV_PM_OPS(ads1015_pm_ops,
+				 ads1015_runtime_suspend,
+				 ads1015_runtime_resume,
+				 NULL);
 
 static const struct ads1015_chip_data ads1015_data = {
 	.channels	= ads1015_channels,
@@ -1170,7 +1168,7 @@ static struct i2c_driver ads1015_driver = {
 	.driver = {
 		.name = ADS1015_DRV_NAME,
 		.of_match_table = ads1015_of_match,
-		.pm = &ads1015_pm_ops,
+		.pm = pm_ptr(&ads1015_pm_ops),
 	},
 	.probe		= ads1015_probe,
 	.id_table	= ads1015_id,
-- 
2.39.5

