Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797205779;
	b=svEZUBh9AfS3/1IChKR+usqdFZu+Fj0UEOvKZukVvoW3etAuapwNLLzZugktqQEuLxDS
	 HQUl+rLj25l2ewx1cPuXvPnZDMQU+1+/jdM9zUh15SbqQivDtmyJdn5yvtNvpTsbwtJoP
	 F8WlC3stb2OZbJZMKHrVQ5dj9LR5xbnwiL7nfUadJJ3Hl97UXptlMnqfpxprFez/02la1
	 WY6xPP/OGJL4HwqXTF+VOGkN9gf2rP1DzG4t5SXvRfI82izBsZxzyfilRsWnOxdEzTJKU
	 657vY6tGxQS3EnkyN1/NSQvVVnSIyh+RgrTUyjoIUc0/MMcdCMf2N8t+Ud7N3drI0OQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797205779;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I6ifOYo/WQL0pXNfvDOfx6q30X788akDOVECdzNz7JA=;
	b=3wgMqYlfHEr30x/64tI0afA+LwG7xFIYgS/5zYf4HwD7OadxctkXOdAhOPfwM97qnl6L
	 YJjPZO6Xxgkd4DSuLxiQO4R9CJRAKgBXtOePbud6ZVjcOwPahI+5kVoIUaWiLOTe/nrHz
	 wp4NIvkBlG+tfGAkEruVvNhpaoiRqx+t2H4kQ6J02NEDl51+U/6miuQCR+eFiIPPGRuEV
	 U5yZZk3L3nUqvucLWRAtTzNNLtzOmxJoSEFP7An+CenhJguDh9g7ly8uT8K0tw/vwBRGs
	 wCgT414L/5AhQJ7gU23KPwwmKh2TpT41IhgNAt4F6HpU6Cym3dy/93yH1mJ7PIa34hg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVWCMJMs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5978E606A31D
	for <linux-iio@vger.kernel.org>; Sun, 13 Dec 2026 23:49:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eVWCMJMs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797205779;
	b=xEv++wfpiHjeub9JCvGLQtmZSMkyHvWtJ8W43+rOYhTqA2GmjVer/twKqoo6USPOS+LX
	 ZQxs/nvAkUMP4eL97rASl+sxCWe3xcAlw1fBaQ8r7UEP2RtcgDo31TkyHubwodcjveXs8
	 Tl6YZ55WHFn9Q5PVusILBvI+gssaanxLQ9lzSmhIS+0tNxIx8BHLN0Wm/RxYmNDxXeJ6F
	 2uhAGfiAeqizR5HbFvdUJHdfJU7KPKbRIedTXIJBM3HzI6jHuUF8sgNGjJjvrL0OUh10C
	 BG+PiqbzQPjKVMYuDjE2CI4Usoywx4iWaaGYFDev9A/7wAFtKmvMacDhYIPFwsvb0bw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797205779;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=I6ifOYo/WQL0pXNfvDOfx6q30X788akDOVECdzNz7JA=;
	b=uoy72yAipsRic92Fhni/URBZQr1TYaVY1LbNjq7gW9ZpcrPw/EfDrnmpPjsSLkyWOjMF
	 EmRCcMTp7ABk60bVQWGHwWjRUCBS1s/C8lRz77QaoQ5hyIPlVwHHZDPOYWXiMvwlmKgSM
	 /cf0Hz6uQ4es20ee3H1GbaG5VznIWnDWqPolCdBZDf3nj45+cGXJim8U+X263ZR3RKuNW
	 +Vls03birV5gEPc8yOYRJsFEbxfY1tdqDboWMnQBoq6Fb/d5LB0SQtv9/75p3mWy0eSid
	 UPlL7pg6/oc5J0Fn87SoXP52X8zi+vidrSO/cKbHAc218hRom0Cola7jtaBiMEc5bUA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 6D01A1F01562;
	Sun, 13 Dec 2026 23:49:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797205779;
	bh=I6ifOYo/WQL0pXNfvDOfx6q30X788akDOVECdzNz7JA=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=eVWCMJMsgk3QqMPf9O26/cypkjeKSqN1eunlI1JqMIiSoIh46cEtRg93lopT++GOm
	 v8Al+wmoRR5BuY0u23AxOYZj5QulLILUw79wK7yFTraSKUuj8nKTJNdN2j+l75KOSk
	 9TtJBsmtt7x0rcPHBdDbJxaP+DzH9YPZyKvSsEi3rExQfffmQXmUqQ34ObTAEkWLL+
	 MGELGqHIARaFxYFbn5WLToQhl9BDgEeZZrU1RGUHrAaZ3SAozHuRRMCw+RKnSWFGG/
	 L0OYvPVboiGqy+afGDBD+Qdia1nfb41YkVgnx70RJjXk61H83VhDl+NsYqwD5OaHqi
	 cmoDLS04iEOrw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id BFA6C53781;
	Sun, 13 Dec 2026 23:49:37 +0000 (UTC)
From: Weidong Wang via B4 Relay <devnull+weidongw.illinois.edu@kernel.org>
Date: Sun, 13 Dec 2026 17:49:38 -0600
Subject: [PATCH] iio: temperature: mlx90632: Reject zero emissivity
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
Message-Id: <20261213-kbug-l2491-v1-1-142eceb8bbe1@illinois.edu>
X-B4-Tracking: v=1; b=H4sIABEvH2sC/yXMwQ5EMBCA4VeROW+TzhDCq2wc2hoMwqZFJOLdl
 T1+h/8/IbAXDlAlJ3jeJcgyR+AnAdebuWMlTTSQphwJUzXarVMTZSUqYm0xM4V2WEIMfp5bOd7
 Zt/47bHZgtz4HuK4bchWrhG4AAAA=
X-Change-ID: 20261213-kbug-l2491-2e0b14a70c19
To: Jonathan Cameron <jic23@kernel.org>
Cc: Crt Mori <cmo@melexis.com>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, linux-iio@vger.kernel.org, 
 Weidong Wang <weidongw@illinois.edu>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797205777; l=1744;
 i=weidongw@illinois.edu; s=20261108; h=from:subject:message-id;
 bh=2KIU64IVSSubm3fX18eGEkeVjd+ohIkJJZVLDRdugiY=;
 b=WQ20AU7V0BfTzNf3AJqYtnG6236Ip0G351U3VCfKB0gXb324+SeU8Dab+nzfY/TCJ1o8GSOrI
 0542v7D8TxGC2E56gUc3D0gktokcddysX7pYKWQWjfbN3k+Hd+NOuxX
X-Developer-Key: i=weidongw@illinois.edu; a=ed25519;
 pk=DR2S1xPEa5sELrWPfOpvUphJQ2VHC+MDc/wJavE/ifg=
X-Endpoint-Received: by B4 Relay for weidongw@illinois.edu/20261108 with
 auth_id=1449
X-Original-From: Weidong Wang <weidongw@illinois.edu>
Reply-To: weidongw@illinois.edu
Content-Transfer-Encoding: 7bit

From: Weidong Wang <weidongw@illinois.edu>

mlx90632_write_raw() accepts emissivity values below 0.001, which are
stored as 0. The object temperature calculation then divides by a
value proportional to the emissivity, so the next object temperature
read triggers a divide by zero and an oops.

Reject emissivity values that would be stored as 0.

Found by a static analysis tool.

Fixes: c87742abfc80 ("iio: temperature: Adding support for MLX90632")
Signed-off-by: Weidong Wang <weidongw@illinois.edu>
---
The fix and the changelog were drafted with AI assistance (Claude Code,
with a second review by OpenAI Codex), then reviewed by the submitter.

Testing:
- Compile-tested on x86_64 (allmodconfig, W=1):
  drivers/iio/temperature/mlx90632.o; no new warnings.
- checkpatch.pl --strict: no errors or warnings.
---
 drivers/iio/temperature/mlx90632.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/temperature/mlx90632.c b/drivers/iio/temperature/mlx90632.c
index 74ae36f74e8b..4ddce22046bf 100644
--- a/drivers/iio/temperature/mlx90632.c
+++ b/drivers/iio/temperature/mlx90632.c
@@ -1058,9 +1058,9 @@ static int mlx90632_write_raw(struct iio_dev *indio_dev,
 
 	switch (mask) {
 	case IIO_CHAN_INFO_CALIBEMISSIVITY:
-		/* Confirm we are within 0 and 1.0 */
+		/* Confirm we are within 0.001 and 1.0, zero is used as divisor */
 		if (val < 0 || val2 < 0 || val > 1 ||
-		    (val == 1 && val2 != 0))
+		    (val == 1 && val2 != 0) || (val == 0 && val2 < 1000))
 			return -EINVAL;
 		data->emissivity = val * 1000 + val2 / 1000;
 		return 0;

---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261213-kbug-l2491-2e0b14a70c19

Best regards,
--  
Weidong Wang <weidongw@illinois.edu>


