Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652966;
	b=e2sOBp0wuGxmJ029BvJlD3Orf4fcihwDlXp36poqFCuV1ssW2OSZ3687E9SfR0ux0O6i
	 Fvs9NIIKEd+ixy2slxEsNfpMvfuodP1IPF7oSDQ6j/5hs6PoD4TZAN68ejdF2jxIa8oxT
	 qhQBmDA2Emkjd8KN7eyfw5Ms6yHM6VHmag33+stda4ofusyl0SAy4iIByL9ooQzBVmHfS
	 8oqgneZexZUNPxy7smuru9R42H88bPiuYdEydDv6s3mIv5adnduFiCMjH93dhThRHNMwR
	 vBhZAfuzBKsHhvmon6Nk+WCQiLmUUGTrukxkrAF41NfmnrckFfhzzrXgtwyJ10dktjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652966;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=/PfNfbAwxHdJ+oCYaovTW0z/UMY664qKJHwb1sDYM10=;
	b=yC8UF3phny1/XkdEr3FT/B02P9EoaUyLzAzlnWS0d7xjXGSJ92cssMpAX2G8ESmFsaJs
	 ni8urT/QMagLoYe0IF/zq2nQrMZ08hBG91nf+dfnPfzATj2LFxUg+2d9hmCGjFWKc/34v
	 FiedbC2+IdetcS606mNrwMELOJLK32m3kGqvrgifEYoEKbFXomZuyWfbOeafZuwNfeWnF
	 rrCNff+OIdNqO+zh1TdXcxozuBto8PKuCLq2CQTo5OSSgwAyMwXtp/yOpfq9rfyVrVVCQ
	 vNaSRDMxY1dY4ICY3NslK+ENJMmlf0pfBKAI0wPVF8Qv0avw7HSYuX+dBrxo1uxIYQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=DXa00Ez6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zvhq8dlB;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25750606A336
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 14:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 25750606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=DXa00Ez6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=zvhq8dlB
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailflow.stl.internal (Postfix) with ESMTP id A95331300B64
	for <linux-iio@vger.kernel.org>; Mon,  7 Dec 2026 09:16:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Mon, 07 Dec 2026 09:16:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796652964; x=
	1796656564; bh=/PfNfbAwxHdJ+oCYaovTW0z/UMY664qKJHwb1sDYM10=; b=D
	Xa00Ez6iW8OH7cLnZwZBsGZdiwazkR5SIrO9yCHQR3PjXo/D1jwdW39sDDCkYKnb
	Y7uwWH+zJwcxTahZKbPUEVYh29mHGL6sBIwDYBY9W/1GSvgXCp0po50k805b5Lgs
	podSXuI/c+CMp8nejIVPW+QFqOciSmi64Vsl+VNRYa0Z+2MpziqxsB9K3pBiFkuI
	etzxn4DA9RslYyxEurg9lBj3M6vn0nqj9TIccmJV1ZFpNflEE5YmRDUNVBQ6UISn
	IyeKli6N5UlvRCt4BpSPFllVW68c6brHbMw8oiIQj7etmeApwwJtpWt+cqflBoZP
	JQK2+/vihagPFF9dPgoUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796652964; x=1796656564; bh=/
	PfNfbAwxHdJ+oCYaovTW0z/UMY664qKJHwb1sDYM10=; b=zvhq8dlBxpdSP/mFm
	KamtUFeBm8J4U0LiY20wbCYf4186MV6RztUEt/XJarz6HQXs5XFbTJAANbdFYztE
	u3UdKEF1ZeWInYNSvw/sZpZZ1M7gdgM8V3pyjQR/QvcpI/JzK81MQ9aWeSFaNUrb
	5GP1GJZIwgQHw540kNGOs7o9EYb86JbqFkheaddm6FPd9ANl07es/qJwsfLUtyfC
	37IepONoLTmeEQcC0zeLUD3aC9T4EPX9NEu8KFRiAyOSvN3GMUXHqklBt4ZbyphZ
	KsZ1LXF55VoL02NdFhcIpSrzzw9jqVnNeONO6vN9Xa/s2NYoeWVk360HKaDgQa5X
	E1Wsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796652964; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BYP7dVF+ihPHXgHxwqk6xkIrp+5Zzpz9NfwgPBLQ7FUhwkw
	kEtOwET6pznzlwPis0M6zIdJ+qZnXcRNHk0tZuMyBDICeAyi7a8d2ZhMNnuMxK1Z
	ptoryivTWeeGr0CjAc3SIrGN1hBQhhQMC2BnEkVYWiNzoiMTMqF/gOFkmJr8Mqwt
	tD/rwmOwzafGpnZ/9ppJE2KHfLHV5aKfFAVVs7ttFmluq4XNmeGFGPmz+n223VM5
	rbqlNTS/jCXUr4k6X5RcqgIKPpHtLJ8Y/CjTLemzun8ZOjrA4lwyaXio051wPlJ6
	/RCPTcSLi6WmVC5WXtWtAQ5tnex/qjoACEjZGXA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:zASbZMcUh19+LeGPEEyi5Op9CGP7HRCSXegq5liGbFo=:keLuB04S/Pcqb0ltAlC9MjpGFAqdh6AEo1jSHjCjGRQ=;
X-ME-Sender: <xms:pL8WaxARocVWW2ljYn_11wOkEI_KpdyEn_eyVMpQncuKFgXIl_QyaA>
    <xme:pL8Wa5jBkeogAU_IVIckMmLKxBnhP171wvOt-zmaKMQW_c5dQ8ORV-S-xBlePBCjr
    IYTv2aonqOnjUGwCEB_Uun0-7gWWOgqCgw9v2U3M8i57UVQt5so0iMS>
X-ME-Received: <xmr:pL8WazOMXERHpWZJMVZxJwlo2gLZChQBM_4_3pedJxynmX24kt3iKv92dQ7bbJ1vHtbvbYJGVMyX60wXpTziFlIkX4N1zND2XpO7AfA>
X-ME-Proxy-Cause: dmFkZTGT5h+RoQ8bIB11p6BYDMhS+AB62zz8dEN5JChtfRwaVFTuV4OmHoEyAP+w4qXo79
    BMFAWunHnsvPEfL3n9ltBivVv6abBxp6GlrFiaFxqkXcGGM2S/1juuIl0MtYcC5ISN0ktA
    YHz7jpCJrcGyE+FbS2SS3GnuSl31sbec1sechghRVQqaIoIiaBkRWdH7dI920nB/1/Lnky
    wD5PB3bj1iK6zNaGGuJf1lMU9WcUQXvOM6A1iz9nC9M/IgfRAbSU1cBmV2sAXwAbqbp/nP
    R75Em9l/8h8wFyoa2BPcOZeqeCBJtKahgzWHqKEhORLfBZDn6GpqfKDSBRNH5qOPu8paeR
    y0/N5tvTJKuhCv4wt+7II4Dc9fvWaW42lEnYI1nC9YgfzQj/dnEN5iF1bonlX2+EL8X3hC
    EmzxuajkAbcCL67pCDayWxYWywSOkbexGScpUs7gin+uR1BLaVICokC5u9cy6KtBvQz/x+
    vYKheVj1Cot4jA5gpTFbVEtusVApUt4Mt5FBZuyDe4jHaPiSEPEDr176DyXzrBVaDV/V2J
    JzZkc6CVcWc2b9cCghJ4h9z9yC0xrTPGLxRwHA8wBkkyb4uD4TE6atUzyRrtO9+akpdX65
    TI4TiK5KP6jHfqWqMXXe4YPavReYiWGuSbm56TWl1wAbauVl/nWy2/OyYewA
X-ME-Proxy: <xmx:pL8Wa5-BGZspxSM_SL_JF2yLFe9J_jZZLoi_qxdGyQ03pR1WQAFjyw>
    <xmx:pL8Wa0dbqNdBMkvDxK17fAo25MJKJpPO_YnoFlzDowAZD1_syXLdwA>
    <xmx:pL8Wa4yH2P4As3PsFts-hdnCg8751w8z2e9Q4X7YbdqRZfHAIBERAQ>
    <xmx:pL8Wa5JTJ_AsNKtKM5zRxwNPDSY0aiztLCQ1S8F-yjj2y65o4sUiXA>
    <xmx:pL8Wa1tyVo6rTRWiV676LPZTjjwU6uPVJTSGVcf_Mw00gBHGBiydwLAn>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 09:16:01 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?UTF-8?q?Stefan=20Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>
Subject: [PATCH v2 2/2] iio: adc: ina2xx: Avoid negative sync poll delay
Date: Mon,  7 Dec 2026 22:14:41 +0800
Message-ID: <20261207141441.7488-3-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207141441.7488-1-yuti@eastwillow.dev>
References: <20261207141441.7488-1-yuti@eastwillow.dev>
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

On INA219 with synchronous readout, 84 us shunt and 84 us bus
integration times give a 168 us sampling period. Subtracting the fixed
200 us early-polling margin makes sampling_us -32, which sign-extends
to u64 in timespec64_add_ns() and hangs kthread_stop() on buffer
disable.

Halve sampling_us when the period is 200 us or less so polling starts
halfway through conversion with a positive sleep on non-sleeping I2C
buses. Keep the fixed 200 us margin above 200 us, as halving longer
periods would wake early, over-poll I2C, and risk unverified side
effects on other INA2xx chips.

Fixes: 8ea2a6386951 ("iio: adc: ina2xx: Use a monotonic clock for delay calculation")
Cc: stable@vger.kernel.org
Signed-off-by: Yu-Ti Kuo <yuti@eastwillow.dev>
---
Tested on Orange Pi 5 Plus (RK3588) with TI INA219AID (84 us shunt +
84 us bus, sync) over i2c-gpio (100 kHz) and i2c-rk3x (400 kHz).

 drivers/iio/adc/ina2xx-adc.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index 9df5452c4471..ff08d0a60781 100644
--- a/drivers/iio/adc/ina2xx-adc.c
+++ b/drivers/iio/adc/ina2xx-adc.c
@@ -806,8 +806,17 @@ static int ina2xx_capture_thread(void *data)
 	 * Poll a bit faster than the chip internal Fs, in case
 	 * we wish to sync with the conversion ready flag.
 	 */
-	if (!chip->allow_async_readout)
-		sampling_us -= 200;
+	if (!chip->allow_async_readout) {
+		if (sampling_us > 200) {
+			sampling_us -= 200;
+		} else {
+			/*
+			 * Poll from half the period when <= 200 us to stay
+			 * ahead of conversion ready with a positive sleep.
+			 */
+			sampling_us /= 2;
+		}
+	}
 
 	ktime_get_ts64(&next);
 
-- 
2.53.0

