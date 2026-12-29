Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798586478;
	b=ohebyP43h4xFeHYmxzP0eioHriCZCkx0CVQQZXvKcJuqyQnKIWSXVGJm7SCBu8V2eJgO
	 okdfkTeIb/2pT44XqtSvMjDaAAaTbLTdJicRfU+4J71uwXb19bnezYLr/LValvXiXhH3I
	 gxrtf1nolorFO0DDd6zTolhvH1sgkdgjyB+KbJ3F4DRPAiiuS99caIoe2KBhVDxqcii+1
	 AmRMX8+TLdDd3tZ+7aBozuODj9HMQWftJg36C499tOfe4C1i1ke8IlelHxNwXR5EcsCqU
	 yp0pn1hJt3dMR1MygOEW9wLcPRtw1TKFroaGPXfKtoK67ybg1V96Q/8YF/4uQMEqn7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=RdZdCaINz/2XyM0ZHuEJrJ5HNDVWk4aXn9ugv4NhGhw=;
	b=ugHB4o3IFk6Cf8v99NuGEhwdqwaHX646tVBV3xFaCXxMDDPmtpf1g8BZ8fSB2apFdvPt
	 B2g+XqZTBJ5p3vdBmyVsDYiKygiu7UmD8Yub3DQG2lPvg1aEgpG3gLhRcboyAIfO1w76s
	 0C+9CVFs706P99dKp5wLkM6jHoPvv4BN61hGgrsLKVXPAth2+pgCrArgqKRU2DpSDXf0+
	 7m9X4v6Ti5oDTtNHp/urHXnhexju02JAm2o945kLxgcnnyM4clgps7RHXh+SHZ7e7m1Nv
	 tIhy/dkOvFwjb3uztTClYZn64oAFm2dzIZzNP1feDnw5wS8+TPkjzi7aZ/GCINlUNLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbu6n1IW;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DAB53606A335
	for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 23:21:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DAB53606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rbu6n1IW
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef523ef9aeso6052759f8f.1
        for <linux-iio@vger.kernel.org>; Tue, 29 Dec 2026 15:21:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798586476; x=1799191276; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=RdZdCaINz/2XyM0ZHuEJrJ5HNDVWk4aXn9ugv4NhGhw=;
        b=rbu6n1IWxXPgnPkGOuFRC4Oeedcbj/s8kIM2v6jBp7jXGiMI5f6i0Zx05vSR4qZ5lM
         9+iHldkfNu963wOw0sXdfxL3TrQRHe/E+fY+AK9o43rkuMi1ye1l7FiciNePtIR5jxyT
         w1Yb0OiWtDRONv13Ip30EZnyMSj3XqhBqDPhS9uI2tUlamKpJtt8zK0jdC7UmgztHqpp
         eeG0+cZlKmsRbBafVk0pxe6gMc0itSOSNeiKacK0urUUyeT3/6ZzZ+soECccAVH6fXyM
         9ZrcKuM8/97t3Xq2rZpaoNqx6mvXR/tp2+oGbkCc40VozYsxRuX+KBTvLpzH4I2JzJUj
         +Wpw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798586476; x=1799191276;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=RdZdCaINz/2XyM0ZHuEJrJ5HNDVWk4aXn9ugv4NhGhw=;
        b=SOGm6vDmmlpeaVmMQcJY9ZBCW9en7V+BgfBPQz8hc/46d/que0OFfONNFhJk58xwLv
         40mGndgkWduV7/x3UwGukdHAoPlKFDT9b6rSO1M6rVtL8Rq/Pz7sIMwxXG019981BVN3
         iiuL+2onxEhSNl/gz+PbtIs222k6WieC5Sxkx84yu8DINHQcM997Ge83HxSOo3bPJOSy
         r8tss4kVgTmU+zgtwzjksVu2QT9IeznAGzecYPRdlXGIvVkvgB4FINd8YG4rT2+74Grp
         Vb2RPbnaBew9hjCJsYzgHKJ7dRmM5RNIuPdGXOQkIuOkVBmQFI81B/sug2xCVckg5Y2J
         3JCg==
X-Gm-Message-State: AB4q+uEI8utk5Uf+2v9CqHCcEgmu78W2qvcnkAnC9Gbc7r0nL5HCxsru
	yTcQtutjM4r1X17zKVxrPq2MwVNDSoYF7CF0Krkkz8OjKjHe9FlnC1O8
X-Gm-Gg: AZFdTZdWVNGDdtVtbVnCxMXXdyRJ7yLjP7SY/+UAVXkY2T5A8PPNR2NoMhfwB0y+Qra
	snBB/skWD7rkC8D4KgfeizP0N3LOWIp2zVhCv0VFikf32SXOSmDgKXiK0JhHGyFdzSA6S7PPiRm
	nRaaJnV8br4YvjxSSlCYlAtyxQi3tJ50jumbguK3TSpiuf3FouzZboTPeWJgTCxbldN/5N3DzKH
	Xue9A4gccw7q3x6EEOHE9Hb0COyO1SlnbLqQ/7zDxs9VOewHpODPvhk3o4rlako+3Xphzm/Gjs9
	vDWzp21Izr6IEEV8EHs90YHtKMyD8X2D8Th6/yxXebr/tv38b2oL+n7ljYXO046iZENGE4H9iAp
	uXIQYVVS+lfOMYovrD1tagQrWjjmncQsscwVf9Gqt6P5kxp82dhgUW1x9QdU9ydLk4lwv48mv/F
	1k4jKAH3TkUZvVskPWcdqSIdJeq7yz9iSVWqWHrrRY6Q7iFwGa0oUThjuqD76Cc/RxlkVkXgEsd
	fgv49P7ponmCk69ovX5MmiXfoF7cCEOR8cKEW29L358qN2oVD7ifG/kvxsR+tpYmNhYNWF1Q3Rv
	0KBAZZ5yR4IarS2ygaZpgFrpEhTq1ixsLCMr5G9hIg763s1nAsiq8GJAds40pOQw
X-Received: by 2002:a05:6000:601:b0:4f1:6ddc:e1f3 with SMTP id ffacd0b85a97d-4f17c32eeadmr359842f8f.25.1798586476167;
        Tue, 29 Dec 2026 15:21:16 -0800 (PST)
Received: from localhost.localdomain ([196.235.239.71])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f13ddb8cb2sm43610032f8f.28.2026.12.29.15.21.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 15:21:15 -0800 (PST)
From: Salah Triki <salah.triki@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Salah Triki <salah.triki@gmail.com>
Subject: [PATCH] iio: adc: hi8435: propagate SPI read errors before decoding values
Date: Wed, 30 Dec 2026 00:21:06 +0100
Message-ID: <20261229232106.42575-1-salah.triki@gmail.com>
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

Avoid writing uninitialized data into *val when spi_write_then_read() fails
in hi8435_readw() and hi8435_readl(), and return the error code directly.

Fixes: 72aa29ce0a59 ("iio: adc: hi8435: Holt HI-8435 threshold detector")
Signed-off-by: Salah Triki <salah.triki@gmail.com>
---
 drivers/iio/adc/hi8435.c | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/hi8435.c b/drivers/iio/adc/hi8435.c
index 9fa63de4b9ca..c0c07db412dc 100644
--- a/drivers/iio/adc/hi8435.c
+++ b/drivers/iio/adc/hi8435.c
@@ -62,9 +62,12 @@ static int hi8435_readw(struct hi8435_priv *priv, u8 reg, u16 *val)
 
 	reg |= HI8435_READ_OPCODE;
 	ret = spi_write_then_read(priv->spi, &reg, 1, &be_val, 2);
+	if (ret < 0)
+		return ret;
+
 	*val = be16_to_cpu(be_val);
 
-	return ret;
+	return 0;
 }
 
 static int hi8435_readl(struct hi8435_priv *priv, u8 reg, u32 *val)
@@ -74,9 +77,12 @@ static int hi8435_readl(struct hi8435_priv *priv, u8 reg, u32 *val)
 
 	reg |= HI8435_READ_OPCODE;
 	ret = spi_write_then_read(priv->spi, &reg, 1, &be_val, 4);
+	if (ret < 0)
+		return ret;
+
 	*val = be32_to_cpu(be_val);
 
-	return ret;
+	return 0;
 }
 
 static int hi8435_writeb(struct hi8435_priv *priv, u8 reg, u8 val)
-- 
2.43.0

