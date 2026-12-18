Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797605623;
	b=c8ZmZ2srPhH5L1Di6TOVBycOI3QO6ySq/3RTNrnj6R3LISbr9aBALrVq0XJNjy3oQhgc
	 xbPM0AtyEDugVFu2nFZG+TaeIURjqy55MZ2RoXewuzxZPpnmutmEkt5WHkB27OPN5+ILN
	 Q7CdpFHMBzhQ8dL7GEM5XJml4Hksyi59y8C1mH90qALyAE/VXoL79TUeHs2EwFZC2DxO6
	 pH/4fCsDkfvaguIWeUqgCVOsB0yYf9pljbqojtackwzBg466Gl8FFoN2lk41LAtEM/QxF
	 88rGlZ7mEWkpMH7jJUh5BBXCT3kvJH0dXgFcrhZPYosCjP4e8cp7KzxYe0k7KEpczGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797605623;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:From:Subject:
	 Date:Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-Last-TLS-Session-Version;
	bh=twI/Ezwd+g0a2BrNxWCbNRSQA5I4jbh3UyzPl3dF+28=;
	b=WpR0ecTujA8Sq2VHDWJYo919/ykC/sMZ8ZTtoOICuxhdIbi8DcI0x6uchSfkpwN5gh2q
	 1tZG1IxzVUVz36kZEY1p22LHsc0zdsGFYVbAqVgzx0pkNDCIF7+sBhsCJA0D1m+ruEeoC
	 rkfc7wKgS9FmO84e6wqR/JQMAPfaIfKb48x5uisu8a2G9nv6scFoIvuyjyC9w3Wf3WQtb
	 arYV+tnvmCU3CLtIWUvtp4n55GSbeUyq4YtAlapRNXxnr9DEX3zbjBN7za3e5ihu8SENV
	 IMorl0BTjiGUssJsr2iJnYKNT1YcMwB4FmHf7BKxQMiNjK1F7eyg4ZPSQRDBEHApmhQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L8ci7BTR;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9AE0B606A32E;
	Fri, 18 Dec 2026 14:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9AE0B606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=L8ci7BTR
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 8D1AFC072BC;
	Fri, 18 Dec 2026 14:53:58 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 7AAF96044E;
	Fri, 18 Dec 2026 14:53:40 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id D1401103C10E2;
	Fri, 18 Dec 2026 15:53:34 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797605619; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding; bh=twI/Ezwd+g0a2BrNxWCbNRSQA5I4jbh3UyzPl3dF+28=;
	b=L8ci7BTR1rJKcp9b2hGkUV8z03QdrAmaLpOf3xHuxKQK3ez81tz6GbHfFTtsqhGbO2fNPm
	86DujfOiS2sJzz9JZDdFSmWSbM4Hm/jIiaorIXMaYKcoZ8LUETMoBQWQOmaEMSIwyQqs1j
	3/hWA/DpOh/TYXi/zURNyMtH6wRVZbC0Io6B39N/ELyH8bZWLHjaAonpKzUSP3XA2Vi+hU
	1cGEUQOWK2j4+3lu5iikrk4fRhXIxLQC2ABIJkQCeu3A0x7LNm+AAbEVdeVYIH22kylVvD
	bSP/vy96K7ECz9qM6EvurqehZuOHK/RbNkI7BCO2b+w+bINSIfK9suJh15+xjw==
From: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
Subject: [PATCH v2 0/2] Add interrupt support on TMP117
Date: Fri, 18 Dec 2026 15:53:31 +0100
Message-Id: <20261218-add-tmp117-notif-v2-0-7e817047dd35@bootlin.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WNwQ6CMBAFf4X0bE1boQRP/IfhULZbWSMtaSvRE
 P5dwKPHSebNW1jCSJjYtVhYxJkSBb+BOhUMBuPvyMluzJRQWjQXwY21PI+TlDX3IZPjyhoJjag
 1ViXbZlNER+8jeet+nF79AyHvnd0YKOUQP8fnLHfvyEshqv/8LLngoAGddsbqEto+hPwkf4Yws
 m5d1y9MQ1QgxAAAAA==
X-Change-ID: 20260930-add-tmp117-notif-2da1c9076e54
To: Puranjay Mohan <puranjay@kernel.org>, 
 Jonathan Cameron <jic23@kernel.org>, David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Thomas Petazzoni <thomas.petazzoni@bootlin.com>, 
 =?utf-8?q?Miqu=C3=A8l_Raynal?= <miquel.raynal@bootlin.com>, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Thomas Bonnefille <thomas.bonnefille@bootlin.com>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1287;
 i=thomas.bonnefille@bootlin.com; h=from:subject:message-id;
 bh=s4BYgLt/XccnHbAtW4yHpXVEZoA3vtuHzWSnAQIiP54=;
 b=owGbwMvMwCV2Z+MHT+XNR6wYT6slMWSrerzNbRc6vdGHVcvqwtdopu+/smbo/G/smzejZa9b0
 w+Jrxm5HaUsDGJcDLJiiiwX/FNLBBafME5JD5sIM4eVCWQIAxenAExE/zXDH46NV2zVHAXa3oSI
 zZUw28R7Ku3uIrPghj7vzJqNs6+m2zIydLd+yJ7o1vhTx2Xnv7ATe01ZuHV3rvCaLDPzo3FL/ar
 1jAA=
X-Developer-Key: i=thomas.bonnefille@bootlin.com; a=openpgp;
 fpr=D04F657410A3C83364675691DCB1F04923B3C43A
X-Last-TLS-Session-Version: TLSv1.3

The TMP117 can, when its temperature gets outside of a window, trigger an
alert on one of its pins.
This series adds support for IIO events when the temperature is crossing
the two limits.

Signed-off-by: Thomas Bonnefille <thomas.bonnefille@bootlin.com>
---
Changes in v2:
- dt-bindings: use a single-line description for the interrupts
  property.
- Report and accept the event thresholds in raw device units, to be
  consistent with the temperature channel. This also removes the
  64-bit division that broke the build on 32-bit platforms.
- Fix event threshold code style.
- Return dev_err_probe() directly and drop the redundant braces.
- Link to v1: https://patch.msgid.link/20261005-add-tmp117-notif-v1-0-c6cef6fad64c@bootlin.com

---
Thomas Bonnefille (2):
      dt-bindings: iio: ti,tmp117: describe interrupts for TMP117
      iio: temperature: tmp117: add support for HIGH and LOW alerts

 .../bindings/iio/temperature/ti,tmp117.yaml        |   8 ++
 drivers/iio/temperature/tmp117.c                   | 119 +++++++++++++++++++++
 2 files changed, 127 insertions(+)
---
base-commit: 551c722f40809618230001baccf219193e22fc5a
change-id: 20260930-add-tmp117-notif-2da1c9076e54

Best regards,
--  
Thomas Bonnefille <thomas.bonnefille@bootlin.com>

