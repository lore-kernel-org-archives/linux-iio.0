Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573911;
	b=fRaos59rHCA8Cpzsv5jfFKkhCVnK6FQabPkPmf6I4L9maNRr1M4EvQu+qhGzp+kqPiIt
	 THYBd3OMuNwyAOx6dUifjKm5i2mW6b6Foa5OxqlC/NhK0TVjVKtOGfyFYlM7CmV1aKLcx
	 U/4X6eJ0ouM/tvdYJwoD2hjXAnhOY1xmvJYh+u4alhre30PORf/VkATkHcJb8d3hEQ0+e
	 YNslJj4gESQ4ihiwxl8Z3EVGE963T47yM01sb9PUb2dutFbpU5i3qNmUAa0ucvdQoLvN8
	 HumnTrQs5cQ4yHBzxTf5g5cSM4gDz7lCw4cMolaGQMUTEhxUTTah5mevZ/xrd5znjcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573911;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
	b=gVMlOG5d//SvtqfaTe4jqe6lkuqMHBdqy0uIVyB2HS9k6km/2OreFgIBayCAKd1Uj4JP
	 +4AXAi2EkBPNS8mciuq2+iOywk62P+d3ebm/MDgObV0mVS0VBzFfiVBF8CVNnDTsPFA4k
	 R01embhK+VvXHF7lXTqRro3KZozHoqI5JK11l90nccGOQwfBcmMNsKqdnaVy9Ad0NV3CH
	 8zISaFmQbt3TlBOwYgf7RcvsZpD6S/Hw3ms76naKCc58whzs0WHUcAAx5B54lXEs0LmJo
	 Q+dPBedyMBEzHjSG6TW1MaM6HkZk00aYkCeajBZDm2NpLge3TAVBFaBrR03lnDnktvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhGpEDDg;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B2D606A689
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:18:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B2D606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yhGpEDDg
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38431138772so3634221eec.1
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:18:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573910; x=1797178710; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=yhGpEDDgcYXzXfiXy7WBPt6XF+fX+ayBWMImjRpiDE6D/r3Ps2Gy2oebIkfeRDF5aU
         2qNZG2f/Zo3+DwKrUMa2lTmnyXvM49THBRJnykze9EcG/gChTum5Lvnh1fTxbzgxDDyF
         WDtofdoiNSgHAGdMBQewqkP9AcBDY4KPHgrMY8nN7Ui9TOwpKlIfYx9FWng/Vf3UWAXy
         wglt+Lqy9X8OX8CMh96fd908egSH0bil6QLbPAtZ8+vp8ZcfqtQS13Zi3KGVnVlK3up1
         cSix3YfXy3q+MHRx9PGJqIq4DeMRDkqNGJtM8jmYjAUG3VtsTQlk1UGTMFtSIOcx3u1y
         yr6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573910; x=1797178710;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/MCCvONs+jSpj1F+++UCQaFRSNxrfGNWCgm2e74grzM=;
        b=D6BA+Nrqyet0tFFN768gLPODC0FcUYPZZR/WOCJtjtDoNxlvJYBJ/CO5xf8pB0Cyp+
         wEOEL08cM6jmmdA+LHke+ke1oVHLTQQrCXs5+B5IH8tO+X4NoZtZIAcS5wq+8hoGKXGL
         I2pKO0Z/qMIkH28UmE3nOdfOw8WOnyC+IAQhDEkMIRe+N5+Sh4G9C7uuk2s/7WHCz8tH
         zRub0cDfsVopzXKNSFtcNEm+qyV3a6PiCAK1umpOdmLDzYjal0K3Sq4QJhpZk4Ugfomf
         i5YlX6fKvkwSfKSWQwQxoP3jGzShaSaTHyDWEzqXMwyF24K9aqIIFlYxgmN3tqWzTH9J
         1R9g==
X-Forwarded-Encrypted: i=1; AL+hErERETgx6iRU8iHqep7YJieZBo+qAKDnPS9XJbcj4oAriY135THP/wPGvAS0Tt8iYN+YTcvlBFvkTEo=@vger.kernel.org
X-Gm-Message-State: AB4q+uGNP4jujzPLN/8WsLv8HYE14rTVEO+AT7eTNoX6FpfEr1vgjsoz
	6vBCWMam9wCK/4RNVQw7LV5RND1G8L7I6xHk9bAxvZB3Rm3jXiffl52b
X-Gm-Gg: AZFdTZf4mOtGTGbcbV+D1r56+cw6pIbitVdX77mveysAjwVT3c8IDktMsDXljfFK5ht
	3riXTkA/hNi4FlTyLEw71buID0C5f6DFh6jGaXoYLMoFn54jf46XPnHMQj9Pzpdlgd68D59wgpN
	8808+Sr6uwVlv6e1FNFvVPxYSWLrOVSeTCmqZEGQPQqNsZFNlXbK9XON0nDOC+BAz/D+dDc8BDO
	autGpAj6Z/KUw4SON9OKqi5zgDg4HhyZaM5jFd3j2AP4jHjRCEOWRGuQeP1r+2J2rCB/JUXNrzq
	jPzLJIjTNmXNmEL4SRvHh8KKWnB7/MiRbB1xpu1kToqn/s/r/APp/KnobPb1+148CMtQxSgZePQ
	RoXSUoAGK4IWh9zAg4Yfak36yN25+N73v7eFHd7pdaf5e0GTWP4Hh3c118lAXo/OF9MVhj/CYbO
	5Bx6MmLVJClCS/yNLzTn5ARhEaG1P3afrWGBUTeg+GgYGCYSl1hakAB1xAnCOW2zw28JQfQAmyG
	pvijRaDe8DxBlAviDiKL+hK7EGLGwIqn1cYbg1GOdUAEH1b9rATIq9FM3O+ShWlv0ktfZRnBWv0
	mTVH0ttGUa9EmTlC9zTVzPoPW42qxbMptzN0g5eC5pGKK6kC+I+ccox8vig+9qxVKNMWyRxuF3+
	OjQAp0zN4BN6hBJXNdXgkJo/EnOFh9Ck54JZK6CXQvYkUFiXQ0iEW8z03i43JdO2OgnqEgw5ocg
	qkTrOZaXCrunmO12Vnj2+wtRh5rmp0mB/qKDIny+2ouNE=
X-Received: by 2002:a05:7300:1c1b:b0:381:1926:dba3 with SMTP id 5a478bee46e88-38751e4fc8fmr7779380eec.0.1796573910506;
        Sun, 06 Dec 2026 08:18:30 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875207adecsm35902339eec.3.2026.12.06.08.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:18:30 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] iio: proximity: sx9310: reject fractional event values
Date: Sun,  6 Dec 2026 21:47:48 +0530
Message-ID: <20261206161819.300987-2-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206161819.300987-1-kapoorarnav43@gmail.com>
References: <20261206161819.300987-1-kapoorarnav43@gmail.com>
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

sx9310_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: ad2b473e2ba3 ("iio: sx9310: Support setting proximity thresholds")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9310.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9310.c b/drivers/iio/proximity/sx9310.c
index 0f7e46ec40a5..ac02cd261328 100644
--- a/drivers/iio/proximity/sx9310.c
+++ b/drivers/iio/proximity/sx9310.c
@@ -621,6 +621,10 @@ static int sx9310_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9310_write_thresh(data, chan, val);
-- 
2.53.0

