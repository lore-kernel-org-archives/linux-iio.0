Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686910;
	b=Q5/emd4JMWwZzq1QubFQBIeYVUMyhkT+nfoS8cUHs0O8N0yVZZHtFIiz5ctNw+KfRoh4
	 7GoUiUFbnuRKSd0vDJ3sJMqxD4jbA7Co9OsrknmA1rEGdL2HfWKVaCzL2QNNbFR+jYy4o
	 jwHdGQqdgx2niVvjTWjKBSdGNi1gywJVgQld+DShNkeCCGsdCH10OTbdnXN8X9zHa0v1+
	 XUG3/WMBloUPdrEfExiNLWmTkir16Cgy7Ph98Zg6O73g/lt/XpS+Cuj3l/dXWwLapOvBo
	 o6aIFVwqZEoySDu/jXkbIxdF8BooCrWS4TFDzlgBT7aUKZSm8pTER1BDMj/4ilpMiZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686910;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
	b=pcuc1aeX1G9D4XYzRCfSDRDut/YMeQ/Lh+tGkuFAxHelng8C2f000n2VkqBtBU3trsHa
	 ROBLu1zfft+qj+Bq6xrjAXNMgwiGVGFfRv/1azaj8NH1JyqWq2nvbQ21LCsakednBfXIC
	 gP3yHa43nAdNQK6C4eCh8y3wXHxc4RiMtf0XeIg1tMEDbIDS9wgAbSs71Seu8i+qTQzdH
	 dirdqNvJ3WDTT9pXguDwSDx8jI08bxWkgYvsCnQozruy8ob9xtFGtAI7rPxzp7Nn2A/XW
	 0rvjE2Faa1uhjggsICRtk0ZRkB42h+rImrGSAHpQM8nato7WjicYAt1BHQXgkGa/jkQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIHTw5gf;
	arc=none smtp.remote-ip=209.85.210.175
Received: from mail-pf1-f175.google.com (mail-pf1-f175.google.com [209.85.210.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32773606A31F
	for <linux-iio@vger.kernel.org>; Thu, 31 Dec 2026 03:15:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32773606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sIHTw5gf
Received: by mail-pf1-f175.google.com with SMTP id d2e1a72fcca58-8f2e8c8eadaso1256143b3a.1
        for <linux-iio@vger.kernel.org>; Wed, 30 Dec 2026 19:15:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686909; x=1799291709; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
        b=sIHTw5gfeBN4iL92xjFpaIzLAdF0JeumFSF3RZUH+5nZPLSmvRFjTv5d+9vKqM5Bz9
         DsmoC2p+KLUClh7uk24iSvGRMP+2Mj9Z+oyX4Y0tIlbrJqf3UeX0xmZ8imOarZuY3S0g
         Jo77D2hiqDQwSDtiMtOjfJ0nPBL1W7hFaW9lOPS82jiPd2bGy5vqEs8L256MnTYWf1Et
         cX74jDa9asfoZIe90V/+Mm6HMwGqpIRZVWlkjG2qJ/vs14hP0jqRaUV0AD4/xMdE4ZvN
         ca/KIkkXAkGbgXeFuQfXQ0m34Jem5NdFLPPTeluR+m6Wzwsm5ZO2Nv06V3JcdJbpftBn
         /tWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686909; x=1799291709;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Q3n1e6GvIuQNp2kjCMjjNJQGV6XY6970RygH76ZvyOg=;
        b=utyJot2sFvuymPbOg+vfASSlg9E8KJA96Yh5458l/K78GsSIYbBWuxsfDlSa/g34Lp
         39C95VXt0Q8W6BZbyES8h+cVeZ/bSFmsFNi9fof8x7gQrnLvqgJWZBHzp50D/QOiRrVs
         o3Mhe3VxRqhyG8zPVCWKweK1cDGSbFPfthcHqUH8aE2rraBa6ufP2M5XSf2Prj8p7oCO
         27IiKmUrYNbmQ8UnfaG53kavF4sWwn1CHPibBdWCn53uO/xHIMh4zWzfPv9a6cE+71bF
         W0S4wxeI/W2IkU3LXvflRJxSZTZrUn8uhwEQumGnlG3VCirkwXaFZ+3YZWjAs0cAhaMB
         K1IQ==
X-Forwarded-Encrypted: i=1; AL+hErH6+BrP++c0jPijX9KASvifhSPjIKAwvRtHmh8hXLolYJa3H56o3Rj9FGRG4H+FV/c7U35V70ElEGY=@vger.kernel.org
X-Gm-Message-State: AB4q+uEeEEkGx/VUbr6mUYfZ878Plnn9Y1BBg+gObMZqcllpAEtbaFEB
	yHm1bnATtacfEhkOZVr4cqGXvNubHmSf4Tw9PdAfnOqu10DJkZs3LO8T
X-Gm-Gg: AZFdTZf4xBkmDXqpcZHfin3RazQDI2nJaU/GBvEoszeQRIOfWUHkkkW7cuEihOjSZtw
	uHXK/QGk1pgba+D+04a808u1A9lp5lAsYQowGfe5FMr0si+5G3HiFvA2YxGTUIL09ZTbeGAmz1W
	2VVVrKz1fO012r9rwJYC3bapbyh6g9PB0f/LtvBflz4fBqDYwQRDHO12kyQx2LEg9gPA5n8Nngz
	El8/3URafQlPlm8l7eFygNB1Ffz9TGivwf3oJehaSvJtjiybSOHO2NDGD+mxLbsy76s4eUrJZZ1
	JIi+jlPEEEob0lI8g+KHsGr1KrhjjHsmJ1QZ6VBdqWM17DOi0BkN1lgeHkf7fnpEoj9AOMiA/4P
	IgF0YdMXtC2mphHIxLBiIjzERzrcZJYrKbulduqx/BNLinXx32ReJdtQEBNtz8QgAujUvPMstfQ
	+FtCQCNJ5Szqh2BDWUInT7bz2zZssoRHdb0W6yRvUMRBdUyrsuntlKneKVI5c8ob6cWC19DxvYn
	cQmBl3vmrVrkDWSzScrq3uvdDYXT8S90TlgRMSnVjHzndBJ2wIWeOew323/U+TXmTlt+i0SXP7f
	wT/g2bbZVxaqZA0uCqfXiAkuLgJNGyVUqUaI3JN3zHNEE5GaLpym72ogw71EbbDSw5l/5AiD9DK
	ApGyWds9jUWGCrIm2ArbgojphQh0RmfRMepXzUFjZFhTnU4I99V+dazB5+lOLCs1pONLobrPNE+
	I=
X-Received: by 2002:aa7:9063:0:b0:8e1:a567:6aae with SMTP id d2e1a72fcca58-8f274c0ebbfmr22947025b3a.8.1798686909466;
        Wed, 30 Dec 2026 19:15:09 -0800 (PST)
Received: from LAPTOP-OTIGOKOF ([103.172.183.78])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24623aa64sm25561267b3a.10.2026.12.30.19.15.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:15:09 -0800 (PST)
From: Carson White <carsonwhite060@gmail.com>
To: jic23@kernel.org,
	andreas@kemnade.info,
	khilman@baylibre.com
Cc: aaro.koskinen@iki.fi,
	andy@kernel.org,
	bavishimithil@gmail.com,
	conor+dt@kernel.org,
	devicetree@vger.kernel.org,
	dlechner@baylibre.com,
	krzk+dt@kernel.org,
	linux-iio@vger.kernel.org,
	linux-omap@vger.kernel.org,
	nuno.sa@analog.com,
	robh@kernel.org,
	rogerq@kernel.org,
	tony@atomide.com
Subject: [RFC PATCH 0/3] iio: adc: twl6030-gpadc: Provide voltage for the Galaxy Tab 2 ALS
Date: Thu, 31 Dec 2026 12:14:53 +0900
Message-ID: <20261231031457.56-1-carsonwhite060@gmail.com>
X-Mailer: git-send-email 2.54.0.windows.1
X-Mailing-List: linux-iio@vger.kernel.org
List-Id: <linux-iio.vger.kernel.org>
List-Post: <mailto:linux-iio@vger.kernel.org>
List-Help: <mailto:linux-iio+help@vger.kernel.org>
List-Subscribe: <mailto:linux-iio+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-iio+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-iio+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The Galaxy Tab 2 7.0 and 10.1 connect GP2AP002 ALSOUT to TWL6032
input 4 through a 24 ohm shunt. The channel selected by the current
DT exposes only raw temperature codes. The shunt needs either a
processed value or a raw value with scale or offset information.
rescale_configure_channel() therefore returns -EINVAL.

I would appreciate feedback on how to represent the dual use of
input 4. This RFC appends logical selector 15 for calibrated voltage
while keeping selector 4 and in_temp4_raw intact. Both select the
same physical input. Is this preferable to describing the pin mode
in the firmware?

Patch 1 documents the selector, patch 2 adds it to the ADC driver
and patch 3 switches the two tablets. Please take the driver before
the DTS change. Old firmware retains the original raw-only route.
An old driver cannot resolve the new selector.

I have no tablet for hardware testing. I traced the firmware and
driver paths with Coevon. In a separate QEMU test on x86_64 and
i386 I used the actual ADC conversion, rescale and lux routines,
with simulated register reads, trim data and completion. The new
route converted code 2048 to 624 mV, 26 mA and 398 lux. The old
raw reading remained 2048. These are software test values.

Both board trees compiled. The binding passed dt-doc-validate and
the two DTBs passed the targeted dt-validate check. Codex assisted
with the changes, harness, test runs and patch descriptions.

Carson White (3):
  dt-bindings: iio: adc: ti,twl6030-gpadc: Describe input 4 voltage
  iio: adc: twl6030-gpadc: Expose TWL6032 input 4 voltage
  ARM: dts: ti: omap: espresso-common: Use voltage for ALSOUT

base-commit: a999f037d999464714494a93d3c784a0b8014c43
