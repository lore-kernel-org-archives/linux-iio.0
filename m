Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796551422;
	b=ijZPAmkHOdhnK0D73Zad1iI0PdhcixDkz5l6MHZ+BBua/gF9Ci23Njw+/GYyANKaYOJo
	 G20I+Eld656ue8TJQUNX2IOYl8iZJhA12OFt/6X5XMGtSgqUmZTc22UPZ/dcNeLISzxD4
	 nzM/+7vQqs02NyTNnv4uOwxBD3eyy3RlwZ3tIBvtWj31olQc+EZsQDhqhgJBbgTMeMwsR
	 obP/hxWCSC7uK2aI57UZMv2peBqj6zM9+FQ40e7gIsbY5D0G5E6G7ldInlfsF3dIGK2m1
	 +telaAppucILq4vTEkxY7MMBl+zTmkHXf27KhQBpMB2AykzzrUdxlY0o9gE/p2gK0+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796551422;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
	b=434SEw4awnRzRHoNVDpp1zPuoKkSPC8s2ieT4my1o1227jE07ZQCL1zAZN/uWDhuCXHW
	 zYPHHuzi0mPOSUp44Z6gIjwziqg3W3lQ5fP7kFvOO7Lnkpkz0o6ZzVacEsjxigu8Z4VTc
	 O6yw8Fs09zV2pcD5JzCEPs8i+mfDNTFzCCpDN9vR9PX1YHOYg+UVgE9s+uAl/IgX4U/F6
	 ulXubBvXrSGELRSikBcgtGoGvNJqQc/U7bdsMcxWmZfcgV/FbPn5dDgioYjGpuAinAoON
	 C8wETrQR00MDVS0b8trBG+PngJr6VBRnZZSkayyWdP7ORh0sJ7bXd80nQ0PzHqqxJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHxWYHwz;
	arc=none smtp.remote-ip=209.85.167.46
Received: from mail-lf1-f46.google.com (mail-lf1-f46.google.com [209.85.167.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C8A8606A321
	for <linux-iio@vger.kernel.org>; Sun,  6 Dec 2026 10:03:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C8A8606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GHxWYHwz
Received: by mail-lf1-f46.google.com with SMTP id 2adb3069b0e04-5c335ff461aso1063260e87.0
        for <linux-iio@vger.kernel.org>; Sun, 06 Dec 2026 02:03:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796551420; x=1797156220; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=GHxWYHwzC4kmP/DyXDP5wlfYsTf5FKEhVGsqP5YGpkx6dL4C8FGo7JjgSxSitTKjVY
         EkrOs+xFyMcDPsmZ/cT92TJsWChQTZOCX0MgxHeNewfwcOmRIEJJTBz4FdOu0VYxnlW1
         ZvL/GZdmiv26OPpk4sx5HsNXz8nj5iSeGqYyn+Lg/22La99SNh23O3a0VpJGrUBbnciT
         KxBv1t6Dz7JywGZf5hjCOJ5ydr+9y/uMy1o8NN8tYqF2mjmPgK+gGWxkYw5JwboYG4gH
         yPXrMmfqQkXyztInFuffqSuBHkRgaXDimFr1q8TFlt5+0o7eSELgyjtJE/zwAqXUpTFm
         H2LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796551420; x=1797156220;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=EiQpDNwtBjdPgJjaGLokavD7iH18VJX40LJFkF9A6NY=;
        b=1GzL49ZeCegTgY7amAQsa98Ue2zieFUxBMgCRe6TLDZZLgzhrrIu4mZQsWPsshbE3C
         uq4nK0djPLH3L7TYOV/+5FCyX0T7tWMCutn7g4P+WmkWqXAoiv4W7LrmfydG6obnj933
         p7cOOulzPOMlTlTHOVSN90ETZv+65PfcTKuZMEo512STsinihZ5bigz0sEFjB7dGMntN
         tODF/QamruLNhrG9Zo5PnqyAB4K+uoYrlOAfBGIrZo7lAjAunQJryl7JTtbUl3WE+ATD
         icGB+QU4YzyuxMuyWABzDJPHfdZMHWVYKX3bD9wsAMVnG/PIUU+T1veFc5xQ1e1jSM6E
         h4KQ==
X-Forwarded-Encrypted: i=1; AL+hErGK0+V6MSuC5gVd+QkwLNKQYBE/qpP+oDXr+ZZ7WZpgRe8AqDXwNKOIL7dDW9HaD4ykorfEgoiXGEA=@vger.kernel.org
X-Gm-Message-State: AB4q+uHWR7uDbBXNmct87PE0pECMFMbgVjVw7cntNBoKVdfMHgH2c8lX
	OstX5v435qjzAyHmJAdPmLc8JvScgm4LmRQCwErS/URer6fZJaR7C1N+
X-Gm-Gg: AZFdTZctqInbD3Tp7UTXfU2pqmivtClHZjCXtRpbvm3ogiuzcl/u99a/q/HE1qaKWvR
	1SRXnTNrmS3lsNJKq5a+TBy8rtQHLQ6vl1xtSzK+gW7f8wXwmxPlBNxT2ZFcnkYRrzuGdtnT88b
	fQZBagfdSqQlB8gMVERo/lNxfa7YwvnyGi6Yfz8xbermnEHx1DzLGNUjcHgyCWGT2uUUvfezvIA
	sEo8wrkeGm4BCiBcPWYU4OzHhtu0UNBzL7qpXX9TgUJ2a74lNIoOgUiRfoF8wbOYQ48iJkMvMmu
	bbUwse0ab8CtQEzC5Ub6EafFvQccvnQwi/6YoKUrY43uwuQiF875bA9nnyBf5g1yVFs8WLOSbi5
	nn6KIkm++eu+bv4waxKMgz19pQN4qK2FUEd9sNQR5PSWalZF6cMiTe3umEyENwz8Y96KsbpElPf
	4Y1TOEeD3pKWic+wGnxLwCoTnJodT92BynUmNTTZJY7/LQ3OX7QTpnkBlKbjVx8eaMVJ2MAmduI
	LbvXEY4m2g+rKnpOlLdA/90Yl26XPu/jeBIBMXDi1bW82CH+3FVAlLJH1mKMBxpjgu+96UN6epw
	jGNcO6eva4e45GReFzLpnLAVvh5m1ByWABs0+pJ7t9MP3KYI8h5RrMEpn6VEgdr9v7bixr2QPsf
	TxvVKiOPBa1TSqZySmA==
X-Received: by 2002:a05:6512:1045:b0:5c3:7a30:ae30 with SMTP id 2adb3069b0e04-5c38616de8emr2004956e87.15.1796551420340;
        Sun, 06 Dec 2026 02:03:40 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3849a69fbsm2223243e87.10.2026.12.06.02.03.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 06 Dec 2026 02:03:40 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Jonathan Cameron <jic23@kernel.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Lucas Stankus <lucas.p.stankus@gmail.com>,
	Marcelo Schmitt <marcelo.schmitt@analog.com>,
	Michael Hennerich <Michael.Hennerich@analog.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Petre Rodan <petre.rodan@subdimension.ro>,
	Randy Dunlap <rdunlap@infradead.org>,
	Shuah Khan <skhan@linuxfoundation.org>
Cc: linux@analog.com,
	linux-doc@vger.kernel.org,
	linux-iio@vger.kernel.org,
	Rupesh Majhi <zoone.rupert@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v4 5/7] iio: accel: bma220: use iio_access_debugfs_regmap_reg()
Date: Sun,  6 Dec 2026 12:03:24 +0200
Message-ID: <20261206100326.45569-6-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261206100326.45569-1-zoone.rupert@gmail.com>
References: <20261206100326.45569-1-zoone.rupert@gmail.com>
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

The debugfs callback only reads or writes the regmap of the parent
device, which is what the core helper does.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Tested-by: Petre Rodan <petre.rodan@subdimension.ro>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/accel/bma220_core.c | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/drivers/iio/accel/bma220_core.c b/drivers/iio/accel/bma220_core.c
index 23eff578158c..4c595177688a 100644
--- a/drivers/iio/accel/bma220_core.c
+++ b/drivers/iio/accel/bma220_core.c
@@ -369,21 +369,11 @@ static int bma220_read_avail(struct iio_dev *indio_dev,
 	}
 }
 
-static int bma220_reg_access(struct iio_dev *indio_dev, unsigned int reg,
-			     unsigned int writeval, unsigned int *readval)
-{
-	struct bma220_data *data = iio_priv(indio_dev);
-
-	if (readval)
-		return regmap_read(data->regmap, reg, readval);
-	return regmap_write(data->regmap, reg, writeval);
-}
-
 static const struct iio_info bma220_info = {
 	.read_raw		= bma220_read_raw,
 	.write_raw		= bma220_write_raw,
 	.read_avail		= bma220_read_avail,
-	.debugfs_reg_access	= &bma220_reg_access,
+	.debugfs_reg_access	= iio_access_debugfs_regmap_reg,
 };
 
 static int bma220_reset(struct bma220_data *data, bool up)
-- 
2.43.0

