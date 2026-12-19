Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674296;
	b=42dNJyM69++xqgREP02GJrlexdXdwDfqxqWArLF8f7r4D0P/g6tpp+OBGpR06IJ4opFG
	 Rn4J9AB1pHEMW0JI2VkkO/5KGNJkOtgh4l4G4a63LWYPu9svODNyXz2woUtXxDEXCgWIa
	 CyBEPN6SoLODzxlMUTakE7BCyXvxquMxSpVMf6Q2/3X4QJnAtGsKmOFlWVBNRRvQmIHGG
	 bH3Uxtc6b5jnB8OAeGoIS3RajOII3HigmjppxOBLnZMv7p8+GX7xplM0pSaDy5K0bspOF
	 oXdVXwZKlZVHbN6qWetnirzJ/P+BprQX6ikzlEsE4tBW+QHz82mFVYQB1iLBTuv7cRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674296;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=kOsJc8sqveJ83cxD/BMWafVv27xvcXFvBErw39cOsos=;
	b=Ln9jWzRXe9h6WwrayNugNSuhYO9GpQ7FA04DZKcCHUuutUkK3CjlTtibUa9r6RYIywgH
	 BQYTRZO/AyG+zGsmXIMyLDL6syp/njFCKaI+8RYyamgdJT7Tm5vbI9emWrmiPUG3L9W4w
	 1rx/Df0ri/hrCYli1WF3a8d3pRMA3oBao10lvWgwiofhkh40P9UyQiL7TQRd8nNQvR9Sw
	 Jv2ZhZUj6X58fN/UGQZceQfNiwbQTTt0YoF2BuzpbU815S0ccuInUgzoY48JsH70GEiz9
	 njBexZcRYLVmkbshbbwEsMAXpQ+lov6bVhoN6tWmdlb+09ykEqyJczchOG9Bntce+8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=amNsATXr;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Oi1StaNA;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D369F606A332
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 09:58:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D369F606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=amNsATXr;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=Oi1StaNA
DKIM-Signature: a=rsa-sha256; b=amNsATXrG0RdEj+b4QSh+dhfseCWZY31HgRKLS0AL5OJQFRGByJGaw88RmlDFxKMzTHDvO2L7KPz3/KMpW1cx0n5/WyRTVNvWQj8Ix4M33LcfgFV4Np97uxezj561Jemxzt/pjdqNZQNoZCZvOA9GEJmhWawTcEDubOT4RnkPrUAn2gusa8Q2gH4OAVS4g4pMKD2bV96EZYGUy1lSxu8Gl4mbADOyR6eyvw6M4mqeeb3zyqwRFzrSHe7AW/A2rV2A0JCauUJwFvWtM8+PfSipoz15DrJdiV6oyWZT+iP4Bfz979xZ0Nd/InizSSp2BqtXKAhIWE6Zx/39DaFxxmBpA==; s=purelymail3; d=jakkapong.dev; v=1; bh=t10dcM9ZPkGTDwHGzdWn46wn5xBevI6eTNk0tjaD918=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=Oi1StaNAT7UVqySMzIDqVGwNpirOiA0JFX1Kg29/gCAgfeD+3KcbGrzvWreG0MDS01VTDaSXADEUDkdjpsbEmmJg8vVJqY9VR7HziVK9ZD/Hw7y2BricGCM3O1AFVV9bYgC4R5GDqhHPsLAalExBp6Cl4goU1YWVvDyQwUylzXFn0r+fWbc8+R460Ef7yDngdCblWnhfFwMVkrCqBSpdJGJEfkg1o149SlgN8dDk0TLFeBQ4lJ26SUkubHgxci2rlKiHCUSdIRkDJoCoL4bn7HQyrDiBt+Jrs1xl5fEhg+CCCRPpNQNvV4J6Ll/cuCPwu0eb1OYH6ISEOgr6UFqP2g==; s=purelymail3; d=purelymail.com; v=1; bh=t10dcM9ZPkGTDwHGzdWn46wn5xBevI6eTNk0tjaD918=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2127185855;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 09:58:06 +0000 (UTC)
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
Subject: [PATCH v3 0/3] iio: adc: mcp320x: Add support for MCP3302 and MCP3304
Date: Sat, 19 Dec 2026 16:57:49 +0700
Message-ID: <20261219095752.9193-1-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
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

Add the MCP3302 and MCP3304, 13-bit differential ADCs, to the mcp320x
driver. Build-tested only; not tested on hardware.

Changes in v3:
- group the parts in the Kconfig help and give their resolution and
  number of inputs (Andy)
- drop the two comments on the MCP3302 and MCP3304 chip info
  entries (Jonathan)
- let the MCP3304 fall back to microchip,mcp3302 (Krzysztof)

Changes in v2:
- add this cover letter (Andy)
- convert the Kconfig part list to one per line (Andy)
- use get_unaligned_be16() (Jonathan)
- explain why no fallback compatible is used (Conor)
- describe the parts as differential, not pseudo-differential

v2: https://lore.kernel.org/all/20261208040902.66513-1-me@jakkapong.dev
v1: https://lore.kernel.org/all/20261204110214.40106-1-me@jakkapong.dev

Jakkapong Saksrisuwan (3):
  dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304
  iio: adc: mcp320x: Group supported parts in Kconfig help
  iio: adc: mcp320x: Add support for MCP3302 and MCP3304

 .../bindings/iio/adc/microchip,mcp3201.yaml   | 33 +++++++++++--------
 drivers/iio/adc/Kconfig                       | 10 +++---
 drivers/iio/adc/mcp320x.c                     | 26 +++++++++++++++
 3 files changed, 51 insertions(+), 18 deletions(-)


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
--=20
2.47.3

