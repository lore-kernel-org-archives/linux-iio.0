Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798608115;
	b=sNZCbyt9PQ1gpJPVIpgjksdvijTXmImjSSbcLJPz0ghhYkKcII7LfZfqdPVi2CpjmmwN
	 t80g8+Z5gSt9Vnh5nnNAH0I6XqmyJAqv4b3ql6Aetb3lqlmbmT9y30bbOAVG5duB0sKVS
	 urNtQvSiyiB/4iNPNRXDQ0+Sz/Xqt0qsDS7wEzEFV8Vz0Q4DwBZIgXagDyMHsEec9n813
	 RpOC5gd2xUr1g14dzUdXXma4BIZfZvrgTx+gg6Q4RLkqnLl8U7FQMmCasQC5r1AWrGgZ0
	 anQGCft5eLZNbh7wxE0azw8ibYiUsyO2SmsPZYfiQDtehMCTReT114gnWPzvsh/atHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798608115;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=p7NKCI+EOHWLJ3/9mAmHytz2DCHOWhGT+mqBJyX3TZ4=;
	b=YuUul+Ox7XNSnFHVBtFBfSfz2a7gPi7zQYt/+dzuXwu9KnzAMaBiC4078zRV4s2UkaO2
	 XayAl3ABamYR3G+tghr0Oxj4CN/jQDUueSK+9CIPSzQPilcrIageGct8uYWfUi5mUskAz
	 jis/tAkqDxfpmmJP2uCN9gSxMz3a93HcgO+sACDDA5U7PK9WZbuzVEeD2uPVGSDM15GYf
	 nlXRilbn0evanmAPVvh9oQw6NoK9uKKF7PH/S2fM2QI3tRX/RlPgcfmcK4lu5LTTsJts3
	 CQmUaf9/Fl3e8EEYrMIH/Rc3qt0Qp481u3fSO6Qk5pFnMRaoVG28fEu8PeAYy+kDciA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvkbpaF8;
	arc=none smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C8C606A68B
	for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 05:21:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7C8C606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YvkbpaF8
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-866ca02f9f2so2815225a34.0
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 21:21:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798608113; x=1799212913; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=p7NKCI+EOHWLJ3/9mAmHytz2DCHOWhGT+mqBJyX3TZ4=;
        b=YvkbpaF8ZVFXXYOe1TzI5WxMFutJ41suQiU2Hoj6XP2dUlU5iFKrklxa3ZdXhROuOG
         i+NHGdtYA6TK223XKpdb7x30FDftJuyesgcFu1pU7zUsMXUa7Ts4D7txnsD+m33GbeLE
         o+ct24GVPbED6oyvvwKGyhGO7zhFb95l6Ed42A2LQTZrX0Zp/3Hq3eAztB2hI0osyH6D
         DjdqMzTLeKvoV+U1WjJOYduYOW8GO4a+hHEguRvaQfA9OAmK7qnx6bF7JXHL0SBR8TWa
         Plx79vKbq416sHWVqtKHMDIfdsaeZDdkQ/XlvWnHVvxb36xfOaPpCpAle4ONtLOb8C/P
         zjNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798608113; x=1799212913;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=p7NKCI+EOHWLJ3/9mAmHytz2DCHOWhGT+mqBJyX3TZ4=;
        b=cZx99vgDMomg+HXbzJqkuwfr1y8gx00Y/dtlkyr+Y7+je9UM8EaepnFxmF9DfUOpde
         PiPgtdHiPmLWOBHRj4GqFQdsSb2NgjVsC1Tu4DJmhHraqOrswZUzHzETrQWSUcOmebij
         /fJEzVbrWs+skS3i6qhdjcxA1JjmdTiAzIJFLm4U3HP49oPsRxuGnuQEkBqyC1tPfMJS
         Rtq0D1K8MWwdWsxhysYptf5ebW8rjYnjFKkof+xcZiVJtzhibg49eXd7vILztxkktfhD
         077zlwVbo6iKyic7e+M/Ck2Kyk+5eGVDMzOCwFfV4MFQ/GZscdsn0LNSGjhmOUmLaXgr
         Cbuw==
X-Forwarded-Encrypted: i=1; AL+hErHnbQN0QRVQ2d1b/WSOu1km/NgxheTdwKJyLqthfaL+uVTdZejQuhLZlDJYu5FGle+DraEAk+LRrcU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGzVGZqR8yxtwXxZvTIW7R8xKWiSdRz9s76Qd9Xc5TaQrkrUPWA
	zaItjAt3CjsoKgEcHT5iwKVBZGjwFKZdEsn5DOwDzBhn5J7WS6k+xLjf
X-Gm-Gg: AZFdTZd5mjMnyFtGIlB7vmRQ1LjJvttPq6RrveLdnYztDSVc379YdFChdBSvJQTxMKl
	tR0rBLa8579rjseINK4dcqHk/ufjqFKkQv6IyEnhRCdrO4CqZI0dS37GCsKvXI+tDC2TM6EQCPP
	vlt17UQKzGG/NyxLTmSQQllCZqU/cywqZ0u+f6Yc7uRR7mjn8h+U0Vdxq6XboYOnILFapYheYf4
	gfZHf38icV+PHzTe9uPGhXAeE34+CkJ3Ixbt2EFvL89ctkZAaqJj+209+qOxyD3kQ44T/erdMna
	NY7ot2O7+SklCTqTqJBZlUOMNXfXFIcwu7Z9/DynA+kbG620t/Fc7H4m1ZEdzLnWEkcDyvFwQh7
	Pfx4TPa/T4hQvKG4BkKU71TiOueLjKUEbXeZ84f7aAfec1uuqU1PwcQW61j43j4WTINwTK0L2DY
	xylSlL75QmC/BFdRkxlTaofBrmWJzLIKG9p8N2Bhj3yELWtlb9IartnkopnNiGLZ21IU9D9Emiw
	yzcXoHcWcjnU4iCiUQy8sAderKSqZQiemdx0tajM9VPDWJlKhmdKFyBQ0LsQ9dUUnE6IylkEI/B
	qnXaNiSQtO8LHV6qoa3ns5N7jBolqk6Ce+qJ7cuQYl98tfmffEfWajAtucxrxv5+vwytWmeU6B8
	0hp/qxoQN6+KFIJtii9em8Fy01L6sFdA7p3J2w3qPZ7ESDfBR8hpedpV39c3RVZLhyhWx5igX0M
	2401YOTdMur+/9
X-Received: by 2002:a05:6830:268b:b0:866:60c1:d1fd with SMTP id 46e09a7af769-8667b64447emr17846701a34.33.1798608113674;
        Tue, 29 Dec 2026 21:21:53 -0800 (PST)
Received: from tempest-testimage-cc-centos9-stream-server-1191361818 (chi-dyn-129-114-108-164.tacc.chameleoncloud.org. [129.114.108.164])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8664d1dbed4sm32576098a34.17.2026.12.29.21.21.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 21:21:53 -0800 (PST)
From: Yuho Choi <oss.patchbox@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Crt Mori <cmo@melexis.com>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Yuho Choi <oss.patchbox@gmail.com>
Subject: [PATCH 1/2] iio: light: pa12203001: Disable runtime PM on registration failure
Date: Wed, 30 Dec 2026 05:21:41 +0000
Message-ID: <20261230052143.663096-5-oss.patchbox@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261230052143.663096-4-oss.patchbox@gmail.com>
References: <20261230052143.663096-4-oss.patchbox@gmail.com>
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

When iio_device_register() fails, probe powers the chip down but leaves
runtime PM enabled. The next probe then fails, because
pm_runtime_set_active() returns -EAGAIN while runtime PM is enabled.

Disable runtime PM and mark the device suspended first, as remove() does.

Fixes: 8ab6abfca09c ("iio: light: Add support for TXC PA12 als and proximity sensor")
Signed-off-by: Yuho Choi <oss.patchbox@gmail.com>
---
 drivers/iio/light/pa12203001.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/light/pa12203001.c b/drivers/iio/light/pa12203001.c
index c0f4db8d95f7..657889ecb998 100644
--- a/drivers/iio/light/pa12203001.c
+++ b/drivers/iio/light/pa12203001.c
@@ -379,10 +379,13 @@ static int pa12203001_probe(struct i2c_client *client)
 
 	ret = iio_device_register(indio_dev);
 	if (ret < 0)
-		goto out_err;
+		goto out_disable_pm;
 
 	return 0;
 
+out_disable_pm:
+	pm_runtime_disable(&client->dev);
+	pm_runtime_set_suspended(&client->dev);
 out_err:
 	pa12203001_power_chip(indio_dev, PA12203001_CHIP_DISABLE);
 	return ret;
-- 
2.56.1

