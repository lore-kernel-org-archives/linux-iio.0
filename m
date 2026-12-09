Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787933;
	b=X5rznSroVCHGe39gIS/6ih0V3T4WpVqi1xmZEBur03W/L/denhSsYQXL0vCi6Fp7XQX1
	 uivWGiUjHjJEbEIJKWbhAeUrA44hh8ExhT5hW/yB3garYtmWSSIxqjC00mRP3tL+vlDpK
	 rcp9zPOAbXQXS3Jjq/n3wwj2G2IItIZNRpUdaUcAC60o4d7nF38FQB+LEI8ld3lX6f5+Q
	 XqkVKnNFidfk60SdEHZZJkUq39BMkxlghSW70zgHeY9bTa0SG8/tifSFPBu8geGCDR2p2
	 urSbBDzyobn7o588b2JXizZXKVGaAtvOKW+TXyWu+D4BChOcaSCKhqHlO5GzcwU24aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=qLWDn+u+/83fGOZp1R7tBwKHhzn/Q8UU2oxLRwArvOg=;
	b=4RVAgbaRoCpg8Hwza6vBONUsJtmWA6+HdCDbkpk72DyTJ2xpbEDmEpLCkXeJHr/7K7Qn
	 hzWnJAtAPVm0Pt5/+g2vcia37HsxDdsELTkCyDprJCtXnUZujw6gfyavnAH6hS2MGeK2p
	 ZHP8GPAhYvj5xoNf0oiVx7uNW1mSr+vUGCmmNfx8t63k9kvfESGOBp3+3woaGErhad2SK
	 ZMpvq8pEXvDAsdnOGnbWQ6HsaeffNRHehs4H84Hew9iCcX8aTavcL5yQ/Yqqhwvp+6ewp
	 DM7ij7RmIG3D1CNnsrJzCRGw9VZkvhu4VgGkzjG2MXbw4eNOX1svxdstLXGC6htWstA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8znn79U;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7237F606A330
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 03:45:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7237F606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8znn79U
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd62c570b5dso143966a12.2
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 19:45:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787933; x=1797392733; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qLWDn+u+/83fGOZp1R7tBwKHhzn/Q8UU2oxLRwArvOg=;
        b=b8znn79UbRpCq5Ub/nN6X3akkLsyc6QXCqD8AQXyitO+3SYOVLRWv6ESqBSjLCcmFS
         QfnTZcT6k6uBmocBRlgtf452/xI6+jSxWPnZvBdYl753FYTWPBVypwKzTilyCg13WfFt
         PKxmCLW7bqWaeusMkK5RIHRi/d/tCm+uXlFKqcd2mJ6j0RThXoIh6nUkuBCECHDkShfJ
         pWW+59lv/ycf9DW11frV+825/X5GJIz+dpyXjGi6wYAAa/+Ut4gMlrq58Bf7KSJo7I34
         npZUnInU9AjfMqinTsOolAu3+Qt34fgX1D0EqQncRoFATiYoHtvnfCZTGsUrYgVWTqR/
         ZK+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787933; x=1797392733;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=qLWDn+u+/83fGOZp1R7tBwKHhzn/Q8UU2oxLRwArvOg=;
        b=suYV6ut9o1udIK9E/t66SDhIb/+ofPTWp9asg9rr/xsvzbH7fqd0tbEEfZ1Kp0egiA
         gZjYLqSusIa35BcsOk+ETbcbYOUskiIqb/Er45XN77q1JFajEkBE1U1Vb3qEjEKp3f6Y
         3W3u8SNhBRtARz9XtH5DlguCl36Aea8klKA55r83aZNQYzy0/1jQPfOvJcw4abG2BZ+8
         CSnWCWwykJNweaRRBjcIPwg8fHWa5OaIchFCZXluF7C5KPQkBRl7g7VQqHA3Pl6dB++b
         67fr8pIfavxpgPIfDgCmb6KP7q0E31eybhKInSWWBs8IorZAhYzWDP7FDelD+9ZjMujV
         QUyg==
X-Gm-Message-State: AB4q+uHjm2bpGqUGgSr+bbmr+gmMz7uoWuYr6qOL27wQTyJup/VP70e7
	Wh2tyM1dDoXg2ZXDPfJ8xJP02evBOatOqHSUaiXfAMoMoht51U1k+yguflVRnqGU
X-Gm-Gg: AZFdTZfQJq5Sfq7DcVixWUsIAw4OPbMlqoOJhLZMq+sfIKI9Z7m2pFsXqdvbJo5+0mY
	/3jTRiqVqLEatBqbEBo6SpZtL6bU90Lxe4eYwIeKuwNuUrWCApFWhZVaQNDBwKuHgraNiUmVOo1
	nWM21CU2v9EgfQr5cwpDYsnZgjLTw7xEXB17nh7R2xVdMcrXV48vANN2L9gAiBY10baFCZz4eju
	mjxsr7CPciJMvN1VPRWJwJaPHlNO7rfAaWdkAI+I7mw/uso5ofbUlog4YAeDuKC0kO0xyXfgtri
	Kyn+9bSQgdVPuqJjCwl2Wc9xTIlXnxT6v1p03rfsQcY0t+C/Sqn/NanTIOCF5K2YHrNJiYnOUYX
	qIzssaMeBiybtrjyr/avxVejoAu09zKKCKz++y8A30CbHcniQIATzhyxK26aJ8JAyR6w8UYP8k+
	EcQyG5GwCmRYh5OB0qkJjylgAkgFhQo3O73I9H2OlinlsV1pF6MlJgJ4lCvK/uMl/E5zEVskx7e
	aBbPZfYVw6FeUr5V9nBRKIPjicgtqYE5bTXWMQByZ8k/RRtQ8Hk9K0pyntV878E6lL/1VNDKLtk
	6XQRbNWsRkF13wfmAMEJRDGmFU1LT89bSI361mtWLAnF1T70/TsMcANhOSmWxvCOJ+P4KrOgv69
	KlTMab3yn7o3Lf1o+HHnOF/aYPa0L8us=
X-Received: by 2002:a17:90b:4b8e:b0:3b5:35eb:5e86 with SMTP id 98e67ed59e1d1-3b86f4f63bamr1913494a91.59.1796787932655;
        Tue, 08 Dec 2026 19:45:32 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0db16sm45211a91.5.2026.12.08.19.45.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:45:32 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 09 Dec 2026 03:45:30 +0000
Subject: [PATCH 3/3] iio: potentiometer: max5481: Use
 devm_add_action_or_reset() and drop unused header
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261209-max5481-cleanups-v1-3-c9a76d882c65@gmail.com>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
In-Reply-To: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

Use devm_add_action_or_reset() so max5481_wiper_save() is properly
invoked if registering the cleanup action fails, and drop the unused
<linux/iio/sysfs.h> include.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 33d17d355..8a0b4326c 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -8,7 +8,6 @@
  */
 
 #include <linux/iio/iio.h>
-#include <linux/iio/sysfs.h>
 #include <linux/cleanup.h>
 #include <linux/module.h>
 #include <linux/mutex.h>
@@ -170,7 +169,7 @@ static int max5481_probe(struct spi_device *spi)
 	if (ret < 0)
 		return ret;
 
-	ret = devm_add_action(&spi->dev, max5481_wiper_save, data);
+	ret = devm_add_action_or_reset(&spi->dev, max5481_wiper_save, data);
 	if (ret < 0)
 		return ret;
 

-- 
2.53.0

