Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798108005;
	b=IDsWosJ3I0Kef/kOHI6vHSGLTT/CkpNnHQG+q0wMXgP19dFQcQB+spLqeYxG6f5LtX1M
	 tEs8jIpKEE7TTeDTnKzH8OagQE606dPvBBpU/uxNLR8rJWIbEPG4o28vmc2nuzzu4e0su
	 BtklIDIJGPSA00ms+G9Y426eyXkgpgcbNxOjfB3wxbhmc2R7wqzToxI56mFOgPVTTYzRN
	 K+fIobMq8R863u9arwZGsrMVtXcVV6eJUaAFjh330tjqR9piX7XE2bQshovZ/DzfVXw3g
	 h6eOq03uAyNBHcEY/qs0+ht9hDxEcPlrt6kNtyUdoT1lzyZu9s8OZKZujjlUawUsvWg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108005;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=Ot6CcYGxOtYT/H5lKhC+8g/9THq18kn775Bbf1jbDmc=;
	b=ISVpRK6NsBZyApm6OQSHTm82i5q50fQpFrhzCYepJNKV6uELiWYacwybrXt8dDav2vs6
	 x7wLSvkro7uuyLuF5LtyQQaq5O05MawYHHvN2dEok/EJB3Zc0/0eehMXZ3sNh1duQQCNB
	 A4TZ+KTFPlhVWI9ePO8tmM79BsrMcEwcuhAm1V7dfY8KoP+X/X43Kgyfkqkz4kbWnSXfJ
	 oLS2hX0dkqemzHb0qKJrjcjEQvVXB0J/LuNgGRf76/GGl6FnW58JXFzCXQaHuBQ1a6j7w
	 ktwuyeoPPl+x3IT6z+kCz7i0RMW0/ipikfB/UkHSbgIfyVsPRCizMeNHunmKvZJtIAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b="J2/dWM5P";
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6460A606A31A;
	Thu, 24 Dec 2026 10:26:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6460A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=J2/dWM5P
ARC-Seal: i=1; a=rsa-sha256; t=1798107992; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=HBzv93A1rzDn6lZo6Fejaq7//VQXciNm1cWs6rfoeqHid5HpzSKlluMEI9aO/58Tq6vsf4WgEjYNCUqX5XN5wFi43nznnfwjFIV+HO/lWdsoREr1hDztGi06/TcssjIX9gZz5Y3sP6N1+6/adyhfBpx4b/BCP9BaylRDOWnX43I=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798107992; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=Ot6CcYGxOtYT/H5lKhC+8g/9THq18kn775Bbf1jbDmc=; 
	b=hSPeNBJ9U44k9h684wXFOuvA425H2/ebsIy5dZ1GQX9nb08XiwWYPGibJZjmxHG6HTvMPEU0Tph5xMtE7GlPenXihlv/+0reInFmRtBHeycEDucKwtZrdk7dXnto2sigMR/S1FdodBSqIOklolrbp5NO+PjkSPqzZIlxUqp5Opw=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=J2/dWM5PRbumlDE3RuZEU5wGkdTPPVPyMEUNkUNCG2zRVDqw6ucj+5Duwko85r4HcZdJhwfJrcWbbPrkLxL+HTXea4c09RWUlkg0F95oXK4L2ucpRHAEXZ126swBGvxg+BJ5VEl+Zrk+MotXb6S3Gqw2Q7kwv4lTT4vB3SGR01c=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=Ot6CcYGxOtYT/H5lKhC+8g/9THq18kn775Bbf1jbDmc=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 1798107991523668.7329686669152;
	Thu, 24 Dec 2026 11:26:31 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: ariana.lazar@microchip.com,
	jic23@kernel.org
Cc: dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] iio: dac: mcp47feb02: fix powerdown state read back at probe
Date: Thu, 24 Dec 2026 10:26:30 +0000
Message-ID: <20261224102630.1988169-1-luciano@lucianonery.dev>
X-Mailer: git-send-email 2.47.3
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
X-ZohoMailClient: External

At probe the driver reads the power-down bits of each channel, but it
derives the powerdown flag from the mode index, which is the register
value minus one. For a channel that is powered down with 1 kOhm to
ground, the default mode, the index is 0, so out_voltageY_powerdown reads
0 although the output is off. This happens when the driver is bound again
while the chip keeps its state.

Use the register value instead.

The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Opus 5.6 subagents.

Tested in QEMU with i2c-stub by powering the channel down in each mode
and binding the driver again, not on real hardware.

Fixes: bf394cc80369 ("iio: dac: adding support for Microchip MCP47FEB02")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
pls dont judge me for the AI, I already got another model, but I didn't
want to throw away the limits we got for Christmas and already had

 drivers/iio/dac/mcp47feb02-core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/dac/mcp47feb02-core.c b/drivers/iio/dac/mcp47feb02-core.c
index 30c23df6294e..a395e97a9cac 100644
--- a/drivers/iio/dac/mcp47feb02-core.c
+++ b/drivers/iio/dac/mcp47feb02-core.c
@@ -879,7 +879,7 @@ static int mcp47feb02_init_ctrl_regs(struct mcp47feb02_data *data)
 
 		pd_tmp = field_get(MCP47FEB02_VREF_PD_MASK(i), pd_ch);
 		data->chdata[i].powerdown_mode = pd_tmp ? (pd_tmp - 1) : pd_tmp;
-		data->chdata[i].powerdown = !!(data->chdata[i].powerdown_mode);
+		data->chdata[i].powerdown = !!pd_tmp;
 	}
 
 	return 0;

base-commit: 9a88e54b751d5e6e155aee61bcae29cef695724c
-- 
2.47.3

