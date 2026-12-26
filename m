Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798324051;
	b=OhKHtKbI4aAs77hU+rOe/8+YD7J33+IjpoE88JDSQF06965tbxdZF03yx9Zag+N+hD54
	 K5wRs8nG7MxT3pMGpRpV0YuQZGn3S1uwQXJmXjMVUapV/pgj2B9fzBWNr6xtcosbXnrdI
	 1rlX5woN/tg7/Z3KUuxjQLNs34MIiCnahmzo8Pxmj0fzKOj9XrCKzwGB1R7ugg3arhHIi
	 mPin8yDCwOjsn7OduUMJuMTf63hI+ergZbQM3HExGxWXeiknUUl520CXoc5tGHB3LIBaP
	 lUN3xJJ5pXQ4hTRhXU226I0g5Z3P3W+PQENEj+Wu4BOq7vfUeKNSfBvNUHWaZvKbmxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798324051;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=1cHWaplG2BrRgHA7HaBRf58NvbtnRbDp2AZe6T+fb6A=;
	b=WxolBo/mDEhWqTiMtqj1WA2jTbNpjFCnz+UA/kHJprnYnsXLzLNPOeMyAVX3Jr3oMZvm
	 n538LPJZYeDUbL1rEYfetXbclgjewQQL3xgoZaxD39HXoEE9kxCPai9pAAZ9ga4eiMEtd
	 njplbM1Jp6T0xKa+8jNclLl7ywXZmCwllnbArIAi01xPLD7o/79mBai4rVKZX9merwZjG
	 ijw4SRsxAiXEsCf8sHzcEAb/6CWNRJV9hUV3JBwYRzFuPCRBAY46WEeKJX77YJjg8deRZ
	 +hn23CUKeAUSg1vEzM3RbP13USd9SD/A6WhfCwfxGaKo+Paz11Kh2iX7LIypBhSmB6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ve8J3jYk;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60733606A31A
	for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 22:27:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60733606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ve8J3jYk
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so39900375e9.1
        for <linux-iio@vger.kernel.org>; Sat, 26 Dec 2026 14:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798324050; x=1798928850; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=1cHWaplG2BrRgHA7HaBRf58NvbtnRbDp2AZe6T+fb6A=;
        b=Ve8J3jYkRbk0GjpWriJZ9P+unWpXmW7JetCXH57EHymvVxpg6aWXAf1ncNLjE5+cyO
         HhMsu67Jc5sR3QGjT3BqyckN8orvDfCnNIARw3zic1AYM+y9c3hwS6/x870fE8nIfbkP
         l14SHJaK48SD1iOR0KJseJPlefoUPwvjw4aETx/J9GkJV7oJYEIR5e4KsQrUPw2vuuoe
         +VB9mgEJtn4BiiVThKn/Tt3TqXesQ/VbtvUf/6CmvxQ5b09i1IE4lFoWlRh9N64FHBRW
         KzE1aJYW+Zwym9MjDSj/dsg/i5653V3KcDba9/zOFZ2HgdHdb+ja/G57HMj4/Gi8UwF2
         BVnw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798324050; x=1798928850;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1cHWaplG2BrRgHA7HaBRf58NvbtnRbDp2AZe6T+fb6A=;
        b=azuurqqS8LqKv3fHjNZZSWKtOmgvAVDmJkfydo1ph08hmmHsSR10hGXhlh911yT8x3
         x3y/RgrbnwWmirrCFtaQQDioyCU1ZR5IbCIoT9HECeV896hz7Z2Y3eE32x+DCbjuhZtA
         efzi4WTqVeVNccqDndNXpusEB7HbOJtsxaujP4CQ1Ng3Q3K3+6xnEUCqx1pB0eDsVgTf
         i5m3bpbPQMclh3F5utFLbI8/afSrCsVm4+zphZT4KtitiGsOoIYIFqZ2Y1Jp4HnWJR7a
         sB9Tqa0Qma/gknS5OG/+RBJ4DFleVt6XfJX3v+Vq71kxAJld7KW9A37oHXmg2sKm75ZH
         7WuQ==
X-Gm-Message-State: AB4q+uF0PIVUA5qiFl9+H5F31eck4wNsYyTGnACDu1V0XLS7SDYF/coq
	mllxhEt0xV50jISKA5afZhvvY5sedX/R2Zru/swvPlv0TMQbhz7BJw+E5wftyktPFCuGdQ==
X-Gm-Gg: AZFdTZdFwGd7YWmwG0TiyOkFh9x6GnC8CVSdXFcvK40Z+q7oNOB6+lBAPevVOfqzpZb
	DFNfNdX6OeTaeLV7jrUxFSyX66tZOD5+dG2JbU3W3Nrm348xiyBAlBbL7XnKya7rkn8n/LOzLUn
	vahH0AvRApwL6ELX/aJcUeD/rabwFbID9bA8e78F/dOo8IBZYeEkdJg4CqvxTsVebOh7objeOAg
	6a14PIRtpjvAI259/DmtsP5Mkh8rNgveWbUbT0kaI7bK9GWayZxxaAxOGYnrUPPX6OtzcDhcMnA
	HMbt+NhqPW5P82J1w3ESmU1M2h05NAM/YDeuT1+GlVvr3NsK82R5XJ+toiIjwS7mVX3IeKUJorR
	PBBZPEaVy3FRa5aDEA3vkYjbO2tpYPo2J6BexKt95EBNdP8CUbLCFAW4RaelRjJX9CuaFywI8RP
	gYpMZAcI83SXEGGAx0tW9fG3CSA4fmV+8hcU6vpK0KI6+a+IKaOWkLsLbwBM63Ufl8d/nNVeAQo
	G78hhRf2BnvJEEumdvKqexGtjBh8E7mxRMHVN6gqLD26DXAjf6LHiu3BOfwlr3bcu+8W5DCaPdt
	/D/haosLqdpfLyEcxjR05KgHZ1Y+/nc1hg/46C1sm1nCJYz5BrU3e7v//2Lmh3mZ7zJGUpMFPzi
	+yePUM5WwZMI09QGW4UPUoSj/gbsZaz4n/kZNqiiVXFdWRxSh1NhBdxljyFaEmShODdxlkaYUgT
	7Bb/rVmqHpTCSzsSQn8LHYD8/amBkiAYMJ8Lae+gPm5C1KmsoMaadZR4qI4/sKsjaY5GBlMcoGI
	dPo36KZqwc=
X-Received: by 2002:a05:600c:8b74:b0:4bd:8c0a:3193 with SMTP id 5b1f17b1804b1-4bdcf891579mr246612585e9.9.1798324049486;
        Sat, 26 Dec 2026 14:27:29 -0800 (PST)
Received: from istiaq-Laptop-13-AMD-Ryzen-7040Series.. (p200300f017202700693f3c7a3142e029.dip0.t-ipconnect.de. [2003:f0:1720:2700:693f:3c7a:3142:e029])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdadf61d5esm608661725e9.0.2026.12.26.14.27.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 14:27:29 -0800 (PST)
From: "Md. Istiaq" <istiaqmahbub84@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>
Cc: linux-iio@vger.kernel.org,
	linux@analog.com,
	David Lechner <dlechner@baylibre.com>,
	Andy Shevchenko <andy@kernel.org>,
	Lothar Rubusch <l.rubusch@gmail.com>
Subject: [PATCH] iio: accel: adxl345: Clamp the inactivity period to 255 seconds
Date: Sat, 26 Dec 2026 23:27:21 +0100
Message-ID: <20261226222721.51276-1-istiaqmahbub84@gmail.com>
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

The TIME_INACT register holds an 8-bit count in seconds. When support
for sub-second periods was added, the whole-second path lost its upper
limit. Writing 300 seconds now sends 44 to the device while the cached
period exposed through sysfs still reads back as 300 seconds. A request
for 256 seconds writes zero. With this value the driver silently
ignores a subsequent request to enable inactivity detection.

Restore the previous limit before passing the period to the inactivity
setter so that both the register and the cached value use the same
number of seconds. Leave the default and free-fall paths unchanged.

Fixes: f6f22950d925 ("iio: accel: adxl345: extend inactivity time for less than 1s")
Signed-off-by: Md. Istiaq <istiaqmahbub84@gmail.com>
---
Built with W=1 and tested in ARM64 QEMU with a mock I2C adapter for
ADXL345 and ADXL375. Each oversized period started at one second and
caused one TIME_INACT write of 0xff, with sysfs reporting 255 seconds.
After a 256-second request, enabling inactivity now sets INT_ENABLE
bit 3. No physical hardware was tested.

 drivers/iio/accel/adxl345_core.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/iio/accel/adxl345_core.c b/drivers/iio/accel/adxl345_core.c
index 6c9080d88..88d77b0dc 100644
--- a/drivers/iio/accel/adxl345_core.c
+++ b/drivers/iio/accel/adxl345_core.c
@@ -447,7 +447,7 @@ static int adxl345_set_inact_time(struct adxl345_state *st, u32 val_int,
 {
 	if (val_int > 0) {
 		/* Time >= 1s, inactivity */
-		return adxl345_set_inactivity_time(st, val_int);
+		return adxl345_set_inactivity_time(st, min(val_int, U8_MAX));
 	} else if (val_int == 0) {
 		if (val_fract > 0) {
 			/* Time < 1s, free-fall */

base-commit: 93204efc930bd7e1d6c4ac323e77b7d1bd856023
-- 
2.43.0

