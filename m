Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797724880;
	b=dBlKFDqVvf7MvkJERTiNWerYIg7S7X+NMnq/WREHv5yqaxiRIJx4Wv0FWCHvpaMWK27e
	 cQfOhq6wUX9E+A2r/5E+FnUGjJpAEHYDDoUA4GX2M0wNNMZJFYKut3Df0N+ScUonB6nGd
	 MTG9gCOvGgMKx2bVpTdXcih7CX8iTC90gZP2G7KL7aShCKVis6kRBPs6fj9gQiIwogWbw
	 t+7R3+O0jyKVsqxK9VaBVmkhb2OPULzm+kRBMKgTBIFDDy4USZuc0XzFrObjFhaZrEEex
	 MPIVnymITxkTR8wk52oCZUWux731I94zPvfzMjZCYzKdA0LDcTSyHLdFF+KRFBhuqDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797724880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
	b=QcnkxacZcjX1Gf2Eij/P4HWec0zwzadON/AZV4l2CPzKnnjgd87QFtALsp1fvgXtOsQ6
	 2M8hfxQQDZH0SqYT0bTILOgKP24huKHWjWTv/7wY1texRsT1p2DGLAY5AuKoCUqWWntMD
	 w52w02oEUtzHhdzOWNOf7N/ojGGMamfEzNxgfLC2PiOdzsgCn1moPFo90RBZG8ZguhZ9t
	 Y0xUooft9NEy1ADMPAiJhQYyfN54yRN9hsdUxgTh2cJLNsTAyF5nGQXvAw4r3WJVB/xuA
	 x5rItcpM1pwvrMmhUxZRwWD68uysKjkkTvuqj2W8Ya3jNXXiB5b/pPR95UK9/gFlqLA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWJOyDf1;
	arc=none smtp.remote-ip=209.85.167.54
Received: from mail-lf1-f54.google.com (mail-lf1-f54.google.com [209.85.167.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE4FD606A32F
	for <linux-iio@vger.kernel.org>; Sun, 20 Dec 2026 00:01:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE4FD606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GWJOyDf1
Received: by mail-lf1-f54.google.com with SMTP id 2adb3069b0e04-5c568849c81so1895183e87.0
        for <linux-iio@vger.kernel.org>; Sat, 19 Dec 2026 16:01:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797724878; x=1798329678; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=GWJOyDf1NaXrMghHhUUNbGnX/OusBplvcVzNsfdMGv+2lnRn36bfWK070Lom7LD7Gs
         QZPUOWK9gbuGaL33A3iIxWfmRReD/emBDL5OJO8wZ4xjozXt27FeCtJQkHOq9j4HnQIU
         w0K/EfJf1NvzpHjETHlVO3wSoRBar7Iyb2w7/XYZJjkKIgFBPJKaGbfuXpVL4s9xDz9x
         PniXAP/rGei2rPvi70pYUv3gSqyBbRCYYtEtL6LCcxIN0mQW+4gxz04kaThO73v8CtKs
         NNJA0rKBJnnhVUJUHEw3ITEv2KvPGwIV4yQl6+3bwd2NFvJbjlGAUy9Qh/SuTf1Db4sd
         weIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797724878; x=1798329678;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/qymGwMDcwN4SW+cdpK/5kWTrR0/t7YBGd3a86L+Buc=;
        b=A/LUXvTjZFgdC2MMdPNw96rfQw4SNvA0ziupJrkL0rqnlmgyIyFsW/YKO4ndTQbn25
         IA/CYi8NdJgPpS0KC363yYNyfaLA2Q44C+0t/epaKUKOTEfAUizdR0F7RhgO766c4UKp
         F5NhKHLPrwOQVpz1lk/qvv0ntpNPkogkqoqQKmAlw4zT2mYfNxFzgghYanp3qahKjn37
         9lLAhr2+GtnLfFr7RqN7BE7l3xHQ00O1Qr8sR9GJGMW1F7dvLdfHKnAlGZ3GP4J/9Wia
         x4/O7hnZYVad3GJy3WrVSVCYtfhhV3zm+1aZ8liAnXv7Xc1twardDh5dYthSvFD1O4Bg
         mmbw==
X-Forwarded-Encrypted: i=1; AL+hErHEN9JoGUrqJY6IyBxvXtznE5OYssUBWd+xwegPBjeEjkG/Q3JFT2V+9h4/uYih42ujatsozeuKvdQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGhCEBu858LyIdQnV3r+a+iutnCHwZs7BQN8QN3gSo+qIZjBLzq
	wDNxl1tMf/IWhI+a8z3TWCInG0Y1F8W4M46TpVCPtaIyJjsdZeyoXVzm
X-Gm-Gg: AZFdTZdeshWazJUqj3y6ll9mSX3cExy+n+0C546QosSx9cGTiuEOIwUuQpr7R5dOBlx
	yJOVixTRHYzfTk31oVjJMuisHtEjBPLNXpPFvokYcLiHlb8UhhhFv2+b9yyWCu3p4N7/DD0ex3I
	A90988zcSAe9PvED6kFdOrVT2sB9VMHUIMoXoW0nPmBrEvw6RV/5vfAr4GifMfW5kGDuKO3Tvca
	x6b7Oks8Q+JCvTYZ9KzimdSTvgXrW3VoIo7k2cSIUG1tQJF540m/ZbuFivIVi6WUJX9Q1W87Lsk
	VuEtGLjKnBOBviUlc6QaaAYv0PbmDlEhaIjZRMiKmIn3x1J9Rp6nTycFa0bpsmpRErprzUIBEK8
	mIcZswmi18WkIJzmlDXS5uiAvd5V+3lWEHJsAxt2AZP5pG6x742T8xRA+FGxt0uUQVTlr/xwAau
	YivhVmtCm+luDpTBFXHryF6E+hCtNTz4P7NKSS8D7dQhAu+A9a96e2QIoaQPuxlrJ79cfY7Fz2I
	dT7lexp+ReXIO86GC7eHye+ARVlBulArmiUrSBRHOUfppdF9sEjGtBH7cuoEnikzhvWzHGRhiwI
	oEDh2yhEG51/zOJzzlzjfwG3wH34Y1J2fQEtjVPXnohkfWXMIwhzxkzhu24TVJyyNgu6GbI6Cye
	LiiR/z27i+4JaVuIvX2T/XVoK8oo9ddyp+eLz1VA=
X-Received: by 2002:a05:6512:3d86:b0:5c5:69cd:6920 with SMTP id 2adb3069b0e04-5c5808a1ba6mr581406e87.5.1797724877887;
        Sat, 19 Dec 2026 16:01:17 -0800 (PST)
Received: from yantra.. (91-159-24-23.elisa-laajakaista.fi. [91.159.24.23])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea1a27asm594242e87.69.2026.12.19.16.01.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 16:01:16 -0800 (PST)
From: Rupesh Majhi <zoone.rupert@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
	Antoniu Miclaus <antoniu.miclaus@analog.com>,
	David Lechner <dlechner@baylibre.com>,
	Eddie James <eajames@linux.ibm.com>,
	Joel Stanley <joel@jms.id.au>,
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
Subject: [PATCH v6 8/8] iio: pressure: dps310: add debugfs register access
Date: Sun, 20 Dec 2026 02:00:55 +0200
Message-ID: <20261220000055.301209-9-zoone.rupert@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261220000055.301209-1-zoone.rupert@gmail.com>
References: <20261220000055.301209-1-zoone.rupert@gmail.com>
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

Expose the registers through direct_reg_access with the core regmap
helper, so the configuration and status registers can be looked at
through the driver's regmap instead of around it on the bus.

The access is not serialised with the driver beyond the regmap lock.
Reading INT_STS or a result register clears what the driver waits for,
as it would on the bus.

Reviewed-by: Nuno Sá <nuno.sa@analog.com>
Reviewed-by: Andy Shevchenko <andriy.shevchenko@intel.com>
Signed-off-by: Rupesh Majhi <zoone.rupert@gmail.com>
---
 drivers/iio/pressure/dps310.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/iio/pressure/dps310.c b/drivers/iio/pressure/dps310.c
index 52d26413b3f3..0fb96152e55c 100644
--- a/drivers/iio/pressure/dps310.c
+++ b/drivers/iio/pressure/dps310.c
@@ -1560,6 +1560,7 @@ static const struct iio_info dps310_info = {
 	.write_raw = dps310_write_raw,
 	.hwfifo_set_watermark = dps310_hwfifo_set_watermark,
 	.hwfifo_flush_to_buffer = dps310_hwfifo_flush,
+	.debugfs_reg_access = iio_access_debugfs_regmap_reg,
 };
 
 static int dps310_probe(struct i2c_client *client)
-- 
2.43.0

