Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796573259;
	b=WBgjeMwO5fUIEphw7bsO6IuLtXM4NTzLNjJSbgGJbFKe81xh5fNkRpG1qol0I3Y5jS7M
	 xJHMjKbmGXwU2jRpvEBotJjAOc85JqC8eHXsabbojaMgkJ/W4UDO6dR36jlmuHzj7WfYG
	 DJeh12FsZFbSPaef3/kftKSYZd5CpHpw+wuIJ/nCVq8sqZyNNCeEn42Fy8SNOvSlKiRkn
	 3rfPvp7Xsd7mzn85rRJpG00tJJc876Z/6Fw5d/6jCYaZj0N/91igAcA4wuYtzCuo4XS9B
	 b3l1g/pxrPiYLTEdaxNXn3DX5wjtUQqZ9GfOD09Vj6/4oSy4p09fUlehehMKuRtRKfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796573259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
	b=RlJ1YYDKawJ3TDbLK9plkNNUShVbGfgkmJilVnDLLzmmbVRx4xfX9PwghlegM3EEblmc
	 Ue//NgJ5c61QxpMNxGQQ+uwHNBTeRqUpHR9aRvXVBWGJF44isTy7H5k17ccFItu8HYxtN
	 JnX1W8O/j9PQQUhF5mvpFrSklXceQbcIbdHB/r+iMq/V6Qz/li+CHMmMmfC2Xkv95fU02
	 XtBHq4IrXb5qin2Br46Dai8h+dqPMbHraxuWGxL1e8aavFsZQlaOLT0Dh7BGRWLbOiU3M
	 ld8cULTgZRRaQrXef0glHMUzl+MEXIQl3x5m8HEzLk0CfGkVSWOtqwucOtb/AktY8Fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmjX9gDg;
	arc=none smtp.remote-ip=74.125.82.45
Received: from mail-dl1-f45.google.com (mail-dl1-f45.google.com [74.125.82.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 034EF606A333
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 16:07:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 034EF606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xmjX9gDg
Received: by mail-dl1-f45.google.com with SMTP id a92af1059eb24-170135e43c7so6529004c88.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 08:07:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796573257; x=1797178057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=xmjX9gDg7d2Le7ChMdpSlCRyvdqVYQ5q0iT3VK+/T/mdIpjTJeifHl9Iobrlc7MnlU
         md9pvadfTqlqjQbmtfybJqI1VucihKl85AZJAgwUywk5JXJ9zX9GP98tvVYu1QykQIb+
         +0ea/RZ2meXdLncFRpJi0X/R+V9fYe8jggARSgv+gLCtLWyquQHfA3u1amp1GZt8P4ID
         3SHqY91HA21Zsb6bau2v+bAdwm+TXyaRkNgBAUi2a+8TUa8orMsAh9Aktpymx+AFBEBu
         URi9EfeymJynzi030koq2c3EI1pBGAxL/1k9t/zZNIkxZFZepzazOlxsSfJlArOZkXPy
         Ud1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796573257; x=1797178057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=05RTy2jGWEDOc8T5CUnf9+I283lQKeV8h0K+Z+1Zcjk=;
        b=VnLsrxNkXZYO6nTGczljn7jHH75A+phhaB47aRl7HVdrgasW9ZS7Kojt/sBYmoo8Gu
         tcwFgklySoFpK3AQsfJL76r/FBE1csuG/YUnwGxYfOK+sbT+PkWZGhJQA+KO940j518x
         k3m775RdmPjMzz6HS4fOOJAkeC/cVsWr/JUU1rMqv5mE7AaN+L5HeiJ0QHhgnG9E2DYo
         Coeu+BYqdSLbYlG42Bb6b2IPV088moEH22/W6+scyxoZH8gH4PkKKlDpaiA+qIzwsc7/
         wbZivjiquhgIP1Rcmk0lw72RD1Vg0C2wKay01GGtFWCrbqqP2dDkPjHgWEfzw6zBiYhF
         eP0g==
X-Forwarded-Encrypted: i=1; AL+hErF475XHpw7/aTzIkPM9OQmbz81asYliHQjQaDFoV10XrT6dxZrsfehBI9hFUI/p67da9UKQ2wo2F/g=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Rv9/mVoEXwf9pCmqW7FK+xLgUqyXEOXCNp2iK6hnqKKXqbl3i
	CVfaOrGNy/Mi7P2RXHROt3tCiGqezhsRtgrr1ElEYsnLvX8z4+C8xQpDeKqzS6wlJcn83g==
X-Gm-Gg: AZFdTZeL8zcLWHfbXpkgqjhihpxS8uClQL0wFH3tRijOPVdoOEO/jW0S19QyiF/eh7Q
	blfXIEEHQDcO7AXifKPYT7JCvhyRPCvNT24ATTrkVZhkpysZ26deLn/wfkfMA8augNtEvp3udET
	dlPDB2q8e/mWEGPIk0KMvQtTpqxh2tRkRoDSj+9044PdM+8hU4upXqUKz0nZaHgt/W3n1rJMA3C
	S3i8HM8IYRa7LGJ05oS9uE81/iIjs4JykS2NknKnJ0fNkD0YyuZAoJC0faW44X4/y1gbDgWlsYa
	osAScDe/k7+mOI1Ltckl22FiSzeNG3PP6R1tVpW2vmctAIMoirXCuBCK5fmUiPNIiHILDaEMIuY
	x5G+phK7g2xM5CAaE9eJ6hi75mz/mxbTOgKdkdqw9TFuESuJUevb71ctp/1zXuSRBrYhKYD8GWh
	hFj3H18v745ozsfsxXZSBQA7V95YmcGCNwmf1IaTRRa0xldEFD8bOa5L1mDxH/sYUYQitaa72kA
	yEugQHGS01BR0+v1MBTnSMRbItjxCYV4Vml9WLgFbLU+gHjSAvJU+bgYieU2HQIVQ5TOr4YL/Z9
	SGbsxomxUkBBhrUtvDXvfoqaafZH/FRjup5UnV/XUOwnge8muDNdLal3ccT9mFjmysCCEpjwqzV
	i4rS4TKw1Ju3K+juZs4MxnBPMPkkIUw5+e4dlY0BBD5gPtQEWUoEh2KG1CLsfjxwt6fp4Fy2nhd
	tHAhtD3+gkJDnLtkfAJLObNJBiAhXgmaBzK90i+RWwCQ==
X-Received: by 2002:a05:7022:b191:20b0:1b3:b8a2:825d with SMTP id a92af1059eb24-1b5d705bd90mr8362613c88.3.1796573257097;
        Sun, 06 Dec 2026 08:07:37 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d644109esm30491798c88.8.2026.12.06.08.07.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 08:07:36 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 3/3] iio: proximity: sx9360: reject fractional event values
Date: Sun,  6 Dec 2026 21:37:18 +0530
Message-ID: <20261206160718.219937-4-kapoorarnav43@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206160718.219937-1-kapoorarnav43@gmail.com>
References: <20261206160718.219937-1-kapoorarnav43@gmail.com>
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

sx9360_write_event_val() ignores val2. The threshold, period and hysteresis
are all integers and are read back as IIO_VAL_INT, but the core parses
writes as IIO_VAL_INT_PLUS_MICRO, so a write like 1.5 is silently stored
as 1 and -0.999999 is taken as 0.

Return -ERANGE when val2 is not zero.

Suggested-by: Jonathan Cameron <jic23@kernel.org>
Fixes: 1cdb4c47f7f5 ("iio:proximity:sx9360: Add sx9360 support")
Signed-off-by: Arnav Kapoor <kapoorarnav43@gmail.com>
---
 drivers/iio/proximity/sx9360.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/iio/proximity/sx9360.c b/drivers/iio/proximity/sx9360.c
index b50bdc293934..c2bbb9d0599d 100644
--- a/drivers/iio/proximity/sx9360.c
+++ b/drivers/iio/proximity/sx9360.c
@@ -599,6 +599,10 @@ static int sx9360_write_event_val(struct iio_dev *indio_dev,
 	if (chan->type != IIO_PROXIMITY)
 		return -EINVAL;
 
+	/* All event values are integers */
+	if (val2 != 0)
+		return -ERANGE;
+
 	switch (info) {
 	case IIO_EV_INFO_VALUE:
 		return sx9360_write_thresh(data, val);
-- 
2.53.0

