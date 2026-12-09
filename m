Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796787933;
	b=YNXZ01QJvyqVlRvFTVBIRldDvjf8yF/xyFJTkZLQMZdg3ZoU1v57IUwYCN9OFLrcSt+y
	 dZqO0SxKDV5mlTFZ28jBeptHBD9WX+gwXvS0H9XUevoXRtcE/UfIQm3wwf6kGeS3pCCdQ
	 udYdFZQAMYScMB5SEtKo1BOZxbOEg0SI+2pmHJXZR6VaidcMLtPtS44tdx/ZIdtn1UCHk
	 xl2rm2wNf1oFD8Tm0pIDq+c/30lOc3XP9eMOrooysi/G5a1esHIu/42t4w3zNDANwPbSB
	 wKSj6FYnYKtyZ1YdRXyC36a5ii5N4jxJFb22NOFuhDDoFZcJ5W0FuE3wxwPbl2A6+hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796787933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=dnt18ExsXxGuVjyF/P6/vvn7M11w8IB75AYTZ3Rykw0=;
	b=vDxPFfgOL3ks9e75qLfHyCkeunLiKR6z1u5olVQtRQEu8vSRWsGc88fZcc2+mcSROSUX
	 p4E2u+df+2bExExvVVHVJDB+c4ejMxZIaee5/9Q3mB3AC5Wpd/qgeVZrv+88P6VNx7DnU
	 epA8ey7Zjk+GtHidwWhXiSsty7ZsOoJRu4VWHwyKlTLnf8oYi9rRt6IkZePtHqST35egf
	 Xvj0vTAQ8muIkNkPLBZQX1m+dXCG6UtdSb724dxVO7idDOXZbIVKuU0LjwFtedqramD1d
	 KjFIxUXOsgWgRTQZs4dPrH8tKop2kAhn6iy95eBB65Pnq0UXN9/4jssUTDJ9QZexSQQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GX70hPUr;
	arc=none smtp.remote-ip=209.85.216.48
Received: from mail-pj1-f48.google.com (mail-pj1-f48.google.com [209.85.216.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EF04606A32D
	for <linux-iio@vger.kernel.org>; Wed,  9 Dec 2026 03:45:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9EF04606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GX70hPUr
Received: by mail-pj1-f48.google.com with SMTP id 98e67ed59e1d1-3b413997581so332257a91.2
        for <linux-iio@vger.kernel.org>; Tue, 08 Dec 2026 19:45:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796787932; x=1797392732; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dnt18ExsXxGuVjyF/P6/vvn7M11w8IB75AYTZ3Rykw0=;
        b=GX70hPUr5hQbDoNxaJ5gRoZ9MpKSeD5sTM093gAH8pT89O0X6gPZhI/12v/xZjl+Ck
         NsI74Bid6H7HZnewelFOLkYNhJpDRl+ij5ZTEwDFd3LbeSmFLOVHm9Lp7p1eXxEv7xq4
         5ux3AyoYeni2Afxp8PHD8TWVjghRT4Bs/prZFoamhZHXJonoVB4bVVnP8sBU1FMuq4bH
         Hu9j244znZad2n2p6HRkGzg5PXW8uD55CIvaUyMBHCTmNx24l93CA1MNhYDPq/qvviOu
         vLRIRCyBxU0mbvOLQ5hv1cP7wvZMYV7sXT+YTXx8H5SWZvFzFyXzIpCacYLoGgHUEFZl
         PNxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796787932; x=1797392732;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dnt18ExsXxGuVjyF/P6/vvn7M11w8IB75AYTZ3Rykw0=;
        b=iQjfex66hLiPBTCIxsBJCTFq1AqDO+oV2ebvLmVJ6fABwXgNhIEIcYD/iICkR5lLsY
         5jXhvnNddheOKvIEn8UyYqnGIxPiWPOoSdXZzVy+mUtrUO3bp2us26x+DOZXeThAt8cn
         c7PAEOCUY+4IBn/ARBQbijlTYysFr7rC3HZsqOpQKQEGyP+iwCeB2CyCSmKhtE5NHN9v
         tJ7RaaL3wt2CL9U2bBF5WQYOBXpiPzQuWM+O2zVkXaG4e1em+LrEUl4+ROjcAZ9ZUcz/
         FibW3Worvtnp94M5BNsWrFj49hPbrHKJ1HUdsX3kUWQ8dszyVSZurw6k2pjos173h/iT
         qJew==
X-Gm-Message-State: AB4q+uEHfdQnExm4GX2laBsiTWTomiRqXCQ4UAiCIRfZAAqmysp2dqYB
	mURWbHpef8J888mg9xgjeo8w8ngPAST+wnIVR8blSVp2d/GNF26SrTXgg4SaTDiUDyU=
X-Gm-Gg: AZFdTZevqiCZIpuGWjhxrueI1FM8o6Rsj2XrW2IYxUb4fhOj9P0+D0dzM1oMrIwncj4
	AMtKQVBEW73rTO9OyOsimjaOnnJw707gEzV8DChO8WKhHF1KR5PN9CBuqSAGK+dZqht9hOYbMMg
	vqUQ4M7gxmZu0n4q+DnaagMWWqXfT9elHml0VxhZ0EriDaHD1TbX5muGpazURKBAfl65imtr1uz
	18m7X/Dv+N7gRIroaqWlX/w9B0/eJln2Akr/m9gKLyUWC8yMFCBuNHIUPR3XJMG1Oo9yWzUGEYU
	AQo5ty+sPGkO4K41pmZ39rtUrOGFRGxxXeNod/lq3e4pmB1QoNR3GK+4PWZouEG+inY978bEdPn
	FIfwwkmQ8hVkCr8pLcde3CT8146F5vqcx+Dt6gneJMPzsZln5nixW0SsT8rvOJQEstoJDLPVZlx
	qKHklC6qtTuuPKk5/E3f1kjZxO0AbphyrQRSRdAXx18+RyS75mNyoivNW/u5CLSSW4a+ChlktEr
	Ev//ji9UBL75vyoEVtDVlB2i0y3mq0vJUSMYADS/jxV/MPFz/ofi7FJJF/mZ+KyMda4dot2CDSo
	3h8RuB1AbuAmIxfwVka0+JKb6sTlM589hhB92BjjQxJjv7wC3/q4p0tcEPvv15/xoJnS9vIkuVV
	X8pLhjKf01GpwsUEmz5KUBfTJzdmnwMAmIo06YcF+lub3TyzKeEbz
X-Received: by 2002:a17:90b:5488:b0:3ac:a521:953 with SMTP id 98e67ed59e1d1-3b86f509c3emr1886102a91.46.1796787931882;
        Tue, 08 Dec 2026 19:45:31 -0800 (PST)
Received: from cfarm136.osuosl.org (cfarm136.osuosl.org. [2605:bc80:3010:104:21e:67ff:fefd:7034])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b884b0db16sm45211a91.5.2026.12.08.19.45.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 19:45:31 -0800 (PST)
From: =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
Date: Wed, 09 Dec 2026 03:45:29 +0000
Subject: [PATCH 2/3] iio: potentiometer: max5481: Use
 spi_get_device_match_data() and guard id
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
Message-Id: <20261209-max5481-cleanups-v1-2-c9a76d882c65@gmail.com>
References: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
In-Reply-To: <20261209-max5481-cleanups-v1-0-c9a76d882c65@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, 
 =?utf-8?q?Oscar_Alejandro_S=C3=A1nchez_Lucero?= <aleszlucero@gmail.com>
X-Mailer: b4 0.16.0

When instantiated purely via firmware nodes (such as ACPI PRP0001)
without matching spi_device_id, spi_get_device_id() may return NULL,
leading to a NULL pointer dereference when accessing id->driver_data or
id->name.

Use spi_get_device_match_data() to look up the variant configuration
and fall back to dev_name(&spi->dev) if id is NULL.

Signed-off-by: Oscar Alejandro Sánchez Lucero <aleszlucero@gmail.com>
---
 drivers/iio/potentiometer/max5481.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/drivers/iio/potentiometer/max5481.c b/drivers/iio/potentiometer/max5481.c
index 4bbb7a9c1..33d17d355 100644
--- a/drivers/iio/potentiometer/max5481.c
+++ b/drivers/iio/potentiometer/max5481.c
@@ -153,11 +153,11 @@ static int max5481_probe(struct spi_device *spi)
 	if (ret)
 		return ret;
 
-	data->cfg = device_get_match_data(&spi->dev);
+	data->cfg = spi_get_device_match_data(spi);
 	if (!data->cfg)
-		data->cfg = &max5481_cfg[id->driver_data];
+		return -EINVAL;
 
-	indio_dev->name = id->name;
+	indio_dev->name = id ? id->name : dev_name(&spi->dev);
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
 	/* variant specific configuration */

-- 
2.53.0

