Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797230645;
	b=3wmw9RVZtY1oPa4YHfYaATHi5RrPBHgpQCDZ5GynanPAwZF+fwdY6EEt+UiCSwU+ny3h
	 xz4z2TnbytF6I600j6ggxlrqWRDBTEjHMzC50s4ADYJIBCVeTGtN+S74BgKHTIvH4DUAC
	 xW2FGY+Lj9bgR5mZi93jyLF0TeWz3PQmdarI67lCLVcPmY71rS1Mk4T3Yjo5dv4RfcctG
	 fOxR8XGXPXButE5yYi0UrBppedY2GqQTiaA9Cmg2OfYuR+UdRJ86ZkGlTM7+yOxNcep0Y
	 hsXFSkDDs58OXbKdtIIBRoFWD6mkjQEEmIvZ8zFATSOhhWFkvW2L4JywPdrMdpBFLIA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797230645;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nPSpdjQkjIPNk6ClTJl0O8vRTKGtr8rJRsUxdTg+U1o=;
	b=td43UakQzs8ykOZIlEe4QNUKeVG/Tkym/tGiT5uyEYKVy6Hjmfok/T5RHk/v8jZsy2de
	 vp9x4IjnstOg3tATXwPv0RZ5Uz8VIxgxfEwC7cM1tseJU1RC1zDPLlEXSHjigKdrcfwEz
	 pRp31M9ZvqfVw5qb7Q88hv35ue6AK/PfcMy2f+uYNUCEuAdcfdy2iqwQISUimbljNl5wg
	 SXOlq2x1Ch9IXutyalgHVBxZYU4FtsF8SYXAL6Eg8cW7PQrvKH+E7MsJRRZfXkLUWYJJX
	 cBRobdztiJC3ZzRZxP+7+PEUVXlxSHZRWx9XzE6MHsbltpZUIBKQEpqS4egjioVPlew==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkIH3zbj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA72A606A339
	for <linux-iio@vger.kernel.org>; Mon, 14 Dec 2026 06:44:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KkIH3zbj
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797230645;
	b=xhgtLqso2SatfMbYrNyexF8mFPFQOFBiQhUl5GmfWAR8lSX4q6cArBr5ygBuAiX7w7UH
	 W/VA7t+gpb4bY36vfFr9IH8Q+D9Nofl+3BoFSHhVe+NSiXFLfyi5uagQ+eMBg+ZTgnHLr
	 1IvP25POGWhLEw6op3lPttotU07DK4wbYmoo0UOBYfiAFYWV3bbhpUH3x0CNfE40JOHlF
	 eS+cqj5jvhZRe52sthHlfOUGAbzsoLSju0uKAcoc2nD54n16JhaBkf1geI1nkEixzZv8n
	 Xvk4s1/kx5aZvHCwpRRfE5534Y627zMOHA0kHKifspcEwre35GnHiajQUGtNPxVvvnw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797230645;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nPSpdjQkjIPNk6ClTJl0O8vRTKGtr8rJRsUxdTg+U1o=;
	b=2v+mjry54KAtrYbf3T2Vlrx7u9DMpBXGZ6d+FFQqJuVCZ/lFOTPpPkuWPk3FHJJaLIon
	 eAwJC0TmG5dv2CoGotyfxPN8J+bQ+iEjjPzYwItuTx3ibkCOT2xBdV0hK2UIB0CwaV1HB
	 ZXalKVRCwmPcqY1cpwkBkn01N3BP8PYEHrIOvdQvfTlEvYEenQ2edi7a+C1U3tY23ecpI
	 FIiSXJYLyN6GB/w0B6ADdeWhtW6AQahDKjqFh5gLsSdNd+D62Sw7FEhiyj41Ul+ofAC+7
	 rfRvGVErfVzHBAnKHLL2VrJNJNuT1doYWDwTz2+5gU+bvY+HMoFfLnwLd8P1c5639lA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 4E4361F01567;
	Mon, 14 Dec 2026 06:44:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797230645;
	bh=nPSpdjQkjIPNk6ClTJl0O8vRTKGtr8rJRsUxdTg+U1o=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KkIH3zbj3UTNutDaCdhIdTBS+DaxdnNBvvcjYXvQLZdJt+R9QYLVMQcT5HxuN7S9N
	 v9+gxEP8W/aDDhQGnXqbgcAm4w7x4nFFnFw2tJykeWUa2ehXzXp8N1r9rXmxEJSX+d
	 0KbMnMNWUqRdWk1Lyq+ug2gxrc2IS1By+ELC6oNziNRmExnZ2Dek7j/RZrlTGhK4cN
	 Od/cNZp0e7JVMrBfqacKmpRADTRuuo9s12QAQhua9kJ5XvgMNsAhhJ8c2MOZUj9UeV
	 y75OPvq0Mb7Za0l3PI1Hm+37v6XnH74hIkgnhuzx+Z8qpzGVV3PXnmxtQNvCq6Gwtu
	 3GvU5/UHwv02g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D138053A07;
	Mon, 14 Dec 2026 06:44:03 +0000 (UTC)
From: Maoyi Xie via B4 Relay <devnull+maoyixie.tju.gmail.com@kernel.org>
Date: Mon, 14 Dec 2026 14:44:08 +0800
Subject: [PATCH 8/8] iio: magnetometer: yamaha-yas530: handle unknown
 YAS530 versions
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
Message-Id: <20261214-iio-register-value-checks-v1-8-2b1df35ea10b@gmail.com>
References: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
In-Reply-To: <20261214-iio-register-value-checks-v1-0-2b1df35ea10b@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Denis Rastyogin <gerben@altlinux.org>, 
 Nishant Malpani <nish.malpani25@gmail.com>, 
 David Lechner <dlechner@baylibre.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>, 
 Crt Mori <cmo@melexis.com>, Antoniu Miclaus <antoniu.miclaus@analog.com>, 
 Jagath Jog J <jagathjog1996@gmail.com>, Maoyi Xie <maoyixie.tju@gmail.com>, 
 Marcelo Schmitt <marcelo.schmitt@analog.com>, 
 Marek Vasut <marek.vasut@mailbox.org>, 
 Jean-Baptiste Maneyrol <jean-baptiste.maneyrol@tdk.com>, linux@analog.com, 
 linux-iio@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797230640; l=1540;
 i=maoyixie.tju@gmail.com; s=20261205; h=from:subject:message-id;
 bh=F97j2M6bnKf5T8auP2LU1BBZkclY9pypndq1YOPINbw=;
 b=oXTwYhRuYG5wZ6rcp7aYN6PPqE0EWevvsdqjVvlYWclE/VXqb2YdGd4xx+OnwCPYAzwLje8sM
 LVx/7CWbElPD6kYG/ZsSD+M5Q8Z0mA53CXtApp4xh3zGf/yKuyD9LuB
X-Developer-Key: i=maoyixie.tju@gmail.com; a=ed25519;
 pk=ydzJ0f1uQvj5L6EhJ06HNQgqdJc9AbK3VpVFt+TW8R8=
X-Endpoint-Received: by B4 Relay for maoyixie.tju@gmail.com/20261205 with
 auth_id=1755
X-Original-From: Maoyi Xie <maoyixie.tju@gmail.com>
Reply-To: maoyixie.tju@gmail.com
Content-Transfer-Encoding: 7bit

From: Maoyi Xie <maoyixie.tju@gmail.com>

yas530_get_calibration_data() takes the YAS530 version from two bits.
yas5xx_probe() prints version_names[version], and that array has two
entries. Version 2 or 3 reads past it into other fields of the chip
info. Version 2 prints a garbage name. On a 64-bit kernel, version 3
takes two integer fields as the string pointer.

The measurement code already uses the version B coefficient for any
version other than A. Warn about an unknown version and keep the
version B settings.

Signed-off-by: Maoyi Xie <maoyixie.tju@gmail.com>
---
Found with a CodeQL-based static analysis tool that we are developing.
Reproduced in a userspace harness under ASan and UBSan. Not tested on
hardware.

I used an LLM to help write the harness and this patch.
---
 drivers/iio/magnetometer/yamaha-yas530.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/iio/magnetometer/yamaha-yas530.c b/drivers/iio/magnetometer/yamaha-yas530.c
index f9afe9a59464..a69504d9120d 100644
--- a/drivers/iio/magnetometer/yamaha-yas530.c
+++ b/drivers/iio/magnetometer/yamaha-yas530.c
@@ -838,6 +838,12 @@ static int yas530_get_calibration_data(struct yas5xx *yas5xx)
 
 	/* Extract version */
 	yas5xx->version = data[15] & GENMASK(1, 0);
+	if (yas5xx->version > YAS530_VERSION_B) {
+		dev_warn(yas5xx->dev,
+			 "unknown YAS530 version %u, using version B\n",
+			 yas5xx->version);
+		yas5xx->version = YAS530_VERSION_B;
+	}
 
 	/* Extract the calibration from the bitfield */
 	c->Cx = data[0] * 6 - 768;

-- 
2.34.1


