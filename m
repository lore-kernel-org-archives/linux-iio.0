Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798775458;
	b=qo0pXVFL83/q4Fw3slGgnxYxTYhxu7o5ki0tnDP43DA6hgKZaDGWUXaBfXBSbyW/QlJj
	 MvoIy7Jvo13O0kLVtjRN/rzRmwm9UqOJaE7kpgwbanL26Tg15BV3MFT1oAj17kA0tKtqj
	 gGtGhDzgBW9qbHt91WiEvd9auEjl4qwTaaPqy2IeciJT6tGlLfFcy2VuZB/WQZJGvueyx
	 mjMkQTawQC7Xe0ApfPfZEeVRhKbIMbcX+t1Glk071ogEMdDcf73iyOs1bpGTp5PSyLVaG
	 vE10shpkIiDB61CbgMffkins2WY5AglngPJWLrN3SMtmlcOunH2ovEHFAGNsGgEBUhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798775458;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=kccXWxR/lHmuprxkrUDjAVwmFlBQSb7UwWBIKEJp4R0=;
	b=4tDtsWWpEZtl0krtfGXKtWIy5lASXxjmI83uPmbXvb91lRQ5x9loqdofqT1z4KcEmyqx
	 m+EYTGClJKIaV6KMuD9Em6zZX8mRY+l3HZB88dg2wQAlEPYIK42LcuF3pR0XcnSButKbj
	 3AbebJ6jfB8wSHFW7iUExJye9ICnN/GXHRfvXOTJBCkGybGPeFDkFlzP/cRTOYHxKg6Ie
	 vyXs6kYeEVH9smmHB7832YVAEfO1FDb97WRAtzGCNAawrkCUWhDORmukZ/C8hymsQ2e2P
	 3Zg2rvxHbDBzQTbSwqtop8JxgdVxYiR2cuTBPXMr6QnhCQcUnpvRWnqR2560klM6+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=FfMAz6iL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FA4CPsZA;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F8E606A685
	for <linux-iio@vger.kernel.org>; Fri,  1 Jan 2027 03:50:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F8E606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm2 header.b=FfMAz6iL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=FA4CPsZA
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.stl.internal (Postfix) with ESMTP id 757041308F1C
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 22:50:56 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 31 Dec 2026 22:50:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm2; t=1798775454; x=1798779054; bh=kccXWxR/lH
	muprxkrUDjAVwmFlBQSb7UwWBIKEJp4R0=; b=FfMAz6iLmbqV9MsRi8ruCdw5zN
	4qF+amtfIabFPnzWiZMHD5bGCcBb03hG3TqcqYfchV0q2uX1gIWO6GQtfZNtd5aR
	/CSBLal6uN9nb0ElLfGzfjwA9imf52ZurF2aVUwHYxPqDm0Dy8kO4wApyS2DS4zf
	fOhT+RluuicwwvBv4/u30k20MVYA2LuhKf1jjUVnID5db8ocBsHxkMsQlfULVFhk
	FOESWYVioVVM5I19EHd6cciTfU/eBDUrwpgszdaL2Ob1hFHGEgBg+ngL8qDe6MfR
	/ueWfrdtRqrKH+yCFJ7K0Xx4ZEuCiU3seL4sPfTwVD8I6YgxAhHG0OmB3vrw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798775454; x=1798779054; bh=kccXWxR/lHmuprxkrUDjAVwmFlBQSb7UwWB
	IKEJp4R0=; b=FA4CPsZAC2oe+nkz8rjqCViwGRS9y3t7h5YXvxfH0PDS7NLIUZ3
	yyaLdQ6JlGpsQ6n4KjtSrON/qhkkXBRO7fH96D923L5tiJnD/Af/CGwTenu+0EFw
	WOxmT2OVwdpyAPPenEyllfj2ZCKbRM0Ee9XjNmUCXbuY7eGykKbWieuB3RhKHkLO
	9gYDlBvR62HEbdfLmW409ly0HawZpKWbRupOG1Tmc1L0Jnu5BAE5TmZFRI3Bki6u
	pgpIn1Fp/jIF1nA/GpEbQFBj2DEem8Z0f1AcWMM/J7Pz/5HaitMzxVv+IetuSMhv
	fFY81MqxamR95R2qP8dXdhSXNHemGbgH4Qg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798775454; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:TDXZKPwliy5iLzPOjw1lY1DTHR2nJNt8ctr76uc6yZNvwNQ
	HV7LWnZqsC2Jx3y//ANZCmugEH+ATryioVKdLWBQPNKkWwukUDZFlZZD+0hGkJKW
	3rkMP6jO3xdfijCZITTuQOjcKgBMlu9/GYwca9ZjAgREoBKXZkxHN4/MyQBgVQQz
	VHL9OEFG07a5A9dhbT4obVODBg77fKzHOC1BaXiRd98i4vpf2d9nvWh07ScfIUwH
	ygF5fZ4OvT4UFAqJUDApQh0/o2bkbTDfunvcSP2EA+flPH1Nznz221QjhVqsLfB2
	qRTUqzHHurqfarY/ScEZbtH61WT7x5OEQD9mFZQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:2+tjUbwYg1oRoCnav2myPN+RybAHeW+H6Oa24JdGJK4=:3bAZ/CMSKh/HnsH9DdOvoruslVDyyQIZd/ywYCpELGI=;
X-ME-Sender: <xms:niI3a1XBcyNaqrAwtTamurYQeq3rE032KhDBprJKy_2LjovCT48neQ>
    <xme:niI3a2QdB5caoF5Jh-RwlKuY7PvbbAluCpLETU4BlefohYXT42DN20fAwRwCXYYaQ
    TGSyczNp3fmDqAWoH3MQfUpxTb3I8udAJWSF54ycQ2Zb0_pFd4YtssA>
X-ME-Received: <xmr:niI3a_kvVMp0Iu7pAiz3J06Z_yEyvRQIyAV6xqs0Xi1KrtemVB0gYgVo1749y1oUccg8cYL_DtwL6WWeks-WK46HaijYSiAeFO0MGy4>
X-ME-Proxy-Cause: dmFkZTE4SFQekk84Ih5GxUQdXVxs8Lf8Zzp+QJbiCsnp5JWRT6IUI+/6VBIUEKZ/iuEZ8D
    NlnHQAOtFlX8mPUzT1X/Hnz9hi2R4MEg/M970NAM+LPkGL7m0UOPti0xn0nsRMgF4peHsK
    /TOcKFABfVj7T+X36AJ/MBm/l/cvBDBxwbBgtVnCdf2yoK3s8z3aF/WCZr/QZtwO2WGL8H
    WNQlmv2q/WF8ywotZQ8YI19PmbC9R19oTQgOkVnn0ohQP5i1w7IApUXAoR5XJuZTuj//u2
    fdNz9kv5eoms0OnDAMjvG1POkbAkaZnlO7V3aATtaG+cc4fADCWDqTGqgPA37OCt6l7PKf
    8NVOCXHP4o9LMDCi2p9kdLIh7PHmf63IM1PAC6ESOWShbPgKhG9fnyWa51Db+yXLJoT7s9
    aXz0iQpX2tH3YQvuv1RgF3C7GygrqJnUOiWo660kAhfkzdADPjMqOXK4GazAPSsn7aQa7M
    7DdF2nPoG4A12Px30WnyS+N527m0QsGev/wyPAPicpU2xjJgw8/QO0VrUA+3WWVdnLoaLl
    1SOvuzztf1T+2xZ5PJ9MrGXQOfQhMCYYVv9wV6otkMckUGaDTnmQoW3YiDKlREEAoCOn+h
    tEDkQ9vUU9F8B3zBn4AM+IO/P27Oz5zf9nyIWWk+qhs6hoifsMsPIpQcVLFw
X-ME-Proxy: <xmx:niI3a86Cy0LeGqheOp-rQNsEj1OWGuZmXzVkj7hsJt-qwNw_1_BwGA>
    <xmx:niI3a1gh7vUY2COw2vFVNQWpqth11JbQCLdzxp-gNiOZ2BNy5xUe7g>
    <xmx:niI3a5E94kMqRtkfUfNgJcSPyXMz5_zkIXWS7GARYEmOZkQJsM5DfA>
    <xmx:niI3a7Q63T2NGOo9NjkL3mT2bTdA-TrVX0MjiweTPrhmUpOY3At3EA>
    <xmx:niI3a-yjBDarv_GW7GvRRkirlNevGTcYW4IB69XrL194Kr-dMTixQQsD>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 31 Dec 2026 22:50:51 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Marc Titinger <mtitinger@baylibre.com>
Subject: [PATCH 0/3] iio: adc: ina2xx: Fix config/max_register and use regmap_fields
Date: Fri,  1 Jan 2027 11:48:29 +0800
Message-ID: <20270101034835.3000344-1-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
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

This series fixes two register definitions in ina2xx-adc and converts
the CONFIG register fields to regmap_fields:

- Patch 1 (Cc: stable): narrow INA2XX_MODE_MASK to GENMASK(2, 0) to
  match CONFIG[2:0].
- Patch 2 (Fixes:): set per-family max_register (0x05 for INA219/INA220,
  0x07 for INA226/INA230/INA231/INA236).
- Patch 3: convert INA2XX_CONFIG fields to regmap_fields, initialize
  cached defaults directly in probe, and update cached state after
  successful register writes.

Compiled with ARCH=arm64 W=1 (0 warnings) and tested on Orange Pi 5
Plus (RK3588) i2c-5 with TI INA219 (0x40), INA226 (0x41), and INA236B
(0x48).

Yu-Ti Kuo (3):
  iio: adc: ina2xx: Fix power-down mode bitmask
  iio: adc: ina2xx: Use per-chip max_register
  iio: adc: ina2xx: Use regmap_fields for config

 drivers/iio/adc/ina2xx-adc.c | 243 +++++++++++++++++++----------------
 1 file changed, 130 insertions(+), 113 deletions(-)


base-commit: a999f037d999464714494a93d3c784a0b8014c43
-- 
2.53.0

