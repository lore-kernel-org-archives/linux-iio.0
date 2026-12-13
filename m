Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797150780;
	b=4cvZsOS5IFHzU5b9MLD55VjhOqIERZ36zdFxfC0s04427fLJ3mreRXVfwkaublF6PgOP
	 Td1YAJTRoB27mfP8EyP7Ul29/T6R7gAgiJEWKfVbT3kBRAIiQM4VHI3GpACwwx1tk1xXM
	 74CMQ6Q3aAw0+IGErHG8EXF2KNu7kZsjjGKwCrFS2QkdDsVAu/KmWJhHm4Ky8SxRECpe1
	 mw6hn7WTv51eJ/iPTN/q4vJ44d7TTIPjPfrnS3rXM40ae8yZPuGZ24NgxBDhpXlQygZdc
	 /Z7EJnrE/+w3b3pZLmASLjzxEUqSgpFoXX7KF9At8uhSJox57d96wE/jU0gPen0zATA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797150780;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=NZxHFYwnu+cv8BJTTsUpBaIafEcTU6F0W1ssvDph1D0=;
	b=PQZC2Aoyw0IzmeZ4MhpoqPYF0URqkTYKNoQm2TkZve3TlD679bKVWBsHnEn4nW9WMG5j
	 avMqjhf8MX5ZjWoXk0eaDmFH/QooxmcMbzBz5igqWi4jOZu7hwE9jeGS+FsmOYrG+fJdI
	 KVzwvgn7rR+QZGrXc1Dd1ufrOcHJy4exP12mALO3c/UWR9SCQ2KRp+YvlOKRrQV/2IB46
	 XuoWoHmq8zCiArKZO7Qdx2pueRmhcvlPsJTEezrMQFh2uPpmUdh+ZOA1IkIjnzKSj0ik6
	 1vt35KrdZoNL8DRbvD2yJfSBbO61qQifFhDq8ZUTz57AnWW7Xd8RrNq99JwmZUIdotQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVxkD1ls;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F4BF606A31D;
	Sun, 13 Dec 2026 08:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MVxkD1ls
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797150779;
	b=05RfGLEFcSL8WKzBW0WYe8No9h+4YpayozdTU4VUJftIQ8QCZvVBwhbYi8fjJqwN9AYc
	 0i5H17J8tipnTdJqlw7m6ruWGPo2EfasAiAiGiezXfUi2X1Q/mleOQ+zzUiKIczgrxota
	 sM4TXUGhgsh3scvATHTUL4TKjFLupzTGoTENkZmwskk67WQVasuh9qfrPhyB0AwxFtT+i
	 kuBNaIigt7tdbKpVlvS9OkyBPXdUK1rWgiTBbbss6sgNgU9RRsKTfUJbAoCNUDdkNV7Dg
	 +OzLwaRzGvVlE5zUCNkA6nInYpY0jamOgECMMw18p97hKfm/K3YwcSxUtaePhMhAAbA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797150779;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=NZxHFYwnu+cv8BJTTsUpBaIafEcTU6F0W1ssvDph1D0=;
	b=iYhEP5GEO74Q3TpSFznQYh+vSI8JBDGdZm8wWHsVrVDVJG13w1hlix3h0xkw96wCTklp
	 VYV4UuccA1BgTMAo1qigB6qg4s34ehQ/P7pVtCAWdhug27oPP87vJaP0q13Qd8N0zwvRF
	 1oNCXqrOkSys9UJ9FYnijWwsDjz/HaakrlqA5DlS03NsG9/5/QRKIIeikuRggyihA6sxO
	 lT1iw5IXndbG8Iur8YSPpndGqhTMsrlsuyG9JwGHv3KpKTTEDp6ng8cIxCNDzhCHFg5ET
	 bdE3Usz819lr8jhc6EDL1MqkMFhLHaH1Wg2i5ztixNaOx6X2bVvnWafAcdDf7CxCUxw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C181A1F0156B;
	Sun, 13 Dec 2026 08:32:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797150779;
	bh=NZxHFYwnu+cv8BJTTsUpBaIafEcTU6F0W1ssvDph1D0=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=MVxkD1lswpwxdTgAkFWi4E5BzmwBwlXi41tpbhcgfpPWp3kfPoyzRAzAgZ1Nzem9E
	 fawTrJAIT4JDMercG0OCOwRtndCSFWShynZGVRDt1k9OhXoZqHTAZn6buEb+ztBT1S
	 GEm0pdwO/a/GBloTAZFK4inAqdyDKneFSJxXHB/4v5LAZwB1JDS97MPsVdufcW93NG
	 DUWSivC+M6X74z349QTpmiOlFTKQsbJ97168DBn9eQrNWSet66zFXvddA20UiFopMJ
	 G9QAlP4wPA3dzcew3BnvKAjRGR+8QSjf1bGtxXPMLSbyc1Xrgtq1zX48eYm9G8LPkT
	 RMjoXcKwRViMw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4F9CE53277;
	Sun, 13 Dec 2026 08:32:58 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/4] iio: adc: mt6359-auxadc: MT6363/MT6373 VIN and
 temperature fixes
Date: Sun, 13 Dec 2026 14:02:56 +0530
Message-Id: <20261213-aries-auxadc-fixes-v1-0-36cddec191d3@yahoo.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMSw6CMBAG4Ks0s7YJLdoQr2JcjJ1BhkU1LZAmD
 Xd3wOWX/9GgcBYucDcNMm9S5JMU7mIgTpjebIXU4DsfnHe9xaNuca1I0Y5SFTQyRrpdh0A96PC
 b+Qx093j+XdbXzHE5nmDff9DR+F52AAAA
X-Change-ID: 20261213-aries-auxadc-fixes-dfeacd5486d3
To: Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 =?utf-8?q?N=C3=ADcolas_F=2E_R=2E_A=2E_Prado?= <nfraprado@collabora.com>
Cc: linux-iio@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 phone-devel@vger.kernel.org, Venkat Yadlapati <venkat.yadlapati@yahoo.com>, 
 Jonathan Cameron <jic23@kernel.org>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150777; l=1273;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=/dQznxTGN90KmTr+fxjew+65LLPB0TfAkEYJ6VSx598=;
 b=q8GMH5m0dmJtVobyYx7fWprWFTxprl1wfB86arIjti1OsApgK3pseqqULan8d3MGyZGUEQlw8
 TjUrVA+bdASBdRtBUUMOY4NHFyhjrA7j+h9hRtP2E57vhnGgFizNeY5
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
Reply-To: venkat.yadlapati@yahoo.com

Fixes for the MT6363 and MT6373 AUXADC support, found while reading the
board NTCs of the OnePlus Pad (MediaTek MT6983):
- the VIN input select register is missing from the register table, so
  reading a VIN channel writes to register 0 of the PMIC;
- the VIN result is read from the wrong register;
- the MT6373 buck temperatures are read at the MT6363 offsets;
- the VIN pull-up stays connected when a conversion fails.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (4):
      iio: adc: mt6359-auxadc: Fix the MT6363 VIN input select register
      iio: adc: mt6359-auxadc: Fix the MT6363 and MT6373 VIN result register
      iio: adc: mt6359-auxadc: Fix the MT6373 buck temperature registers
      iio: adc: mt6359-auxadc: Disconnect the VIN pull-up on errors

 drivers/iio/adc/mt6359-auxadc.c | 49 +++++++++++++++++++++--------------------
 1 file changed, 25 insertions(+), 24 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-auxadc-fixes-dfeacd5486d3

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


