Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944376;
	b=tgYU7/CAi5q09huGvhDVuT9w3rsN06zbOLUMGuam7rIkW19kluUzL6lLqaPu+9Ivg5Bz
	 Z1tVjs7idcJu00gz0EBGF3Zdha6TBYM51vKXVG51wJ8cp+F26upK/Hi0mp//yhdPJYuH6
	 50JzjxFP4FXk3yligsPClIKbG9pM/PwQoGV1LiBMbrje7eClHGktlMh66YLyAxySXhFPE
	 0BpfVPdXf0FOPwYpg0LwFKREMxdujC4SbrRyq+kL1ewYwOMs+sv8G4pgE5JKjGR2YJZ8y
	 9CaTlP6GZPIldbZl85hwHNeJ4NENiclQXsjDAw902g0JJ5KtGltw5iyQ8EA/iTXn75g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=gSRIwsynPSV6wfPOHJ+NM9mhkACwRzwoVmlB/Fs/nxM=;
	b=NQ+NcJ9KVQYrMRWXEQHrOttgJ7qwK7S7jcd64Eu5riQC5gQmNIM77MEdbSVRnjHdWmlI
	 f6BXVVhCXfGbVB/GrObqBngBd7M7MEIsAOqlpP+5wIWDpfGxGhMH055ma0jd7q2mn9QNd
	 fZLSIFGBmlVc3f8CNDywlKcUaIT4nNPn68LbBNLaZmUaOIIHwVisHmyFqO7OdMn8joxmt
	 e2zineFAgpwtYnCHPQP75wFFQsgjqdn+PJFzHyMLCCCBfCZ1BstcBzzaX27wxoAYFY6XK
	 4acXDIUyiCnn0jAuVgHM5+mhHIyIxQcF0CKE8bbzLKNyd+RJd8TwiPD75GszvqLsbHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aqEl3DvE;
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76051606A32D
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 23:12:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76051606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=aqEl3DvE
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-70b875f6f13so185004eaf.0
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:12:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796944374; x=1797549174; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=gSRIwsynPSV6wfPOHJ+NM9mhkACwRzwoVmlB/Fs/nxM=;
        b=aqEl3DvE7wW0jh8e5ZQvGubxj45A8vXZUHriROZhOgnRvkcBOaELtIoNMKOgxppYmk
         StRRnjIh8sZVZTvv26tq9q5XxMmIIHfZH03YKbS10pZnG+N4C4oP8wGPyv87ENPCGoTN
         usmd++FbGIdseHueyVrrpWOEV7FA8L4w/J9DrAuIN1UbJTxN8i759npZXSagap5r9bjy
         kGsgjWi4vySvZ2TbsT+3G4ED6mAPzIO53BhJ6tiaz7r45aa7OlbEiGDTIZYkPUMng2ha
         laIAVTQ44NlNf73jAdRYDKCTeCtxX0rsxW/nVOs6znQNcC14QroSmtKUOK8pxctsL3vy
         MWjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944374; x=1797549174;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gSRIwsynPSV6wfPOHJ+NM9mhkACwRzwoVmlB/Fs/nxM=;
        b=AN7tTu2xnJUxvUQEIyBbim7aZoqNDz5Iyt+DM/1BfdIQ5jZ9Q7MI1IGy4CnI0wfzeU
         wGuVIo4RH+8uUQroDFAP5dLtPAlOJkygJBY4fY5vH79ZI+aQz5Th9E2IxEpfoqzZks+p
         boQ7SJPSirAzB2WXWUwEo0dY42ndIM/dRbt0IO+QzYUUgjeJ+rvy6674lNmTdJ7+wkdy
         0Fm8fdLoSk9H5XtFXp1keP2R+Mvkv31rXb2vYyrVuF42YBLdx3BjX0cme/SGzxsSyDZ+
         khkYttbkwQiOHPA4qgguFawDqQXklLa6/ptlA5afWhi0TJYAK9jua831woTilO8YAMq4
         XfLA==
X-Gm-Message-State: APuU4Z8Dq46oWlYEqkRw9qGV8KRUAJI/G/hKy6RFgs50FZIrHAwpCJVH
	+N3FOP5mTZ/GlfhvNw4jyAXlP76sDPsv0PFyabIR09xiVncdWLzx9v/jB1LBjdZL/2Q=
X-Gm-Gg: AZFdTZeg0d09qvUs+ZBP7DOs3Dp100o0WqT9PAD2oGI9nYqYhLqWZi9zMpbS2BIaRIS
	QOacu19z7BbI+IACEsT/HBH/AXdhLef+2xbeNGCTizdj/Ib1v3QcA3Wgk0nZ0B6ss11fzRuqFsm
	BwL44FFaqsJmi2eX0aNDv+Lkln7rub9O4uOhhOGBcDZLupMiLzZ6bXSydKgbd19wDGb/kmD5rxb
	dNPy3SV12ORblk/yO/nQ2wFg8wlR9nljd1BmIELa7mWPSwvtxLx4gUMc4JUF6QDij0NwW2StMoe
	NT403Pi7aPvBNqLZCk0AbXeHDi31LrvRlcPV2nUR00y0DU/NP0fVAqjJelkCD3Py+pGlil5EcO3
	tI2rnA2Vzm7hlvuW66qNQQzOuqsmJddHIJKPOMB77fRW4YAkQO7yXjJRJXWLDGWZ381W6c5Hm6j
	JOiq7/K9qAuFr0+Xoxh6W+/wXhh9+HI9iIWmexqGhzAMFsSj69BWVbq4Bwo5grXovY3VmdrkI9T
	InoVELmiX+9kKoHpVfchjaBnECcsF/1PyVxWzcDdqxdfZOOVziNvTdOeB/00zGqxyqbkdRxpaMw
	BN6VsbtdemXpSDvfOphn7t8jKQlAd6jPig==
X-Received: by 2002:a05:6820:2912:b0:71b:c1a8:d01a with SMTP id 006d021491bc7-71c4cf0412emr494436eaf.31.1796944374502;
        Thu, 10 Dec 2026 15:12:54 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade98a186sm428455fac.13.2026.12.10.15.12.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:12:53 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Subject: [PATCH 0/2] iio: adc: ti-ads1018: add option to disable DOUT
 pull-up
Date: Thu, 10 Dec 2026 17:12:32 -0600
Message-Id: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/22Pyw7CIBBFf6Vh7SRAA7b9FdMFhUExfWCBRmP67
 6I10UWXJ7n3npknCTg7DKQpnmTGxQU3jRnYoSD6osYzgjOZCadcMs4oRAfKBEZZBWZKEXzqe0g
 ehDpiVymrpaUkt/2M1t0/y6d245C6K+r4nvsmZrylrIxb7Gdsij3fYgyE5H3/AEGFtFZYVXPeL
 Iz8n7tfjjh4GNIdsJRaV6bujtx8q50KCHoaBhebojQiPyF5rZEp0q7rC7ATQ5EkAQAA
X-Change-ID: 20261210-ti-ads1018-dout-pull-up-5a7eb8afc6f0
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Chris Hall <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1662; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=wrmTXesiDb/X4bYoTFY+inecdC7CBJVjXZU5QUeJcuE=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGzHjl/D3Xg3O7C5N73OMyZYopG7Krjri+xqwz
 VncAcxvXzqJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxsx4wAKCRDCzCAB/wGP
 wCHSB/44KkGaVBv6rqNh7v7VCQtKnok+RYLPkyZEq160tK3DBE6EAP2AR/RyzKexOqMduVeGaYb
 xJL/Yi0tgaGhRXL3BvNVqc4l0uGQMkGZq5RfR1m/vsX/CDfCGBisB1O+wD/ihF+/Ou0U+HGROTq
 utmDWiKI5lUqHpFWlZ5BNrC1Gww8WE4rtswqA8ctwf+DrAMowszgY21ceTW7n0WETF7ep0Hz//e
 nQG6erClIp0bX5X3hsDWtMuvywmWwCrSewy8N5iMowkm/NkP2p/ao0Fjq/QAqGgAA7ehfJoCAuQ
 y+TiX0pSl2ObbFhCLdzl3B9GOXwCAKdFcbvHFWKU7+UAJvAX
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

The ADS1018/ADS1118 have a weak internal pull-up on DOUT/DRDY that is
active while CS is high. It is always enabled by the driver today. Some
boards may need the pin to be high-impedance instead, e.g. when another
device on the shared MISO line drives it low, or when the board already
has its own pull resistor on MISO.

Add a ti,dout-pull-up-disable devicetree property and support it in
the driver.

Since this is the only configurable pin on the chip, and pull-up enable
is its only setting, this uses a simple boolean property rather than
making the driver a pin controller. There is precedent for this in other
bindings, e.g. adi,tmr-pull-down-disable and cirrus,tip-disable-pullup.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
David Lechner (TI) (2):
      dt-bindings: iio: adc: ti,ads1018: add ti,dout-pull-up-disable
      iio: adc: ti-ads1018: support disabling the DOUT pull-up

 .../devicetree/bindings/iio/adc/ti,ads1018.yaml    |  6 +++++
 drivers/iio/adc/ti-ads1018.c                       | 27 +++++++++++++++++-----
 2 files changed, 27 insertions(+), 6 deletions(-)
---
base-commit: 3d5fc6629ce1a906615410a86a5410d2722693ec
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/jic23/iio.git togreg
change-id: 20261210-ti-ads1018-dout-pull-up-5a7eb8afc6f0
prerequisite-change-id: 20261210-ti-ads1018-vdd-supply-5056ff5fa922:v1
prerequisite-patch-id: 68645f0d8f63c50ec5e774737443895585fdaf4f
prerequisite-change-id: 20261210-ti-ads1018-temp-mux-e36cc8d9b72d:v1
prerequisite-patch-id: 116756deab45f8b74385b44af484d97532fd98d3

Best regards,
--  
David Lechner (TI) <dlechner@baylibre.com>

