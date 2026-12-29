Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798586208;
	b=uUoLC7Uls8XnHhQMTgtTqKjhsPxOTDU2E/2WS4brS5WdfVHYH2FCSq4Y3UP1x48sGGLW
	 eoz1WOSVs9BKb237Bt24tgTCgdNpvyGSSCONrGq0zmxX04wOfhdMsU1xn8VZw/HqxTCwg
	 UQZFadNyjc4QZXefn7Jklo+BZv4OU3Tj9uAccM48jPg77t5c5Z+AbXgUj2cVYV/7OwjfC
	 q+3vadMSQQRxMSO8da6CxL6l3CAed4KIbDOKVRMZ1d3EgzHfQSSaCHK1qFA9uUV4wzfXU
	 76QScmKZGX6XYUArfo/GLyhU157piPS2bduUYbd55LEONbSVqqFE+32gZst/BZoAVMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798586208;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-ZohoMailClient;
	bh=JBX9uPaQyHIwNdS6iVzZcbgg3Iq7RcZ2cATXDiUfvUI=;
	b=hShIz4VZyfXCUYXt6e2gEejz/bkQKUcrOq/+iwly3Oa7rHw948UQm472jtn0mxxBCycv
	 Lm6UvyjTKiaGV9X45gmhLwZEI5MfQ2LlnCWhfK+xaOjpCisqmBROj++T25ldS2ZibFCSZ
	 V11W9y6ZS2zKcCLSpMRqcA69KFw+j5m1fIR6OdSVmslrK5+Qvo+4w1pEHrJTV5jZcT7ML
	 3BTXCJld1Yt4Syv05hSML/IqXvBe6jyLY9kq0q89jTO5L/OQ6249j/e0M39mEzDu+vMRz
	 qXP6h5ZPyDJ+gm4oZgLbtij4mNua9EUKcY0r4rLVxYU2kvyEtz3h80Y7vuA9t4qYNmQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=Cc8a54nW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.17
Received: from sender-op-o17.zoho.eu (sender-op-o17.zoho.eu [136.143.169.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B29A606A690;
	Tue, 29 Dec 2026 23:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B29A606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=Cc8a54nW
ARC-Seal: i=1; a=rsa-sha256; t=1798586184; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=VO49rkuCA8cRky5p+isaFAGawAdVVHjvKXs1sdn34N1mNTnBHlBwAvWlamvqgWPqRd7uDuCK57mnXlruHF+6Qw8o/36rS1IZutx6Bon540ZhG8aIZTmcPLJgOnulTR1NwvqVuYrK+nNjvqeEtRS7mE+883yyquX6bHm3c4GTEOI=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798586184; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=JBX9uPaQyHIwNdS6iVzZcbgg3Iq7RcZ2cATXDiUfvUI=; 
	b=G5z1Vhks3vEre8nnG/9WuvKDaQCVE2gVUTuM7GXQ5WPiHanNEBDrp5x2BS6zFgBzi4Cz0QnyPUfOCgW5fgmZxrBCsqnL+8feEgQq7RZStWrW3JHGvDZOIbMyOnKe/a9y3T9YHoiRV1gfwVrtJhAVvCDf2ipy+N31Wj68eVp1YFQ=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=Cc8a54nWNXUXWpoUJSD8Fnwlx6oYHC908+Y/AK8KbmBgtjo4gJMEfHnhelcPgGugCiDb2AzWTGoO+D37PRyHtacWSDwY0xQpsWmG2/XilcInO83L34tmfR+I91ngOjkQRCRaQ5Jpy0+1xSqJE4f+71+ZBfy0UfpfmCfFGbJpmKI=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=JBX9uPaQyHIwNdS6iVzZcbgg3Iq7RcZ2cATXDiUfvUI=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zoho.eu with SMTPS id 179858618224317.594004325805486;
	Wed, 30 Dec 2026 00:16:22 +0100 (CET)
From: Luciano Nery <luciano@lucianonery.dev>
To: jic23@kernel.org,
	ariana.lazar@microchip.com
Cc: vidhu.linux@gmail.com,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	andy@kernel.org,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3] iio: dac: mcp47feb02: fix powerdown state read back at probe
Date: Tue, 29 Dec 2026 23:16:20 +0000
Message-ID: <20261229231620.428139-1-luciano@lucianonery.dev>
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

It can also happen on the first probe after power-on. store_eeprom saves
the power-down register too, and the datasheet (DS20005375A, section
4.1.1) says that the nonvolatile configuration bits are latched into the
volatile ones at power-on. Probe then reads 1 for a channel that was
stored while powered down with 1 kOhm to ground.

Use the register value instead.

Fixes: bf394cc80369 ("iio: dac: adding support for Microchip MCP47FEB02")
Cc: stable@vger.kernel.org
Signed-off-by: Luciano Nery <luciano@lucianonery.dev>
---
The bug was found with the help of an AI coding assistant, which also
helped write the fix. More exactly, I used an Opus 5.6 orchestrator with
Opus 5.6 subagents.

Tested in QEMU with i2c-stub by powering the channel down in each mode
and binding the driver again, not on real hardware. The EEPROM case was
not tested, it comes from reading the code and the datasheet.

Changes in v3:
- Move the notes about the AI assistant and the testing below the ---
  (Jonathan Cameron)
- No code changes

Changes in v2:
- Say in the commit message that this can also happen on the first probe,
  when a power-down state was stored to the EEPROM (asked by Vidhu Sarwal
  and Jonathan Cameron)
- No code changes

v2: https://lore.kernel.org/all/20261228182640.2942317-1-luciano@lucianonery.dev/
v1: https://lore.kernel.org/all/20261224102630.1988169-1-luciano@lucianonery.dev/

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

