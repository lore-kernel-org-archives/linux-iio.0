Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.141
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796740547;
	b=cP8Z8Dbq6rsBSZYklFcy0d4yhVWFoqpjoCx2Kp7t03jOn9Qx3uxKJuPp/oL64jjsNrqR
	 gptOODqb3RzGISLU0QkywfUFt9NzcR3vgUBlhe8yEyJpuGROnr/A38T6iAOxAl9lX0vZn
	 3A2asmb76KbVdqP/5rM356/OkRam1i4u3jqtOZE5AcecYEazq5pbVM1CH3EJdJN6U3kIx
	 VKfOiplj0duyCKFow8uh0d00jTkpTmDyLoO1/iMkJU4KoL839ASiln3+YSwQH+06Z1suP
	 U/qOI+wX3zLDsZ0zKwNj9kSSNPWTMvS8e96QqJ9PZSUDdr6DZfcck/k0FTmTRd/pf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796740547;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=Gp6gh/rnnFVoxhyO96kdYLZMVQpUrcDgBCgdH2dZ6B4=;
	b=QcrYEAppIy92aS4wdKJCFAwyvYi7UI/nyaJLIptUAiaZBz9N2IcbLW53DiPbSiIyzXjb
	 Q/Qy/WN/PvfWdt+iQOai4864D1K5pd8SMaT8UBdBImrg7WnDVUI6azWAvf2gFov+1PsyC
	 4G7yXeikcNjlKWwO6pnYW6FjhnV9XgZu0MdOgfsYF643zDte856BagvThRKoaqMpXfbo0
	 PCA+Z16e35pmLUx6Z0ZYsBoymY6FmYxaynHm9pK6zfWTiRz4FYe2R5+TpeB/Ux/8mCH0c
	 vBwY7e1XXK7GYB/xZRlIRIAKdmkRcmnhE29KVp6R2S5HU8LyJij6Oqi3Z2vobViJW9A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eastwillow.dev;
	spf=pass smtp.mailfrom=eastwillow.dev;
	dkim=pass header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=SyxvR+Np;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uV5RZQpT;
	arc=none smtp.remote-ip=202.12.124.141
Received: from flow-b6-smtp.messagingengine.com (flow-b6-smtp.messagingengine.com [202.12.124.141])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1763606A31D
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 14:35:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1763606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eastwillow.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=eastwillow.dev header.i=@eastwillow.dev header.a=rsa-sha256 header.s=fm1 header.b=SyxvR+Np;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=uV5RZQpT
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailflow.stl.internal (Postfix) with ESMTP id 4B6051300B5E
	for <linux-iio@vger.kernel.org>; Tue,  8 Dec 2026 09:35:46 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 08 Dec 2026 09:35:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=eastwillow.dev;
	 h=cc:cc:content-transfer-encoding:content-type:date:date:from
	:from:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1796740545; x=
	1796744145; bh=Gp6gh/rnnFVoxhyO96kdYLZMVQpUrcDgBCgdH2dZ6B4=; b=S
	yxvR+NpvrqIViutRvmaq3BdvEiidQzog76ujuNzTEK84GMSXYRmurK5eYJ6hCCNO
	Lrmrd3Ff3KTetPH9YNtDgD0ce/fp+SWw8NvtZcup73cTQDfpe9p0FsGOyDGAgZTR
	ulQBWrfp4RNynyh6z1DyWB/vRhMX5UojXNPrhjEe5LW7ukIad/1byxo0A2D4H8DO
	4lZjTLP36rpM2V00K7sihua+k0katnN1Rf0oh2XAtzItdy23FhQNfA3cOFNq908A
	obB1R++RBG2Biw2mDKoYbiDufa8n/52mtCoN/u0k0hi/z4qZUiw4U2FXshtndTyR
	h6dU7WQCq2a8J23ylGBTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1796740545; x=1796744145; bh=G
	p6gh/rnnFVoxhyO96kdYLZMVQpUrcDgBCgdH2dZ6B4=; b=uV5RZQpT1f5ByPhhR
	NhldKb2O/P5g134VNqviEDHPPPsbaowpWHBh3DQv6+aI9TIS7UIXEsSoutNNufPF
	LGIzungyTqqvicwUIRxRvAab469PLxqvqF7t+tWV08BonYo0VQNBYi2Whtdow7PB
	o9hIjbd9Zmo6BpjUL7v8lvKc6kKaDGqDnzryJFJoMEKkl4PSok7ujqlVYcSVL+8f
	wZXLLSQzfE4EIKpPUaaloyLelKXaGjRE3PBoczsY+VojqpmLEybOXPuQGtmmna4m
	6FlKkgXFeNRnmTf6t/mieVUEfI+kVndAYDJlPkpEsoInJ5Tnbm+WZsIFJVNziGuH
	sSH7g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=eastwillow.dev a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796740545; d=eastwillow.dev;
	mf=PHl1dGlAZWFzdHdpbGxvdy5kZXY+;
	rt=PGxpbnV4LWlpb0B2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:G8KeZ+eHhmjPjTGiBMqXwaq80wh/kiTDiR04iYiGr9CjrnS
	NZSFGW7Aduup6KmUsRYWEEAe4qdP/z/c0iMV8HeGP26JGH7mwU3z0WLLGLiZZT5w
	52W1n4eCSbTaDCvkwaqUGntW5wEfQTIgvR/zpZBFAbVX82aTYNBWZDZgH2xj4w3/
	sb6dn76ItDH2eG1CQT6JoMk6w0i7qyG6z07PGQLiR00dQe/17EcQRGA54cdj2lHe
	dzzWiYyLcSmNJCgqn4IR1uS7VZxfzheAc0xITg74ZxLiLx0DJolEI3tm59K3coZ4
	JKOc851ONf46TeoInRu+bVYCy3Z0/BFkXAjKDig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:6yp4tPrHX2uBwRZr1VwwaBC3Bulq08L3Sp9P7tYarrU=:g7R/Vm/dgLPT6+JuC/9U6sGYGP3MPRSBeHFSK7nOcSo=;
X-ME-Sender: <xms:wRUYa6O1hsOla258vGkZtTOGlBnNosxxzKp8LVIGYlWu8j9VuX7Z0w>
    <xme:wRUYazn4T5W-DjyGUrYo6rS4fiBqqRi4dwY6TZ_9rxwAsx9YMdcMErAeaq8VW-5VZ
    F827UTDqc_Sn5WackjY0vYi1b9i5V00sK3ZgLwm9yQzIjNQVh0dAMM>
X-ME-Received: <xmr:wRUYa3ScPcCdBQciu3cEItq-kKqvOqr9YEB4-tOMgUKAVnwLZ_wBHvSqrufSvOi0xFYdOuG-j5VCgdCrZeSEyxlYMQ3RS7bLTeILk7E>
X-ME-Proxy-Cause: dmFkZTFSM+itOSYKYef42ufotxgpVypLHgk+ZCdtYhZGqRyXKJz7eZDTVQCeVJvYla7H9V
    BRm8L1y+xc82h4olxODhng+HEuI7Mkv/OQocNXUV0LNOvC83uqMvTl7U7fQ9AddvkLlzF9
    g/QEjAyutr5ZPyNGiz6RhbCk3Q69UOR+lkueKpzFHLy/Mp+EV7qMEt2uvnWJP8QKoyJh8u
    kyYq9+MQrKHq245Tm8EHb6APaEngBPX34DYpSiTgoTDkPqQDGHHQEeo6iwoBjnVfeLLayz
    ou+C1jsitbZmWFrpgpUHsemGVGNsFEAUhjfYp+EqDh2z6dnAinzgP74v83M990WFnLw7Sy
    umbUXSSwArLujUJrsDgsNWsihYTtYrxp3zYzbPeoyCRaX0omZ1U8yP2xRKusBwbYSm37uM
    WugvTy8tACjo+qg/nH+ogZuHzh3qKBBcyCddYvqgoL6vQk35ty8Tg7zYEnaCQefMepGzeF
    cn5RPegLLLI4n2zOE7m6Z6F26d9XOoicOpjxAlr8vRQDQt59UZ8JL+Da3yems+jRXDqLPe
    ZhqOuXM36slRf0jnYc63ptGV7SJ6gr3Oq4iauZa1nZJlcngueHLIEropMoeX2N51TREue8
    sQ2aNyUN1JdfH2vmWE6mn+N7Fes6fM+VGNJMYakTgE3C6F1x+25sVIiLwRAA
X-ME-Proxy: <xmx:wRUYa6XRwtD0aG-8aa166WUupBH35g0mbL8c7AKNsfFuQENBDRuGxQ>
    <xmx:wRUYazJoNb2phJQOJCZuRE1yx7QSnhVQBYh0kF5ETgvgu1935YUFVg>
    <xmx:wRUYay2CGGnvZla1cIBkt5v06sVzrb1bmkc-79wrO7J8xCKMaI5_4Q>
    <xmx:wRUYa4LcVPxJu4I3odwwh8N1CaHGlp6bJxiorcAKVUeneb9rNP7kgA>
    <xmx:wRUYaxhpw6y_raJzPjNQWZWBWRfmUtcjBGBVi3Q1ikZotqGT_n3Yj54a>
Feedback-ID: i2ab64a9a:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 09:35:41 -0500 (EST)
From: Yu-Ti Kuo <yuti@eastwillow.dev>
To: Jonathan Cameron <jic23@kernel.org>,
	David Lechner <dlechner@baylibre.com>,
	=?UTF-8?q?Nuno=20S=C3=A1?= <nuno.sa@analog.com>,
	Andy Shevchenko <andy@kernel.org>
Cc: linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	=?utf-8?q?Stefan_Br=C3=BCns?= <stefan.bruens@rwth-aachen.de>,
	Arnav Kapoor <kapoorarnav43@gmail.com>,
	Andy Shevchenko <andriy.shevchenko@intel.com>
Subject: [PATCH v3 2/2] iio: adc: ina2xx: Avoid negative sync poll delay
Date: Tue,  8 Dec 2026 22:31:17 +0800
Message-ID: <20261208143119.679788-3-yuti@eastwillow.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261208143119.679788-1-yuti@eastwillow.dev>
References: <20261208143119.679788-1-yuti@eastwillow.dev>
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
Changes in v3:
- No changes.

Tested on Orange Pi 5 Plus (RK3588) with TI INA219AID (84 us shunt +
84 us bus, sync) over i2c-gpio (100 kHz) and i2c-rk3x (400 kHz).

 drivers/iio/adc/ina2xx-adc.c | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/ina2xx-adc.c b/drivers/iio/adc/ina2xx-adc.c
index 8e36ad0dc0db..cfb19e755ca0 100644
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

