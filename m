Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674297;
	b=eNkOUYJIf6fPv6r57A7ZRNcd5r9gDvpqwi5quZvaHOSLf8TBD0W8CwhGwyjrXJU1GUTb
	 xub1jlABC+Er3zn1EVW+BKNLX5nvDIBgN10edtB/ot+rzAC+vnVQfs6eLA9wAPeegA3/F
	 U/VyT9DYwYQj37brqeV6hs54qfUvkYjt++Fcz262V5wYaQDypJbVLyr14VSOO42ItrvWw
	 Kalz1St97r/XIZ+dsJuu5I48TdMwjxCT16E60DyFkHq07+cymuKr+MSGRNqWvbQP9aqwV
	 d2lmPqCORiKW5eKI3t8Sxdb+yhDxYTMVzhPv00Nn14J3tBwlmsg2hkdk4ge+PZHdi9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674297;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=kO2iPcPVlTX1/46BA3YX0Kaw4qc8JVSAVyTBmI7w1yc=;
	b=lndiqG0aRPzLaV5fl3+8dqD3sfwidBXnmuMHrJYeSTAH/qTyzEjSTSFWwjz0HlIV9+vz
	 ivFju7pGAj9N/InwMWXBJkCmJ0rFjOwoYY4DXdcdi2KFtCcAz2S2VVK4mpnF/1nd2+orE
	 2E/P93j+nYbQwaW9jnQbo0YA+AaVuDRZneKXBI8wEC/+4useulz7cRoq+1uuUm00vRqa2
	 yt7Kw85mIDPyrrensR89qTzEsx54Fnc8CCjFcV0j2aZCPynKYIuACtgB9Ks/y10zg/KNJ
	 ZGzwqVJ0pUJ4lLWoGhZYXka4N8A75ibICqhR5bguVpX7QZLMwpYA0C/OfcM+kGkKW2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b="Hp/N/FT9";
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=dyfZw07I;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46364606A332
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 09:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46364606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=Hp/N/FT9;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=dyfZw07I
DKIM-Signature: a=rsa-sha256; b=Hp/N/FT9JHKN2j7uBGIF12V0VI+focmmAAXG2trGO5zwlK+Vkk5bowQecGjU2GpcTS2CMJmJ7bTeo0YuZPY3MwncSmMoJ5DMNjTQfI4lAPsd6IA0TroLuv+0uQZU+ON3iSFbfLdI87tXYtvCbDdCC/g+SleXN0vuIhlArwHkf6ATNOX5BvCMWBk+7sB3CygQdkQWUZQ4IxjZCvO0QrXvbV/vR37jOHuFLVAwFTp552qEMX3g7alBNdXZxFiXNJNxf5A4eGx9qFLjKvZv0nQTWiw4fIphIol2xUXekutUgJvLKKBJ1pVsEg1e/u/uBL8SQJ1UAmPHki6tlX76wW4SpQ==; s=purelymail3; d=jakkapong.dev; v=1; bh=DclbRIC0TT5cxEZ1PJCEQRIUGXooH03FROEH29Mm99o=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=dyfZw07IllDwKbxb7QZ0qPPOdnHHBkjmb9W6CuhK9vYGmkFNiLfjrm68dupDNWTItGCCsWSn8O8du8HODSZTlOLq5zSfg+tI/Y6IwJpFpiQGnVI/POpGKa68L+8wnMzwQSXvXmSDxdez5Hbz4OVdj3wJEWPzSWOLdGT8Qh4hNeTRa8rNJ/+pv6oYAzUAgHWtDo4BD9GeNysP3VcC9EfMyO4fKla+dfOJqWKx2OpPfx2YjizWy+1iZ2sVRHyPoV75oVEMZDU45iVflFS9tMrG6nQp7nn6YKH/UC2PXCPbDNYf6fZWr7Hzz7LHhkfW2QuNr9YIOxTkgzQATISsninASg==; s=purelymail3; d=purelymail.com; v=1; bh=DclbRIC0TT5cxEZ1PJCEQRIUGXooH03FROEH29Mm99o=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2127185855;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 09:58:14 +0000 (UTC)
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
Subject: [PATCH v3 1/3] dt-bindings: iio: adc: microchip,mcp3201: add MCP3302 and MCP3304
Date: Sat, 19 Dec 2026 16:57:50 +0700
Message-ID: <20261219095752.9193-2-me@jakkapong.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261219095752.9193-1-me@jakkapong.dev>
References: <20261219095752.9193-1-me@jakkapong.dev>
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

The first four channels of the MCP3304 are addressed and read like those
of the MCP3302, so it falls back to it. The MCP3302 has no fallback: the
MCP3204 and MCP3208 return unsigned data, and the MCP3301 has a single
channel and no command input.

Datasheet: https://ww1.microchip.com/downloads/en/DeviceDoc/21697F.pdf
Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    The MCP3302 and MCP3304 share the binding file's existing channel
    configuration (DS21697F Tables 6-1/6-2), so only the compatible list
    changes.
   =20
    v3: the MCP3304 falls back to microchip,mcp3302 (Krzysztof).
   =20
    AI assistance: Qwen extracted text from the datasheet, cross-checked th=
e
    channel tables against the MCP3204/08 datasheet (DS21298E), and drafted
    this note and the commit message. Claude helped with the review changes=
.
    I checked the two compatible strings against the datasheet part numbers
    and the driver's mcp320x_dt_ids[] table myself.

 .../bindings/iio/adc/microchip,mcp3201.yaml   | 33 +++++++++++--------
 1 file changed, 19 insertions(+), 14 deletions(-)

diff --git a/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.ya=
ml b/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
index 18108f0f3731..cf8e7b2bfcc8 100644
--- a/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/microchip,mcp3201.yaml
@@ -14,20 +14,25 @@ description: |
=20
 properties:
   compatible:
-    enum:
-      - microchip,mcp3001
-      - microchip,mcp3002
-      - microchip,mcp3004
-      - microchip,mcp3008
-      - microchip,mcp3201
-      - microchip,mcp3202
-      - microchip,mcp3204
-      - microchip,mcp3208
-      - microchip,mcp3301
-      - microchip,mcp3550-50
-      - microchip,mcp3550-60
-      - microchip,mcp3551
-      - microchip,mcp3553
+    oneOf:
+      - enum:
+          - microchip,mcp3001
+          - microchip,mcp3002
+          - microchip,mcp3004
+          - microchip,mcp3008
+          - microchip,mcp3201
+          - microchip,mcp3202
+          - microchip,mcp3204
+          - microchip,mcp3208
+          - microchip,mcp3301
+          - microchip,mcp3302
+          - microchip,mcp3550-50
+          - microchip,mcp3550-60
+          - microchip,mcp3551
+          - microchip,mcp3553
+      - items:
+          - const: microchip,mcp3304
+          - const: microchip,mcp3302
=20
   reg:
     maxItems: 1

base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
--=20
2.47.3

