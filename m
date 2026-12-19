Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797698483;
	b=DARmdfcZ1qgUM08WqydHc++2l7cQBCRdJ6uXy3etZFq48R1Vo+4fSjULIcO0NjLgFZ/G
	 YVOwLFPTxXv1bTjyFSnVuxZAxriwzEVXKxXnHuvOphROxoEpx4EgabBtgTG/F2Z06GSYm
	 BmwLRNf5A4E53FEZiwEQEZ+g4AuLohEcRwx3HG3sz+1yTIBZoIf0NpuyCkqd647YMC2h/
	 hVgAvJfkK7lc9exO1zMjbmw9cvZ1byRo8LbtMOaC1vdX3oSXpOv5Wj5og0CvFgIFwydCP
	 8AJg8bwTF92NihfJZyXIAunAqBb4pNGPSg/dds+DvOItWVLAeYJzw77bYaQe1iCy64g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797698483;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=IivmnlWNc/8WDh2ekPdc6bpivIdOC0DtIDgmrrx/ds4=;
	b=sttJNej717b9hpDVzWB8eaS0IlDyJ+zGY8QSfTI25CNkpG0vevmliDaOfKyUZ/L4grIZ
	 r/7zjQzlUOVgDcvScO/QCxyC/guLi61J2p7TCg3TB/M/gSrMchsEzJVgtx+1BqituviU8
	 EarjWS3jPe75Rr9Yma+1HI3FbGrmz3PKSwSPBkf7Ef2CVPJFKfRrrbyhi6f7h7aMJMrfF
	 xEvwPho6kQAdrL6MJKDxUMKkXDUCmupwmWgWpumAwIbNc7glNzmdRB3W7LI79ApnGucla
	 l0PQF7xiV6MWqecfkw2nLdD7IQTpzCvPzsPiJST5kJHe2m1iaISSMlIx4NmzrJ8Fs7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RuIKJjAp;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21668606A33B
	for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:41:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21668606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RuIKJjAp
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-33fb4680717so5455183eec.1
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 08:41:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797698482; x=1798303282; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=IivmnlWNc/8WDh2ekPdc6bpivIdOC0DtIDgmrrx/ds4=;
        b=RuIKJjApYBm7zwae19HUeKctdCoiLKnoNgRQ3HfurJ2PHRDVxsZ8YHGFsoJ+jp59Fu
         pdXoUHzbaOLmLpPqsrAhNeYCi/+WNK1JutGBn55q2b0OiVBto4KKDS5S6IiDjoUpDubk
         Mt6Hq32s81X088VxJ1+xeSAKx+d6jYwr7sFu3YxcMQCHhuMFpz3CKKKvjaXe7jQ6HY5N
         JUZoVjYNZA8PDLKBbX2ULuAbO8AJbtfNk9GWshIKDLvyK1rNlbsWxW6BBOGXO8/Gof4U
         o1DXTOwZTzy68GIT7en4WmIhR/wIoZ7Xi5IeYWtJ7TZA6Gr0YRaWQjJgQbw01lpO6h0+
         hHug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797698482; x=1798303282;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=IivmnlWNc/8WDh2ekPdc6bpivIdOC0DtIDgmrrx/ds4=;
        b=liHFH/9k8XCOpWPM4GmHiT8uB/YUPoTcepeGsV+bRMwizog3DMqWZY3VCupRv0Pud0
         i0wSL9Kdfc1k+Q9nAlAR8fz5HHr+1kdutQnmnQrDBFRjmsSQZRh8dR/CWlTpiYVB/sJa
         jkMKCOczE+Ebmk/dv8zFnGVLxZLO2CypZ9XGFPAJ7MyoEKWphy4APThax6Q13lU7TYMJ
         lwUK8tblsZRTjozBwLKeMczY43hkQnMuH7ZxHhZunGjh7HU3+EzEddLa4/O1LkKsWKnR
         6MpGjNvGh2ThKFGegOp05m6rALf6fzh1vkMj8VmiXq66kX1EryAud4Hrm1H/YKsZZBPr
         UzIw==
X-Forwarded-Encrypted: i=1; AL+hErG7ewkF9kOH/SD1at+oHO54I7pQ9rohpf46IMY0Iu9HXsVv/OcOu6hBo1HYy30mclyb0rVZSz1H/LM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFNsk0CKUDDMcpFlo+BiF/zp7kOXxSFAt6ZamvvElD3IRq2i/cv
	UQkUCfDS3w6QH/hAOoAB4MJMVRjHkIHyxZEJEU1rGozxcNBuIpibVlsXpvtuDQ==
X-Gm-Gg: AZFdTZcC+YLCjIFEH/5tTfssstotKuCp+K6CGivYPTyWSI8biCuKSVrXllK49VM6EDw
	NKnyC/YaFA1vXKwzygESnQ9B9cPEujaOjp+86FDeSvVUL0tGHAjDrPmK5ZjQXp7BUajJgVeIhEo
	5dzcVhJAsS+X8TgRqUfIeLqvvLuovJMhWGLo47qpha0NmW6b5GylAan+6OqfqVjePq0JWSPoW5y
	sO7MQMPfLAkGEFK4WAggR9U5om8G2Uu9oUVkBCg8gEL5TmI7I61ou5r1KFIwPJq1mzKAZqZ1yMx
	NuFYayFLnO4bBCxV8iXzCqv+tloEvWTeIjjYwwWUAuQuh8GZvP4AuMWRRAAZQ3s7191PAnbhDBS
	OjfHL5KqjZSd71rJmTcxDtOHA75ToVgWsrRapmnJE3Nx7Dt3EGwrTYNh44Q24jpSZz4A/Lq+PGT
	qvtfVuISh2U1zGbZOTNhHKHwIUiYCu5ML03xRoG2qABR7tq1sCJp5jAOrNnYEqrOvjYoP64zQEW
	wdgU1gU8EzJsXGLtGwoIF9DKci3ythwzgHlr3Jqbl8zBm0uj6yfRTXkiOmoWrl09HRxPqfx6oVI
	7JXd6d6BCTUTPMmUFXOEhelYlZNFpAuoccwzQQoHhBamWnMGm9tvJuNInKuO0VU1iUKmI433/Sw
	V/xvNjFg=
X-Received: by 2002:a05:7300:8cac:b0:38a:4c47:feca with SMTP id 5a478bee46e88-38a9a371c00mr3248970eec.16.1797698482073;
        Sat, 19 Dec 2026 08:41:22 -0800 (PST)
Received: from vineet-kernel.. ([106.51.245.14])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm7425015eec.20.2026.12.19.08.41.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 08:41:21 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	linux@analog.com,
	linux-iio@vger.kernel.org,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH 0/2] iio: adc: ad7124: fix divisions by zero in sysfs writes
Date: Sat, 19 Dec 2026 16:40:52 +0000
Message-ID: <20261219164054.155340-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Two fixes for the ad7124 driver. Both are divisions by zero that a write to a
sysfs attribute can trigger:

 1/2: writing 0, 0.0 or a negative value to the scale attribute
 2/2: writing a very small (0.000001) or very large (33554432)
      sampling_frequency

Testing: there is no AD7124 hardware here, so I ran the real driver in QEMU
(arm64, KASAN + UBSAN_DIV_ZERO) behind a small fake SPI controller that
emulates the registers the driver uses during probe. The before/after output is
in the notes of each patch. The fake controller is a test harness only and is
not part of this series.

Vineet Thakran (2):
  iio: adc: ad7124: reject a zero scale value
  iio: adc: ad7124: do not divide by a zero or wrapped sampling
    frequency divisor

 drivers/iio/adc/ad7124.c | 11 +++++++----
 1 file changed, 7 insertions(+), 4 deletions(-)

-- 
2.43.0

