Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796909919;
	b=yOaB2stzTa1hh+M16FBx1cS9itokWsBTsWQcETqZqCYQx8BC7SUDtilOq4dFee/6lnfy
	 g8BgPWe9MDtBzxyFgMGu5zhLJhhv6KIpUXIjY6uF/IqWoinWWBNoB8YgOPyzZjBAJUkZC
	 atv3l8jR2C2ALX4L/UZeW9fczhNbUlDXlL7vJuWsl59MTlCdolqPzcwvXESMLYr0YTuda
	 3YR3LCKfRwEycUXG0FXKA6QLq7Agbg6IdtF1vJ/MD53iujgEC4oNkixzaw/kFk86wIh3S
	 04M544Zw10AY7Tpu68uEWl/fb9hT0BX9cf+M6lVWhE1yWkg3Z9jEUx4Y7iLzThwVTdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796909919;
	h=DMARC-Filter:Received:Received:Received:From:To:CC:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Originating-IP:
	 X-ClientProxiedBy:X-FEAS-BEC-Info:X-FEAS-Client-IP:
	 X-FE-Last-Public-Client-IP:X-FE-Policy-ID:X-FE-Hostname:
	 DKIM-Signature;
	bh=KS0wl3yCl5oLzo328acgVxAjClVJHqBfwqcA1yqkuMA=;
	b=n0bWGrHsWRTlrK/RIIVxTXau0t+ePpJE56bFUs0K7acAd/JATwy2Z2C/BqhcQ+7BFcdd
	 qwT1IkhE/b34ZX+c4HHo8BTQS10ZPmPzCKP3VLClF2IYlEc91+nevCG0vwPN/JHeN9md2
	 6G3MqAE+z7l658PZmH7+D1RVwxege8WRKn/64PX+cJQYKIYsxTRHY6GZ0/SZwgMLyCoXi
	 zTABZ+u/DygRKzFoQ3RU8lWnU0Le/fUPhnYBhjZTvJiNXp1qC4m8rb3m6Ma5gqf/b9rh8
	 /FpoqHztCf4I4OWVDtn3nxILR4utyt2K0bywSLxNTcTh66jSEVSgqD49739infxCUBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=ZxjdTGrO;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B18F606A327;
	Thu, 10 Dec 2026 13:38:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2B18F606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=ZxjdTGrO
Received: from smtp-03.utu.fi (smtp-03.utu.fi [130.232.207.30])
	by fortymile.utu.fi  with ESMTPS id 6BADc21j026158-6BADc21l026158
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Thu, 10 Dec 2026 15:38:02 +0200
Received: from ex19-16.utu.fi ([130.232.247.56])
	by smtp-03.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <jaakko.ma.koivisto@utu.fi>)
	id 1xbeLS-00EMXa-5A;
	Thu, 10 Dec 2026 15:38:02 +0200
Received: from lorpotin (91.145.105.139) by ex19-16.utu.fi (130.232.247.56)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Thu, 10 Dec
 2026 15:38:01 +0200
From: Jaakko Koivisto <jmatko@utu.fi>
To: Andreas Klinger <ak@it-klinger.de>, Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>, =?UTF-8?q?Nuno=20S=C3=A1?=
	<nuno.sa@analog.com>, Andy Shevchenko <andy@kernel.org>
CC: <linux-iio@vger.kernel.org>, <linux-kernel@vger.kernel.org>, Jaakko
 Koivisto <jmatko@utu.fi>, Joshua Crofts <crofts@kernel.org>
Subject: [PATCH v3 1/6] iio: chemical: sgp40: Do not convert I2C errors to EIO
Date: Thu, 10 Dec 2026 15:37:51 +0200
Message-ID: <20261210133756.1122466-2-jmatko@utu.fi>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210133756.1122466-1-jmatko@utu.fi>
References: <20261210133756.1122466-1-jmatko@utu.fi>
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
Content-Type: text/plain
X-ClientProxiedBy: ex19-14.utu.fi (130.232.247.54) To ex19-16.utu.fi
 (130.232.247.56)
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFpdSAIJCQMDB0YFCUYDBwEeARscBygdHB1GDgFIWUhZXkgJAygB
 HEUDBAEGDw0aRgwNSFhIWkhZXEhZW1hGWltaRlpYX0ZbWEhQSFhIWEhdSFhIWEhYSFleSAkDKAEcRQMEAQYPDRpGDA1IWEhZXUgJBgwRKAMNGgYNBEYHGg9IWEhaWUgM
 BA0LAAYNGigKCREEAQoaDUYLBwVIWEhaXUgEAQYdEEUBAQcoHg8NGkYDDRoGDQRGBxoPSFhIWVBIBh0GB0YbCSgJBgkEBw9GCwcFSFg=
X-FEAS-Client-IP: 130.232.207.30
X-FE-Last-Public-Client-IP: 130.232.207.30
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=from:to:cc:subject:date:message-id:references:mime-version:content-type;
 bh=KS0wl3yCl5oLzo328acgVxAjClVJHqBfwqcA1yqkuMA=;
 b=ZxjdTGrORGXTe2msJjinLhUvznf97B40GrI9wv056S7xynfd13wmzKBkkSWwsCtz8Si84IVGN/Wh
	vdKEz1vzrG7uLAvM6pH4UiVzdNfqLgi1wOV3MX9j/bj5zYylmxNuRHOIkllBlegWUMyB+RrRKdLK
	6h1dJOD7BgQgfnmqYZB0kLbX46qJ9TSNIGCimhJSONPjR6JSVOJzuFp99jm2PZb7vNsbbS7xv0um
	3sxmLvBcE1jbz9DYrjbxMXcdWJeYp4NgBF7+6sBeEN5df5sEg2m/Y59tg8VaPlngvb5PnUWjRzBH
	vbz89Ab1yMTGhHotWhHQfqhBRnXUG7qQuPVoDA==

Any negative error returned by i2c_master_send() in
sgp40_measure_resistance_raw() was caught by the
branch guarding against short sends, and the error
was subsequently replaced with -EIO.

Check for any negative errors first and propagate
the error without conversion.

Fixes: 1081b9d97152 ("iio: chemical: Add driver support for sgp40")
Reviewed-by: Joshua Crofts <crofts@kernel.org>
Signed-off-by: Jaakko Koivisto <jmatko@utu.fi>
---
Tested by forcing i2c clock to ground, and checking the resulting
ETIMEDOUT and EREMOTEIO were now correctly communicated to userspace
instead of converting to EIO.

 drivers/iio/chemical/sgp40.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/iio/chemical/sgp40.c b/drivers/iio/chemical/sgp40.c
index b2b5e32a9eb2..3a239fb6847f 100644
--- a/drivers/iio/chemical/sgp40.c
+++ b/drivers/iio/chemical/sgp40.c
@@ -187,6 +187,8 @@ static int sgp40_measure_resistance_raw(struct sgp40_data *data, u16 *resistance
 	mutex_unlock(&data->lock);
 
 	ret = i2c_master_send(client, (const char *)&tg, sizeof(tg));
+	if (ret < 0)
+		return ret;
 	if (ret != sizeof(tg)) {
 		dev_warn(data->dev, "i2c_master_send ret: %d sizeof: %zu\n", ret, sizeof(tg));
 		return -EIO;
-- 
2.56.1

