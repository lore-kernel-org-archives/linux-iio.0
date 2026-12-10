Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796942687;
	b=z6ronoM7AoJhfZDwAY5d5EeCrTe0aR8NnMey64p12YZmM16tlB25lI81GYII1uOg/OLH
	 fxyQ9q3PwlH4EuaGmHQsXTnGRuCk9hYQ1TmiWwHv40Z/kFT3NU26m9xi8j3oOwEFRjyvY
	 f2yJeiHOyt6W9bNagRV3BXIZr5ZmmKTTLmOIoDBhbKEaiEyVh5dQMzwISkWGIDZ5dZe99
	 fmVTQlw7nRnnnqS/doILTmr/ycyh590QRee0MZsWE+LVq0505zEKEH0FukcdiDcbFhBi/
	 HNnGNK+nO6rrYEPvIrq5Zh42mCtfA8NyyBKOeymmXOfQ34bVKgMBugjHxT7dxwwdKsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796942687;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=qEVEdo52vyn6lXxK4zwM76ANrTlNvQ0psJuBbLyULJw=;
	b=QM7Gl9uARTjauFfaW1B8MCeAep8jywwIOtJwHe7ukkFQ45pgWP6wgsuhBfp8oKfi1U/c
	 Gg7efkZHLxMYOqJVbypBtm8GPzi1CT2zEoet0R2nfze1Y+ABcQ5i6cs0X6CkW+CWJ+h1m
	 Wwro7ZeVLNymNsApuHJWETBCUj7VLSeP0ESgL1mCOtpKwnM3KHwl3KynSu90bXUpPWDEg
	 AgDg01G03bzeoUkZio1SshseGbdrTjjd5Jc8qiutmgwI9Jheh6uwqweZK5OPZBPZYwbPn
	 WPRx9TNScox9Fda9gAZ8KhRgNUFAV+wNfHMHqxY6oRX7ocFBn6uULO87maIyhHA+1ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GJ84VC9N;
	arc=none smtp.remote-ip=209.85.161.52
Received: from mail-oo1-f52.google.com (mail-oo1-f52.google.com [209.85.161.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAFAD606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 22:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAFAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=GJ84VC9N
Received: by mail-oo1-f52.google.com with SMTP id 006d021491bc7-71bf012f440so278314eaf.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 14:44:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796942685; x=1797547485; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=qEVEdo52vyn6lXxK4zwM76ANrTlNvQ0psJuBbLyULJw=;
        b=GJ84VC9NfMEJqgwUNCswN+gYhcoVXxgcT6pLyjMJauYEb1OJbzL0DWi4MTmomGq+Wt
         CJhGJqFV2jLmvNjC14+ARUwcfCzcAi7t0fqtiM0Lap5FYv9cKEi6ehiBiZ/zBTDfEN6r
         6VjkMKpki2xmd+jIygM9/OLmKglOrWR78yyIxD1CpRE36/ezJEaUMGOngc8FjklOGCZ/
         0GQLp9Z4jpM5AMRm9JRYhpJETDbJo1jHZ2Ul0xowFrq4HJ+/r2j49ZTS4H80KkNUM9Lx
         aj8I3HylutmrgoBbd1c+dqyWp9MTBSPJYlNqgFt7Bra7wyo6c7/DgVgHL9KDxJj36Wtp
         mpoA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796942685; x=1797547485;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=qEVEdo52vyn6lXxK4zwM76ANrTlNvQ0psJuBbLyULJw=;
        b=IzoUOhrtWWp18csS9R5ulxib45WmcJRQe1Ezetp71nyU8+k9Z9hx3dctM8qUMwn9A0
         zpWYm9usBIL8gU4cxIo3fHOHc7FclDaHowagwoqt78E9a+ezsPT87Gk/lAACuRxPiM3l
         gPVGWHW4sJdsxxUGhLLrU2PzVIBk39R2OE8mw2ZqAcr7UCRaKWCmtIRYgbuLyDTUDSlL
         Z3VT1CuzcZM735cvQzR2hYFa5neDQOGdKf+cwkiE6YmZ5WW4VJ9BkaYnQgA1lTNO0B+w
         MybAKgvQNY6oIJeAOyHTfCGmg6VOURUPGbW2XLzVBW1r9y1YmYu9f7ljVdYJWbVqmtXY
         S+Gg==
X-Gm-Message-State: APuU4Z94hRyicLyU5XR/sTFL50ToPWTwdBml8R1U0dLZJDbBCXpUeYte
	jLvKkMS7Ld3a9IFJ446qpvqPJn8X6ds1Hs/cZIuduY4W9P/mRC/sSEDZYrZgPg5/DxA=
X-Gm-Gg: AZFdTZdtIVOZI14SYxfOR8RdB8VlUcYMR3W4qm3hXf+qBTWhVNcGYcd5UAVQIRIEovM
	2fmHh1o2M7NvQ7V576AMS54Xt8Kq3GPdPGFPtcrQ3/y4aBhWMwY9o+WIWJ+sf9on3YsmHNcRu34
	WC/m2r+yL0AE69/8NkRbm+Y5PSd1k8EPCRJM/ar0j4xU5GLtiPoo+QFMozdDdfzeYmtuiqZ5z0M
	6dBsz/StSARq80LmsLXdvmqJ9XpBLjKHtGFfDsYCJV3hBWxdbOyADLVALTcNWGRLOOYJYPK5GG5
	EjEIeAsyzSXGfERssNDN+WcSGOR3ZoGOQ3eHMts55CSKX1pKXCK1/xRN5nV8LrD9i5CCzLCxqkl
	r2hHv3g7Vapv7uyF7ldfKbkY8E4zeJRE1i7ezFkqxzKdT7eOga6xemXhea4bEeWaObvlxMWGgCh
	RmA97hBCZpSyNTdB+DwjsfLs5tChArzh+T8VByL2inrqk5QV8D/CQE3QULlb/wB9Ij2rLEK7SYc
	7Cn4VldE0pMtsk+lU1EcVxhkeAXXtlT5otTitYHu24mGukaepacYEKWubmKghh8venwr5LX/fsC
	KZ2Rd1KRjOLsfFjrjJFGi8jMey/BPz8PXA==
X-Received: by 2002:a05:6820:1990:b0:709:f34e:e46e with SMTP id 006d021491bc7-71c4cd56b2dmr481582eaf.1.1796942685562;
        Thu, 10 Dec 2026 14:44:45 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c4d403c33sm327959eaf.2.2026.12.10.14.44.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 14:44:44 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 16:44:36 -0600
Subject: [PATCH] iio: adc: ti-ads1018: allow reading attributes while
 buffering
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
Message-Id: <20261210-ti-ads1018-attrs-while-buffering-v1-1-a0f870d176f6@baylibre.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXNwQrCMAyA4VcZORtIOpThq4iHdk23iFRpuimMv
 btVj//l+zcwKSoG526DIquaPnILPnQwzj5PghpbgyN3YseEVdFHY+IBfa3F8DXrXTAsKTUpT8g
 hUX+kIQbqoTHPIknfv8Xl+m9bwk3G+nVh3z8p4xcOhAAAAA==
X-Change-ID: 20261210-ti-ads1018-attrs-while-buffering-1bf03508db03
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Chris Hall <c-hall@ti.com>, 
 Patrick Edwards <pedwards@ti.com>, Jonathan Cameron <jic23@kernel.org>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2959; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=TDC+xYERdyWm3UVEhnUOBc/76XRupz8qTOdHaSHnGDw=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGytW2GEBydNc8QmEl0CaEft98pMcQ8EzaeBFN
 vYz4+GdgcSJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxsrVgAKCRDCzCAB/wGP
 wBQjB/9YDrQCKeSgzvCBrbpEmJ04cvbvNuXSOdUyedixqczpf1THlbCtaJioqYuRR0K0Mq2lX6w
 9JjkB6GhUef5hpEhNkJIJkRz3K1uyLcLXEZvbFc9JuBke8Vqc/8j17IlMA8WHgyWPigyTNfOH8u
 9VWUHfaWc+2GSfbuW3CKiUKCvh+NZJSjqDSeSbvvdrMdWzLPJyxHatkbBoQr1AUwjLVC0rLVASl
 0t8an5jmi7mbJuDSaP3MGJoqHsNrr6hfddWx2JoCGJrFJbEAKhWqMgCiVnlt20sObK4YjQAZj6L
 ovlseQe3phclWk2KOgjT+3pE0zRG0xesd2JGih+wtf7/OrfL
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
index 8f2d03eee77b6..3b5d885e8bf32 100644
--- a/drivers/iio/adc/ti-ads1018.c
+++ b/drivers/iio/adc/ti-ads1018.c
@@ -289,26 +289,40 @@ static int ads1018_single_shot(struct ads1018 *ads1018,
 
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
@@ -337,20 +351,6 @@ ads1018_read_raw_direct_mode(struct iio_dev *indio_dev,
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

---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-attrs-while-buffering-1bf03508db03

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

