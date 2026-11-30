Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796041747;
	b=N7nX1OnBBeLYp6Wp6LFjqXlA3SvceUIy5hvht42Ws3qHh8mP/6Gb9gb+e0Ks6BbXX2pM
	 KgkbrBxNOXbJnEE/uP8b3O6VQ6gDKp5hyqPWsm1awWZKnpI5CpJ4ybsqG53HtSO4gitoh
	 4twg4+dW9Mb/HLZl+qw8bivrfjHMv23mdb+5fNbAH9YoTSuMpg5w2nWgb+iD+494Ob+3u
	 YFxXuaTkeUwxJrp7RrtudO6C7ZsvxsxF6Fjo/15BbQwbOOTq7AZOJB1LaxvvYxrbNhAuU
	 EWXoOyWzqslpt5jcmj0L3/zDFeRfOhsTwclGskWngaP83lUNFMWHqiblIB8Q2U7aUrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041747;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=amhKH8oU8ub3FnrrJXp2Az2sd5G9e2SmoYuxuCeSTcQ=;
	b=lrPCxmUY39bE91/noFuv1uVGfQE5u2HaoorLb0JEMleCPC2G1rEnERVsLs46Awm4HgJr
	 BVsHrz4CegMJj8sm3CWH8J1vu7K8hP9wBwA1OR1UkFrJW6Atac327L/iKdJ6Xbz6s6xCt
	 RQpztBYBEuxIB4SpwdWg8z30jjC4ecztnueIaXjY8e1ysEaT/nnC3P0yMHe4BB6K6GkAO
	 sueskzE+h41zq1eZjC8ncFv5BonZuen9j+2QVZkcyK4r7a0dC/yeSTP6q/69vMv6Af4GK
	 4PvOMQGm8Udq9p21BvJwbb2/aetT5UMftz4Hc7bebotzmzFvpQ3GfV83CzG7Tx96v4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5vnWtgB;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4E65606A320
	for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 12:29:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4E65606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=n5vnWtgB
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-385d8a00598so17939546eec.1
        for <linux-iio@vger.kernel.org>; Mon, 30 Nov 2026 04:29:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796041746; x=1796646546; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=amhKH8oU8ub3FnrrJXp2Az2sd5G9e2SmoYuxuCeSTcQ=;
        b=n5vnWtgBQU0y9DoajhTwtPnUXFPm/i0q4BKwcN59CbKyG4z6lLQFq5w+79c6yuq8BM
         IwZHqptZf6F4oMsHbQTI2TLwBLZLYKqktKxem2JggaT/3UW+XwV41JSnSND2+uoEkleT
         mC3w61FpotVg+9RmWanP579LqjOmvlfI677iG2qPl970tU+ipxG+t5tNP97Z4/EvzREy
         E6lmIKwubs8nrclEbmB+dk8wI/CSuIpvy15qEp1B42IBczhH2ggOBoQgHfVo5Saio9H4
         TzT4tjUmKwAnwTGh2PJPQG/ou2c/EGedgCARxZAABk9qUwaux13ODDCzmKOEUjjXcnmH
         S2rg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041746; x=1796646546;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=amhKH8oU8ub3FnrrJXp2Az2sd5G9e2SmoYuxuCeSTcQ=;
        b=bcVnoTJRNalH+TKR4Eng6gWM5OE5wkjbuKX+7778WJB4Cf3HzolMxx04RWKqJ3bsZu
         oSUlS+IaJNVCkoKo6QMWAGfFZKtSZflHCIbmEe0lK3IK3IvReO68iVbU+8kTWnAyXDx7
         CGdVck9WNUJ2D5CFi9kL2laIMu1ftvfIL1/3qEmGz6ND7/pEJ5HtIo9iMVpl1KyWi08K
         zwXHMaukkr5po0MJtA8i3G3N85a4QidQK8cpdZUmdr3al4iH1P4T9GszvaD0k/n8M4+m
         0FsZrg6hPJK2hqGb9sZ7qtlz+LQVamgesOqSkkk7R/4JIMaW3d8W7NjBPsvZvR1xylmo
         C76Q==
X-Forwarded-Encrypted: i=1; AL+hErHCM5PShMeCbPUKBiRU2B8xDXmAakaAOHbKjrjgPoTdaH9bVe1dxk5yA2yOA8/830EwEZBhhMygj4Y=@vger.kernel.org
X-Gm-Message-State: APuU4Z/rEsji35QzkIz1uMAuI9iOHd9zWd1C8nWFrUJR5QrbspUZJQXK
	/0r8uCQmOQ+lBBDCADh2igM7s556UIRDECpyEhhNkh8ey9Bygzqhtah7
X-Gm-Gg: AZFdTZfVvwanCWp+J4hY92tRsFVIPLsvlcuRtL/UwZOB4AnrDorDpujS0E8C8gTsf4/
	B3PJsAHlKL6wY0SgwHhk5C24yMybAEI7l7UR3swSSMHgsDW9is83Ira1fGhOZUYYWTaKkOxI1yy
	TKlqrbiKlwMo7B8qYiC+Ju8Z+B4sKFedgzaV6Dm/aLV3gJPBG0TtKXktFopOFUMe+fITM0Vx3Rw
	iTYXO8itgHN2zXempv2Cf1DEbXZjo6vkCDK1jFIIn8nxAgJam1R/8UH8aRFquSJmKXxuqodkRax
	snupEg9IbH1L+vHGtZyj+pu640sr6NPu/3t83vrt36NSk/8Asd/8vKirhn5/6kcZZwKoW8NMmE1
	9sug6Gdea9a7Z3X/j5FnuIAWH+n4JJflYVxE1hrQbAFy4VurS1WkH+x3bR9lqwShpMSYCynK7z9
	NnmedBDHmFXYDwPxu2c5khVDJ9nW2B2PG451d4GJU8PUmlY0jNDVdaEKfiVKSvI2j+21SnysXxg
	NmhbYPsIRxLQR2tS/BOYrPXOfho4SJn07O5RX/NIT7BnTsBY24E900v6ea6SxwZpkw8yBYwrF22
	Lgiubsj/hshsoX39HYdaV1bWnTvG0IGyg/k1b7Xnhv9Lh2AOAMOhkw==
X-Received: by 2002:a05:693c:65ca:b0:386:b826:407 with SMTP id 5a478bee46e88-386b826061cmr23362856eec.20.1796041745960;
        Mon, 30 Nov 2026 04:29:05 -0800 (PST)
Received: from csl-conti-dell7858.ntu.edu.sg ([155.69.195.57])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-386f676c3ccsm24259053eec.12.2026.11.30.04.29.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:29:05 -0800 (PST)
From: Maoyi Xie <maoyixie.tju@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	Ramona Gradinariu <ramona.gradinariu@analog.com>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	linux@analog.com,
	Sean Nyekjaer <sean@geanix.com>
Subject: [PATCH 2/4] iio: accel: fxls8962af: return int from two read helpers
Date: Mon, 30 Nov 2026 20:28:51 +0800
Message-Id: <20261130122853.2473023-3-maoyixie.tju@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
References: <20261130122853.2473023-1-maoyixie.tju@gmail.com>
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

fxls8962af_read_full_scale() and fxls8962af_read_samp_freq() are
declared to return unsigned int. They return an IIO_VAL_* type or the
negative error code of regmap_read(), and fxls8962af_read_raw() returns
their value as an int. Declare both to return int.

No functional change intended.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Not tested on hardware, only compile-tested with W=1 on next-20261116.

I used an LLM to help write this patch.

 drivers/iio/accel/fxls8962af-core.c | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/accel/fxls8962af-core.c b/drivers/iio/accel/fxls8962af-core.c
index 18d7b09bddd2..fd00b1d3e876 100644
--- a/drivers/iio/accel/fxls8962af-core.c
+++ b/drivers/iio/accel/fxls8962af-core.c
@@ -361,8 +361,7 @@ static int fxls8962af_set_full_scale(struct fxls8962af_data *data, u32 scale)
 					FXLS8962AF_SC1_FSR_PREP(i));
 }
 
-static unsigned int fxls8962af_read_full_scale(struct fxls8962af_data *data,
-					       int *val)
+static int fxls8962af_read_full_scale(struct fxls8962af_data *data, int *val)
 {
 	int ret;
 	unsigned int reg;
@@ -397,8 +396,8 @@ static int fxls8962af_set_samp_freq(struct fxls8962af_data *data, u32 val,
 					FXLS8962AF_SC3_WAKE_ODR_PREP(i));
 }
 
-static unsigned int fxls8962af_read_samp_freq(struct fxls8962af_data *data,
-					      int *val, int *val2)
+static int fxls8962af_read_samp_freq(struct fxls8962af_data *data,
+				     int *val, int *val2)
 {
 	int ret;
 	unsigned int reg;
-- 
2.34.1

