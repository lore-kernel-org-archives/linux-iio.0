Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=178.217.244.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835218;
	b=Ikgvp5lHSBW/6xCtd+6oh2hlcrccyrbbbRchph1zgy4HuPX8SQT6pu64VJf5c1dYUJEB
	 0JM5Ofr4nLP12mxAtK1k25DtBLzM5UKj+G7pgJn4LSBMz8b07Zi4LaVXwPR77+5SDS3jp
	 qR4l9Ou9z654s+d4/dknvIs5ATeOGYsDkc/GvK0clw35b66PiFe2b3Icf6aL7ZZZhLcL1
	 jiakKuKB/fzsKj5bIiWGfeg1j/frjPBvCbM2NZ8Qhbn1+hZEqOD0PVdUSL1ARpYc04n5l
	 46hkEbUKyFRoepP0LRLh8nCs7zmL20rbK2CXPoRXTpssZrd46XFkJ3ibnj8dvHeJqsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835218;
	h=DMARC-Filter:Received:DKIM-Signature:Received:From:To:Cc:Subject:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=XklRUY5fmRLbfKjKGi0dad1piu9B1WtfByC3l38ZsKI=;
	b=o21uL2G/qXN0FQttqhQhkWA+kCuYUcSdZVghynXKfrIlJWctl5HTF9Q3BJld8UZL6DfJ
	 Tea1ass5hYBujABCqhQxm5dwdyPgC8eKujWfR3uc3avZC7ONzGDIg47DXbnTCEZ/dKu83
	 LfU68QqfTFTQ4CU67DkLf0IGupfCv8m2CGMU67y1o0cqdB/kEm0zgwYFGE531rjeFFCdx
	 GfxjAxFkiTNyjSbjXK0heja9AiSIBSZBukl8v0/V4AQsPojmhDX8qFv51aOA8oEuwsG2p
	 0C6QI6ZQY6u1a0kvN7TcsDVLq1I5EffGesA/Gs3iXu4CQuVBzXyZ3abkjocJ33QdS/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=true.cz;
	spf=pass smtp.mailfrom=true.cz;
	arc=none smtp.remote-ip=178.217.244.18
Received: from smtp-out.xnet.cz (smtp-out.xnet.cz [178.217.244.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A261606A689;
	Wed,  9 Dec 2026 16:53:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A261606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=true.cz
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=true.cz
Received: from meh.true.cz (meh.true.cz [108.61.167.218])
	(Authenticated sender: petr@true.cz)
	by smtp-out.xnet.cz (Postfix) with ESMTPSA id BAACB3F08;
	Wed,  9 Dec 2026 17:53:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=true.cz; s=xnet;
	t=1796835207; bh=ypqXM8pYYTmlLciGGjedjCKENaJ+gvfAo4FRtcNEYs8=;
	h=From:To:Cc:Subject:Date;
	b=UdzUQy3Txf2f+LDf0PqzZABeCBk+P7CanfemLW/LnwA6PegRY0eudSf8Pl9q9oSec
	 u/eW90as7H55xymBqu2aFcVVeYRGsyrwix99Ttm0GDj1QDZhMR8u8FJC8PMo6xSrnV
	 pQl6dr6ir+a4YcZHnyazi4Vtq7teAGlKAgf8ux9c=
Received: 
	by meh.true.cz (OpenSMTPD) with ESMTP id 9c36aa84;
	Wed, 9 Dec 2026 17:36:09 +0100 (CET)
From: =?UTF-8?q?Petr=20=C5=A0tetiar?= <ynezz@true.cz>
To: Jonathan Cameron <jic23@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Petr=20=C5=A0tetiar?= <petr.stetiar@prplfoundation.org>
Subject: [PATCH 0/2] iio: pressure: add InvenSense ICP-20100 driver
Date: Wed,  9 Dec 2026 17:53:16 +0100
Message-ID: <20261209165318.3819642-1-ynezz@true.cz>
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Petr Štetiar <petr.stetiar@prplfoundation.org>

This series adds Device Tree bindings and an IIO driver for the TDK
InvenSense ICP-20100 barometric pressure and temperature sensor over I2C.

The driver exposes direct single-shot pressure and temperature reads
(raw, scale, and offset) using forced Mode 4 conversions.

Tested on a MikroE MIKROE-5153 (Pressure 20 Click, Rev B) against
jic23/iio testing with KASAN, lockdep, and UBSAN enabled, as well as on
a MaxLinear MXL25641-HDK-6 (OSPv2) board (Linux 5.15 backport with
Device Tree). The Rev A OTP boot path was exercised via KUnit tests
rather than Rev A silicon.

Petr Štetiar (2):
  dt-bindings: iio: pressure: add InvenSense ICP-20100
  iio: pressure: add driver for InvenSense ICP-20100

 .../iio/pressure/invensense,icp20100.yaml     |  53 ++
 MAINTAINERS                                   |   7 +
 drivers/iio/pressure/Kconfig                  |  11 +
 drivers/iio/pressure/Makefile                 |   1 +
 drivers/iio/pressure/icp20100.c               | 503 ++++++++++++++++++
 5 files changed, 575 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/iio/pressure/invensense,icp20100.yaml
 create mode 100644 drivers/iio/pressure/icp20100.c


base-commit: b9e48c71faf371d5866a7ac3eeb7bcc2779ad95b
