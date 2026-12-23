Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798063624;
	b=NYsMR3Nh4A3lrRdDkR3i7EwbsHRhpm3Cebf6ehqSEZ7npDxtqwqZagYl7an+Ciy9KtiY
	 Fa6EBacZpNBfYxIKUcMpnxo/UjQHqsqx1I8i8CjKZ4yp41m4n59nrJaw/XXlMbVJPLv40
	 mGhDv2gmim+ZoAzO/Wuc0kE3p0y/fLywtNuHiy0C0r4WeaBKbkYCMS5kGhq66Z1qnks5X
	 z+cN/Xw9eISErYx1umuxa6lNKJMvkbx1Df50kM4j6b94f/IFQu7n7GIKLdseg/3Jixsv6
	 5nnLm6pjsmGkym5s1rc0QC4xJMrM2/X5iATVG3x8/EwLskTwzz1AO21NIsncNk2gxYw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798063624;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iIDkDdJzZOG6HfRrTvhX/K24LwDf5DXcf314pdcNU78=;
	b=FPJV8CDPK1o96iigKGwAzirMBaikmHsfVCmv+CiJlKPbdxVPk5JY1bh40AHeKRnRlSCJ
	 xwO5IBkitZg41bE1ZqiVuzbNaR4MdPUSByRSCXRAtYgRFYrsoPDD0+7lYnWYwlpMYxCfb
	 hTPdoCVcpe9h7Vyv6aUX7h/M9y+wLWJ5+nYiGrPTI9Yn1dmNNxrePBY2jCWkvv9RLRvo8
	 vRGCOgOX82XKsloAkrFLt6VLu+WCCxGpB/vuI7WiEru2BwQA0mQouhkQFJ9HZ6wV5PPz2
	 1bHtBGEpsZgN4KqX+OSGLXPh1enyCPh2TBMfItNM9uN5GlVMvsYJRCKi9KmUEhu+69Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grbBfJkg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DE88606A31A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 22:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=grbBfJkg
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798063624;
	b=rf7WwSxwl/APqGoUCPSTpWBM91SXDeZvNC/P3p1f2JVg3cV+faE5PvYCjH66mJLyXn5f
	 u7uxudBLeJoI2xfkyAq0wMdIGq6FEj/WuDIHqpIf3pexGe+dKHEZnMQwfUnr29xxt2njh
	 0y2x8+FOrjQFqsKff9OOrnjEp6MSPK41XGm7WYWE6fsS3XwDGS4ML0/Ha/G0xSFoNIhYw
	 wleNcAdJ4TRMvMMgjpKn9+vCXGsBBpgym1GfUOeKt2FssKeqhdcPHO14LQfvHWzslEPYc
	 fONnkH+EqwM5GUfzhjT8/D0hdBaiFTHcFGJVr6BiwNGRLFUP5WR5UbVQbT8fFvjVTPg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798063624;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=iIDkDdJzZOG6HfRrTvhX/K24LwDf5DXcf314pdcNU78=;
	b=e2EoqiM0DGjaXYjwhQuqRy8x/UO+bJ9JeQrmdU4rTboRfUYEVlCbxqmk7U/lCc6qKWp2
	 BW1uUslz1QbshesQpAFO8I9JbvrLAFfMVyPHzHGh7w41kdbruUb32nfzcrXZQ1Kc1aj7g
	 A1odOjVYrFXfzXfiuEb0wz4zRFUK4LLcmbM/zq9nPX3JEUnB0lQzwoHuHo+P0Ffom4RSp
	 tvAdn7awCUYLwlZVrQGkfpPLVuKtsoklOkJm5XVmGbHhnJtBKrVhDu2TbMLs4rfhh1fFn
	 lr6cYHFSifryGOf2ah0xZpUFM0nA6VGPqKBAIYG71gMxwAsw5pzPmH1mGhDyLFOSuyw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 8662C1F000D9;
	Wed, 23 Dec 2026 22:07:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798063624;
	bh=iIDkDdJzZOG6HfRrTvhX/K24LwDf5DXcf314pdcNU78=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=grbBfJkgE390H+IqzVx/ZoSngv8AeBC0YAC4hXR/Rt2eJWiHGFvpLSEwzse57bSPE
	 raMMOl1r88SQ8/2cGR08IQXW5fGCzsdPYMyVmUFQ9dnDSbB9xOlvn209R6OhxGL384
	 y12kYuB3+GlDQakZUXxECxgQh0nJ+u6qyWq6iU+dsQXkajcaUFbc5iwocmtSu+BWLC
	 FugsCt4u7nKWUNyc9pFv2Wkrbm1d4uKwExpQ09rZTXIRy1Pq7MpbMAVYnQiJFyKG0Q
	 Xrxv/imulm9fOoQ8pYkYtIXY0O6MqrYnZdHj8MsgC1gQ+7bV7O1uHzVnoV38iH6fDa
	 vxkP2E1T6VKjw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DE7255719F;
	Wed, 23 Dec 2026 22:07:02 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Wed, 23 Dec 2026 16:07:00 -0600
Subject: [PATCH] iio: amplifiers: hmc425a: Fix the name of the vcc supply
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
Message-Id: <20261223-kbug-l1927-v1-1-65cf674dd65f@illinois.edu>
X-B4-Tracking: v=1; b=H4sIAARGLGsC/yXMQQ5AMBBA0avIrDXRaRCuIhZag0GQVkUi7q5Yv
 sX/FziyTA7K6AJLBztelwAZR2CGZulJcBsMmGAmEZWYtO/FLAvMhU6UVinmbWoyCMFmqePzm1X
 1b+f1SGZ/D3DfD8JaGPVuAAAA
X-Change-ID: 20261223-kbug-l1927-b03b3527d5c6
To: Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Michael Hennerich <Michael.Hennerich@analog.com>
Cc: David Lechner <dlechner@baylibre.com>, 
 Andy Shevchenko <andy@kernel.org>, linux@analog.com, 
 linux-iio@vger.kernel.org, Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798063622; l=1442;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=JPUA00qNsN3iOTE1dcJ4b5fwVMyXNCtdMfx8OdcOESw=;
 b=FNj/LzUPsMosGmlE0HxQLDLNlgz+KdS+rFMLzHpbCnpRiTX9H4w0mg47WvIFmUO0euwCPzw1b
 GG6OJkO5TI8DpvLIOrvBmSSzHs9pnRYHisaUDNpVwMXBhlVy/Q8nUAX
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

hmc425a_probe() requests the regulator as "vcc-supply", so the
regulator core looks for a "vcc-supply-supply" property. The documented
vcc-supply is never found and its regulator is never enabled. Request
the supply as "vcc".

Found by a static analysis tool.

Fixes: a76838dfc7b7 ("iio: amplifiers: hmc425a: Add support for HMC425A attenuator")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/amplifiers/hmc425a.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/iio/amplifiers/hmc425a.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/amplifiers/hmc425a.c b/drivers/iio/amplifiers/hmc425a.c
index 85bfc8dcc5fb..39b4da82abb8 100644
--- a/drivers/iio/amplifiers/hmc425a.c
+++ b/drivers/iio/amplifiers/hmc425a.c
@@ -377,7 +377,7 @@ static int hmc425a_probe(struct platform_device *pdev)
 		return -ENODEV;
 	}
 
-	ret = devm_regulator_get_enable(&pdev->dev, "vcc-supply");
+	ret = devm_regulator_get_enable(&pdev->dev, "vcc");
 	if (ret)
 		return ret;
 

---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261223-kbug-l1927-b03b3527d5c6

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


