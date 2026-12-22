Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797937607;
	b=IiDquqN6Oq/dMTsJW7jOdW8RrUscl8Ec3743fht9bSJLXNt4q6p3h8WFxvdCR3RioZkR
	 B2Fl9pmiaBro51nVo2xcHb4D69wNH7OoLqO/MVcIFNiwthTTKcw59SNB2wVLhVUWkpCvO
	 A1B8GM1TOCeawdqW/T1WgYqTPoS4LwdTZazmYSKd819cpLpQticNl+nqbTEfM1d1xuPDA
	 zt/qDOsBO2Qq9imnWXmNyA3meIni+JtYksJrM/zVUgtMQKu72Fc+xH9XUWvvTVKNd+3Rf
	 av0BrfFgs/XwDcmGV8gk9T9B0WXSKaNdYNxAes6AImKutO13QMFZPhnnWjaRNplWbBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797937607;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=xEKeR/9NHY4MXg+bPHPWUeAfTszB37a37Tt1TAjIWbg=;
	b=X2oWFQZZhJzUv9T/SQZuIeXioy6m3x4Cc9pzm/6NrIcl7mM4gQoaghYwumv67s2eRh0/
	 E8H3UnqroQ+5JD5+UXMJwH5vnrqQMcDA/aWvPtOpg3XlkMTIvXxVK7ROJZgC7/YpLE02+
	 Cou28kjymzpGwj6r6RDhoztDClR/fsDO0hB7i0AwwI7ZXu1ZxXMHP81o8DT4aiLjJ8n+A
	 uYrI8XUDRBN5Nsj6PK1SQDgVKxFAMtN7G5miYQGjBYkPXAMIdeTuHDpoRmwUXWsnbvsot
	 OXsa1Bd9n6ne69/BkGwlEnkashcNnTRnoD//HArVFZ1d0kRO54snpxJspXNebuWS0MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbdIdp+W;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE114606A31A
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 11:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE114606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MbdIdp+W
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-38d01d7e090so124053eec.1
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 03:06:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797937606; x=1798542406; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xEKeR/9NHY4MXg+bPHPWUeAfTszB37a37Tt1TAjIWbg=;
        b=MbdIdp+WOo0e2Vy5Fg0z6MtOFTBpdkFWFK1SSw9ZWjl2yP147YHQ5SjBge+42TCIqs
         BiOZNtc0JtQFOa3D7AICu68MdKi8ymstLwtXSMsmFSI97rEmj00VDRzs2EP4PibtE64U
         llq8xu+QqAWZDMcu/hD9Q4ZjnaLIta+YhF+ps1OiUiA24V9FSDWJnh+TVYROAX0T/Gd0
         W6c6q1t/Q+DA0c/xS2fiK6BrrLVkJumnhbenmt5w82ZYTKjtpJ7ZIMEkf/5JnrEnJ3wi
         UHFP8l8OjOBxcJqg4qw4/4mQU7zWZISgvXstNJOBSdxjVbHuJttgjWtI806os+bDOHby
         wQaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797937606; x=1798542406;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=xEKeR/9NHY4MXg+bPHPWUeAfTszB37a37Tt1TAjIWbg=;
        b=JaNBzFpgV4NTms3LBkwk4HyY3RdyOYGnODRP35XpGcWCMC3n+CM4/1jVvXcZG5+K4z
         NlWu+bzlKebJ8XHo0QmGZRHyCyJf4Sen5Yg3OvhCuy7wPMwxySJn5Z50KTAMPpmERJWc
         LVRRaAo0FU2TrqbvW7lAvI27oRhkJ/yKvvMRPJaGvc/zo3G6w8wM/gNPFmrp4G7SMoxH
         4N1tBCwGmlkgfQhHQteFpXVhu0OGiPcPRBzeeCafat/DvOw/16XLsLQzxHvJ4S07/lT5
         4AY4m2hatDY4ea9XLi+ujPuAI9ET7Wpsbzk5zl4jofPkSiuvX8DBAwgS39aIcJ5fiR49
         yjZQ==
X-Gm-Message-State: AB4q+uHA+T32MAJ0Jv0z3+M3LBkGY9Gyh2IZYshdrgkcDCOLtdQ+3J8l
	LtGJQ2J+4PhPcDncA5nWe8vC9lhCp7LB0jBZnlnzIzaIRxjv6wQiEynb8jGkvByn
X-Gm-Gg: AZFdTZc9xZiWUx+ywTq//44uP6TuZB7iJTyJ/KtVgpR7LbTQa7IZynMHMvS6e8PBkuD
	Mw4b6LSdRbtXo19ENBRnzmxFWBng3nQZZYCDrAnuXvJ+cTxq9iuKWZEIoLyK+DWIlRb7fBZ1FAs
	0d/hYz40XNGa5ltPGPDk6/piSjyNrrPCVeB5x1Cd5AzLZvRBatvivVjAV22LMNOzI36w1dWvzNi
	6zzn6NYPSQ0whyreFwxbFgqYUNtcVrpRx99cXqEAdi4luRKwG2GalNSnCKEvQf2lf5VLxhUlONK
	WIzE3vVzLH3amBHgR9/ucCCo7zCg39S+jHGd6qaBbPgbEq3YAX2InhzUa6TGRZwwr7UWBL64Q4I
	26lfHqHbOqDMNWAx+Mh7JYZf8p8cSo3Y0/+g04UKCaxVDnSVnwMyBDTW6LIUIbSCs8QZvP53UrF
	V6aAjtb/jQ9341J5KdL041ntCOHx38dVQ5bYx500ve/WFRVnLPmGkULtgakjwOdwHD5zjP+9PFW
	97fTH4dNfSxGopWlSb3ctCMr/l/9iCcjtSIlY3acgMA37vxzr3eKGW85nlp82FuAaj8rNxM/hT5
	cP4yknJ+8fqDIMV4jxnRRZi7MgKPG94jffK3SsWvf3IFfTFMkW8Pk6bPW8c/WHhp21c=
X-Received: by 2002:a05:7300:dc05:b0:389:9ebd:5538 with SMTP id 5a478bee46e88-38b145b4eacmr2720891eec.0.1797937605656;
        Tue, 22 Dec 2026 03:06:45 -0800 (PST)
Received: from [10.16.197.164] ([2401:4900:4e0a:40e4:655:a200:e0bb:6439])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3375b8sm32681923eec.11.2026.12.22.03.06.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 03:06:45 -0800 (PST)
From: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
Date: Tue, 22 Dec 2026 16:35:47 +0530
Subject: [PATCH v3] iio: adc: mcp3564: Fix command byte corruption in
 mcp3564_write_24bits()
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
Message-Id: <20261222-mcp3564-fixes-v3-1-01f1be231692@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNyw6CMBREf4XctTV9YBFW/odhUcoFrhFKWiQaw
 r/b4trlycyZ2SCgJwxQZRt4XCmQmyKoUwZ2MFOPjNrIILnUQoqCjXZWF52zjt4YWKEVL4W2Vys
 1RGf2eARRudc/Dq/mgXZJI6kxUFic/xyHq0y9f9urZIKZxnDVtmXX5OrWj4aeZ+tGqPd9/wIIG
 4kmvAAAAA==
X-Change-ID: 20261217-mcp3564-fixes-7630916c8c26
To: Marius Cristea <marius.cristea@microchip.com>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org, Vaibhav Chahar <vaibhav.chahar26@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797937602; l=3254;
 i=vaibhav.chahar26@gmail.com; s=20261130; h=from:subject:message-id;
 bh=7cwYaDGp+j1wTGzPk8AYPNriNrJP+435sNqvIXKUSwE=;
 b=3ACf0VUFByXXyTMmS4w7ps1KL5qv2p+LYJq490uUT8t9Jl5hQOaWmN0oLljyizOOAz/Vs4SlU
 M//o8FcUdq+Dw5CxmdeX9lH5I+exgebLo8lR6vz20JPLfsE0X9wYxsk
X-Developer-Key: i=vaibhav.chahar26@gmail.com; a=ed25519;
 pk=46RnObmnPXqC7Gk+vqKgF6SXCr97IKJAgo1wLxQtosk=

In mcp3564_write_24bits(), the 8 bit SPI command byte is placed into
bits [31:24] of val.

As negative calibration bias in IIO_CHAN_INFO_CALIBBIAS valid range
is -8388608 to 8388607 the signed int value is converted to u32 with
bits [31:24] sign extended to 0xff. Because of this extension in val,
ORing the command byte into bits [31:24] leaves them set to 0xff,
corrupting the command byte.

mcp3564_cmd_write() returns u8, which is converted to signed int before
<< by 24. Due to this, if dev_addr (CMD[7:6]) is 2 or 3, bit 7 gets
shifted into bit 31, which is the sign bit causing undefined behaviour.

Instead of shifting command byte left by 24, ORing with val and
converting it with cpu_to_be32(), use u8 buf[4] and store return value
of mcp3564_cmd_write() into buf[0], dropping << 24 shift and fixing
undefined behaviour. As the 24 bit data is MSb-first,
put_unaligned_be24(val, &buf[1]) writes the lower 24 bits in
big-endian order into buf[1..3], ignoring bits [31:24]. This
matches the actual 1 byte command + 3 byte big endian payload layout
on the wire.

Fixes: 33ec3e5fc1ea ("iio: adc: adding support for MCP3564 ADC")
Signed-off-by: Vaibhav Chahar <vaibhav.chahar26@gmail.com>
---
Changes in v3:
- Replace FIELD_MODIFY() and cpu_to_be32() with u8 buf[4] and
  put_unaligned_be24() to match the on-wire layout. (Jonathan Cameron)
- Drop Andy Shevchenko's Reviewed-by tag due to implementation change.
- Link to v2: https://patch.msgid.link/20261217-mcp3564-fixes-v2-1-aba03dd9fb43@gmail.com

Changes in v2:
- Use FIELD_MODIFY(GENMASK(31, 24), ...) instead of FIELD_PREP() and
  manual masking. (Andy Shevchenko)

Note: Not hardware tested.
Not sure if it was needed but since v3 switches from __be32 to a byte
buffer, I re-checked the 1-byte command + 3-byte MSb-first payload layout
against datasheet DS20006181C (sections 6.2, 6.3 figure 6-4, 5.12.1,
and 8.10). Should I have stated those details in the commit message too?
---
 drivers/iio/adc/mcp3564.c | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/mcp3564.c b/drivers/iio/adc/mcp3564.c
index 494b5d1c13..c4ae4a0954 100644
--- a/drivers/iio/adc/mcp3564.c
+++ b/drivers/iio/adc/mcp3564.c
@@ -20,6 +20,7 @@
 #include <linux/iopoll.h>
 #include <linux/regulator/consumer.h>
 #include <linux/spi/spi.h>
+#include <linux/unaligned.h>
 #include <linux/units.h>
 #include <linux/util_macros.h>
 
@@ -454,12 +455,12 @@ static int mcp3564_write_8bits(struct mcp3564_state *adc, u8 reg, u8 val)
 
 static int mcp3564_write_24bits(struct mcp3564_state *adc, u8 reg, u32 val)
 {
-	__be32 val_be;
+	u8 buf[4];
 
-	val |= (mcp3564_cmd_write(adc->dev_addr, reg) << 24);
-	val_be = cpu_to_be32(val);
+	buf[0] = mcp3564_cmd_write(adc->dev_addr, reg);
+	put_unaligned_be24(val, &buf[1]);
 
-	return spi_write_then_read(adc->spi, &val_be, sizeof(val_be), NULL, 0);
+	return spi_write_then_read(adc->spi, buf, sizeof(buf), NULL, 0);
 }
 
 static int mcp3564_fast_cmd(struct mcp3564_state *adc, u8 fast_cmd)

---
base-commit: 440601bacbd62b066707d2ed517be311be9874d0
change-id: 20261217-mcp3564-fixes-7630916c8c26

Best regards,
--  
Vaibhav Chahar <vaibhav.chahar26@gmail.com>

