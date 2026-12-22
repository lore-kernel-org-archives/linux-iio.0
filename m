Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932509;
	b=aKekaTjv+RGFJ8gk0qEYGKxoyhyl8jI2jHSr9Mal22rTgpUH1mSBHf2B44JuvX1sWyHA
	 4t0+GGSquTNd8wVvnNiIDlfJCqpzsS8c6F86QNhiFEbJmuS4sRMAR9z1T2hZlwaWjonux
	 NQHPmp8cWGu26/OhKu5hQi9kj8sFYeKDfjokc2JvYs6tTRUYH2w1FN11Yv2VbmRiXfat/
	 9DR+VFfsrM5SmtSQO3DVNK+/TWbeI6wFY9bSYD7bC+KZqaAw/NLqp66Xw4upleOgEl+RE
	 BCTpnvZINqG/eTI/n92H/2kcWRAztJ72sl3xR9lPwgk8G7+9chRDJiyqa0EfNFxxxMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
	b=faVFazUt6yMjwU6hNT04P8brHy7jrNVtWL/QB3Ymo+Sl4fCMiw7HYh9e2dlN+SmXCFbI
	 KRjoW9rN+KgNzp9E3Tp7gHAPHT85t9K9IuVIjyZDT9LorhBJP/vkWg81X9RWzZw9Ngw15
	 /f+wExfyc4szlM8wzNV7dLs/E5zZyjV5opTNokr7Bqc0rDO6zIfk17oX27GkVK4GjxigA
	 h9FkBx2SgXYATyb9ZQhvE5V2naoq2t3WuZz2C1L2RDF3uYF8TM4W70HUBIfwC8rX8THvy
	 mcludMW/26l5CQWniHPrxnpGlQmou+0BdUzWuxuTxUZQqa/D6ePSC+05EiPhVeOqllw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTKZJno;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 406E9606A333
	for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 09:41:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 406E9606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AUTKZJno
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bd8d604435so5161765e9.3
        for <linux-iio@vger.kernel.org>; Tue, 22 Dec 2026 01:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797932507; x=1798537307; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
        b=AUTKZJno2vuvfELfK49FzNdWWEYk/vuSneRhNmUAICKphKE+0dI6CicUxpayxmbw78
         f48fpFt/aPy8VWIaoW4+16/1ce9RJ52Dnt4aMxPl4/khWLyqc7osYX3CcbFiOH4D3vp5
         icgqEy012zsQqMtE2FfOaYivVKyztvfkBsp4Coyk+vPjUnQVPJE2/LLbUYfrNQB3kwsa
         cmwX4B94+XK7ZBw+LNRYdPYXx0tzkCCYnKk9pGxnbaxU6WSiF13gEOQEE1zisju54jGK
         GiBBhXhbekJ6/fF5T5TgwR+gEUW+kOGZQ+1V+zq0t9Mp01IRjVRX/0dJlXj/o+juVCC+
         lGIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797932507; x=1798537307;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LfxhtyulVoSdJcFVeI1l4azH3nRNd91wokuxisg42vw=;
        b=RiKLwZTr2QcUJxtMAmDUuYvo30HYK0+6ceHGVn1CFDwy9FmcXs1tYZPUF3/xUPINZg
         bpJeFqsH3l5Ni2tthpOBP/c0gxIxx5+Qq+jqN+PaXtGj/Obkhx/pLZX6yQxSbnV3ETcO
         DYeIYSl2MoIIod7LWH96eDRhfbqDQvqiZKMSDKT9iHA+O9e2kb9YXaT57S+OMhry362P
         gAAq7bqiatCOLJ3S6Qecwny7eEirY6lRoMXorZ0V39+aj1JAgu3Vp/q4llhyXjO6uih3
         agtjUISnuzfn35eNliP9xXxi9+xmCHITwr1yDNLTVZI4PO04A5lwq9OlO4dN48kKMrdy
         8zsw==
X-Forwarded-Encrypted: i=1; AL+hErFjLRmO4FN1KOrUN7hABPu2B7NIdTcEBsMQZhnIennh/ATAuDWs5X/BmdJ5qviWlKF6EOv//fDe1DQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGHUXSciCFR/LKlEB7C7+uSUBm3GitiOA07Ema7QsGKsaSUJoHo
	s0Njn+EDdLQQDVo5QqLtzQ2juStQmGN56rXRgKPXXZC/XZY3vGeUl/ez
X-Gm-Gg: AZFdTZcYKzlX6YgOIjIRx7w9fdXS0b9Xzf0anDY1ah5/Wu76zTzqqHoMmmCGl2Jw+By
	mdCjklRVgA/BQ9ljlLTRKx0521f2radDBdGQyWnM4BItkAREumXRFVnQPa7fqJV9Ws/ppdeHxfW
	NKwQblp7mkDBaGR46G9O8DwD6okq3SQjwIacGalogthjM84/0D7JmqxkCwa8leurYWySSm0thFN
	1Ld82BgMOTakHQR1VyYLYpCAykVh03sg6ztV9AgMTgB0FAUsUCTRtv/4yAv4qsBFI0hy6DSwpH0
	ozeauqmiRzEvW/fA0TDsi3Jkx8lrpPkKhUl2rNYXAnaTtUkD6+GkM8pidTQgwr/L0/4IHkezhQO
	zbTQ78Fen3Z7MsGyL/gzNp2mKXSVyMSY2J7V0z14NOogY2og9F9P5qoPScF9tTBW9qJMRa7cf9h
	GC4dpYLKvQ/jtBlnVABhhQ5YgPmrgJDtRYAYfkSVGU2TFqvxxr5oZ3BCWs0vwWcn0t2wxcnlVdO
	MEycE5q6D2RpSRmIOZ8RNVbAQg9bF633L+5oeZ6DR+TGwZZbdptnpWNt47VNcB4DzNBnoSwiVlZ
	fvu0oziQG2rN7TT/8XDE2tCQhqqYuODs+0G0DtyvxQ9yqGRKo+CO8gxDbzILOf0=
X-Received: by 2002:a05:600c:c106:b0:4bd:bb06:c60a with SMTP id 5b1f17b1804b1-4bdcf8b93bemr20054125e9.7.1797932507377;
        Tue, 22 Dec 2026 01:41:47 -0800 (PST)
Received: from mbp16 ([79.112.76.191])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb1056a43sm256601495e9.14.2026.12.22.01.41.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 01:41:46 -0800 (PST)
From: =?UTF-8?q?Ignacio=20Gallegos=20S=C3=A1nchez?= <igallaecus@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux-iio@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 0/3] iio: hid-sensors: Fix the unit constants and the report interval
Date: Tue, 22 Dec 2026 10:41:20 +0100
Message-ID: <20261222094123.30757-1-igallaecus@gmail.com>
X-Mailer: git-send-email 2.56.1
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

Most of the unit constants in hid-sensor-ids.h don't match the values in
HUTRR39b, so sensors that declare those units get a scale of 1 and their
Unit Exponent is ignored. Patch 3 fixes the constants.

Patch 2 has to go before it. Once the constant for seconds is right,
sensors that declare the report interval in milliseconds, as seconds with
an exponent of -3, would get an interval 1000 times too long. Please don't
backport patch 3 without it.

Patch 1 fixes an older problem in hid-sensor-hub that is easier to hit
with patch 2. A 16-bit interval in microseconds can't hold 10 Hz, and the
value was truncated without returning an error.

The series is based on the fixes-togreg branch of iio.git, because patch 2
touches the code added by "iio: hid-sensors: Limit the poll interval when
powering on".

I tested it on 7.3.6 with the light sensor of a MacBookPro16,1, and with
virtual sensors created through uhid. Those cover lux, degrees/s, rad/s,
Gauss, m/s^2 and Pascal, and report intervals with exponents from -8 to 1,
reading and writing the sampling frequency, including values that can't be
expressed as an interval or don't fit in the field. The virtual sensors
only show that the kernel handles the descriptors as HUTRR39b describes.
The light sensor is the only real one I have.

Two things I'd like your opinion on:

- A sensor that declares lux as 0x01 or degrees/s as 0x15, the old values,
  works today and would get a scale of 1 with patch 3. They are not valid
  HID units and I haven't confirmed that any real sensor declares them, so
  I didn't keep them.

- In the base HID specification 0xe011 is cm/s^2, and table 16 of HUTRR39b
  lists m/s^2 with an exponent of 2. If a sensor declares m/s^2 that way,
  its scale goes from 1 to 100 with patch 3. I don't think that column is
  meant to be declared, because it also has 2 for lux and 5 for Pascal,
  while the lux examples use -1 for tenths of a lux and the text gives
  millibars as Pascal with an exponent of 2. There is no example for
  m/s^2, though, so I can leave that constant out if you prefer.

Commit c72dcaeaabd6 ("iio: hid-sensor: Fix scale for magnetic north
heading") fixed the same symptom for a usage that was missing from the
table.

Ignacio Gallegos Sánchez (3):
  HID: hid-sensor-hub: Reject feature values that don't fit in the field
  iio: hid-sensors: Apply the unit exponent to the report interval
  HID: hid-sensor-hub: Fix the values of the unit constants

 drivers/hid/hid-sensor-hub.c                  |  19 ++-
 .../hid-sensors/hid-sensor-attributes.c       | 109 ++++++++++--------
 .../common/hid-sensors/hid-sensor-trigger.c   |  15 +--
 include/linux/hid-sensor-ids.h                |  40 +++----
 4 files changed, 103 insertions(+), 80 deletions(-)

-- 
2.56.1

