Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796382190;
	b=SYzi0tmdvr0C+tBYeUt611K6vcWhK5ya2x/kOgMHf5NtFb7xYUZYi/rbf7UwM4eFWqAA
	 7uL/NN3Jjd5EfljpA8cevGhe23YykfP91LXLp/3LAbo/Gh5+J6247MZ4XjwX8ZdvOOGoA
	 PNd+o1v0hJtL61icXIEGvcXDcajclfAWPoQelTkE1BTRuAxRrnH8Fkd2Yhyp6+unj+cEI
	 YwJ/G0TjZPrK3csDZgHBM7SlBPOjdrDbV6vPCEiUvYi0IdgAI5j7o1RI2dQhDIpwlh6D7
	 z39mzEEYRN/mINcPCfpt5t4UjJ7Ebajxo5ikHtx5/ChD+HsTPBwC6kZt2MQ5rLjSBGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796382190;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-MIME-Autoconverted:
	 Content-Type;
	bh=ifS0wpVT9p09vgModL3PqNix+COBWOdkdaO9snh8h/E=;
	b=ecZ7hXmRalG3JKop1M7KKFukGYTFIUuUT1e/Qx/FUGxXnuneEJKHhNuE9O6YdqadNRH5
	 QSaBo+jznLEOEz/MHxWCRqKZjb6hzvbcx2YZzm+OfK/Qe3Y/hWVZgQ7Sq4gfjlQysGrSl
	 JPVII+vbCbQnSGZ7rxFtq7Tw0x6vJwO5lzfxRb3fB6fIrpMNzN/U1cTxD4NZKBCy7DZqz
	 v89jdc7mpeOMwQHEs7+Vk5QSkhod06ig9fd2dUhjIQvNQHb6f/lJ7ZTG8TNejlNeAmBfd
	 /SQs9dDmDo6Sy+SNREpJrZVP6/hhDNXoilSzCsI1iqHQT3IAc3tKzhS+Z9HUP7VAuEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=UadW74dk;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=fjNBT0Dc;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49215606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 11:03:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49215606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail1 header.b=UadW74dk;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=fjNBT0Dc
DKIM-Signature: a=rsa-sha256; b=UadW74dkRqNAmF5I8Gmp6ZByp0Y/llyY3tP7o0J8jHDgPazzclGaa+paA9CPt0mA/2o0KTHjsM3VUHWfpgQB2tgmlrEfyh9geAFnesQMd0UeUk7udbj8Lz862mthH9RC7HLkxGCIEhWs+VN2m+JEuLoiLTdU3CBfjXB9zHShWMN7fpw/dWEqKteOToPMZJrWrAsI5KZe5vxxrbpC60Gd8MQ5yiTsK1qg+acJ5nrTigKXKMvSJMgRnF82c6lQA7stQPorDJO6UfnrtodVh38pKI0/HzJVleC0fNkA8Ahsc+P5kzpBgKjEydpdLHPA+aTbZ8zSt/ZOQFyBxnlJJ4W8SQ==; s=purelymail1; d=jakkapong.dev; v=1; bh=5nXDBuBFfHLc/9d03aY25Pfl9JxaUNaaPt4Zdxn/VY8=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=fjNBT0Dc5PLzyoCyUnubLhNfgfpkpYCLOsC6fSWLj4uCRCBGH30LIYoKWSix0R1WjWhYW4RVvEodbGhrRNXX3NuGo/479XzP1tBEV4iQbWx5vZy0OHsjahoZqmr9iw30jTdWXq6JKo4NA438N6tFPbuXNfU2UB7WSChFvV4bspi/fjNcbfmG5lXkHs6vd3Bc/HPeFF8d5m4r2V4vfn6ewphG9OHDr1/FA9XF21Uj6rIRM3v1+H9lKnQYefk6gQZVnrqlKfeGaQSanUBBdVyLG7gV4tc9bnxHINCCEqF0KDxXHOJ9pSlCCXZrwVrAgK+CsorpdqxolG/zENZ8xeBcsA==; s=purelymail1; d=purelymail.com; v=1; bh=5nXDBuBFfHLc/9d03aY25Pfl9JxaUNaaPt4Zdxn/VY8=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 383624876;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Fri, 04 Dec 2026 11:03:07 +0000 (UTC)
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
Subject: [PATCH 1/2] dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304
Date: Fri,  4 Dec 2026 18:02:13 +0700
Message-ID: <20261204110214.40106-1-me@jakkapong.dev>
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

The MCP3302 and MCP3304 are 13-bit output (12 data bits plus sign)
pseudo-differential ADCs sharing the channel configuration of the
MCP3204 and MCP3208. Add their compatibles to the family binding.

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

base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
--=20
2.47.3

