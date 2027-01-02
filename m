Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798900437;
	b=4G8UJWlQIdSvbkmyF5Lx/SmO5Her5O/WKJ9OPJpv/W4lhRVHv8GLq9BnjOz8Ga0jEQX/
	 kDVvoRyp/UZhIJ0j/o8e8mewQ1JBd+i8W6GXyQwXJ0BeWgeOnuG2sVrwpX8asmyRcwqwV
	 bzxptyE1dovpD1LEBjHl+gTd4dwvzPXC0uQiBNN2jsL/aBdEe1oOEGYrLSkEVhz7eUWAa
	 TI2CwAd/7ruXwRlsaN4cHqEzqKabr/IYqNYGhKY46CLkfnkJfGj4+G36HzcdQXldqyIwn
	 810/UHhIozaREhCu9zimnOEGTGDEO8gL6t/3PIdV7H1LyvSShpZ3gWWbP/zqSv37XXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798900437;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=8qgfzssj7QOkoepsBQZ+G1IXvbRTGuKEHGaP1MAu6g0=;
	b=MGd441VwASIC9nEc7qcE9fXEbNWqKzyYvMb+69nBtaKjfl7G76wUDUvifTvQO4UbkHzC
	 hx36YdtJrcrpaRNdAfjyVLBhNyaTqx08TGVJrE1/IK5iGTQKjmULiYaQ9CawIgjfmFLY+
	 TAX7q3KeLDrWfXQHee9wK+1FK3LAzXY7cPeUcUI9SLBXQPbEib+C3Qyihq1K5xmplILPT
	 aUM2pLIAd3fjRS7+HGblZNMho3rZA5Peshk+HTdGmW5HNo2L8izFrb2IiiopD9WwcR98K
	 owtvEPUcYonY23EL6w/tq+CvQTia6TIr2TGbk1niv+l6fgscu9tpEim1bxQ+8jdN4Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=KmT8dEdo;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ohdEAqnr;
	arc=none smtp.remote-ip=202.12.124.138
Received: from flow-b3-smtp.messagingengine.com (flow-b3-smtp.messagingengine.com [202.12.124.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D670606A31F
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 14:33:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D670606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=KmT8dEdo;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ohdEAqnr
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailflow.stl.internal (Postfix) with ESMTP id 6A14113008B8
	for <linux-iio@vger.kernel.org>; Sat,  2 Jan 2027 09:33:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Sat, 02 Jan 2027 09:33:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:content-type
	:date:date:from:from:in-reply-to:in-reply-to:message-id
	:mime-version:references:reply-to:subject:subject:to:to; s=fm2;
	 t=1798900435; x=1798904035; bh=8qgfzssj7QOkoepsBQZ+G1IXvbRTGuKE
	HGaP1MAu6g0=; b=KmT8dEdoUvnp8oCohPRZJktnP5RqOI1/nMdOFtthJg84xF1p
	PQ5kE1Qa397n/4BjvtMwk1ONeuim36T34QpaVzbEoKmWtWGMJUGzMLg3PdRp2gzV
	YG0RvKTt5fBGtw/sAcCOchKZ7hYNcYxzI3dkufDpX9pw4d0Yqtcq4TwAb+QC2UQ6
	aVMrPC9LeHxIOwZnrR2uu6qKpxaMQqHcEiQ/eFG4a3/VuIi/rPPz1cY031kg+bsK
	KLaIwh8+yZLmRwesPsIJiE0BLZ4Ao47lLUXgBvBvaDjLlY4dgEtcV3zjJaAoF6TM
	f0WFCL2PyqGXecruVuVmw4GDOzFwJHSRQcgGjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798900435; x=
	1798904035; bh=8qgfzssj7QOkoepsBQZ+G1IXvbRTGuKEHGaP1MAu6g0=; b=o
	hdEAqnrk1vFkCYBM8I2cXMvi1sOu8derWEiBzpgdqDkfBPL3O9jqRupDYIrjCc59
	seY0cVWy8tO37R0rF2m8wmL/+zA/GrnteL3Vg9O6nhaFtccl4JUH7Ktf7zf8KoTq
	CFbLrSMDgTl9WGXVfMjOHbfgCix6rnWHMXCbQPK7/w2QeYySd2w7mjJQO2oqK2S9
	NO/K91dIq4G7qzuXkSqcYU/foyHII9Z+NhmverBOqhWZeDONrApbkYBdFl8iDhU+
	LXnZyWvvkbRan7eKbF9857SzK4zwP4vg18/niYgKFJRa79QY2wgb2IifEF7zRVm+
	5ilwDcKRyoJ5ISlphRPEg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798900435; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:jtclHqbbNI0uYJ1lJdxvQMU2i07hBLmgq6IfvRmqAPl944y
	FtcG/TwF82C3rirEwT+UOWXPunGJv26M2IkMT/ZX9MEbTpeYMKbfjvwYnjVAj3qH
	okVJB5t7Lguyjhq+yP0T7o/0Hv0DCoa0nLgxMWR+Gm27j5KbAqlECIqv4yGaAd62
	QGalhm+TaVE+25rxjhF0CBr279ZcdxqQ2AXXbCgN0bZtEUjSLHIYZAdp2PPwh1jP
	utg9OxInZY5baU/GuZIAntrOdJESYhmC5gAfWMFdYoMaorm+Mm325Xpn4SmoXX8f
	raZipzgFxSmQAmMJWzmW3Is09RanzwTjnT2yM9A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:Rv5NUx17i1owiUZDX831o5MVioLxW/GPvitVlkAfuYI=:gEU9DvcBsumswxzgEi5jzT9UVomEHvZVyadZDmGLBBQ=;
X-ME-Sender: <xms:0go5a-cTSuijqQm9y0Ps7G9-CNQ-fSvtgX1H2gUmXZ8LVnzTZR5N0g>
    <xme:0go5ayMhSZUDPrNlhFJFW3w01kZY2v-0JviLxw-kR_8lu5KUnZ1PGPIjBSHL_btFM
    sBCbBFzWrh510hgOx4HaA47NHzlV3G3GmV24ZifUCo7V-zdyUJRX54>
X-ME-Received: <xmr:0go5a2Ica1IH8nsgCn4_hlpovhK_Zy-auTtOSfrSZfpd8Gz2tDcJXYg-vVWOcVGP5plvQ-PRTN6mfJC_neAnQWjXH3UUPQY7KBy28F4>
X-ME-Proxy-Cause: dmFkZTGuFxmabBxqkjopNlAcAFdyn56vC6KskE91n+0i8izYbEcnVC+usa4T5KEMkhtYKM
    yVEa3AF7YvGA1S3/q8qfQByQrdVZVpYfScPY8ssPW0pTuwB7i9+Oiu89rOrsbCwsK2WztS
    0olcVZPFHAEsvvHt8HyUtvxMKoX2qrZArNJ4WqRGb6yFOPExDGNhTLP3OR4SKiyWtygCRH
    svQVsrsH84k3C8eUvAPmIkDIOnI2wDTC5VE58nLxzE269CgmvsyDNCcsHBSexO15VBXQSi
    rFLYTDQsgoB2zmH6+0j3I3A1pL7Lmkyz8SLhdkESqlRCjgxlIhadjxErxEmubbjss5irNq
    jeX2qsyDiyEgpMD/dyc7VGptXix9Zp+hZ9C1oC75AN0ZLabrHHfcP6T9nxfO+kDSiQ4qCo
    PmjqVXXfl0no9rFbLFh4wwaaur62dG0N0d5JhV3ogUvl4nbggvP4S6rRgCkyTmW9sqtJsz
    SPZ1BVVWVKjWcSUrTRq0Lo/iRE3cg3JobU9rzlWsKdfL/BcHmkOpzIbBR7/aCrc3dLXmFq
    5mTwwxA2b/QDYwYZME/3fbsTAOWwJfz/bYlP0JsGRFel1SNeb9qtnqpcDTt9cJghOaBywg
    ODOmT1p3N7ulunNVs/xYB2/8asxSEZ9A757bAjOLgfD+Lqn1EwzTD6lgCkag
X-ME-Proxy: <xmx:0go5a6IfK1pzd16Pu1ylwSmPpNGAUxsIffRmJ3W3YPaZFevxq6H24Q>
    <xmx:0go5a45U40pd3_NWtgF3cYH96mFgweiJ9zrXRt96iVgUASPa_n7swg>
    <xmx:0go5a8d0XmoUOXo3qHfcM4D7asvu2gf1XijRFegpiqrBU8rlA1AqgA>
    <xmx:0go5a7FXtOdysGehw39UJhcjYXW3aZWe7S9CVERfcBfj2S5UCxZhXw>
    <xmx:0wo5axF7ajMbkSJHgy50W04A2dWwRGuoEO7OFvqS1qaxQABzMxysgbvX>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 2 Jan 2027 09:33:51 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Carson White <carsonwhite060@gmail.com>,
	Jonathan Cameron <jic23@kernel.org>
Cc: peda@lysator.liu.se,
	andy@kernel.org,
	dlechner@baylibre.com,
	liambeguin@gmail.com,
	linux-iio@vger.kernel.org,
	nuno.sa@analog.com
Subject: Re: [PATCH 2/2] iio: test: rescale: Exercise minimum fixed-point operands
Date: Sat,  2 Jan 2027 22:33:42 +0800
Message-ID: <20270102143342.1452174-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261231031421.614-3-carsonwhite060@gmail.com>
References: <20261231031421.614-1-carsonwhite060@gmail.com> <20261231031421.614-3-carsonwhite060@gmail.com>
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

Hi Carson,

Patch 2/2 passes 59/59 KUnit tests as-is on both x86_64 UML
(iio/testing a999f037d999) and arm64 (Orange Pi 5 Plus, RK3588).

While checking test coverage of patch 1/2 (using UniversalMutator),
three edge cases stood out that patch 2/2 does not cover yet:

- { -S32_MAX, 1, -1, S32_MAX }: exercises the exact S32_MAX upper
  bound and a negative denominator (patch 2/2 only checks S32_MAX + 1).
- S32_MIN * 2/1 -> -ERANGE: exercises the negative overflow check
  (scaled < S32_MIN).
- val = 0, val2 = S32_MIN, gain 1/2: exercises widening *val2 before
  abs().

If you spin a v2 to drop Fixes:, here is a suggested delta on top of
patch 2/2 (checkpatch --strict clean, W=1 -Werror clean, 59/59 UML
KUnit):

--- a/drivers/iio/test/iio-test-rescale.c
+++ b/drivers/iio/test/iio-test-rescale.c
@@ -698,12 +698,16 @@ static void iio_rescale_test_min_scale(struct kunit *test)
 		{ S32_MIN, 1, 1, S32_MIN },
 		{ 1, S32_MIN, 2, S32_MIN / 2 },
 		{ S32_MIN, 1, S32_MIN, 1 },
+		{ -S32_MAX, 1, -1, S32_MAX },
 	};
+	static const int erange_nums[] = { -1, 2 };
 	struct rescale rescale = {};
 	int val, val2, ret;
 	size_t format, idx;
 
 	for (format = 0; format < ARRAY_SIZE(formats); format++) {
+		bool is_micro = formats[format] == IIO_VAL_INT_PLUS_MICRO;
+
 		for (idx = 0; idx < ARRAY_SIZE(cases); idx++) {
 			rescale.numerator = cases[idx].numerator;
 			rescale.denominator = cases[idx].denominator;
@@ -716,11 +720,22 @@ static void iio_rescale_test_min_scale(struct kunit *test)
 			KUNIT_EXPECT_EQ(test, val2, 0);
 		}
 
-		rescale.numerator = -1;
-		rescale.denominator = 1;
-		val = S32_MIN;
-		val2 = 0;
+		for (idx = 0; idx < ARRAY_SIZE(erange_nums); idx++) {
+			rescale.numerator = erange_nums[idx];
+			rescale.denominator = 1;
+			val = S32_MIN;
+			val2 = 0;
+			ret = rescale_process_scale(&rescale, formats[format], &val, &val2);
+			KUNIT_EXPECT_EQ(test, ret, -ERANGE);
+		}
+
+		rescale.numerator = 1;
+		rescale.denominator = 2;
+		val = 0;
+		val2 = S32_MIN;
 		ret = rescale_process_scale(&rescale, formats[format], &val, &val2);
-		KUNIT_EXPECT_EQ(test, ret, -ERANGE);
+		KUNIT_ASSERT_EQ(test, ret, formats[format]);
+		KUNIT_EXPECT_EQ(test, val, is_micro ? -1073 : -1);
+		KUNIT_EXPECT_EQ(test, val2, is_micro ? 741824 : 73741824);
 	}
 }

[AI tools assisted with the mutation checks and suggested test delta.]
