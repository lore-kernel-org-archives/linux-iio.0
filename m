Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401932;
	b=y8utwGvQhyqyBhOfQzOz0cEZeThJznkHQXq1MaC0yFfvZloXkyazmqOZOCg86Ew9tNfP
	 tts9e82eK5CwnqvOQ7OvKM0BiJx11fHORX9gcJuJ3kyt9AX2auTPOylVPSA3TwOBnr+8I
	 rRKWx0v0OMb0g2t9FdUqQCQhCmc7KUljL6FEOjac0E09is6fVxF6llsrgRZewh6Po5lP5
	 HXsvHBxp3DNPw1SI6QV51bR1zH60bed/j9Tx/4CNE94zkHai+4dbEHXxHkIRGDdrUb2ES
	 beJvgIllZrsRnl8Kb12/xEmPX5+buHbN8XUp+7lKSn1C5VMqssQ9AS82NZRsBJSvXMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401932;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wHmO2IoAwbFjsErhe5XBE2TKV29GwDrZQY+L/2d8oSQ=;
	b=sRsUqFoQQq2aRRGzdCYtl1Ad1gohKJZQ3hi8SjAdnGGYwMs2nQco6O/dSMKmUS5TvcWH
	 gP9NiT7zLmcOxOLrayOWCkI5bF3mY+jNlzGP8n69H21TjSqLzvSqenDmOwSWxY7xMdpV5
	 FPDYlv5dXS9bSDonxG0ugMdUyEtWZGUou8FaZAl4ot0i/ZaVTVJ+/KkWe/fJEdO3JzgU/
	 rAuqQjhata48opnYpsTGDkcfkulWUwBkUe6NmOhzm5xTiDWqIPoOh9E0PsGG+iJIOoA4S
	 bAL4Q6dP4hNou7s//4j5K4g2nojJkkx1R8wusOJa2N5fGG3PjNSTj8oc7o6NaTKDZnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="jod/wT/U";
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C3A6606A322
	for <linux-iio@vger.kernel.org>; Fri,  4 Dec 2026 16:32:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C3A6606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jod/wT/U
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-3282db206d3so81905eec.0
        for <linux-iio@vger.kernel.org>; Fri, 04 Dec 2026 08:32:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796401930; x=1797006730; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wHmO2IoAwbFjsErhe5XBE2TKV29GwDrZQY+L/2d8oSQ=;
        b=jod/wT/UIUzRtQFShX4Ly/y9PQjRTGnxIJEO5fINwVUC1rZCiy2rFzfQ6WXN8gdWpi
         adU+FXnKyQFLs1V8UlK0e/7G0rTzAmPeLJ+htKunyL+bV6soOWbAiqTpZCk2Qp8oU5bO
         M5tj6bhFKj3hltn/dU1uEJcKvbFu/YvXB6nmwxi0oCs/+xSnmWQeTXgmGlrgq/+/hzUS
         yVDzB6dLfl3hsooEETpcSUkvGRfQLvid2HrbrF7fha/CGrNynEyh9+o3hDPM6Yr5EosX
         LqaV9t5kioPWahaCUZG/uCMeYQHWuafBBx7//gRTeW4v55N/cOLGmd71PG8CHn+d758C
         CVpA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401930; x=1797006730;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wHmO2IoAwbFjsErhe5XBE2TKV29GwDrZQY+L/2d8oSQ=;
        b=tB3CxjZ+7dVgLTx31646TVS2DX4WS4j9mZ4I1aLrGQ/9KdXwH469iCa1ejDkCAQ+Ji
         lCmMtNaKKZpq8ChCysmQeVFnlUuHh3z6FSQ+W/W1Iedg5QVnDxaybdKhkO0xynSUyvq3
         g9DL6jlygeV+5akQVpFCM6S1pl6FQNfS7xbrSIda5qO1RQfz2Eiab3tVi8224XMmiDdP
         a5YVYc9ubh/584abACoxBUtJRrlmBVHHlyCV45ES5B/hAxZO541Bbku5ro7szjQn2Aoq
         OlvsIQvwdUWU8pXsKJomqbFEqi9U19ICxyTsjvmyp9QwEy1NG8Q9lDgu5NhcdhHIwgJO
         3yog==
X-Forwarded-Encrypted: i=1; AL+hErGPBQ8keDUMltH9S5eJnbGvTHhXMN3Y/q4X8QFKCm6WgE5Y5EpUM9P5OP4b5lyIJHytn1YOCvOU30E=@vger.kernel.org
X-Gm-Message-State: AB4q+uHJDqFtjhqNh5qecGnEdamUkX1RYNuKrZmeb5d1tOgVtyfoGrMh
	Kk8qFo2ZXurokjcEDRDVEwZtG1pbGEl1xbC9UFOiWN3mjgbSoVWJS2IL
X-Gm-Gg: AZFdTZdKjXx9i/KqDoq2cIsOMNBJ1w1amjuf55HXNtkFC8o4pavvio1Ft7XRn7nbhOI
	y8Mwo9Be2J2B+MRTZRUmJk6Hp/NPeSv7CWAYyby+4Fvipno3ZSStEb11U+X1SCzDmSx14wqvLDX
	wSPb4SoonOJbFk2GP6SEsrfHMrH0ajvu8gBTY7eJpYk+W/Sew2l6AqChrDu0vlYMsc6mYT983dx
	3WYo3sSFj1iYvzRg+deuPocuqjT87rzN1a61xSFDKDgabvyiIlEHAcU+AUa5jAdgktqgcq2c9dQ
	BvLPP2rwoIHIE8qcYt9ZwCoRCIVoPKDi3VnwgVzZl9Z+Uj/KIAfLOLzD+nlds8nNa6FJmCdwR7S
	vPW/PkEOf24r5IQeNNxnSSODvzYJwFxjjvF3ooKhTNceXxL6RWbzyBo8pko1B8KbGm+fK+YSmCw
	fLfwbo4Aa0/k/2JOSO+aLJ6X3u3Oh5upElLRLNnPUMrSwGrAPmskbxcSPKgr7POBpl/nqdxD0kh
	o7UFazV3k4Kb5ULEzy3+okvMrurZavw0mkMJ17vQElFlJ3jxfInVjoLU0ZDEzsYeroTa1QcqBsO
	jGRhUYzVoojAc4XpGx7MySwiV+Db/ISFndVVRutDILtnXs+vd49T0jwkIcT4BQjTcPGpHbZUqRh
	cV0YPhjFH6tniHBGWhYasONTEEtDckEGHHylg7+/U0jsqvNTWyvtORz0qjE7NsAT+XZlrKz8or4
	PHjkSIJ3rD1oP67gpnvbx6vsxAAyD9gcpH47gkVbJ2MQ==
X-Received: by 2002:a05:7301:4307:b0:386:e4ce:7524 with SMTP id 5a478bee46e88-38752199bd4mr2268834eec.36.1796401930140;
        Fri, 04 Dec 2026 08:32:10 -0800 (PST)
Received: from kapoor.iiserb.ac.in ([203.18.51.239])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521e5e7dsm10070507eec.19.2026.12.04.08.32.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 08:32:09 -0800 (PST)
From: Arnav Kapoor <kapoorarnav43@gmail.com>
To: Jonathan Cameron <jic23@kernel.org>
Cc: David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>,
	Andy Shevchenko <andriy.shevchenko@intel.com>,
	Gwendal Grignou <gwendal@chromium.org>,
	Stephen Boyd <swboyd@chromium.org>,
	linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH 0/3] iio: proximity: sx93xx: reject fractional event values
Date: Fri,  4 Dec 2026 22:01:55 +0530
Message-ID: <20261204163201.924347-1-kapoorarnav43@gmail.com>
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

sx9310, sx9324 and sx9360 ignore val2 in write_event_val(). All their
event values (threshold, period, hysteresis) are integers and read back
as IIO_VAL_INT, but writes are parsed as IIO_VAL_INT_PLUS_MICRO, so 1.5
is stored as 1 and -0.999999 is accepted as 0. Each patch returns
-EINVAL for a non-zero val2, once at the top of the callback, so it
covers every event value and not only the hysteresis.

This is the follow-up Jonathan suggested on v3 of the gain/threshold
series:
https://lore.kernel.org/all/20261128115534.558478-1-kapoorarnav43@gmail.com/
It applies on its own on the current iio testing and also merges
cleanly with v4 of that series.

Compile-tested only (W=1 for every patch, checkpatch --strict clean); I
don't have SX93xx hardware.

Arnav Kapoor (3):
  iio: proximity: sx9310: reject fractional event values
  iio: proximity: sx9324: reject fractional event values
  iio: proximity: sx9360: reject fractional event values

 drivers/iio/proximity/sx9310.c | 4 ++++
 drivers/iio/proximity/sx9324.c | 4 ++++
 drivers/iio/proximity/sx9360.c | 4 ++++
 3 files changed, 12 insertions(+)


base-commit: fba506008a5b548ad2708bc2765a039cb00a47ab
-- 
2.53.0

