Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798454441;
	b=dpXd1UVMgmo1n2sFO+dNGIhdt4Oo5gTJf4Fqqya2+1w/hERQ4ji1a2uRFi+lAWi+iMlk
	 Sw+qKaXk4O3tB13ggEyz3zEyyk2oRAYi+9OHq2RpOX8PpWwAzxBh1Y0fOIXTUq2xdh3F4
	 SCcBPtPo57qjM4oumgOKsiesU1GwxHB17SwQ8qlyye+oPiUI4USnRt6ZCvGU3/IoKejQq
	 oIs3aHoXqzwLbeYU0H3gd1UUt/0p8IOuqG2CK2CYFLJsa8ek8Gr+i5C09sSJ43BBdsZxQ
	 r8rU/9UsobAywSp/Ayq3cRM2WwZmwZHE4CJvW4rqErarwcbrBzPugX0mHblYoTjeWyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798454441;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
	b=slfbMXZGDOHWtjPCWZAv942Dui47nGp38svoIDB1Q61KAqkCchc8WAzTtqupjGzXArh4
	 oNXLu0tk9ab3yNUvijQMPfsC7oPOWxQYr6OK1wiat9dsYwIKsAj/W6LlwDfrWuqPtocVi
	 +WNzi/cTE4LAswI7q5OVYaPEGoIn9IuFq/gSLxA7pUZ20jiM2fwETB7HAJqeEzbfe/T+w
	 YHlFZDGkZQI55XNPytJJAICs7KxMOHOkB+QVE9DX8Uy6dT/TkPP523aaSm0QfZWz5z86K
	 E/XCoLFSSmHdBLFnhCh3WUGPezXzTz+5JBbD5rS2aEGmKUH6Yxb6t4mDNI2AnGGoHbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oi3X3BLk;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E273606A683
	for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 10:40:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E273606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Oi3X3BLk
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5235be7be9so601505766b.2
        for <linux-iio@vger.kernel.org>; Mon, 28 Dec 2026 02:40:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798454439; x=1799059239; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
        b=Oi3X3BLkMKv9tl3HZItEaUfgbCspHMaUgb2aOBHpOIQfNfvQO1BrNMwODVFG+sZTXp
         erThirtXpEaMer767/JZaxG/l+R/l102byZUP84KSmaw2UIiJygEO6UDe1G7+5ZbiO3J
         ul/eB6DuhUZ7lMELNhgImaqqGOCOZNnwljGb5leQYZYvZcy+etnUZBA4N1B8Q7940SvX
         SulyGyZnRg1I+Wmnfke/INodr1Inrmg+zKouYRw/VU2YWtImvD89nKwIfPUtXDOg12Gv
         H2BbKoE/43blKaY3/WKrn3AbpHYAKrDs6kER17ir4gRljXWmNOms3qgnVlyPfjfIMoMH
         N5qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798454439; x=1799059239;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZaPQei97DffNCtrwvpb/z3RhK2PKs7Wzv5A8wfvrwtw=;
        b=ZaD8DRULLh1Oo6Pp6kgj6kToeY99kaZTEMI/BJDu50UWuWvzpg+HcN4WA4ZyBVwsOG
         jF+I6oBWvvgiIbDy0BZp3nttUmCZei3a/Og6zVk+MWh34UQvF/WvWAgpwOU+tpLo+FYB
         NRpO7WNvXltxzTmqbceoO3KHmpYXDrsgf83CEaNPzAUIiRloRLKV0y3zzovdFr7c9Dx6
         JQeUC4Nwz/AlbnTDRBhTX40WJ/diPkWNK8uHEmH7vbPCi22YbrJfu4OStjpr4C3nJFiW
         JxI+5Cb1z8I/l4UP+ZWa4vYjOW16qOyg7JovcxCj1oCk4Qn0poXBH+lar+mfIpTr3cRz
         domA==
X-Forwarded-Encrypted: i=1; AL+hErFTG3rH80fBnHm8f0ZWWJ9YlXL3IX0HArcJ2sq11meNrxRk0CkKSbuXkKcFtd9RX+ZLEoT429WVwXs=@vger.kernel.org
X-Gm-Message-State: AB4q+uGXB0pBFINm6gPLjHRFILErHRx5OjPX82u47P1H8baIbQKdRs4E
	eSVrCdqcZEn37ZyQqBWmAsXCl0GFL03ZEEoa9XzrKHMkVTcLAM2FoFkM
X-Gm-Gg: AZFdTZdItLu20RiiE8q7Q+rjTTmFzsUTWTko4rfZ0RewwhmMkLgE/0nIBHWxTD3DlOj
	KJgoRlo8Yik93jN9n0lFZEMoKrBbM/C/AuJ9fA09Z1Rd0fJwYsmosLECD9IWuAoQJ92O5kk3SS2
	vTns/Qfths+wMDc/wwAz1unQbrU3fhbZVr0TRbLNE7WPpJ3h3O5QJTlplbEGo8yE4kH4H0/QrTL
	j1YBNb5hxVnpUuvFTWJW7AN5Bp/QneFQJv4fZacJE+gyfIpe8wgzPYtrXoE7Qj0UfyEL+cmzBKe
	BiNIr985+XL7MTV2ZDxGVH2gN4HYOuIx8wtAzHsBIWGF7bCouNzOblPnjVT0nfwsV0jNWy3ZqtQ
	mnN1ybDnLbcx2tef3B4SkXtSxxBVMewuq8shWBhkDVBeb5Pp66E7lcbpHlCJ6cEQ92uJp/mS7jm
	0MtAsOGDy9hD39IcewSMfe2XRgLYAASgNAAOpKm8gzHVcElKRwe2uve5XDLl3t17kAHfZaa7N5A
	J1i9WYaVVLZ6MAod+UPRd1bXc8b89Ur5D39IrUYWO9fn+vXr2/T/IPGnHw2xVe7L+nyrVtCgM6R
	rmrlboJqUmZ48fZrQMcCOMEuuNjzDwxHd41+L4vr57FrhnXU7/ieq9oEcZq+i/tPC2dG5jI=
X-Received: by 2002:a17:907:3e1c:b0:c55:4202:adee with SMTP id a640c23a62f3a-c59ea812982mr1026321166b.21.1798454439266;
        Mon, 28 Dec 2026 02:40:39 -0800 (PST)
Received: from localhost ([2a01:599:10d:f11d:bfdc:d569:ceb:99e5])
        by smtp.gmail.com with UTF8SMTPSA id a640c23a62f3a-c599a5f57c5sm744768366b.47.2026.12.28.02.40.37
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:40:38 -0800 (PST)
From: Jared Frazier <cscidev001@gmail.com>
To: jic23@kernel.org
Cc: Jared Frazier <cscidev001@gmail.com>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-iio@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2] docs: iio: Link to the hwmon documentation
Date: Mon, 28 Dec 2026 11:40:33 +0100
Message-ID: <20261228104033.49320-1-cscidev001@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The IIO introduction links to the input documentation but not to the
hwmon documentation. Use full documentation paths for both subsystems
so Sphinx uses their page titles as link text. Adjust the wording to
fit those titles and rewrap the paragraph. Reduce verbose wording
like "as its name suggests".

Signed-off-by: Jared Frazier <cscidev001@gmail.com>
---
 Changes in v2:
 - Use full documentation paths for the hwmon and input links.
 - Reword the comparison to accommodate the rendered page titles.

 v1 discussion: https://lore.kernel.org/r/20261223112013.46640-1-cscidev001@gmail.com

 I used an LLM to interpret the kernel submission guidelines, suggest
 the link syntax, revise the comparison, and draft the commit message.

 Documentation/driver-api/iio/intro.rst | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/Documentation/driver-api/iio/intro.rst b/Documentation/driver-api/iio/intro.rst
index 3653fbd57069..194f6a35cd3c 100644
--- a/Documentation/driver-api/iio/intro.rst
+++ b/Documentation/driver-api/iio/intro.rst
@@ -7,11 +7,12 @@ Introduction
 The main purpose of the Industrial I/O subsystem (IIO) is to provide support
 for devices that in some sense perform either
 analog-to-digital conversion (ADC) or digital-to-analog conversion (DAC)
-or both. The aim is to fill the gap between the somewhat similar hwmon and
-:doc:`input <../input>` subsystems. Hwmon is directed at low sample rate
-sensors used to monitor and control the system itself, like fan speed control
-or temperature measurement. :doc:`Input <../input>` is, as its name suggests,
-focused on human interaction input devices (keyboard, mouse, touchscreen).
+or both. IIO fills the gap between two related subsystems:
+Documentation/hwmon/index.rst and Documentation/driver-api/input.rst.
+Documentation/hwmon/index.rst is directed at low sample rate sensors used to
+monitor and control the system itself, like fan speed control or temperature
+measurement. The Documentation/driver-api/input.rst handles input from devices
+such as keyboards, mice, and touchscreens.
 In some cases there is considerable overlap between these and IIO.
 
 Devices that fall into this category include:
-- 
2.53.0

