Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796969292;
	b=PLmJQ9glMbitrF7RUTH4JYaB73D2ovGSN0jpMx6JdbJrcW7OQCNkWVpgsW0H0NO2xlwb
	 jRlAG6lz6ybUyl9bSyv+rjdXUWw0gNpGXwxd86GDlpnQTzuwveSKSh1B0GpLigfAeSBwX
	 dA2h9N+yAU6vxpZuzeYNyJR7MswdNfOkEbJZzDx8t2FNFLOqICUr+gglNGrSnA4y2dehp
	 5eC5D40AFBeSL7IkUY7iztCf157b0JE+XG5wksveC5fDDBvmHU8ahBjeDy0L3AEQ6J7xL
	 2nHmOmwDLL5OVua+XZRxDc5UohGK5ZETryyNG7I1uQgNz3GHrq2wfiyDy+w1ur7LCSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796969292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jbL9uwxyrRZ25i8qNU5lrUHRBSwDMRgYzR/Y/33dgmo=;
	b=U0t0WRwV1/QMilmAftPS0CfYzo79reO/8cd3Hc4TXzdQrYzQ1KNPNTHL5LqYisAwLUu6
	 xFYIthhrrryuAdUWrMV5qsp9tIGpCz4jaJUBrVDHAJ7LkOJcnLVAvLFoHDWnum0OwuYXF
	 6JP/SedPxbQpJxu021z+8x0K+bcxeVNXHssNbm1BOnyI/wE3DpP51KjYN3J7ejfnCaTck
	 vNH+7hAMxeJ/NHj8UX4le4GdC15grnUtQc6jYpjpPBulMIuXKIk2leuV/hvNJfuFmTtzs
	 CDWTazcVsCECciQmwX51lCCnJGwtWEhwHiZ1Zu/9DQfv//C8TtMeXSlk2ihoRMGx9bQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+XiylCn;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1E14606A31A
	for <linux-iio@vger.kernel.org>; Fri, 11 Dec 2026 06:08:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1E14606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b+XiylCn
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f020d0169eso2725515ad.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:08:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796969291; x=1797574091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jbL9uwxyrRZ25i8qNU5lrUHRBSwDMRgYzR/Y/33dgmo=;
        b=b+XiylCnFn2OyZa4pIba1mHVzkCU+2FiLrZWqMA/CjxVwcMd+/dmPokM8L1mqI76n7
         R7GiiQKJfukRBJWmkFLR4kDmJ55ulMtxnTvCMINPJ3FqcaVbO3jbviy3INZem54IY/tF
         Gsq4x0zSVL5t7eTIYiiuBwOWxJ/hC4dLdHVCSLbUk/K323eOqXMNHvX3vND3Vr9FPa6x
         zCPFVLzSLTUJNBWev6I99CatpfrLZ190QNwfWo7t5MtT/Ol2uAU+vLY0M3Wx4y/js/f4
         RmFCwY+Z1o9WfXQKJzNA3CmlBiDrL1UZRpjkfXEwpMSB+zdoO00pyPnAwcMZ0HxpHcZ6
         4oRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796969291; x=1797574091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jbL9uwxyrRZ25i8qNU5lrUHRBSwDMRgYzR/Y/33dgmo=;
        b=I3SkqxS/OaGh+JgkbiBMvGswZpnlBqBEtGHzrTI3AEVoPu8hslmnItgg55//4Stv/R
         AcCAo0h5EVzZcllZgv8+Nz2Nq2/0Uj0WWNNI6YqpybsxcreD6uwIdft44gU/NPGxOkPS
         yYx4ZBjr+IiwQQ4vtEPPu46YW6PA7JI1/RT9g/SgNAJJPNJ6ZOjYTnjdJLiTItAxOX02
         Y+ymJp39Adu3LgKQUrAnb2pAWgzwNXROjdpkB+1NAV5EeGaEUS6JxHnYsemYG9NZ6X7m
         HBd+4okpB8zt/q9Ot7JoGGU47z9v9X0+LYXRXuv0X5f89I6GqdMNmTvky+x6z0lsiMf8
         BNfg==
X-Forwarded-Encrypted: i=1; AL+hErGmFXOYP3j4TPLBkZLK5tvwOBfIu5K15LjHdOHG2q2i1pQzobDrGC9pXekSq8MlnlZYzsMPAzbDVrM=@vger.kernel.org
X-Gm-Message-State: AB4q+uHEeOFVMjZR6QvLblMhBp1UNK3mIiLPaVInpoJmV1fDtMYGhGg4
	1wiiyQfbFh8rb4DHKt2Bqk2ChxXiOWdxxRe4CNmFdLIzhAk4DIJAL/34
X-Gm-Gg: AZFdTZfAqruZ9a3/mZaGWvu5pXwZNsgvdR5itYREh3ooo7AqipnZJnz1LxkFdMwM5Vd
	U68rKh+iLnH9EL1ld8Q6D73Le00MUibsa3OE2KSaNarpzBDFa8jWEKorCcsJKvW/uiJbtK7w1fT
	deK1nCJXy3bPAjGRk4TyHwgBUQNFNox/fs0bviooONy9tccC7jwizFLXqmW7xICJrrx2oYkWneI
	k33lRgFV6ggILkQvCbNYFfyImdiNNnb3XkH/YI5oCYO+FrC+iaOjEKfQvwDGqfuTEC4iMjlcbp9
	gxamtPQVuxWjOca21Bxw9gKyz3JgsCBV6Ag2N9e61lWH3X4nEKqbp96XB6vOvenGV8NLbmy/Dwn
	6L0PvJguSkW0X+NffdvQqDLsvjcup10ut1VtCWHTsQFVVQ1cdFyOd4vuS/bdaih+5pKz3NhwaOo
	4oGvZm7PYpUy0j3bqLU9B7DWMNQW4k0JUZe0TG88cumAQIaDPhOaO9l9whoCTqS1Nrn4uWVhIBz
	fI86pEe1JTS63jhz5Lkh2n3yk7x1uU2zXkBZHi0ureho0UObnw2GdVO5CAh3HP4O+bc+/MTztgk
	swgN4shv/b/Dp/eTp3Q9dnNln0aAwZOd+9XAfZ31rHNT++HXdXFiS24uWnkHUC6dPS3U1FVdK61
	lGAg=
X-Received: by 2002:a17:903:1b05:b0:2e8:93b1:49cc with SMTP id d9443c01a7336-2f47bc40201mr17765355ad.35.1796969291372;
        Thu, 10 Dec 2026 22:08:11 -0800 (PST)
Received: from debian.ari ([47.30.31.111])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d976640sm8705945ad.18.2026.12.10.22.08.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 22:08:11 -0800 (PST)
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
Subject: [PATCH v7 08/11] iio: adc: ti-ads1015: use devm_mutex_init()
Date: Fri, 11 Dec 2026 11:37:12 +0530
Message-Id: <20261211060715.22557-9-architanant5@gmail.com>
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

Convert mutex_init() to devm_mutex_init(). This ensures that the
mutex is automatically destroyed when the device is unbound, and
simplifies error handling.

Signed-off-by: Archit Anant <architanant5@gmail.com>
---
 drivers/iio/adc/ti-ads1015.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ti-ads1015.c b/drivers/iio/adc/ti-ads1015.c
index 96872d50fc20c..2cc93657f8b01 100644
--- a/drivers/iio/adc/ti-ads1015.c
+++ b/drivers/iio/adc/ti-ads1015.c
@@ -967,7 +967,9 @@ static int ads1015_probe(struct i2c_client *client)
 	data = iio_priv(indio_dev);
 	i2c_set_clientdata(client, indio_dev);
 
-	mutex_init(&data->lock);
+	ret = devm_mutex_init(dev, &data->lock);
+	if (ret)
+		return ret;
 
 	indio_dev->name = ADS1015_DRV_NAME;
 	indio_dev->modes = INDIO_DIRECT_MODE;
-- 
2.39.5

