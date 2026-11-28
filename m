Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891233;
	b=X8/a66rU1kLcIjX400uCgwgXFzgcaJUmJtrgTB9o7QYRAC3SItH2YFgjkNFMpGvuKYfX
	 3sM7edOExVp/CQOHPdzFjFoMeDXo2IypYp9YFwSiCfMc8Y9b8PAsuvKCqpQ0jIIOXw/oF
	 Ulx5BOydpziKRtAsm+m9TnophgRvvtPDaSoWV3QS/jJHBWgR3r+oW5vS+WAayWaW4CWVG
	 Glb8W451LSW+OXzOULqpp7wdw2FS9aUs8ieLT7Gsx7meRvwuslod/PNRhQ3Wwhe9HZrM5
	 BGRZkBkJ1jwnIAkHGihNINBDid6sSrSbuCDG6DxVsQRtigppVXGU1xrRdJ9t4qKRcqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891233;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wIZ9QtJMMkoWlzeL5TY96Rl0tdkVxFLaAd6rZ1l5BnE=;
	b=UvclBBFHtDdTx+Qd27bqvkfciu55yQ3YujV00TGKlveFhY4qyMRKtSu68x0lHLKQOrP7
	 Pe+pGCoQnrToI1zGMxQcHFQ/5/41JQJA1NN5lylL4H0fIw0n6jSfQeGzyCVo4IX+LioMG
	 hVtCIx0SrAoG+3+vHSBd2Oiap8AB3WpuEesgUWx7sPrDviT4MKkq0pdNEOCczfos/gAeo
	 clUH+UWjiG2nPAyu+L4/P3RtZ36i3mAVO1y6jDz+O3WdFh7++bdAd61MHOHEfcBu9FfPw
	 xkUmrkeQB7j5+EfvJiPzkNfGUvBAq2wtlHkXcNdwugN19nh6VkOoMNdYWiUexn4h+tA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsUrnMPi;
	arc=none smtp.remote-ip=209.85.167.47
Received: from mail-lf1-f47.google.com (mail-lf1-f47.google.com [209.85.167.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADF38606A324
	for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 18:40:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADF38606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsUrnMPi
Received: by mail-lf1-f47.google.com with SMTP id 2adb3069b0e04-5c14470729eso8197820e87.2
        for <linux-iio@vger.kernel.org>; Sat, 28 Nov 2026 10:40:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795891231; x=1796496031; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wIZ9QtJMMkoWlzeL5TY96Rl0tdkVxFLaAd6rZ1l5BnE=;
        b=XsUrnMPiBSktg9DN1pozsHDbryqZKuPrSZOBZIfsyKw9tKrciymO52Kx8ZxAStwWQa
         wx3Ux42P/+sopvYwlKzSWcGG/QA1IuPG43Es+CkMNUOLQNq1MVZo/Fs7i6K7B3Po5ctN
         wDA1LLiHg3wSncyNK/ZPi17Y69n0TXe+/4Y9UOcd2S9WqxSBeKYHfWk4ZjhipQIrQLpD
         VG0wt/0zGOfKqh6iPkOrD+q0681yeWXmJbmbqrM1D1k5k10YUmBltH+ymPI3T26Mamda
         NqplNK+L7zLdGQNpibRecVWuAFTY2S8fl0wgvsXCZKCqlKpppMC0iAV4vTmRRjOAtlhr
         CPRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795891231; x=1796496031;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wIZ9QtJMMkoWlzeL5TY96Rl0tdkVxFLaAd6rZ1l5BnE=;
        b=R+Gd9b27TQbH9O8BsnDmc03PY8eogM3AIrkfiMcJKYbUVveTfhmPxwLMosb+5ardYx
         E6W+MjFj9xFDZRCMG46klD3jkxTMBdpdqEggIeFoh50duHXmljAqE6i4bhc8VToZPbV7
         6Sq3hkUI+HJrNQbkXt5Rbl9rEFB7K8D4C9XwGpH5QRDHN5fqzPLrmnPs8YHs8xaL7UZ+
         l8A3NaL49rCYkFuhFTVfcgMSVl4XUdDav5PqwQLqmasFHQvH1thJkQKkPW6ZSF7IfXpT
         PGqT8OXIT1fTmqlYB4EgiRACOoG0u9bhth9eTuD/Zv4tTQJdx5Peuk4Hfy1eEsIIXIPq
         3QCQ==
X-Forwarded-Encrypted: i=1; AL+hErG16854DeLABZ9KONwEx2JhQPqjd3kkyWBmGA9JyY3eW93smOB+CsNbOKuS9/M9cajSlfyKVBi+QgA=@vger.kernel.org
X-Gm-Message-State: APuU4Z9gG+Gxuj2cERLvoPvBjxcZUgdvOX/N6SOZqishfeRqouwpBxP5
	kh3NmuBfSRtnkz+L0hqesyzYo+8h7bcYh3Q0LVIdCtqEzZ1/3xBRvcoD
X-Gm-Gg: AZFdTZd3xBzm83bFnnsI7wUv8OcFiZAR4pm1yQ4sZrQ7kkZ2JlTKHb5dqgj7ZXVt5wM
	FRvV5khEmkVVfY5t3wjzYLYdYqA8Wy5YH6GEI3T4eHaWL2jEvKjYHetIVeU7pH4//dZwqyEJYvS
	x+6KHOFIl/14lpyQxNIeFuHY/xkek84uzV5Z1JPmJReAQpemXfXJGJuksLmRMpuwqG9UZovWgZX
	jjQ2RireNv3t3ebGSvGLu38nJt17aR404aBMTKegiZ9QpnWDkA+c1/7jZ8j+TSsqCxDyjMx8p+o
	w3oil7X1gArBMj4Iss64wgydFbLI5LliTkfVgNmPi7feI3ICEm/46vZexsF5iKBBUMacwMy8MaW
	C4AmRfgJhyTn6TokMLl0TwlgqNPR2W0MaNctfYxCKavrNBha2PPlJj0RRvwRIXsYYEoB6zgMO4T
	VIHAGAHH6RXkk5pfGnupdKDCFuqac4OhP5cyRB3s82QfACiiLTtxV2IIvdGZFGW94RWYKphrRdP
	PyDKpE5mp5FQ1hwPXbIZZlTDJ+/f4gQ7jnEKTl/D09p1nMu/fh6DT2e9Ct71hLv0oxnMPWwGn/D
	U7D8utTSkpN+nDohvXWTGdutK2ne8MAOJv9W6UzK6+g4+xA4O4BEKkne2ftMdxVQnB4PTW3i4ud
	7oWpFZFBdGH6Ftc7pMA5CnUFNqEfOe5URSv7JRQ==
X-Received: by 2002:a05:6512:110d:b0:5bb:7923:207e with SMTP id 2adb3069b0e04-5c1bc872e4bmr9385173e87.52.1795891230841;
        Sat, 28 Nov 2026 10:40:30 -0800 (PST)
Received: from yantra.. (nekmmqv0jakeqhog8zq-1.v6.elisa-laajakaista.fi. [2001:99a:d7d:c300:c335:912f:e4f2:ad86])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff8bc8sm7007006e87.20.2026.11.28.10.40.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 28 Nov 2026 10:40:30 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>
Cc: linux@analog.com,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>
Subject: [PATCH v2 3/6] iio: accel: adxl372: use iio_debugfs_reg_access_regmap()
Date: Sat, 28 Nov 2026 20:40:22 +0200
Message-ID: <20261128184025.87548-4-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261128184025.87548-1-zoone.rupert@gmail.com>
References: <20261128184025.87548-1-zoone.rupert@gmail.com>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/adxl372.c | 15 +--------------
 1 file changed, 1 insertion(+), 14 deletions(-)

diff --git a/drivers/iio/accel/adxl372.c b/drivers/iio/accel/adxl372.c
index a880ff4bfce1..994c5cd58bed 100644
--- a/drivers/iio/accel/adxl372.c
+++ b/drivers/iio/accel/adxl372.c
@@ -806,19 +806,6 @@ static int adxl372_setup(struct adxl372_state *st)
 	return adxl372_set_op_mode(st, ADXL372_FULL_BW_MEASUREMENT);
 }
 
-static int adxl372_reg_access(struct iio_dev *indio_dev,
-			      unsigned int reg,
-			      unsigned int writeval,
-			      unsigned int *readval)
-{
-	struct adxl372_state *st = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(st->regmap, reg, readval);
-	else
-		return regmap_write(st->regmap, reg, writeval);
-}
-
 static int adxl372_read_raw(struct iio_dev *indio_dev,
 			    struct iio_chan_spec const *chan,
 			    int *val, int *val2, long info)
@@ -1221,7 +1208,7 @@ static const struct iio_info adxl372_info = {
 	.write_event_config = adxl372_write_event_config,
 	.read_event_value = adxl372_read_event_value,
 	.write_event_value = adxl372_write_event_value,
-	.debugfs_reg_access = &adxl372_reg_access,
+	.debugfs_reg_access = iio_debugfs_reg_access_regmap,
 	.hwfifo_set_watermark = adxl372_set_watermark,
 };
 
-- 
2.43.0

