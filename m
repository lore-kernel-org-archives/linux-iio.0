Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797268725;
	b=RSpQCsjkLkkLUTwt7gebApyaLTHcjeGgsoI2tCMvWxji6LB7P2ercu2jO/VeluJ3Nxe2
	 2JExUneK3RLAnv7hbCTQ5PxGdmdEaHE9Ka7KyQBgOVayGVsaxrBKmI4sddnxCgIZvpt45
	 fLptKyEA61AhnBtqfnpK29AlOPEyKtAwlC2iijwhHYxERBi/edDqZbTc51kIMC7RBFuyW
	 jh2R+VS3ZH3R4yuMxsB262j4g+GuXzdGd6nYne+2XIOuATdUwaV2Kk+6PgTTpzcAzYnXS
	 uBhDDK/LNYw8W4FlxE3tpV5e31g2LcrU+Ce7pfP0GuMmvJDrJlhjAfRRaA9HnEZkbEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797268725;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=G6e89tub1iUz1k8kOQd4ZymYgdu04hTwnPHQ9yfSFzI=;
	b=bXROZl1GP83xHTqPF7fMcLrsrC2ikY8MM01HH2O2quS9Vaa4hcZ/ANNzyhvD8SMECVn3
	 7EPtP9l9/qwFoIf/F1u6yH0VXfWYAwXN44VYldKglJPok2ennW0ZWdP5ssmk+kks6DViZ
	 xoAF/XGC/tzIDHlQoahUxDyzO0w3LU8kV9LnWEyOqdqTYpkcOXoVjYviZu0pHBye/V41+
	 9CfGQL5cq96PlmHPheEvlVYi/XLwBHWfi32WOrCtcBdiKXhsURwtCXohL1Yx/Iea9vo2V
	 E+lyUicrO6TJmWM49tLe41uPUb2tGeuc+ghkbXZZR04jx8tRQY0IwtXVM7jqoW5ofuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DkwtqbcK;
	arc=none smtp.remote-ip=209.85.210.51
Received: from mail-ot1-f51.google.com (mail-ot1-f51.google.com [209.85.210.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75CEC606A31D
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 17:18:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75CEC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=DkwtqbcK
Received: by mail-ot1-f51.google.com with SMTP id 46e09a7af769-862df509ccbso2060445a34.2
        for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 09:18:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1797268724; x=1797873524; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=G6e89tub1iUz1k8kOQd4ZymYgdu04hTwnPHQ9yfSFzI=;
        b=DkwtqbcKvQivO/VryAGCi47ML7tbzI7z3mvlR+b4ZNY+Mkuc155IRI9yUuYKU2Ogkg
         yoqzpCbAYI7fKiPtta9944B6Cun5aRT0hF2sh+LiT1utofALhFHnHb11jBdeL+iSJw/h
         vskV0eQJk8BMgPCZ9zwt7xi4KWL7wXb+kyJg3w1lgHzj+uszc8lpTHNaJTiPLLsnHv9x
         rfHnQeFFaT7St2uBzt8CEce7mPZqBQlFST/CuRt4ZRJ3MhxWh/LrjZw6c8V7IvPp5QNb
         VBIiiHFIAHHEGZoeF1HRokmcbKvdp8GiL0B6BKkkaBVc2Q4gXiKO26lJorADqMyhLuZA
         wx/w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797268724; x=1797873524;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=G6e89tub1iUz1k8kOQd4ZymYgdu04hTwnPHQ9yfSFzI=;
        b=pNgFd5gmchJkQdhibs78rVsMoNALARLmfKW5GeDrIsFQp27oOcqS62LLwcyySjN4G3
         Fi8isTDe9NtB0eBU1GOrIvdqo2jc6WtxZhQ9FqYDQ4iu8OPL2TCYNybpbFL+acc0+6zu
         fJHA5uP1qq7iLexSOBAKtpygxWwOrUXVDtjISppAX78dc/A6IouCEDjlsv59NzNB9Usk
         Cc5i/WCjxks5AN0utD/DhLuJ1sZmcDwT5WfIQFmx2eUFmSN19ZhK8ot8hH4f43/Pvu4n
         IEc8cv3AQ+WXUobAmTjXm5vjPT+qGRzM3SQ8gY5HEWsIN6+tHykiwWogjvpSwjvgpJM2
         sdBw==
X-Gm-Message-State: APuU4Z9giJVmAoLlW3+MvLCryRya52eBZbC/dgx7Ab5jBnkjRPMIS8Js
	yMLC7mkwQuJYCgmmDD8z2wAwcQszRErpdBKjdsPlKn0NvfE6ba4d6Ff1xWrxBVtnJqI=
X-Gm-Gg: AZFdTZcI4shf9C/j75zW2KUtTsDWMsFkDyzn0M6owdkJlu5qthzwq9ZHovyCuCwoAtZ
	oM8CvZ+Eno02SPd58dHHCkkapxU8pltounoKiZ+9MrYQcKFp5Z9aL6421vazZd+ion7YkCRadJz
	cKRyJk59JZmAzo0US5PnanILL9SyJsR/vtY/9nprmJHruM7hy1b+gJfGuxunS/b3Xm+RgnhMPoT
	TkXkQRtE9W1u6aFuoIL1eOneSdqKHCTBKrRpIb4uel652MIM+lJYQ1dzmoUyMOabEeZqU6YfJVs
	GGMK/AYDKBukGpWsLUdsJYutPjHSCTOnPy6EuH9nzPWeVAy34E+ZeebUaW+VkwEzTZr1gSaiXHt
	l5iGEje2NvCScPpMT/d47LHNcNxV8/qwcXs/kdjR8OW6lMnar/hlmS/GSyyFEiBkGqo1NoLQJy3
	5qASDCSCKzX4Qm3jRA8SY+CGxvIzZcPJ8AgumWaFMPTsBvbSfAKVg0kb3vMy6QLp2fpv3HKN8Du
	ayE7V/2voMBwIQqw9cOVwf6sp+K3XCmrfIj44GUv0LFWfpaCjsf2ken4ESpTZ7ErCPtinFWbAQW
	HWt7VjWoYceeaR2OHWH2casPY6s0AVr9123gqMmjH6nUByUpRTkn/+Q=
X-Received: by 2002:a05:6830:2e04:b0:864:52bf:5810 with SMTP id 46e09a7af769-8646f756bcfmr8424337a34.21.1797268724361;
        Mon, 14 Dec 2026 09:18:44 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:300e:26ab:7b88:ccd9])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646fd67b79sm6348642a34.17.2026.12.14.09.18.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 09:18:43 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Mon, 14 Dec 2026 11:18:18 -0600
Subject: [PATCH v2 2/2] iio: adc: ti-ads1018: allow reading attributes
 while buffering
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-ti-ads1018-attrs-while-buffering-v2-2-6be7052d51d9@baylibre.com>
References: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
In-Reply-To: <20261214-ti-ads1018-attrs-while-buffering-v2-0-6be7052d51d9@baylibre.com>
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2699; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=x9wTpAnfRLEO0lLYvpQMzLtBcBQ7QpmrrRzTl9jaeUU=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrICTsqGOXClC3QnLuB1UgmOkcdYcQBHrH0yuts
 Ys0duy1lw2JATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCayAk7AAKCRDCzCAB/wGP
 wI0uB/401XHIgpE/8pJx8q1kJH2qdmZ/4NZFNhvtqOw9eupQmeVc9oq8JGSksGhirvqhGQdtcsT
 xU0qwEdgpkCeRy/X0R5ss9wB2VdRjbnwSNMGyKfLYt3ysauFicuVYXnfzbwLfFGulDe+a6kBYFU
 BHkv4lJfaDIGsjJpHx9vtKpVtQZFwdyAl5uj8otwPQ9lwAY/8NpR2kVGGRR1p0PiXkm9OGnXv6F
 k8a2HDOWx1jmD0Tos2LHp40xVBCBPu1/PVB4Rb51pGTcubAePlPbTH63QCqK6nR16Im0R79DN7Z
 BMvu5B60S8ASghY7J43eYw96wRzRC3QvMvQ7I66bd07fk6ab
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Only claim direct mode for reading in_*_raw.

Previously, ads1018_read_raw() claimed direct mode for every attribute,
so reading scale or sampling_frequency returned -EBUSY while the buffer
was enabled. These attributes only read cached values and do not touch
the hardware.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 drivers/iio/adc/ti-ads1018.c | 48 ++++++++++++++++++++++----------------------
 1 file changed, 24 insertions(+), 24 deletions(-)

diff --git a/drivers/iio/adc/ti-ads1018.c b/drivers/iio/adc/ti-ads1018.c
index 9b6ece25270bd..2bdf71b32dcfe 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -296,26 +296,40 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 
 static int
 ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
-			     struct iio_chan_spec const *chan, int *val, int *val2,
-			     long mask)
+			     struct iio_chan_spec const *chan, int *val)
+{
+	struct ads1018 *ads1018 = iio_priv(indio_dev);
+	u16 cnv;
+	int ret;
+
+	ret = ads1018_single_shot(ads1018, chan, &cnv);
+	if (ret)
+		return ret;
+
+	cnv >>= chan->scan_type.shift;
+	*val = sign_extend32(cnv, chan->scan_type.realbits - 1);
+
+	return IIO_VAL_INT;
+}
+
+static int
+ads1018_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
+		 int *val, int *val2, long mask)
 {
 	struct ads1018 *ads1018 = iio_priv(indio_dev);
 	const struct ads1018_chip_info *chip_info = ads1018->chip_info;
 	u8 addr = chan->scan_index;
 	u8 pga_mode, drate_mode;
-	u16 cnv;
 	int ret;
 
 	switch (mask) {
 	case IIO_CHAN_INFO_RAW:
-		ret = ads1018_single_shot(ads1018, chan, &cnv);
-		if (ret)
-			return ret;
-
-		cnv >>= chan->scan_type.shift;
-		*val = sign_extend32(cnv, chan->scan_type.realbits - 1);
+		if (!iio_device_claim_direct(indio_dev))
+			return -EBUSY;
+		ret = ads1018_read_raw_direct_mode(indio_dev, chan, val);
+		iio_device_release_direct(indio_dev);
 
-		return IIO_VAL_INT;
+		return ret;
 
 	case IIO_CHAN_INFO_SCALE:
 		switch (chan->type) {
@@ -348,20 +362,6 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
 	}
 }
 
-static int
-ads1018_read_raw(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
-		 int *val, int *val2, long mask)
-{
-	int ret;
-
-	if (!iio_device_claim_direct(indio_dev))
-		return -EBUSY;
-	ret = ads1018_read_raw_direct_mode(indio_dev, chan, val, val2, mask);
-	iio_device_release_direct(indio_dev);
-
-	return ret;
-}
-
 static int
 ads1018_read_avail(struct iio_dev *indio_dev, struct iio_chan_spec const *chan,
 		   const int **vals, int *type, int *length, long mask)

-- 
2.53.0

