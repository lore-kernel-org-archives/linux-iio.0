Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686889;
	b=IEf7pGHQULdbh2X93I/9WhuMmZuTFFmh4/uNy1mdEb19nAAIserWFtc7xDfeuhnAHuoy
	 W/jP1zlNJgMHw7SwK0T4R4BRFlFApJaT8/ZekA6nFRTRbxO5rrIV3RG+kSOvU+6Fw/xpu
	 ZGcbtCBfRdLlfg82ke7/Qq/Lvbp96EQqjzbCE6YTBz/OAblFjwf/oHUaqXY6CVBSblG0s
	 1QkyHCMK1bQDyrjBR4RNhS9HbVWU7E/InPvNcimy+3OKe+y0Bkuqrq0gmogUxaDfUvgJy
	 sumGVC50jZU4KHeK6QClDowI4ND+/DxOm598Ni4MCMiTRX1V/9LtTqWNVYuN0NjAmUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=xgFPPuWZgcwMiUrIBVgM9tFfDk8tb6rKqti0p2KeSBk=;
	b=rQvULZ8ERS4DBMNaRmtTknQFAhviRtIrzy0nOqa//c6f3BtNaHGbgcRTHgaxkEKnZS0R
	 n1B8PHCLK1OFBHebyhAgaxt6Ulf8E1JSgEV2PmhMY8D+vpAJEKejLBd4OuCwLHwISSUn8
	 lt8M5S8YsMCGd55st/eh6dOdIAJxqFMdyz7IiKaKawh8c9UW5nRPCY6tfCcQp5IaYq5MQ
	 tmODCvItIq+9iBuUqJ2kvDJdZ+91Ahm5e20iJJu/Q4zmWJ1oHwVrcXwc1ge4zOi9ZDx49
	 ksyJw4DiMtj5iskrqXZ5UbFHcvIvO/Jhj+b5UioIWJFHR5o0oh30t33r0JrOQNyLGLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CugUYI5P;
	arc=none smtp.remote-ip=209.85.214.169
Received: from mail-pl1-f169.google.com (mail-pl1-f169.google.com [209.85.214.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3591F606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 03:14:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3591F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CugUYI5P
Received: by mail-pl1-f169.google.com with SMTP id d9443c01a7336-2f775b08c86so42612975ad.0
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:14:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686888; x=1799291688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xgFPPuWZgcwMiUrIBVgM9tFfDk8tb6rKqti0p2KeSBk=;
        b=CugUYI5PXJr54dXy4ZylHI0U2SHyXRCVVtumYUl3fxwtKDD15rkmrmzAFTTlT2H+TR
         yfVhoTVfNcv1cayYrs8fYntd9wXJ18sEshNlxaj32c2WC6bux3lSA4InxbOxxj1TLVcF
         HgZHvPfkN0eo25NYEA3w2Im1/04J1/M0qpIBuL5sLlWth8aJb0V4QBBKfEVOca+9gl2f
         BXBixHBDCnlhmKDhksBE5LU03p2gASgdrTN5bVcf1nI6J1MHbrhdi0MMhKSzmxEQAwNh
         wTMf1Onhcm4L3Wl84Yjpy9Hkarwww+TLn7Lem1GcW+yAg7fpkK96hVw2cHWWx8N3HU5r
         hHUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686888; x=1799291688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=xgFPPuWZgcwMiUrIBVgM9tFfDk8tb6rKqti0p2KeSBk=;
        b=fyZJI5pRtzEUpFpLvOb2jZJZwcPCcM0fzVX9FA7wki++Uf9NZ+tGKa17H4YxLms76P
         D+ilVgmTdlcBOvNmOfotFdtLWRf+eescG1ZJHo3L848K8Xeo6TJCQS5AgtIi1+LpXZbJ
         1quHmKIHF1j/el/FwbNwf2Ftk8pNZN02oIbkAC6P0m/wgTvKHu2gMJfljedxqyoMfPCv
         H3/8XgrmGCqntsPzLEkqFEIQDLlqyxq1bKHlGG6F2IReue+8Lca6FCrA184z87mQpKOI
         C2kL7Igr0XK2AMamQmOmHvdAyPWWcNIDCHJseQV02MufViFiqivmGVw8QS7FWmoIdDec
         TKBQ==
X-Forwarded-Encrypted: i=1; AL+hErG/LsRFzb1D29qLJ/ZeY0AHdwT7U7BRqBfZWp3F55PP+2rtrsM+oUmooYzFnis9spZyOq9o/fUOPfU=@vger.kernel.org
X-Gm-Message-State: AB4q+uF5YTcGOW3zEWm+hZSEPip8kaiJoyRkVzXAl3JMWvtjf5YZBd6L
	mhomuPpw/ZWaz3U0C52NDOAjabcw58pPEBUL97ugh88WadkP6JdVqAwm
X-Gm-Gg: AZFdTZeDXPcM+MsgSS4+8r7LN15TxZeJUFq+iCjwJawYxllLuExIHRb5iFSlLJW1yfQ
	GfeLMpGrlWa5tS4KxGD02dDpM5QoCoIIiRB4LyRQ4t0R95lG4iLrp4kX7EHmIwA+o47JVxUkSPT
	8R25Y2QoCE9sNOH21MfzN9csV8oubvs6dQl1EusP9trpbcMrg0mkGt9y24U62bEhEZS1O4LTrRL
	A6T/m/1+/8xnUxtnTR1KW2ez8tEhUn1q4cZ4lSHB0vUYAgoz+ku2OGb/MdS2p7VkIs3Mtm5f3Hy
	1YOrlx6YbkRbZzy8J0jATJOlnVfvGeVWel2LxXA0/MuDhGe8ndAZfd/5AutXhq2DpZcmKweOdLn
	XGJlZ/vjPO3vMTwn1gJu8kEINkxsDfh62PcVPdZYyLm/Z4QvipkxN4jjKmCnuSNEpqAQ2KI3MOc
	sWnFfmP718NnHxV3e5K+uOQB5W6hxw4tGODWS2Z0U6AvZUcQ0Or47HjEKNBuxugkegsYtymru6S
	gnKxi4YIoM9QSQPFV2u0h6zdKbY3dskA3Ub/MSuUS6p/jUOfApOmhp5wye56HS33bA9SeXREP4F
	Uibi0/Narg4Lz+RmzRnTKXkezVvna038zVdae5sNVZSZEuG+/WAetIzs/OeZdn/M2iS+Eq4sqzQ
	FMI7RayNcDliJAB3FEcqn4g/I4qax9gDdWtYeILA7REed6ShqNqQBEbiGlcHhiblsyiDGhHf2PW
	xpcm0sF8xD//wD2yALZ3Ku
X-Received: by 2002:a17:903:22c1:b0:2f7:71b0:5082 with SMTP id d9443c01a7336-2f772395a79mr237615115ad.28.1798686888392;
        Wed, 30 Dec 2026 19:14:48 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f7165f8cd7sm226386985ad.53.2026.12.30.19.14.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:14:47 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: peda@lysator.liu.se,
	jic23@kernel.org
Cc: andy@kernel.org,
	dlechner@baylibre.com,
	liambeguin@gmail.com,
	linux-iio@vger.kernel.org,
	nuno.sa@analog.com
Subject: [PATCH 2/2] iio: test: rescale: Exercise minimum fixed-point operands
Date: Thu, 31 Dec 2026 12:14:20 +0900
Message-ID: <20261231031421.614-3-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
In-Reply-To: <20261231031421.614-1-carsonwhite060@gmail.com>
References: <20261231031421.614-1-carsonwhite060@gmail.com>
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

Check the returned format and both components when halving S32_MIN
in MICRO and NANO units, including a negative rescaler gain. Cover
unity gain, a minimum numerator or denominator, and a positive
result one past S32_MAX.

Compare the raw components so that formatting and relative error
calculations do not affect the boundary checks.

Signed-off-by: Carson White <carsonwhite060@gmail.com>
---
 drivers/iio/test/iio-test-rescale.c | 39 +++++++++++++++++++++++++++++
 1 file changed, 39 insertions(+)

diff --git a/drivers/iio/test/iio-test-rescale.c b/drivers/iio/test/iio-test-rescale.c
index e37a20ea1..a2f821473 100644
--- a/drivers/iio/test/iio-test-rescale.c
+++ b/drivers/iio/test/iio-test-rescale.c
@@ -687,7 +687,46 @@ static void iio_rescale_test_offset(struct kunit *test)
 	KUNIT_EXPECT_STREQ(test, strim(buff_off), t->expected_off);
 }
 
+static void iio_rescale_test_min_scale(struct kunit *test)
+{
+	static const int formats[] = { IIO_VAL_INT_PLUS_MICRO, IIO_VAL_INT_PLUS_NANO };
+	static const struct {
+		int val, numerator, denominator, expected;
+	} cases[] = {
+		{ S32_MIN, 1, 2, S32_MIN / 2 },
+		{ S32_MIN, -1, 2, -(S32_MIN / 2) },
+		{ S32_MIN, 1, 1, S32_MIN },
+		{ 1, S32_MIN, 2, S32_MIN / 2 },
+		{ S32_MIN, 1, S32_MIN, 1 },
+	};
+	struct rescale rescale = {};
+	int val, val2, ret;
+	size_t format, idx;
+
+	for (format = 0; format < ARRAY_SIZE(formats); format++) {
+		for (idx = 0; idx < ARRAY_SIZE(cases); idx++) {
+			rescale.numerator = cases[idx].numerator;
+			rescale.denominator = cases[idx].denominator;
+			val = cases[idx].val;
+			val2 = 0;
+			ret = rescale_process_scale(&rescale, formats[format], &val, &val2);
+			KUNIT_ASSERT_EQ(test, ret, formats[format]);
+			KUNIT_EXPECT_EQ_MSG(test, val, cases[idx].expected,
+					    "format %d case %zu", formats[format], idx);
+			KUNIT_EXPECT_EQ(test, val2, 0);
+		}
+
+		rescale.numerator = -1;
+		rescale.denominator = 1;
+		val = S32_MIN;
+		val2 = 0;
+		ret = rescale_process_scale(&rescale, formats[format], &val, &val2);
+		KUNIT_EXPECT_EQ(test, ret, -ERANGE);
+	}
+}
+
 static struct kunit_case iio_rescale_test_cases[] = {
+	KUNIT_CASE(iio_rescale_test_min_scale),
 	KUNIT_CASE_PARAM(iio_rescale_test_scale, iio_rescale_scale_gen_params),
 	KUNIT_CASE_PARAM(iio_rescale_test_offset, iio_rescale_offset_gen_params),
 	{ }
