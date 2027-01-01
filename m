Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775463;
	b=l5YDE0yBjy21qnxgK4uVD17L4wMZDop8owjuSMRTg6cPSu8Xpe04LIRvIJPW1/hjxYkJ
	 3gGV9PL80uP+TRmiZmYOA2joXQlEv1utf+vbpQrLVHHAld1apjwzxa6LlUbkXnO+ZL/ar
	 m6jQuGEM7Hs+tHSPEaEfcbVyP1ni74AGfSp0Es5fT9kvliXKQ5w87lagsXWcs5IGmDIO6
	 BvjJYip4/jRAwcTd9ejoKzF2ekcPLa73JM4zu1OtwppG2azDuiYtHedZceVB8KTir2MbH
	 GM01WhVvpUbGIajS2Ch1nJ3Qs5kQpBNfHboATltUN8X9qCTxUQaGxzSvY461O6fH2rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775463;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=sRENwK3qTHvT5TpnZIwgGHJx/fEGNvoW8QsAqXwrJiM=;
	b=GFmFjlGBz2w20N3YCAdea9AkeA7lHvieyiK+oYhklJbLaSjBY41VSjFuiMFVXGw/BYoy
	 Z+eb0+qrWFqxLly17DNwrZNNXO0tyU47FxaeFC0jLCM1f4scO2PkTIDC5RryzDx2WqmH4
	 d0dtVBd7b6K464Qrv0mZKE2iOM28DvIodnyznQvmyIGloWcG3v8Q+kivhd4XGHfp0C4Wo
	 8/dcGaiHC5aWbv5rWwJ+FikDfmrBmX2W2dtW2jhHMvx67rksvJjfdGALgjI9pNHUIFinu
	 d4TKTTqurDYv6kzmAIB5NsmRzlikgQmCzSYwnLpisjZRI+v1qc99sOoFNb4ifRhKovw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=QVzbBeBI;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=L6SlfgCB;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4166606A684
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 03:51:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4166606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=QVzbBeBI;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=L6SlfgCB
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailflow.stl.internal (Postfix) with ESMTP id 3B1321308F1C
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:51:02 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Thu, 31 Dec 2026 22:51:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm2; t=1798775461; x=
	1798779061; bh=sRENwK3qTHvT5TpnZIwgGHJx/fEGNvoW8QsAqXwrJiM=; b=Q
	VzbBeBImtDsJDNSutahKvGm0ASCWRLs8Fi8fVLglaKuyiAI+zS5QBOZ/t3tjJWR4
	qh/fjohdNSEqihNG5G78c7EuzL0YH8gTG2/fdDE6fFWrGTqiiMQO0Jm7ZVV10Rru
	6mP/cU1H39dQGO0UCXmrU0K34k9T6M+I0uuJgbq6gXJtaFCIiVRQ6D7kpvWxjLMz
	JRGSOuiqG3sqQ152Pir9Gs/GzTzGR+AbtR9kN5OFNWGG/VBx0uP12iGrcY6vMSB3
	b/IbjzWlqPXI3n9SizG+a48iqqbPixJUrQjkaOM+u5+zRba5reHR4av2RdWBsHks
	7r+S6ON91hX7a7NvfA57g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1798775461; x=1798779061; bh=s
	RENwK3qTHvT5TpnZIwgGHJx/fEGNvoW8QsAqXwrJiM=; b=L6SlfgCBB7gvJfo6k
	xHfZtRMct+8WfCguD60fRxDKNTrNKnJrnNABxCVb6915IearPWfHBU6P0vlnngnW
	A6dJWdOCn7inf6VyS97hy5SsAOoxt1DPqF7wV8zOc/TwWnietzpykvYHzkQ2baun
	MGnCmoNtUqQhXM2+E5WgCYdv2Vh3XbSQ8/UQOl82IajL/9Hdry0BaFnP9lJt8i4j
	rEurSUruItNbI8Fuqj1HikOziLAEgyRdQajiI4q/LVkDLU9+tPX1w0MENfR4tQVl
	G0SjMfWJTiqixKwVbRpDQuYQx1crlpgmsreXhEo4U2E3FeBNXjts4zfysFHen9PP
	jcTzg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798775461; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:WlatLcE+dqJgnwvsa3oOhtjLW1YnZPc9fm0ZYKRzOvHSY+j
	OXzsoBAGS+Dy4kE8h+7KW5LkaVPLA21aey8ndsE8ooJVuCQWhSS9pQadY32DfYvU
	x7cTszzsUGZHE4rtq3+SjuQOw2q2WoUNaOLN3NSwdWANLyJPh6ZxuwxmRUX+GVgP
	6hmzU7fsQfWX/u/4H5oFy0atIezqbGlNoxhxlqT1lpPTkiT4Ukt4k++9UKf1dQkr
	GUEZg4VWrSGPYjzS5Ecedb2qste3bdw1UHVIV6GidMxcSGP88HtagJu3oHhxL+zx
	phrw6qyEUmORAEvk6iWCDDuS9Oe7yNvUj9nGPJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:1bo2I4dqzAeO26YGT1U/GKacy8PstlGelITfVjLyhmw=:YNMwgSEMqukkOqralYu035LbXyYsVkJnmZI4tqH8Pxs=;
X-ME-Sender: <xms:pSI3a6OAONduIoX7UNTZvnRnl8OeMCzdoraQY5arrEN2JtQBo4QTTg>
    <xme:pSI3a5qllOXM54ZBLHcvlG0oJJauM8HhZ89HdQ4ZF-QdEOWgGT0oIghEtUsH2_T4h
    aNwLRziBDHIaM7uYuS88ocjGCgwztWY2nDB_Q1Z3P6o0ponDTrmVqJX>
X-ME-Received: <xmr:pSI3a_eyv8ok_PZTQ8dKyYgJUEQGckRnZGYRaXszg9wayDsq8HofiNCB_FzBI2kUYtbvl6cNtupTR2btqoUbSYxkv0eUuCCSKtZY6qc>
X-ME-Proxy-Cause: dmFkZTE45jM6XrpCqzkqNpEqtwmJTombacVqbJlP+JBSu6rzc/yDmwGurf5oX1n0B/wo2T
    928m9tGiz8VpTQ1sgQ+FH+n4FNwEC8H+9JoGsMW/0nuZbzOoloNFqDhlZblTRU0GbO7wN1
    +4GCTGGHng+x2UKFdTGXERnBYYp9rpPQ8pScMdj1PKMtJzKjMYtCy7rz3eTJpSJq4z4aUs
    2MRWh6TE3recphmYLulU5ATfCqjYbhcB3yp4m0aDQMnU8w6ZDXExWfjxvxIDcbsclVyedW
    j+uYPoffs+wIv5KrzYDUvG44SbzOsWeZQHEZkKXsIq1rYz8Rx7YIY4DDG83f7skS9Si/a/
    2QWiEtFHBb0rYpVLyOU0ZvYADI5YP5cqkn2e5bJciNt8gWdNFBBTZAvbxFrlyCCA22SPig
    Y1i0ydmRQoKHc7NVBpfvuf6EMt6q8NsfW2qz/PzRtGd1NEl0npnrMTsyGAzrCbs66xl+0q
    uUBYkB6bnq3yGZJs5cROFDrCxuNaZjMlCS7SZIJT2dISIrgBRAbvoxyTRiA1lPrOvG2oxV
    D3xGXrhcayXY8kZSsYiysr/A3EWhhcV4S+swBFTshu6dqBV6ripMPcRaFO2L7GIschFYaP
    fKc/eJ/Z+f/IabI2iV2ShTOIOjFbIAe5+sKv6CPy78mhgOPhDLGPRcxY6Gtw
X-ME-Proxy: <xmx:pSI3a_R8ag6oabFSX26Fr9j2lZdlUNidozs_Df46WVzVd4kV9i5xlQ>
    <xmx:pSI3a4bHZAwrNqrbqmab6CVeFOlNPB4izeANtA-MEfri7tLhaQp-aQ>
    <xmx:pSI3aydTHIQ9UvEjjbtEgqasovYSbN1DCQqwG5YNsNyvcxJiSvSe_Q>
    <xmx:pSI3a5IvRcBSyysQulGspZQ31ZEt8DJAgnHPFO31nP8mt_hKJ2XBPg>
    <xmx:pSI3a-qrAE6YcFmsfOLPm_xM3xKotg7HSldtIrbZovthB33KnNlqX7AC>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 22:50:58 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Marc Titinger <mtitinger@baylibre.com>
Subject: [PATCH 1/3] iio: adc: ina2xx: Fix power-down mode bitmask
Date: Fri,  1 Jan 2027 11:48:30 +0800
Message-ID: <20270101034835.3000344-2-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270101034835.3000344-1-yuti@eastwillow.dev>
References: <20270101034835.3000344-1-yuti@eastwillow.dev>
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

On all supported INA2xx chips (INA219, INA220, INA226, INA230, INA231,
and INA236), the operating mode occupies CONFIG[2:0], while bit 3 is
the LSB of the shunt conversion time field (SADC[6:3] on
INA219/INA220, VSHCT[5:3] on INA226/INA230/INA231/INA236).

Fixes: c43a102e67db ("iio: ina2xx: add support for TI INA2xx Power Monitors")
Cc: stable@vger.kernel.org
Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
---
Tested on Orange Pi 5 Plus (RK3588) i2c-5 with TI INA219 (0x40),
INA226 (0x41), and INA236B (0x48): device removal preserved bit 3
while clearing MODE[2:0].

 drivers/iio/adc/ina2xx-adc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index d4b2dc25df54..7228c370192e 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -61,7 +61,7 @@
  * bit masks for reading the settings in the configuration register
  * FIXME: use regmap_fields.
  */
-#define INA2XX_MODE_MASK	GENMASK(3, 0)
+#define INA2XX_MODE_MASK	GENMASK(2, 0)
 
 /* Gain for VShunt: 1/8 (default), 1/4, 1/2, 1 */
 #define INA219_PGA_MASK		GENMASK(12, 11)
-- 
2.53.0

