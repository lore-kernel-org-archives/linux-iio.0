Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703062;
	b=MY/wIXSsM6q+my+LB7uPSRJhxWnYZi/lTo5Ix/yn4ZUXmHGG4TlY7OXdRiudb40imwaS
	 I1gfZyDVt9ymoXw8EcOI3BctLIpjTB5njXEcti9fsWP/vm9Lag0tAudRFfEfxPmbkfM6i
	 u36KfUtpzI88QUvCDbXWqy1KG+e3YSG0TVjcLSdSlRYSJl8gewqmMNDSounFdQauMsN6v
	 FaQEyeZBDsOB9d7dGAo1E+G2oas3pBrPHGH/jtHNkJc3kyCUGh3D3uy9uTrQ95UbyL0Lj
	 7a6FOC5xCbeGpFWGq0E/yHkGcgyP5J83D1xC+b/UcY5720nScxEERSkfsvQFI/ZPh6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703062;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=2+wtA3lu2khmBc9ZOkCzgIFiU1T/cqi1IVenqubRzv4=;
	b=1xcprUPsNux2asr3Z0Ed1F0ahFX7cTFadChP5hekHLJn30+WC4paRrEa01qlJCStMRgt
	 oibX4rsjm6VMJG04UZhfdZ2mKGhF0yPFFNtaTSbMsQ9RZtv9H7qF2f3b60oT50w/7ml5Y
	 8tkE2AMbshaVlU+nvlM4rb5fgTXDQBXmSaZzCcLwRzXxs/BT4Re3C1+zNiFPBaJcBX5SK
	 Q8HcycPEWg/EloAGHnHsxn4aJ8tY/i3+o+dz8kBfU4KW8IlSD5RRQdjdQ/vlP96uwnqmQ
	 Rvz0gM+1BWCw7dvmPbWbOTi49Mo1lLPXq7PEIvsaQelbOlQ5qHBZiS5XLCJ8DNaqSWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=mKn+piTN;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=eX7lrlin;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7910A606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 04:11:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7910A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=mKn+piTN;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=eX7lrlin
DKIM-Signature: a=rsa-sha256; b=mKn+piTNvqzZDxFsLkHRma+zQpXZ+3BG/cP0rUJ1A2o9V0Nm1foaV8hUw1xEIhaLG3TG/lG0dby2kOs16vIIjoufphQTTWB4pspLy+wXF8MTO0mIGWaoRgUjl4H+jlOSR2J6UqDMb+N8Cx9NwZwnmzr5xTnlA8P25w7QDx/hkyPGJgQD2SuW0xJLFlX9ap5uDCr9DFb2Okb1jmCWyWf5vhQ5JJmCSOr73+yYxqXuk8yHBYFrsgt5gINDZAK66j7uHB22MhC/QYTZ27bc6zrqWywcuDdsFyBLlTXtCaoyjre2vYLwkpJZB6fNbTaOE/DXXs/+UeDLQH3CquBTnxq2jg==; s=purelymail1; d=jakkapong.dev; v=1; bh=akEtwF9zyUCgDNhgXApmszhbakG2nuSHrtVALS+O6Bk=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=eX7lrlin0NhGRw7JR9ZkMnWeVxpkghUwgTRzpDrHYu/QtvkmFSG4wkhOoEMlkYajUKPE6tcQVBmYwz1BsBquDDcO12yBcKINUqm+jEpq0r5xBf8+r7dsm6tuCy/k1VlRLr5c0GZKfjckUaEpXaLcJFqBDK6EdJyuQdGD94de50WekN8uOylgI86P6NdTyDpH1Jk6mLOeeQ7XoHnC8KtNPlAPumuOWxdHWI6Ab1lzcI8LroQhDwg383pNzdA/OjOpfwcqp5iJejJuyE0HHmmuZECyDODmBMH0mBcvGTkPndz9U49GwerhWafid/12AAf79nNV/YYSdGu0o7Y8XSB6Dg==; s=purelymail1; d=purelymail.com; v=1; bh=akEtwF9zyUCgDNhgXApmszhbakG2nuSHrtVALS+O6Bk=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1996624943;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Tue, 08 Dec 2026 04:11:00 +0000 (UTC)
From: Jakkapong Saksrisuwan <me@jakkapong.dev>
To: linux-iio@vger.kernel.org
Cc: jic23@kernel.org,
	andy@kernel.org,
	dlechner@baylibre.com,
	nuno.sa@analog.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	Jakkapong Saksrisuwan <me@jakkapong.dev>
Subject: [PATCH v2 1/3] dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304
Date: Tue,  8 Dec 2026 11:09:00 +0700
Message-ID: <20261208040902.66513-2-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261208040902.66513-1-me@jakkapong.dev>
References: <20261208040902.66513-1-me@jakkapong.dev>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

The MCP3302 and MCP3304 are 13-bit (12 data bits plus sign) differential
ADCs with 4 and 8 input channels.

No fallback fits: the MCP3204 and MCP3208 return unsigned data, and the
MCP3301 has a single channel and no command input. An MCP3302 fallback
for the MCP3304 would expose only four of its eight channels.

Datasheet: https://ww1.microchip.com/downloads/en/DeviceDoc/21697F.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    The MCP3302 and MCP3304 share the binding file's existing channel
    configuration (DS21697F Tables 6-1/6-2), so only the compatible list
    changes.
   =20
    AI assistance: I used an AI assistant (Qwen) to extract text from
    the datasheet, cross-check the channel tables against the MCP3204/08
    datasheet (DS21298E), and draft this note and the commit message. I
    checked the two compatible strings against the datasheet part numbers
    and the driver's mcp320x_dt_ids[] table myself.
   =20
    For v2, I also used Claude to help address the review comments and
    word the changes.

 .../devicetree/bindings/iio/adc/microchip,mcp3201.yaml          | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.ya=
ml b/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
index 18108f0f3731..7bc53ab0481d 100644
--- a/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
@@ -24,6 +24,8 @@ properties:
       - microchip,mcp3204
       - microchip,mcp3208
       - microchip,mcp3301
+      - microchip,mcp3302
+      - microchip,mcp3304
       - microchip,mcp3550-50
       - microchip,mcp3550-60
       - microchip,mcp3551
--=20
2.47.3

