Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556893;
	b=hTPrSvKEBYeESwT+TmubzsfXyV93ihAxqQU513cxGwC2WnIUMTTXOCvYkGW08ZP24T9m
	 ghmFlIBN9N37dCQQqPQXm1WLE+CEkSz6nLC3nh628U6Ng/qijEGRrDFd0V3G+rmFuBKY0
	 KqYJn+lv3CVN/2ffn8sjny/6Y3RmaDzYMc2XwwB8HAK2JW5Mb+Ch5M/euOGYOM4sb2LqM
	 2cufNUNNZO057em2zZ9S5rhM1ltIiIY5yX9IFUv2ojP3Ftft2SyFmSe7qxFqXRUwDX1DI
	 EBKhuhHqjN4LaibMQ7s86c1P03YyWTNmpPCbt2Dcp1qjDKKeLKnLWaNf6vUPxDY+ccA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556893;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=WF+l5L/efC3422Gv92s1jA4PfWfphFMRub7GmuT2OSM=;
	b=FbvoLgp0G7hKzXWZsMZEJ26FT7JXcn32MkohlZB4GsVLn4MCqqu+8N7q7p/o8XbVpsP0
	 hzUlg0zwTimoDFxe2i7JBuD4PCEJn1kHoFPm4JyafVp5d9yVspV/H+cfoR34NztxLalnP
	 Op3Z8KF0ZbPmrvDJLxFhF1lKFj7sB8RxGeT0G/Fb8PKIaKR46KDh3ZozbjUoJBsdhuk3U
	 qDdNCWuK8r02Hgvl493YFmsGH4Or42C9SppKDeERwMSitLbpwteOqIZXLOcJbXhlA3fzt
	 JM47WOGd17RMjk0y3QWx9ClsB6QYwkUpkF6wahAir4H6VU7NlnqMumh1PBBfm32tcLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMQ3kZGO;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 255D3606A31F
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 11:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 255D3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lMQ3kZGO
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-385d8a00598so3403760eec.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 03:34:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796556892; x=1797161692; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=WF+l5L/efC3422Gv92s1jA4PfWfphFMRub7GmuT2OSM=;
        b=lMQ3kZGOBMxf55UU/AKC+ck9+c+riinBmHoIRmWHgrGrMneVfGYVo0cVtCbQtwIWNL
         BrSKHKOFXsh7h17LVPB2lplUUV1xwsDK794zuekrQ8N96WnvegPHFAJDHDJGz3BpMTTL
         1Y8F+IXKyu3cizQsh80zDkvBSEj8RPNLQszy3Sy3+bmY4VgCTQUPbzBUpqhcK+qnmPU0
         zUYsFZk4CRpz6JjU1vx1nk3693OjuBVpZ/LEhxA3vpYzL9RdN7zsLRPeWe3LQImMfE3y
         BvXVL5w9oNXxSCfvYw5NHpPL2FHJ1EyusFS/3BCM1WbrG9IotUKG2T1PdRAEoalOz19H
         ObBA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796556892; x=1797161692;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WF+l5L/efC3422Gv92s1jA4PfWfphFMRub7GmuT2OSM=;
        b=BA7toGWRAUdSiat0ouHc5sP/yy4rWjfNVs5ZjKQU2g/w4cpsitjLp8nGeSZ+GpNJUX
         Jr6qnWbilOciX74Fq/RZkQS+WjzGZXTYTar79aijC0lOapQNh17hGBw3cnOLQ9p+KylY
         0TjyyfaJ3pDg9d6kueyKbdcMqWHBnCOvDRqazzCU4oXfafgYljxwjLQTFo0qtRROItTc
         nU2LHIcNdIVpc8GcI36gcNhVzA3aymXP/2t+i7XpZKYADG+n9b1SuMXl8eg0kRI1pzFV
         568QpDF0oUb18mDV9P+Uy0dBM/oEFfmFHQL9IF4CvBM7ene3tn1UdkrDfnfqVDftP6He
         FXuQ==
X-Gm-Message-State: AB4q+uECm5xvralaz2AAGNEDmuRPajWgbC5gy7dIMV1wbwMP43HE1azd
	Qa51bq4/TP/RHNhRfeYVe6vNa+rNOUyeQiDvo/t7vydOZnGoyggQGDWRKkLAuzGq
X-Gm-Gg: AZFdTZfWyZn0EQQ7t8oMWS9iWYX0DYpADhhI3h9l2t+cI3ESbVB7Yos7NaCIsu7u7Vy
	aj11e2iTHv20l8KfcrIrWvqQ2t1d2UikSYpgNaJo/kRS+VqMEm5w09qfLHgabJZC1gOoH/777Hr
	A8y/IgxOa71IrKptR2AroUt9Dn8QcDZRuZAxbrWEHrsnmfzLoG4Uf1RT0NUW01PNLpb6yxW8vFw
	NFwNs1QSYH/CFM6xiTP5bs1uQexN9dHT4oyrT3dEHp994LdtqeZQIJuBbEpbacy1S2tWpnPa5Ep
	hmpri9JhJnlINyv4OXgdA8zTry/glnbf1yXpCXpF1NB4pKlUQOHnGw6auBvok9/MWS/e8WaiWzy
	7khZQOQEW4nqg23JjJ9zviywebtFToBn6gWEuHS4p9MpX6PVb+A3TXVsD3q9ZNm4xz/xepTXAUU
	AXvSZcRjLBJdXueHcr8pZk6bMYAqg4X1KKV+w+Ax8CLqSyu/G51ZJ2gcGBEC0suKCMlciLqsfvX
	QbjNbkSX5aB5ZFmep4AOPnqr+01scIHrMKPTgBKOu5M7AjM1PvueT/byHzAi8+97F6Djvdh9EqS
	5emeweFZ23smz1Q4/SjSPJJmRxiiHJf4Ore6ZMKi
X-Received: by 2002:a05:693c:42d9:b0:386:b08e:4b7b with SMTP id 5a478bee46e88-387521cb325mr7524497eec.29.1796556892065;
        Sun, 06 Dec 2026 03:34:52 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm33346177eec.3.2026.12.06.03.34.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 03:34:51 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: linux-iio@vger.kernel.org,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] iio: light: tsl4531: Use local struct device pointer in probe
Date: Sun,  6 Dec 2026 11:34:24 +0000
Message-ID: <20261206113424.94257-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

tsl4531_probe() already has a local struct device pointer. Use it for
the remaining &client->dev uses in the function too.

No functional change.

Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 drivers/iio/light/tsl4531.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/light/tsl4531.c b/drivers/iio/light/tsl4531.c
index c7de208e3e54..d0d178c9469c 100644
--- a/drivers/iio/light/tsl4531.c
+++ b/drivers/iio/light/tsl4531.c
@@ -178,7 +178,7 @@ static int tsl4531_probe(struct i2c_client *client)
 	struct iio_dev *indio_dev;
 	int ret;
 
-	indio_dev = devm_iio_device_alloc(&client->dev, sizeof(*data));
+	indio_dev = devm_iio_device_alloc(dev, sizeof(*data));
 	if (!indio_dev)
 		return -ENOMEM;
 
@@ -188,7 +188,7 @@ static int tsl4531_probe(struct i2c_client *client)
 
 	ret = tsl4531_check_id(client);
 	if (ret) {
-		dev_err(&client->dev, "no TSL4531 sensor\n");
+		dev_err(dev, "no TSL4531 sensor\n");
 		return ret;
 	}
 

base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
prerequisite-patch-id: ebc775e205bba8f865def035673350511aeed8ec
-- 
2.43.0

