Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798024865;
	b=cbaRCviHvZ0NkkoGeQ+0cg4Rq2x5ekHG4XDk1x6aTxXfxoAtIIUDiPsNLIRsLU0ZVI6A
	 GnG7z9wLLoD6e4XxIlKURWzkzZ3PkI+xL+kNkaEeFSwe7xkuLV2MRieifC566zHAUXUN7
	 ZWsCH2/IZncUEsZvP4YBRk2ZgP6wcjeux8Sl+4Z+AzPSb2qlnwSAcxDy/5eA9teMGsF06
	 KOlHqGm24DhYjGqDRduM6YoiDb6kk4FSrLvDgtzAB2WuwcxgLQ5tbCq+zhcWqENwDUqHj
	 jP4oytfFdVbGPpcdWv45bkr/r/2ryvWhmVssC4IkP9CT1faY2TNbDud4f44lJCZ65zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798024865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
	b=n/5FIZGdv1M6FC7Zmqmx+Ec3YI61pE9eHhABgD0FHq6PkC8TettfVH8UWymWbT4hfaDg
	 JSNGAPDRGBnI8JSktS6QUS3chj6lGQUP+sxoxtRqEoZc7Xtc98OGX9zddHhdBmrlnSPzb
	 BzYoHmIqZg5sQf+7sTKM78hinGJVi/k/c4darh2IeANvnWUv3Eu/eZWFll4cs8EXPgKAP
	 fVd1pySVdHERD+OzrFDZvTTNsDKHfDpc9YOCs1R58mcegALZd3X18DIRDLMTika6LwcZ3
	 2+2b+wCtSqF8agtdaGxI4grg7VpbKKKH2Zy8hQiy2EABKNfJ62o9vrKcQDUUyjW8MvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjK2Txf3;
	arc=none smtp.remote-ip=209.85.221.45
Received: from mail-wr1-f45.google.com (mail-wr1-f45.google.com [209.85.221.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2AA9606A31A
	for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 11:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2AA9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yjK2Txf3
Received: by mail-wr1-f45.google.com with SMTP id ffacd0b85a97d-4efa6ffc0efso1272718f8f.0
        for <linux-iio@vger.kernel.org>; Wed, 23 Dec 2026 03:21:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798024863; x=1798629663; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
        b=yjK2Txf35dsc541G5OIii7pzynEewCpt97RWPT4m0jaAA03n63BZB/ze4e+6ftVr/i
         JPSj330BFPQw8m+VieeO3a0Q+e0Lr9hWEYiFtOpKS0fpYBvdWGT4TSq1nqng3d9Lq3UA
         cpX+Baj5wTQSEKJSBaaYmsSVA4rEJYVX3WnnlPd5Qm2xV8kYD2t3skJSON6EAG0k+ucj
         WV4/fEyKPnU5QfOz214dUflzr+wLDxsrtQeA/JEmjQ46HJIKs2qIDETMQADmrOlq2u8u
         Q81g8VM25lwxevKBjM3R9IRtgGKQ+Z2QUxPjU/oaB1LApAbOXUlib0QprxG42Rk53CMJ
         g2QA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798024863; x=1798629663;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Xt9KBkQw/hFvQwNQzB9HwBzS4oaQwIVLiCaMc6olx/Q=;
        b=H9U3q5jaafmVR2DhiPVgqPQtZJmEvxucZ85QXNI7VoKgoUKRSphCYZYbcC94h7crvo
         Gw1l9S+wKTK6ml9vfDe6PY3bnilIr+Gqiuum3dV8ipJyizSw09DoPKoaXaoaW4xR9Mza
         uaVoeIRljLJ32/GtNLrLbgyrbZ6ftOY1/deE+8AJa7Rut++vnVhXUGnCBudt9fPAsMlE
         /Gu7vrm8bqvI4CHPHTAGdFhpdez3oBlLpFN3UISzCOeZEjrV4BeS8zIJAEy7lSw0ODRx
         54qYlTaV4a8Y0B3WHxQlSJ8L4ZLeXf6abdYQK+bLyH9Qh/jr0SghtiZNjpgNXbkLmQ3V
         dQZA==
X-Forwarded-Encrypted: i=1; AL+hErGjLaYJFYYnMs1UXOUf1TLSdcNKDZfZn3Ho8AsBB2Dqg6h4YPvpNCbxBaE/Ud6aYQROQjNQWji2qOU=@vger.kernel.org
X-Gm-Message-State: AB4q+uGtBDVzv4Qfh7/kH0MpsqjMNevHbi3Si9beZo2LdQ7tKUtn8Swx
	AHEgE1Vb/Lu7gfpFxKta5CicTIVYMBrxMx+bYH4/6Q6LvEjWbqZEljlG
X-Gm-Gg: AZFdTZc9ovsxQkzKKxpUebK9gI53SlNI8n2eh4AbLZj2OVAbVFeVfffwvE51xLxb/l2
	YAkPUo8X3i9RltUy/YBbZ+YNMjDdvz8Ng74FHpv7pthMES0UBGrgbdtYIaIJLNYt1POR+NkhrMh
	kJieJxovokSbKkwwB77J5I48qG1EtGQ0dnUQoeIMqtkKRL+6zJwy1vXXFm3BXcrolHKtKLUK9Oy
	bty8wBkMCCINRUKcOnlRHAbQd85d6z4txY+VDDkebg4wNFIN8GsyIf9HT3GYz0LeNv5z7o/ZDB9
	ThVYPC/rqVke8QeROYFo7h/SwjVjnfmYoDKQZ9nGhnAI17ZRJEVYnVPdujBF6/hHFTg/OYQrCc1
	+RuB3uKQ3Q5w0Q2HsXVzUt0ZPPxi1Rljjz9pPTl5xPQMdZRQwTnQkcV+M5ZJjLYXjHQAQQSl/14
	pIl5UeZC/ExYAq0fnzIrSoCG34OmDjGtETInIzE/bKZDYJw4dV0HbMua+m9ithP7clCEE5Cj85a
	e9eJw3hj37+Nu04SnhGDUTcw82Wz4QrQrG4nB1i4s2RJKOlj8oslT61D4mjpWGpoVEqsLWJGlUd
	WHszU+UayMkaZ4p/5AhhJmAVGYkGrcWfVo9+fwSdv5/6gdIHgQ==
X-Received: by 2002:a05:6000:288f:b0:4f1:3e1b:1d67 with SMTP id ffacd0b85a97d-4f13e1b1ed5mr5181361f8f.21.1798024862984;
        Wed, 23 Dec 2026 03:21:02 -0800 (PST)
Received: from localhost ([2a01:599:10c:ecfb:f84:9f08:f260:ccfa])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4f134464036sm8873044f8f.10.2026.12.23.03.21.01
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 03:21:02 -0800 (PST)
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
Subject: [PATCH] docs: iio: Link to the hwmon documentation
Date: Wed, 23 Dec 2026 12:20:12 +0100
Message-ID: <20261223112013.46640-1-cscidev001@gmail.com>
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

Link both mentions of hwmon in the IIO introduction to the hardware
monitoring documentation. Rewrap the paragraph to keep the source lines
within 80 columns.

I proposed the links and chose the final line breaks. I used an LLM to
interpret the kernel's submission guidelines, suggest the Sphinx link
syntax, and draft the commit message.

Assisted-by: LLM
Signed-off-by: Jared Frazier <cscidev001@gmail.com>
---
 Documentation/driver-api/iio/intro.rst | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/Documentation/driver-api/iio/intro.rst b/Documentation/driver-api/iio/intro.rst
index 3653fbd57069..6787c3706e4e 100644
--- a/Documentation/driver-api/iio/intro.rst
+++ b/Documentation/driver-api/iio/intro.rst
@@ -7,10 +7,11 @@ Introduction
 The main purpose of the Industrial I/O subsystem (IIO) is to provide support
 for devices that in some sense perform either
 analog-to-digital conversion (ADC) or digital-to-analog conversion (DAC)
-or both. The aim is to fill the gap between the somewhat similar hwmon and
-:doc:`input <../input>` subsystems. Hwmon is directed at low sample rate
-sensors used to monitor and control the system itself, like fan speed control
-or temperature measurement. :doc:`Input <../input>` is, as its name suggests,
+or both. The aim is to fill the gap between the somewhat similar
+:doc:`hwmon <../../hwmon/index>` and :doc:`input <../input>` subsystems.
+:doc:`Hwmon <../../hwmon/index>` is directed at low sample rate sensors used to
+monitor and control the system itself, like fan speed control or temperature
+measurement. :doc:`Input <../input>` is, as its name suggests,
 focused on human interaction input devices (keyboard, mouse, touchscreen).
 In some cases there is considerable overlap between these and IIO.
 
-- 
2.53.0

