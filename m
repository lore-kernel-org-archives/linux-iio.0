Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798699282;
	b=c7cZIIbsne5jMaW6WugTjuwg7dkiA+n/cqHaMB/K51REWvVY/nlS7Dtd/srJHtyu1mQE
	 GC/NDtQ6feR36BI4hMOc+Mbrrh3IWpqqC81R3UYinKJExrYtKFmqi03AFVOLFVo08AiEZ
	 DHoxmFsKm2581XrMlRHMpM35R71ZpjXIVK1h8cigQl4lzNbZk9ak0E4CkAvlA9/twgPB/
	 FN+o2kqwy+5/HqCjUtRnsJNyvqz2VN+O/uzQ81hBEYEbPpT5bUd+Bt8UjbxrOajglepgU
	 Y8Vr54zoEORid8st4N/h0TFF0x9ZV+4bMKiqSVYlFw+EugnSoUFcV6Q8+D2eq/eBuog==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798699282;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxktEtYlnjvssJkD/XISmVbe011jouEK7cz9IxYUfZk=;
	b=pjBlciRtXWbZKJVLhO9JRga/VnU/RZgUY1J0SovY4S/56vBJ7DduQryAhsz4Luemb1no
	 koGDCnSzXw68lV6OPBB4awbHaqX+VQYKLQF4t7nhFihqcymWpA63L2KJglL2XDhoOTf1W
	 Iu+ZWl84ncsNl8vfQnx48nBkF9E3/KDskXwocIH14IKxrX4YLalfiwaKEuX5Y5i1Iddf1
	 0FsTDw8Ri+zDhff1RMub3eB7mPReNew64I9RwjNi78YNnCfQHL81e3OoB/hv7/e4TBQSc
	 iOAdROaUCGjyn5sHsid90DJG7fijG7eOuisqFh6vEuNnydGKvsQ1zRpfLLXVEuQ44rg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Erhh0aq8;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C248606A31F;
	Thu, 31 Dec 2026 06:41:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Erhh0aq8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798699281;
	b=Ip/ASg9qouzfX9cLySouGDQy5OudFMyi3Bqr6lAYK/A+qXpOAgj3JaG+s/KXwu/NjwuA
	 kSHtEePoL/fIU/QSjDgVWnAQDrblqIUUoUinlIePBwiFh1lqQ4odnu8geIkWSXknluD6w
	 Dhfypnvf1cw85HdcSTyS2JkUxAfdEe5HTqpmXVXodQs7J6wpzjPhRJjfbskpM7B0qmFhS
	 bX2icwNI6qNXR7YDYr8lwTodBNMI00hKp/+NGWWF4ECLeUtAaxoRo2Oy61Cn+gfRK/s1e
	 CdplKCASLKS68l9/qCELYknltR7FeIkqUBYSI1k6F1ffkhcFx88qmR523pmVJ9eS69g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798699281;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=HxktEtYlnjvssJkD/XISmVbe011jouEK7cz9IxYUfZk=;
	b=DqgO+HzKWNvBpwWeHK6lJDTCqx5YwsLzEW3UTr/XP0wKcY/LFI2JKokBYyEKMCmrpz12
	 mZ/eyJIvnokaryKHJoKzujYwSBW/svhhiTPOoGvKxgrowBXbKASYuzQxzAPzHDHKMIcem
	 28VoTtjW8pfzy28/ONHp8g/OT79GZGhGfmKjgEvuPBqkCkT/KTf5OAE4Rw7pGf5VRWCIN
	 zhSToi5y13LalTyuK8YQuYhOw7d8UvyZzdpYG8a5DQ4JpyuE3/hDF4S/Kw0cdolJdJkTI
	 vHrz3IQS8ABITnBNY97HxSW3o9AVumDfCz6ZtBVICFB3oFHGux0tFxhHh5sRoGQEIBA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6964C1F000DA;
	Thu, 31 Dec 2026 06:41:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798699281;
	bh=HxktEtYlnjvssJkD/XISmVbe011jouEK7cz9IxYUfZk=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Erhh0aq80r8OB0SwilxOn70tOCZwjpF682tVxdpt3hFnmUoAa8QISwy0PmvaRq112
	 6O/dEZaKEwsbJAWdT3llTT1OHoHwOjd9eahuAyRn9ASznu5CcvKfVbBHwnKQYgvELx
	 3mhkH6q/NE59xdaCLP9Edcbl/W/yNdbd5s9D3PXrf1Y0d1Qhf6GBQttto17TLXHxFX
	 IsEy9zn+TSBcDwRmSldJ6Uw7OTedRJIVxwXipwia4wOyqDD9z/hOtzhPmTqgSqZzwV
	 zHChuS+LL7oT7O78gPo2WCFb9mKJrKcfT3Cgu+ae9/u/rwApBw2RxSTsIfzoFri/9u
	 Ku8yIeOh3RJ/w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B9B1958D9F;
	Thu, 31 Dec 2026 06:41:20 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Thu, 31 Dec 2026 14:41:20 +0800
Subject: [PATCH] iio: adc: imx8qxp-adc: clamp the FIFO count in
 imx8qxp_adc_isr()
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
Message-Id: <20261231-imx8qxp-adc-fifo-count-v1-1-ca11d576d67d@gmail.com>
X-B4-Tracking: v=1; b=H4sIAA/5NWsC/3WMQQ7CIBBFr9LM2kmAGlK9inEBdLBjIlRoG5Kmd
 xd07fL9vP92yJSYMly7HRJtnDmGCvLUgZtMeBDyWBmUUFqqXiK/yvAuM5rRoWcf0cU1LKgH54W
 /9GdhNNTznMhz+YZv9x/n1T7JLa3WDGsyoU0muKlNf7rNguP4AC8HxTKoAAAA
X-Change-ID: 20261231-imx8qxp-adc-fifo-count-68cf0f9340a6
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>, 
 Pengutronix Kernel Team <kernel@pengutronix.de>, imx@lists.linux.dev, 
 Maoyi Xie <maoyixie.tju@gmail.com>, Cai Huoqing <cai.huoqing@linux.dev>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Frank Li <Frank.Li@nxp.com>, 
 Haibo Chen <haibo.chen@nxp.com>, linux-arm-kernel@lists.infradead.org, 
 linux-iio@vger.kernel.org, Fabio Estevam <festevam@gmail.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798699280; l=1370;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=OxANk40rx6Xp2IqVXX5qg6xHm4fi/+wZwIRmju/FJtk=;
 b=hxvyggFBU95qvhBkhnkhmDWs3SRDCMdFfPYAbJY0Y1JdT40YDYcOzj/fEZdAUtTz0W19E5hkr
 Yc3rA8jTK++Cf1Je+6tVwFThWRAkr98i16g9bxC3q/bp/huArTutjPF
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

imx8qxp_adc_isr() reads the 5-bit FCOUNT field of the FCTRL register
and stores that many RESFIFO entries in adc->fifo[]. The array has
IMX8QXP_ADC_MAX_FIFO_SIZE (16) entries and is the last member of the
private data, so a count of 17 to 31 writes up to 60 bytes past it.
This needs an ADC that reports more than 16 entries.

Clamp the count to the size of adc->fifo.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool and compile-tested only
with W=1.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/adc/imx8qxp-adc.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/adc/imx8qxp-adc.c b/drivers/iio/adc/imx8qxp-adc.c
index d7cc9774359e..b5ef5cc6a87c 100644
--- a/drivers/iio/adc/imx8qxp-adc.c
+++ b/drivers/iio/adc/imx8qxp-adc.c
@@ -269,6 +269,7 @@ static irqreturn_t imx8qxp_adc_isr(int irq, void *dev_id)
 
 	fifo_count = FIELD_GET(IMX8QXP_ADC_FCTRL_FCOUNT_MASK,
 			       readl(adc->regs + IMX8QXP_ADR_ADC_FCTRL));
+	fifo_count = min(fifo_count, ARRAY_SIZE(adc->fifo));
 
 	for (i = 0; i < fifo_count; i++)
 		adc->fifo[i] = FIELD_GET(IMX8QXP_ADC_RESFIFO_VAL_MASK,

---
base-commit: d0ac0ed03397698072d7b3b146b75cef734b70f9
change-id: 20261231-imx8qxp-adc-fifo-count-68cf0f9340a6

Best regards,
-- 
Maoyi Xie <maoyixie.tju@gmail.com>


