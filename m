Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796944377;
	b=e4A0ecgN50dyxLmR3WbNu+iK3TgkINO2h2OWzk+X0EGSSAg7Tp5RyrdHIFQsyqZovpfL
	 smggX5cuOIzcGSzFeS19lJ2bBL85C1YtCPwTfpQaRtaBfKpMZxnbDsmzg6s+BQvoj6u0O
	 P5Jsvlk6ibMoDu9KcoFfo4k61AjstZ7b3nnxUmjgMEAtgtz9mm/qc8m8sTm9FWmI+30yc
	 CI2P6eXYRvgxggeLXo0EVnSbnZ9lzblOVvGjpicwUtzN4veeyhEgfPOMzdzH4bIY4/CI7
	 fss+mBan9DUVAUlgOfGnBFAWUfSLB/EIZxRGKM++7ytE9jAQqCngHnGIjXn55VGreEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796944377;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=H6syNE/r0ksXZTyCTCyiZ5sAKF6d3mYLWLGTghEpaAY=;
	b=lPXDvz2e4Vj/VQBq2mTYZV6pXdKCxY9XJOLgB5zlS2oe9Bw4LQqBmdUlHYDl0+SGcD1S
	 tyCAYX9PHf9843lpmQGiZwpXnSEqneGWtrkyTMGR0xKEdzhnqi16K3CDtUZJZLQGzc1UX
	 qjDjc1ywwvLtBN0G2gOk5BiRuR4h8r5JyJrdDN8PDAC62bYYjUVOfOqFZAaUuPH9FmDV5
	 6OKio2V5ZQbYP9IJjlZXkmKn8Xx+1NS5mRumINvtaurmmHY1PFas3KwS4Fn1++2W0gP29
	 0GWJjLRHcgCmtIdEXN4DvHWfPIn1K6zmFB9BH+LQcj3xSzCYY+BMwTQP5aKW56MYHWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b="FPUhrV0/";
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76754606A31A
	for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 23:12:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76754606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=FPUhrV0/
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4a76f0cce5fso49625fac.2
        for <linux-iio@vger.kernel.org>; Thu, 10 Dec 2026 15:12:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796944376; x=1797549176; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=H6syNE/r0ksXZTyCTCyiZ5sAKF6d3mYLWLGTghEpaAY=;
        b=FPUhrV0/4O5srAMV3LN5NC+yqsAA3KT9FdNPOPaSmiR8T8+S+RlwFtFR4MITbzzIKN
         CyDa+u9K4yT5psu9BVzhffaAivxVG2JAShhT4NccnkH8xwBLHMMIJleN1BNtAscGjSWz
         InweWiUlICOoqmaGzrtFdL2dX3uBbUd8mwLy6IwsuQUvLQJihP9B+k12Gq3X27yVRmrv
         DYTYT8OsRc/l97zbC7bi7lYm/w3PzaG6PMoi81rWnxBm1RqnyC//qWBOds5Lf+v1JwBF
         t6pxoMFyhAz2B8FhHGo5MyPZ8gMFhQGea8xlh77WnGoQI+WAtFd2hs447mLKXxiH6omA
         pS9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796944376; x=1797549176;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=H6syNE/r0ksXZTyCTCyiZ5sAKF6d3mYLWLGTghEpaAY=;
        b=cFC3R7feIQpvp6RFNGYu1GTolwL63dBrcBVgKFGwluWjLuDpCbmKcXpNXI3k9Nev3Y
         uemw2C0DpUwQcr5ffa6FPR52o0OjFrFXH7HV8i+KbNiRdG9YzDp/XRtenmsA1f/RqoEH
         9CKV3vduSUqwrMBCBSozcnVh20nif+maXUbl9h/yXC99pfii9UfPzLCIvmjt2U9UkJmh
         ybbBa9HA3NAoff8cAXnpJPGTOrDk+4GaHCClbz7GYTisiQCFHAt2dFU4oha1lxJ38Gzv
         Ef915qp9kTEwxaA1m36Yr/hCbD5AL3lJJfA22asjL49LHi9bzvY9PtWVXaAn2OAkVC+i
         0N1A==
X-Gm-Message-State: APuU4Z/ZZxrj5yGasvISLgpN5KKDFRPbgJe6Y9WPzk93VTDpFwybvGJW
	KXM9rIGaQ3rqUBI4rFuuGVw+MFNvzD+jzwWoRFngixkpJsd65A2r3Dm2s7OWgUk1kWE=
X-Gm-Gg: AZFdTZcqJg8/e8gw/SW7990rbk6CGzgeFOz+cgQyg+FwoFrzFokV99SI4jD+eRL6lSB
	WAiBCk0Zt05t6kwTsDVL+JnpIf2M4iGFaGrv6bx4P649mebW+zdsSvH4dys0AlRRw33tMgdzFzR
	9MVCd5ueBVx8NPv7mNPhqvXBSQTTaKlcjdcYkJoSwPZcJClHuYPd84OXaNpuWQcnYMOGs4bOUUu
	WccuuVPfEaqCrmiUwnoiXBDmYPqByclbTRZARtBVqcI8B9CGkpphZR+LP0ACYK9cHjIncsIGpvK
	PVI4dIIZKkNnYPBUl1gXVbl6oocjzpYiCF6U3RJgHgqtGoKeNCOnvpsaY8rUWdLSxZhQoz1oq/U
	gz0L5r/4GmaRFxxc11NDBg0m7aUgVVCxD1ywwO/k3+da0JW0tZ2ibfmg4mT5d3uc9euwqZjhXPR
	ONSZ5Dnza5E7/1CGyZ+g4C41UYDajNVcms8S9gLo77BhV2fwqaj0EU1P0N1b52U7nI32hpl9LKR
	xb6s9xRE6VxK4ZdXCcD0AnUlf8vViLfvLdHW6Khhb+24EPIuqqcqTFLHhyHGhR4hPEi8iMyHjRT
	BxGfJKlgk6VCMFJivHT9YcfHG2fuGq+yPw==
X-Received: by 2002:a05:6870:8262:b0:4ad:2386:45ca with SMTP id 586e51a60fabf-4fac600964emr672797fac.55.1796944376462;
        Thu, 10 Dec 2026 15:12:56 -0800 (PST)
Received: from [127.0.1.1] ([2600:8803:e7e4:500:4094:27eb:fcd5:65b7])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4fade98a186sm428455fac.13.2026.12.10.15.12.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 15:12:55 -0800 (PST)
From: "David Lechner (TI)" <dlechner@baylibre.com>
Date: Thu, 10 Dec 2026 17:12:33 -0600
Subject: [PATCH 1/2] dt-bindings: iio: adc: ti,ads1018: add
 ti,dout-pull-up-disable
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
Message-Id: <20261210-ti-ads1018-dout-pull-up-v1-1-a9857d195917@baylibre.com>
References: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
In-Reply-To: <20261210-ti-ads1018-dout-pull-up-v1-0-a9857d195917@baylibre.com>
To: Kurt Borja <kuurtb@gmail.com>, Jonathan Cameron <jic23@kernel.org>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 Chris Hall <c-hall@ti.com>, Patrick Edwards <pedwards@ti.com>, 
 "David Lechner (TI)" <dlechner@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1300; i=dlechner@baylibre.com;
 h=from:subject:message-id; bh=gD2gP/g9l4QOJNrfQW42Y4WJq9j3F3aQEVgGF0pjfEs=;
 b=owEBbQGS/pANAwAKAcLMIAH/AY/AAcsmYgBrGzHo1kNM39fakba2+kAmm+3SlkRgAUqnkQuII
 PvCsl4a5bqJATMEAAEKAB0WIQTsGNmeYg6D1pzYaJjCzCAB/wGPwAUCaxsx6AAKCRDCzCAB/wGP
 wBn3B/wJbR+6JgGbswPSimtAdxAiMpx7cF0yZddOdt77PdyRjh0TUyC16oZ18qqDZuMk+e02JSG
 GpC9jD9MOo4u4tLuXgvuay/O1Qkw8fR5zG/jOS2NsyXRcmOfI6gBGDzN2Rzouq7rQNn8SmqgSf0
 WG8ufHIPd2hHERdNftnj6/32k5XKnwY+A86sI7cyTNhuwkvw7eB9ITKuaFqy/0tjseKszKY3BAv
 BAvKuF/iPHOm2hcAypPN4hye9Kr/e/h/4l8VWuqBuRdpeqIXqI+pWt0tzviJxI2dTPFIf/OIxuS
 jJcg0ELQUjnTYwLsb22SQfJ1UUo5Y0sjwVQev7GmczGBMhkC
X-Developer-Key: i=dlechner@baylibre.com; a=openpgp;
 fpr=8A73D82A6A1F509907F373881F8AF88C82F77C03

Add a property to disable the internal pull-up resistor on DOUT/DRDY.

The chip has a weak (400 kOhm) pull-up on DOUT/DRDY that is enabled by
default and only active while CS is high. Some boards may need the pin
to be high-impedance instead. For example, when another device on the
shared MISO line drives it low, current flows through the pull-up. Or
the board may already have its own pull resistor or bus hold on MISO.

Signed-off-by: David Lechner (TI) <dlechner@baylibre.com>
---
 Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
index 81ee024be2e3f..4c86b5560a4c0 100644
--- a/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
+++ b/Documentation/devicetree/bindings/iio/adc/ti,ads1018.yaml
@@ -45,6 +45,12 @@ properties:
       interrupts triggered by an SPI transfer.
     maxItems: 1
 
+  ti,dout-pull-up-disable:
+    type: boolean
+    description:
+      Disable the weak internal pull-up resistor on DOUT/DRDY, so that the pin
+      is high-impedance while CS is high. By default, the pull-up is enabled.
+
   '#io-channel-cells':
     const: 1
 

-- 
2.53.0

