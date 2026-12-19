Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797674310;
	b=beK9zqCGtTKgkE/WkPIOaWI6OTSj0+iNxTJn9AMNCVk7WZFj7MLM9+NNmKq+2hu1rtlK
	 i9QZDRJJr0uk8TkK7KOkYFQiN9v1YPWbePozVTlCo2kOd6PplaClsYbg/kgrsIjfbRJtl
	 xzZfX3drPYeybxUHmfcOelTK/+U5rjCaOKkjlt4ngW0Y80Q6nVP7RZpxdSRwkiWWqr0eb
	 Ouvv9CoSe7M7qcHZka3G3Ke0Cx9/hF+pagV4rc0teO1HFr4jw1E+mUVVJ66ma8OVv9XLZ
	 1942OCSUxMjcaQuSxq1RZ/B3Hmz4KEGZ7QVtvuCbuNgZHVXmrxx/fQIZ6ByBfwI3Ixw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797674310;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=qut435Ok2YP2O96SuuomSB1mKVQDh+2krsur3G7zYSs=;
	b=WoNnpezQGrhd4APyonnVohh4XvVeV/6/5r+6CeBMdTT08ZsZHkeet3W2hsHzMozq8xzK
	 F0SazfSTxXyCO9mICcBvm5qHh4BSz5mn819wDRyN9l9jOD2Yg3nsVhVMIX91lMhaYm2lQ
	 KclRTgqvlMmEJ7ZEpRI5gWijul7oBJE4ePkoBjslq/Sb+d0Mk9emFNcmK/jHJTc1UUSb9
	 F9/tU7VzJA9DkHjxO5joxBJBNYW1dTQ27/cpQnyYM3VRLuHIJIFfKPJ/SUwmPIkH2jIWh
	 +piDUG38Baes9vLZ/CJHpPQWzXIw7fbMzko6q/og2KB+bo9BhSCI3q83g+yQcwDVQUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jakkapong.dev;
	spf=fail smtp.mailfrom=jakkapong.dev;
	dkim=pass header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=NlLStE7q;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=mQY0IP2d;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B235C606A32F
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 09:58:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B235C606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=jakkapong.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jakkapong.dev header.i=@jakkapong.dev header.a=rsa-sha256 header.s=purelymail3 header.b=NlLStE7q;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail3 header.b=mQY0IP2d
DKIM-Signature: a=rsa-sha256; b=NlLStE7qhttjaPiJQPoiOT1J3vdctSBrPiFMKzXNLMel7FM+xnBr+rQW6Z9FnxEdGd5AJaKssm4SDAYODaoHaqSanb+Yw5of5FOFp9ufEt1eTp7inRiYQyh/xJZNIGWd1vEYdrthLaW798teQM+fHLuJ7c1FuJw0/0vzAqAcgzkHUoje7hR/351ukBIGVsOyV6r3Wjwyn8SsoS+K6sJN7XLwLf2HbEZAcd9zUlPVe71iSJSMj20NQfyQmGqtzVZVUB2BPasPGR/1mqXQpP3cMBzHMw6vNQGUBbbY9Z02h/chXmor8wVIb7i/EXWeAOWKeZOAH5BdAcwoeYkCSXCelA==; s=purelymail3; d=jakkapong.dev; v=1; bh=QIkQhqVOvu4+PDyn1e9lIKRI6Zqna3kNUxgRrMzcS/E=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=mQY0IP2d2x0tAW1ngiPlVNChBF1+bJaQZeqv7Rm2m7GKedL8RRQG8YGFR/sp5x9oGHfDwWzFHjuY7RFcMIf81DgJt4lMWDIXxHYXuJxpNuDsD58f4jF3naz9B129ELCa7JFRFI8dsCQDWGy+bP4RLIU3DBAE6CKm1Y4NiYRM86keRZAcdvP9SnDdPGoofCef6siyE4TakNr51t5vPPAUuF+5X2Mnwwt35+AeWerHA3Zor5eQbTX1m7L4y+svhd07s9hHfXSLkp/59x8pifzTxMTS/0ZZatvgV6wIqB029LtPCHkoIG4iZAS0YvLqTcKMKDJK2ADYf8czfTlN9fzBeA==; s=purelymail3; d=purelymail.com; v=1; bh=QIkQhqVOvu4+PDyn1e9lIKRI6Zqna3kNUxgRrMzcS/E=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 1845159:69071:null:purelymail
X-Pm-Original-To: linux-iio@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2127185855;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 19 Dec 2026 09:58:22 +0000 (UTC)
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
Subject: [PATCH v3 2/3] iio: adc: mcp320x: Group supported parts in Kconfig help
Date: Sat, 19 Dec 2026 16:57:51 +0700
Message-ID: <20261219095752.9193-3-me@jakkapong.dev>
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

Turn the list of supported parts in the help text into one line per
group of similar parts, giving the resolution and the number of inputs.
No functional change.

Signed-off-by: Jakkapong Saksrisuwan <me@jakkapong.dev>
---

Notes:
    v3: group the parts and describe each group, instead of listing one par=
t
    per line (Andy).
   =20
    AI assistance: Claude read the resolution and input counts from the
    datasheets, and wrote the grouping and the commit message.

 drivers/iio/adc/Kconfig | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 251efdd43f04..47400f6bb307 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1219,10 +1219,12 @@ config MCP320X
 =09tristate "Microchip Technology MCP3x01/02/04/08 and MCP3550/1/3"
 =09depends on SPI
 =09help
-=09  Say yes here to build support for Microchip Technology's
-=09  MCP3001, MCP3002, MCP3004, MCP3008, MCP3201, MCP3202, MCP3204,
-=09  MCP3208, MCP3301, MCP3550, MCP3551 and MCP3553 analog to digital
-=09  converters.
+=09  Say yes here to build support for Microchip Technology's analog to
+=09  digital converters:
+=09  - MCP3001, MCP3002, MCP3004, MCP3008 (10-bit, 1, 2, 4 and 8 inputs)
+=09  - MCP3201, MCP3202, MCP3204, MCP3208 (12-bit, 1, 2, 4 and 8 inputs)
+=09  - MCP3301 (13-bit differential, 1 input)
+=09  - MCP3550, MCP3551, MCP3553 (22-bit delta-sigma, 1 input)
=20
 =09  This driver can also be built as a module. If so, the module will be
 =09  called mcp320x.
--=20
2.47.3

